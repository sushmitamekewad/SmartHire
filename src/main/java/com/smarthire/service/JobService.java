package com.smarthire.service;

import com.smarthire.entity.Job;
import com.smarthire.entity.Recruiter;
import com.smarthire.repository.JobRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class JobService {

    private final JobRepository jobRepository;

    public JobService(JobRepository jobRepository) {
        this.jobRepository = jobRepository;
    }

    @Transactional
    public void createJob(Job job, Recruiter recruiter) {
        job.setRecruiter(recruiter);
        jobRepository.save(job);
    }

    @Transactional(readOnly = true)
    public List<Job> getJobsByRecruiter(Recruiter recruiter) {
        return jobRepository.findByRecruiter(recruiter);
    }

    // TOTAL JOBS
    @Transactional(readOnly = true)
    public Long getTotalJobs(Long recruiterId) {
        return jobRepository.countByRecruiter(recruiterId);
    }

    @Transactional
    public void deleteJob(Long id) {
        jobRepository.delete(id);
    }
}
