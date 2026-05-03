package com.cardlink.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AdminStats {
    private long totalUsers;
    private long activeUsers;
    private long inactiveUsers;
    private long totalCards;
    private long openErrors;
    private double errorRateChange;
    private long pendingActions;
}
