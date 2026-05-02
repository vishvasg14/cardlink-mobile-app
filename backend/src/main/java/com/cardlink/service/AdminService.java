package com.cardlink.service;

import com.cardlink.dto.AdminStats;
import com.cardlink.entity.AuditLog;
import com.cardlink.entity.User;
import com.cardlink.repository.AuditLogRepository;
import com.cardlink.repository.CardRepository;
import com.cardlink.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class AdminService {

    private final UserRepository userRepository;
    private final CardRepository cardRepository;
    private final AuditLogRepository auditLogRepository;

    public AdminStats getStats() {
        List<User> users = userRepository.findAll();
        long totalUsers = users.size();
        long activeUsers = users.stream().filter(u -> Boolean.TRUE.equals(u.getActive())).count();
        long inactiveUsers = totalUsers - activeUsers;
        long totalCards = cardRepository.count();

        return AdminStats.builder()
                .totalUsers(totalUsers)
                .activeUsers(activeUsers)
                .inactiveUsers(inactiveUsers)
                .totalCards(totalCards)
                .build();
    }

    public List<User> getUsers(int page, int size) {
        Page<User> users = userRepository.findAll(PageRequest.of(page - 1, size));
        return users.getContent();
    }

    public void toggleUserActive(String userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));
        user.setActive(!Boolean.TRUE.equals(user.getActive()));
        userRepository.save(user);
    }

    public List<AuditLog> getAuditLogs(int page, int size) {
        Page<AuditLog> logs = auditLogRepository.findAllByOrderByCreatedAtDesc(PageRequest.of(page - 1, size));
        return logs.getContent();
    }

    public void saveAuditLog(AuditLog log) {
        auditLogRepository.save(log);
    }
}
