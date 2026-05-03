package com.cardlink.repository;

import com.cardlink.entity.Error;
import com.cardlink.entity.ErrorSeverity;
import com.cardlink.entity.ErrorStatus;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

@Repository
public interface ErrorRepository extends JpaRepository<Error, String> {
    Page<Error> findByStatus(ErrorStatus status, Pageable pageable);
    Page<Error> findBySeverity(ErrorSeverity severity, Pageable pageable);
    Page<Error> findByStatusAndSeverity(ErrorStatus status, ErrorSeverity severity, Pageable pageable);
    Optional<Error> findByTraceId(String traceId);
    long countByStatus(ErrorStatus status);
    long countByStatusIn(java.util.List<ErrorStatus> statuses);
}
