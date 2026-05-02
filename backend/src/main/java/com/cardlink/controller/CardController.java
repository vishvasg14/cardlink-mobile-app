package com.cardlink.controller;

import com.cardlink.dto.CardRequest;
import com.cardlink.entity.Card;
import com.cardlink.service.CardService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/cards")
@RequiredArgsConstructor
public class CardController {

    private final CardService cardService;

    @GetMapping
    public ResponseEntity<List<Card>> getCards(
            Authentication authentication,
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size) {
        return ResponseEntity.ok(cardService.getCards(authentication.getName(), page, size));
    }

    @GetMapping("/{id}")
    public ResponseEntity<Card> getCard(@PathVariable String id) {
        return ResponseEntity.ok(cardService.getCard(id));
    }

    @PostMapping
    public ResponseEntity<Card> createCard(
            Authentication authentication,
            @RequestBody CardRequest request) {
        return ResponseEntity.ok(cardService.createCard(authentication.getName(), request));
    }

    @PutMapping("/{id}")
    public ResponseEntity<Card> updateCard(
            @PathVariable String id,
            Authentication authentication,
            @RequestBody CardRequest request) {
        return ResponseEntity.ok(cardService.updateCard(id, authentication.getName(), request));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteCard(
            @PathVariable String id,
            Authentication authentication) {
        cardService.deleteCard(id, authentication.getName());
        return ResponseEntity.ok().build();
    }

    @PostMapping("/{id}/toggle-public")
    public ResponseEntity<Card> togglePublic(
            @PathVariable String id,
            Authentication authentication) {
        return ResponseEntity.ok(cardService.togglePublic(id, authentication.getName()));
    }

    @GetMapping("/search")
    public ResponseEntity<List<Card>> searchCards(
            Authentication authentication,
            @RequestParam String q) {
        return ResponseEntity.ok(cardService.searchCards(authentication.getName(), q));
    }

    @GetMapping("/my-card")
    public ResponseEntity<Card> getMyCard(Authentication authentication) {
        return ResponseEntity.ok(cardService.getMyCard(authentication.getName()));
    }
}
