package com.cardlink.controller;

import com.cardlink.dto.ScanRequest;
import com.cardlink.entity.Card;
import com.cardlink.service.CardService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/public")
@RequiredArgsConstructor
public class PublicController {

    private final CardService cardService;

    @GetMapping("/cards/{shareCode}")
    public ResponseEntity<Card> getPublicCard(@PathVariable String shareCode) {
        return ResponseEntity.ok(cardService.getPublicCard(shareCode));
    }

    @PostMapping("/scan")
    public ResponseEntity<List<Card>> scanCards(@RequestBody ScanRequest request) {
        return ResponseEntity.ok(cardService.scanCards(request.getImageBase64()));
    }

    @GetMapping("/scan/suggest-tags")
    public ResponseEntity<List<String>> suggestTags(@RequestParam String q) {
        return ResponseEntity.ok(cardService.suggestTags(q));
    }
}
