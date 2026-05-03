package com.cardlink.service;

import com.cardlink.entity.Error;
import com.cardlink.entity.ErrorSeverity;
import com.cardlink.entity.ErrorStatus;
import org.springframework.data.domain.Page;

import java.util.List;

public interface ErrorService {
    Error createError(String message, ErrorSeverity severity, String endpoint, String method,
                      String stackTrace, List<String> affectedUserIds);
    Page<Error> getErrors(String status, String severity, String search, int page, int size, String sortBy, String sortDir);
    Error getErrorById(String id);
    void updateStatus(String id, ErrorStatus status, String adminEmail);
    void addNote(String id, String note, String adminEmail);
}
