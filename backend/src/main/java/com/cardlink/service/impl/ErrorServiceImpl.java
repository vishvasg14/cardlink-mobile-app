package com.cardlink.service.impl;

import com.cardlink.entity.AuditLog;
import com.cardlink.entity.Error;
import com.cardlink.entity.ErrorSeverity;
import com.cardlink.entity.ErrorStatus;
import com.cardlink.repository.AuditLogRepository;
import com.cardlink.repository.ErrorRepository;
import com.cardlink.service.ErrorService;
import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.security.SecureRandom;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.atomic.AtomicLong;

@Slf4j
@Service
@RequiredArgsConstructor
public class ErrorServiceImpl implements ErrorService {

    private final ErrorRepository errorRepository;
    private final AuditLogRepository auditLogRepository;
    private final ObjectMapper objectMapper = new ObjectMapper();

    private static final String ALPHANUMERIC = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
    private static final SecureRandom SECURE_RANDOM = new SecureRandom();

    // Sequence counter for today's error IDs, reset each day
    private LocalDate lastResetDate = LocalDate.now();
    private final AtomicLong sequenceCounter = new AtomicLong(0);

    private void resetCounterIfNeeded() {
        LocalDate today = LocalDate.now();
        if (!today.equals(lastResetDate)) {
            lastResetDate = today;
            sequenceCounter.set(0);
        }
    }

    private long getNextSequence() {
        resetCounterIfNeeded();
        long seq = sequenceCounter.incrementAndGet();
        // Ensure we don't reuse numbers — check DB for actual max if needed
        return seq;
    }

    @Override
    @Transactional
    public Error createError(String message, ErrorSeverity severity, String endpoint, String method,
                             String stackTrace, List<String> affectedUserIds) {
        LocalDateTime now = LocalDateTime.now();
        LocalDate today = now.toLocalDate();

        // Generate CV-E{YYYY}-{MM}-{DD}-{SEQ}
        long seq = getNextSequence();
        String errorId = String.format("CV-E%d-%02d-%02d-%d",
                today.getYear(), today.getMonthValue(), today.getDayOfMonth(), seq);

        // Generate trace ID: trc_{12 alphanumeric chars}
        String traceId = "trc_" + generateRandomAlphanumeric(12);

        String affectedUserIdsJson = null;
        if (affectedUserIds != null && !affectedUserIds.isEmpty()) {
            try {
                affectedUserIdsJson = objectMapper.writeValueAsString(affectedUserIds);
            } catch (JsonProcessingException e) {
                log.warn("Failed to serialize affected user IDs", e);
            }
        }

        Error error = Error.builder()
                .id(errorId)
                .traceId(traceId)
                .message(message)
                .severity(severity)
                .status(ErrorStatus.OPEN)
                .endpoint(endpoint)
                .httpMethod(method)
                .stackTrace(stackTrace)
                .affectedUserIds(affectedUserIdsJson)
                .firstSeenAt(now)
                .lastSeenAt(now)
                .createdAt(now)
                .updatedAt(now)
                .build();

        Error saved = errorRepository.save(error);
        log.info("Created error: id={}, traceId={}, severity={}", saved.getId(), saved.getTraceId(), severity);
        return saved;
    }

    @Override
    public Page<Error> getErrors(String status, String severity, String search, int page, int size,
                                  String sortBy, String sortDir) {
        Sort sort = sortDir.equalsIgnoreCase("asc")
                ? Sort.by(sortBy).ascending()
                : Sort.by(sortBy).descending();
        Pageable pageable = PageRequest.of(page - 1, size, sort);

        ErrorStatus errorStatus = null;
        ErrorSeverity errorSeverity = null;

        if (status != null && !status.isBlank()) {
            try { errorStatus = ErrorStatus.valueOf(status.toUpperCase()); } catch (IllegalArgumentException ignored) {}
        }
        if (severity != null && !severity.isBlank()) {
            try { errorSeverity = ErrorSeverity.valueOf(severity.toUpperCase()); } catch (IllegalArgumentException ignored) {}
        }

        if (errorStatus != null && errorSeverity != null) {
            return errorRepository.findByStatusAndSeverity(errorStatus, errorSeverity, pageable);
        } else if (errorStatus != null) {
            return errorRepository.findByStatus(errorStatus, pageable);
        } else if (errorSeverity != null) {
            return errorRepository.findBySeverity(errorSeverity, pageable);
        } else {
            return errorRepository.findAll(pageable);
        }
    }

    @Override
    public Error getErrorById(String id) {
        return errorRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Error not found: " + id));
    }

    @Override
    @Transactional
    public void updateStatus(String id, ErrorStatus newStatus, String adminEmail) {
        Error error = errorRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Error not found: " + id));

        ErrorStatus oldStatus = error.getStatus();
        error.setStatus(newStatus);

        if (newStatus == ErrorStatus.RESOLVED) {
            error.setResolvedAt(LocalDateTime.now());
        }

        errorRepository.save(error);

        // Audit log
        AuditLog auditLog = AuditLog.builder()
                .action("ERROR_STATUS_CHANGED")
                .entityType("error")
                .entityId(id)
                .details(String.format("Status changed from %s to %s", oldStatus, newStatus))
                .userEmail(adminEmail)
                .build();
        auditLogRepository.save(auditLog);

        log.info("Error status updated: id={}, {} -> {}, admin={}", id, oldStatus, newStatus, adminEmail);
    }

    @Override
    @Transactional
    public void addNote(String id, String note, String adminEmail) {
        Error error = errorRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Error not found: " + id));

        String existingNote = error.getNote();
        String newNote = (existingNote != null && !existingNote.isBlank())
                ? existingNote + "\n[" + adminEmail + " @ " + LocalDateTime.now() + "]: " + note
                : "[" + adminEmail + " @ " + LocalDateTime.now() + "]: " + note;

        error.setNote(newNote);
        errorRepository.save(error);

        // Audit log
        AuditLog auditLog = AuditLog.builder()
                .action("ERROR_NOTE_ADDED")
                .entityType("error")
                .entityId(id)
                .details("Note added by " + adminEmail)
                .userEmail(adminEmail)
                .build();
        auditLogRepository.save(auditLog);

        log.info("Note added to error: id={}, by={}", id, adminEmail);
    }

    private String generateRandomAlphanumeric(int length) {
        StringBuilder sb = new StringBuilder(length);
        for (int i = 0; i < length; i++) {
            sb.append(ALPHANUMERIC.charAt(SECURE_RANDOM.nextInt(ALPHANUMERIC.length())));
        }
        return sb.toString();
    }
}
