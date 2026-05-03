package com.cardlink.service;

import com.cardlink.dto.AdminStats;
import com.cardlink.dto.UserAdminDetail;
import com.cardlink.entity.AuditLog;
import com.cardlink.entity.User;
import org.springframework.data.domain.Page;

import java.util.List;

public interface AdminService {
    AdminStats getStats();
    Page<User> getUsers(int page, int size);
    void toggleUserActive(String userId);
    Page<AuditLog> getAuditLogs(int page, int size);
    void saveAuditLog(AuditLog log);

    Page<User> searchUsers(String status, String search, int page, int size, String sortBy, String sortDir);
    UserAdminDetail getUserDetail(String userId);
    void suspendUser(String userId, String note, String adminEmail);
    void unsuspendUser(String userId);
    void deleteUser(String userId, String note, String adminEmail);
    void impersonateUser(String userId);
}
