package com.smarthire.repository;

import com.smarthire.entity.Candidate;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
@Transactional
public class CandidateRepository {

    @PersistenceContext
    private EntityManager entityManager;

    public Candidate save(Candidate candidate) {
        if (candidate.getId() == null) {
            entityManager.persist(candidate);
            return candidate;
        }
        return entityManager.merge(candidate);
    }

    public List<Candidate> findByJob(Long jobId) {
        return entityManager.createQuery(
                "SELECT c FROM Candidate c " +
                        "WHERE c.job.id = :jobId " +
                        "ORDER BY c.matchScore DESC",
                Candidate.class
        ).setParameter("jobId", jobId).getResultList();
    }

    public List<Candidate> findAllByRecruiter(Long recruiterId) {
        return entityManager.createQuery(
                "SELECT c FROM Candidate c " +
                        "JOIN FETCH c.job j " +
                        "JOIN FETCH j.recruiter r " +
                        "WHERE r.id = :recruiterId " +
                        "ORDER BY c.matchScore DESC",
                Candidate.class
        ).setParameter("recruiterId", recruiterId).getResultList();
    }

    // TOTAL RESUMES
    public Long countByRecruiter(Long recruiterId) {
        return entityManager.createQuery(
                        "SELECT COUNT(c) FROM Candidate c " +
                                "WHERE c.job.recruiter.id = :recruiterId",
                        Long.class
                ).setParameter("recruiterId", recruiterId)
                .getSingleResult();
    }

    // COUNT CANDIDATES BY STATUS
    public Long countByStatus(Long recruiterId, String status) {
        return entityManager.createQuery(
                        "SELECT COUNT(c) FROM Candidate c " +
                                "WHERE c.job.recruiter.id = :recruiterId " +
                                "AND c.status = :status",
                        Long.class
                ).setParameter("recruiterId", recruiterId)
                .setParameter("status", status)
                .getSingleResult();
    }

    // AVERAGE MATCH SCORE
    public Double averageMatchScoreByRecruiter(Long recruiterId) {
        return entityManager.createQuery(
                        "SELECT AVG(c.matchScore) FROM Candidate c " +
                                "WHERE c.job.recruiter.id = :recruiterId",
                        Double.class
                ).setParameter("recruiterId", recruiterId)
                .getSingleResult();
    }

    // COUNT CANDIDATES WITHIN MATCH SCORE RANGE
    public Long countByMatchScoreRange(
            Long recruiterId, double min, double max) {

        return entityManager.createQuery(
                        "SELECT COUNT(c) FROM Candidate c " +
                                "WHERE c.job.recruiter.id = :recruiterId " +
                                "AND c.matchScore >= :min " +
                                "AND c.matchScore < :max",
                        Long.class
                ).setParameter("recruiterId", recruiterId)
                .setParameter("min", min)
                .setParameter("max", max)
                .getSingleResult();
    }

    public Candidate findById(Long id) {
        return entityManager.createQuery(
                        "SELECT c FROM Candidate c " +
                                "JOIN FETCH c.job j " +
                                "JOIN FETCH j.recruiter " +
                                "WHERE c.id = :id",
                        Candidate.class
                ).setParameter("id", id)
                .getResultStream()
                .findFirst()
                .orElse(null);
    }

    public void delete(Long id) {
        Candidate candidate = findById(id);

        if (candidate != null) {
            entityManager.remove(candidate);
        }
    }
}
