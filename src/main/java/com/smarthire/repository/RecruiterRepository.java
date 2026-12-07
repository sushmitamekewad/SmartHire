package com.smarthire.repository;

import com.smarthire.entity.Recruiter;

import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;

import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
@Transactional
public class RecruiterRepository {

    @PersistenceContext
    private EntityManager entityManager;

    // Save recruiter
    public Recruiter save(Recruiter recruiter) {

        if (recruiter.getId() == null) {
            entityManager.persist(recruiter);
            return recruiter;
        }

        return entityManager.merge(recruiter);
    }

    // Find recruiter by email
    public Recruiter findByEmail(String email) {

        try {
            return entityManager.createQuery(
                            "SELECT r FROM Recruiter r WHERE r.email = :email",
                            Recruiter.class
                    )
                    .setParameter("email", email)
                    .getSingleResult();

        } catch (NoResultException e) {
            return null;
        }
    }

    // Find recruiter by ID
    public Recruiter findById(Long id) {

        return entityManager.find(Recruiter.class, id);
    }

    // Get all recruiters
    public List<Recruiter> findAll() {

        return entityManager.createQuery(
                "SELECT r FROM Recruiter r ORDER BY r.id DESC",
                Recruiter.class
        ).getResultList();
    }

    // Delete recruiter
    public void delete(Long id) {

        Recruiter recruiter = findById(id);

        if (recruiter != null) {
            entityManager.remove(recruiter);
        }
    }

    // Check whether another recruiter uses this email
    public boolean existsByEmailAndIdNot(String email, Long id) {

        Long count = entityManager.createQuery(
                        "SELECT COUNT(r) FROM Recruiter r " +
                                "WHERE r.email = :email AND r.id <> :id",
                        Long.class
                )
                .setParameter("email", email)
                .setParameter("id", id)
                .getSingleResult();

        return count > 0;
    }
}
