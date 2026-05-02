package com.cardlink.repository;

import com.cardlink.entity.Card;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.util.List;
import java.util.Optional;

public interface CardRepository extends JpaRepository<Card, String> {
    List<Card> findByOwnerId(String ownerId);

    Page<Card> findByOwnerId(String ownerId, Pageable pageable);

    Optional<Card> findByShareCode(String shareCode);

    @Query("SELECT c FROM Card c WHERE c.ownerId = :ownerId AND " +
           "(LOWER(c.fullName) LIKE LOWER(CONCAT('%',:q,'%')) OR " +
           "LOWER(c.company) LIKE LOWER(CONCAT('%',:q,'%')) OR " +
           "LOWER(c.email) LIKE LOWER(CONCAT('%',:q,'%')))")
    List<Card> searchCards(@Param("ownerId") String ownerId, @Param("q") String query);

    long countByOwnerId(String ownerId);
}
