package com.cardlink.controller;

import com.cardlink.entity.Error;
import com.cardlink.entity.ErrorSeverity;
import com.cardlink.entity.ErrorStatus;
import com.cardlink.service.ErrorService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/admin/errors")
@PreAuthorize("hasRole('ADMIN')")
@RequiredArgsConstructor
public class ErrorController {

    private final ErrorService errorService;

    @GetMapping
    public ResponseEntity<Page<Error>> getErrors(
            @RequestParam(required = false) String status,
            @RequestParam(required = false) String severity,
            @RequestParam(required = false) String search,
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size,
            @RequestParam(defaultValue = "createdAt") String sortBy,
            @RequestParam(defaultValue = "desc") String sortDir) {
        return ResponseEntity.ok(errorService.getErrors(status, severity, search, page, size, sortBy, sortDir));
    }

    @GetMapping("/{id}")
    public ResponseEntity<Error> getError(@PathVariable String id) {
        return ResponseEntity.ok(errorService.getErrorById(id));
    }

    @PatchMapping("/{id}/status")
    public ResponseEntity<Void> updateStatus(
            @PathVariable String id,
            @RequestBody Map<String, String> body,
            @AuthenticationPrincipal UserDetails userDetails) {
        errorService.updateStatus(id, ErrorStatus.valueOf(body.get("status")), userDetails.getUsername());
        return ResponseEntity.ok().build();
    }

    @PatchMapping("/{id}/note")
    public ResponseEntity<Void> addNote(
            @PathVariable String id,
            @RequestBody Map<String, String> body,
            @AuthenticationPrincipal UserDetails userDetails) {
        errorService.addNote(id, body.get("note"), userDetails.getUsername());
        return ResponseEntity.ok().build();
    }

    // Internal endpoint - no auth (called by mobile app backend)
    @PostMapping("/report")
    @PreAuthorize("permitAll()")
    public ResponseEntity<Error> reportError(@RequestBody Map<String, Object> body) {
        String message = (String) body.get("message");
        String severityStr = (String) body.getOrDefault("severity", "MED");
        ErrorSeverity severity = ErrorSeverity.valueOf(severityStr);
        String endpoint = (String) body.get("endpoint");
        String method = (String) body.getOrDefault("method", "GET");
        String stackTrace = (String) body.get("stackTrace");
        @SuppressWarnings("unchecked")
        List<String> affectedUserIds = (List<String>) body.get("affectedUserIds");

        Error error = errorService.createError(message, severity, endpoint, method, stackTrace, affectedUserIds);
        return ResponseEntity.ok(error);
    }
}
