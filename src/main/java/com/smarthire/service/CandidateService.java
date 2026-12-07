package com.smarthire.service;

import com.smarthire.entity.Candidate;
import com.smarthire.entity.Job;
import com.smarthire.repository.CandidateRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class CandidateService {

    private final CandidateRepository candidateRepository;

    public CandidateService(CandidateRepository candidateRepository) {
        this.candidateRepository = candidateRepository;
    }

    public Candidate saveCandidate(Candidate candidate) {
        return candidateRepository.save(candidate);
    }

    public List<Candidate> getCandidatesByJob(Job job) {
        return candidateRepository.findByJob(job.getId());
    }

    public List<Candidate> getAllCandidatesByRecruiter(Long recruiterId) {
        return candidateRepository.findAllByRecruiter(recruiterId);
    }

    // TOTAL RESUMES
    public Long getTotalCandidates(Long recruiterId) {
        return candidateRepository.countByRecruiter(recruiterId);
    }

    // SHORTLISTED CANDIDATES
    public Long getShortlistedCandidates(Long recruiterId) {
        return candidateRepository.countByStatus(recruiterId, "Shortlisted");
    }

    // PENDING CANDIDATES
    public Long getPendingCandidates(Long recruiterId) {
        return candidateRepository.countByStatus(recruiterId, "Pending");
    }

    // REJECTED CANDIDATES
    public Long getRejectedCandidates(Long recruiterId) {
        return candidateRepository.countByStatus(recruiterId, "Rejected");
    }

    // AVERAGE MATCH SCORE
    public Double getAverageMatchScore(Long recruiterId) {
        Double average =
                candidateRepository.averageMatchScoreByRecruiter(recruiterId);

        return average != null ? average : 0.0;
    }

    // MATCH SCORE ANALYTICS
    public Long getLowMatchCandidates(Long recruiterId) {
        return candidateRepository.countByMatchScoreRange(
                recruiterId, 0, 40
        );
    }

    public Long getMediumMatchCandidates(Long recruiterId) {
        return candidateRepository.countByMatchScoreRange(
                recruiterId, 40, 70
        );
    }

    public Long getHighMatchCandidates(Long recruiterId) {
        return candidateRepository.countByMatchScoreRange(
                recruiterId, 70, 101
        );
    }

    public Candidate getCandidateById(Long id) {
        return candidateRepository.findById(id);
    }

    public void updateCandidateStatus(Long id, String status) {

        if (!"Pending".equals(status)
                && !"Shortlisted".equals(status)
                && !"Rejected".equals(status)) {
            throw new IllegalArgumentException("Invalid candidate status");
        }

        Candidate candidate = candidateRepository.findById(id);

        if (candidate == null) {
            throw new IllegalArgumentException("Candidate not found");
        }

        candidate.setStatus(status);
        candidateRepository.save(candidate);
    }

    public void deleteCandidate(Long id) {
        candidateRepository.delete(id);
    }
}
