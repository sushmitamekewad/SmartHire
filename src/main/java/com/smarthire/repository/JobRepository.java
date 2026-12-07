
package com.smarthire.repository;

import com.smarthire.entity.Job;
import com.smarthire.entity.Recruiter;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class JobRepository {

    @PersistenceContext
    private EntityManager entityManager;

    public void save(Job job) {
        entityManager.merge(job);
    }

    public List<Job> findByRecruiter(Recruiter recruiter) {
        return entityManager.createQuery(
                        "SELECT j FROM Job j WHERE j.recruiter.id = :recruiterId ORDER BY j.createdAt DESC",
                        Job.class
                ).setParameter("recruiterId", recruiter.getId())
                .getResultList();
    }

    // COUNT TOTAL JOBS OF RECRUITER
    public Long countByRecruiter(Long recruiterId) {
        return entityManager.createQuery(
                        "SELECT COUNT(j) FROM Job j WHERE j.recruiter.id = :recruiterId",
                        Long.class
                ).setParameter("recruiterId", recruiterId)
                .getSingleResult();
    }

    public Job findById(Long id) {
        return entityManager.find(Job.class, id);
    }

    public void delete(Long id) {
        Job job = findById(id);

        if (job != null) {
            entityManager.remove(job);
        }
    }
}
