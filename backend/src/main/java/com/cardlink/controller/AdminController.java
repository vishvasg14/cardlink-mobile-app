package com.cardlink.controller;

import com.cardlink.dto.AdminStats;
import com.cardlink.dto.UserAdminDetail;
import com.cardlink.entity.AuditLog;
import com.cardlink.entity.User;
import com.cardlink.service.AdminService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/admin")
@RequiredArgsConstructor
@PreAuthorize("hasRole('ADMIN')")
public class AdminController {

    private final AdminService adminService;

    @GetMapping("/stats")
    public ResponseEntity<AdminStats> getStats() {
        return ResponseEntity.ok(adminService.getStats());
    }

    @GetMapping("/users")
    public ResponseEntity<Page<User>> getUsers(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size) {
        return ResponseEntity.ok(adminService.getUsers(page, size));
    }

    @PostMapping("/users/{id}/toggle-active")
    public ResponseEntity<Void> toggleUserActive(@PathVariable String id) {
        adminService.toggleUserActive(id);
        return ResponseEntity.ok().build();
    }

    @GetMapping("/audit-logs")
    public ResponseEntity<Page<AuditLog>> getAuditLogs(
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size) {
        return ResponseEntity.ok(adminService.getAuditLogs(page, size));
    }

    @GetMapping("/users/search")
    public ResponseEntity<Page<User>> searchUsers(
            @RequestParam(required = false) String status,
            @RequestParam(required = false) String search,
            @RequestParam(defaultValue = "1") int page,
            @RequestParam(defaultValue = "20") int size,
            @RequestParam(defaultValue = "createdAt") String sortBy,
            @RequestParam(defaultValue = "desc") String sortDir) {
        return ResponseEntity.ok(adminService.searchUsers(status, search, page, size, sortBy, sortDir));
    }

    @GetMapping("/users/{id}/detail")
    public ResponseEntity<UserAdminDetail> getUserDetail(@PathVariable String id) {
        return ResponseEntity.ok(adminService.getUserDetail(id));
    }

    @PostMapping("/users/{id}/suspend")
    public ResponseEntity<Void> suspendUser(
            @PathVariable String id,
            @RequestBody(required = false) Map<String, String> body,
            @AuthenticationPrincipal UserDetails userDetails) {
        String note = body != null ? body.get("note") : null;
        adminService.suspendUser(id, note, userDetails.getUsername());
        return ResponseEntity.ok().build();
    }

    @PostMapping("/users/{id}/unsuspend")
    public ResponseEntity<Void> unsuspendUser(@PathVariable String id) {
        adminService.unsuspendUser(id);
        return ResponseEntity.ok().build();
    }

    @DeleteMapping("/users/{id}")
    public ResponseEntity<Void> deleteUser(
            @PathVariable String id,
            @RequestBody(required = false) Map<String, String> body,
            @AuthenticationPrincipal UserDetails userDetails) {
        String note = body != null ? body.get("note") : null;
        adminService.deleteUser(id, note, userDetails.getUsername());
        return ResponseEntity.ok().build();
    }

    @PostMapping("/users/{id}/impersonate")
    public ResponseEntity<Void> impersonateUser(@PathVariable String id) {
        adminService.impersonateUser(id);
        return ResponseEntity.ok().build();
    }
}
