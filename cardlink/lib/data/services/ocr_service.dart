import 'dart:io';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import '../models/card_model.dart';

class OcrService {
  final TextRecognizer _textRecognizer = TextRecognizer();

  Future<CardModel> scanBusinessCard(String imagePath) async {
    final inputImage = InputImage.fromFilePath(imagePath);
    final recognizedText = await _textRecognizer.processImage(inputImage);

    String? fullName;
    String? email;
    String? phone;
    String? website;
    String? company;
    String? jobTitle;
    String? address;

    final lines = recognizedText.text.split('\n');
    final allText = recognizedText.text;

    // Extract email
    final emailRegex = RegExp(r'[\w.+-]+@[\w-]+\.[\w.-]+');
    final emailMatch = emailRegex.firstMatch(allText);
    if (emailMatch != null) email = emailMatch.group(0);

    // Extract phone
    final phoneRegex = RegExp(r'[\+]?[(]?[0-9]{1,4}[)]?[-\s\./0-9]{7,}');
    final phoneMatch = phoneRegex.firstMatch(allText);
    if (phoneMatch != null) {
      phone = phoneMatch.group(0)?.replaceAll(RegExp(r'[^\d+\-\s()]'), '').trim();
    }

    // Extract website
    final websiteRegex = RegExp(r'(?:https?://)?(?:www\.)?[\w-]+\.[\w.-]+(?:/[\w.-]*)?', caseSensitive: false);
    final websiteMatch = websiteRegex.firstMatch(allText);
    if (websiteMatch != null) {
      final w = websiteMatch.group(0) ?? '';
      if (w.contains('.') && !w.contains('@') && w.length > 4) {
        website = w.startsWith('http') ? w : 'https://$w';
      }
    }

    // Extract name (usually first non-email/phone line that's short)
    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.isEmpty) continue;
      if (trimmed.contains('@') || trimmed.contains('www') || RegExp(r'^\d').hasMatch(trimmed)) continue;
      if (trimmed.length < 40 && !RegExp(r'[,;]').hasMatch(trimmed)) {
        fullName = trimmed;
        break;
      }
    }

    // Extract company (line with common company keywords or second short line)
    final companyKeywords = ['inc', 'llc', 'ltd', 'corp', 'company', 'group', 'solutions', 'technologies', 'services'];
    for (final line in lines) {
      final trimmed = line.trim().toLowerCase();
      if (companyKeywords.any((k) => trimmed.contains(k))) {
        company = line.trim();
        break;
      }
    }

    // Extract job title
    final titleKeywords = ['ceo', 'cto', 'cfo', 'director', 'manager', 'engineer', 'developer', 'designer', 'consultant', 'analyst', 'president', 'vice', 'president', 'head of', 'lead', 'senior', 'junior', 'associate'];
    for (final line in lines) {
      final trimmed = line.trim().toLowerCase();
      if (titleKeywords.any((t) => trimmed.contains(t))) {
        jobTitle = line.trim();
        break;
      }
    }

    // Extract address
    final addressRegex = RegExp(r'\d+\s+[\w\s]+(?:street|st|avenue|ave|road|rd|boulevard|blvd|drive|dr|lane|ln|way|place|pl)[\s,]+[\w\s]+,?\s*[A-Z]{2}\s*\d{5}', caseSensitive: false);
    final addressMatch = addressRegex.firstMatch(allText);
    if (addressMatch != null) address = addressMatch.group(0);

    return CardModel(
      fullName: fullName,
      email: email,
      phone: phone,
      website: website,
      company: company,
      jobTitle: jobTitle,
      address: address,
    );
  }

  void dispose() {
    _textRecognizer.close();
  }
}
