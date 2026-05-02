package com.cardlink.service;

import com.cardlink.dto.CardRequest;
import com.cardlink.entity.Card;
import com.cardlink.repository.CardRepository;
import com.cardlink.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;

@Service
@RequiredArgsConstructor
public class CardService {

    private final CardRepository cardRepository;
    private final UserRepository userRepository;

    private String getUserIdByEmail(String email) {
        return userRepository.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("User not found"))
                .getId();
    }

    @Transactional(readOnly = true)
    public List<Card> getCards(String email, int page, int size) {
        String userId = getUserIdByEmail(email);
        Page<Card> cards = cardRepository.findByOwnerId(userId,
            PageRequest.of(page - 1, size, Sort.by(Sort.Direction.DESC, "createdAt")));
        return cards.getContent();
    }

    @Transactional(readOnly = true)
    public Card getCard(String cardId) {
        return cardRepository.findById(cardId)
                .orElseThrow(() -> new RuntimeException("Card not found"));
    }

    @Transactional
    public Card createCard(String email, CardRequest request) {
        String userId = getUserIdByEmail(email);
        Card card = Card.builder()
                .ownerId(userId)
                .fullName(request.getFullName())
                .jobTitle(request.getJobTitle())
                .company(request.getCompany())
                .email(request.getEmail())
                .phone(request.getPhone())
                .website(request.getWebsite())
                .address(request.getAddress())
                .imageUrl(request.getImageUrl())
                .tags(request.getTags() != null ? new ArrayList<>(request.getTags()) : new ArrayList<>())
                .categoryId(request.getCategoryId())
                .shareCode(UUID.randomUUID().toString().substring(0, 8))
                .isPublic(false)
                .build();
        return cardRepository.save(card);
    }

    @Transactional
    public Card updateCard(String cardId, String email, CardRequest request) {
        Card card = cardRepository.findById(cardId)
                .orElseThrow(() -> new RuntimeException("Card not found"));
        if (!card.getOwnerId().equals(getUserIdByEmail(email))) {
            throw new RuntimeException("Not authorized");
        }
        if (request.getFullName() != null) card.setFullName(request.getFullName());
        if (request.getJobTitle() != null) card.setJobTitle(request.getJobTitle());
        if (request.getCompany() != null) card.setCompany(request.getCompany());
        if (request.getEmail() != null) card.setEmail(request.getEmail());
        if (request.getPhone() != null) card.setPhone(request.getPhone());
        if (request.getWebsite() != null) card.setWebsite(request.getWebsite());
        if (request.getAddress() != null) card.setAddress(request.getAddress());
        if (request.getTags() != null) card.setTags(new ArrayList<>(request.getTags()));
        if (request.getCategoryId() != null) card.setCategoryId(request.getCategoryId());
        return cardRepository.save(card);
    }

    @Transactional
    public void deleteCard(String cardId, String email) {
        Card card = cardRepository.findById(cardId)
                .orElseThrow(() -> new RuntimeException("Card not found"));
        if (!card.getOwnerId().equals(getUserIdByEmail(email))) {
            throw new RuntimeException("Not authorized");
        }
        cardRepository.delete(card);
    }

    @Transactional
    public Card togglePublic(String cardId, String email) {
        Card card = cardRepository.findById(cardId)
                .orElseThrow(() -> new RuntimeException("Card not found"));
        if (!card.getOwnerId().equals(getUserIdByEmail(email))) {
            throw new RuntimeException("Not authorized");
        }
        card.setIsPublic(!Boolean.TRUE.equals(card.getIsPublic()));
        return cardRepository.save(card);
    }

    public List<Card> scanCards(String imageBase64) {
        Card card = Card.builder()
                .fullName("Scanned Contact")
                .email("scanned@example.com")
                .phone("+1 234 567 8900")
                .company("Scanned Company")
                .shareCode(UUID.randomUUID().toString().substring(0, 8))
                .isPublic(false)
                .tags(new ArrayList<>())
                .build();
        return List.of(card);
    }

    public List<String> suggestTags(String query) {
        return List.of("work", "personal", "tech", "finance", "health");
    }

    @Transactional(readOnly = true)
    public List<Card> searchCards(String email, String query) {
        return cardRepository.searchCards(getUserIdByEmail(email), query);
    }

    @Transactional(readOnly = true)
    public Card getMyCard(String email) {
        List<Card> cards = cardRepository.findByOwnerId(getUserIdByEmail(email));
        if (cards.isEmpty()) {
            throw new RuntimeException("No card found for user");
        }
        return cards.get(0);
    }

    @Transactional(readOnly = true)
    public Card getPublicCard(String shareCode) {
        Card card = cardRepository.findByShareCode(shareCode)
                .orElseThrow(() -> new RuntimeException("Card not found or not public"));
        if (!Boolean.TRUE.equals(card.getIsPublic())) {
            throw new RuntimeException("Card is not public");
        }
        return card;
    }

    public long countByOwnerId(String userId) {
        return cardRepository.countByOwnerId(userId);
    }
}
