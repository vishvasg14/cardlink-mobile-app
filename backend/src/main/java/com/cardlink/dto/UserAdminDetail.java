package com.cardlink.dto;

import com.cardlink.entity.AuditLog;
import com.cardlink.entity.User;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UserAdminDetail {
    private User user;
    private long cardCount;
    private long eventCount;
    private List<AuditLog> recentActivity;
}
