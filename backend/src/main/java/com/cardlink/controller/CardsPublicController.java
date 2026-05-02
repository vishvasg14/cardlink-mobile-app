package com.cardlink.controller;

import com.cardlink.service.CardService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/cards")
@RequiredArgsConstructor
public class CardsPublicController {
    private final CardService cardService;

    @PostMapping("/scanCards")
    public ResponseEntity<?> scanCards(@RequestBody Map<String, String> request) {
        String imageBase64 = request.get("imageBase64");
        if (imageBase64 == null || imageBase64.isBlank()) {
            return ResponseEntity.badRequest().body(Map.of("error", "imageBase64 is required"));
        }
        try {
            List<?> cards = cardService.scanCards(imageBase64);
            if (cards.isEmpty()) {
                return ResponseEntity.ok(java.util.Map.of());
            }
            return ResponseEntity.ok(cards.get(0));
        } catch (Exception e) {
            return ResponseEntity.internalServerError().body(java.util.Map.of("error", e.getMessage()));
        }
    }
}
