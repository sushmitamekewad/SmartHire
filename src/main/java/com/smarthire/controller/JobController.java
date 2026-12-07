package com.smarthire.controller;

import com.smarthire.entity.Job;
import com.smarthire.entity.Recruiter;
import com.smarthire.service.JobService;
import com.smarthire.repository.JobRepository;

import jakarta.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class JobController {

    private final JobService jobService;
    private final JobRepository jobRepository;

    public JobController(
            JobService jobService,
            JobRepository jobRepository) {
        this.jobService = jobService;
        this.jobRepository = jobRepository;
    }

    private boolean isOwner(Job job, Recruiter recruiter) {
        return job != null
                && recruiter != null
                && job.getRecruiter() != null
                && job.getRecruiter().getId().equals(recruiter.getId());
    }

    // CREATE JOB PAGE
    @GetMapping("/jobs/new")
    public String showCreateJobPage(HttpSession session) {
        if (session.getAttribute("loggedInRecruiter") == null) {
            return "redirect:/login";
        }
        return "create-job";
    }

    // CREATE JOB
    @PostMapping("/jobs/create")
    public String createJob(
            @RequestParam("title") String title,
            @RequestParam("description") String description,
            @RequestParam("requiredSkills") String requiredSkills,
            @RequestParam("location") String location,
            @RequestParam("employmentType") String employmentType,
            HttpSession session,
            Model model) {

        Recruiter recruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (recruiter == null) {
            return "redirect:/login";
        }

        if (title.isBlank() || description.isBlank()
                || requiredSkills.isBlank() || location.isBlank()
                || employmentType.isBlank()) {
            model.addAttribute("error", "All fields are required!");
            return "create-job";
        }

        Job job = new Job();
        job.setTitle(title.trim());
        job.setDescription(description.trim());
        job.setRequiredSkills(requiredSkills.trim());
        job.setLocation(location.trim());
        job.setEmploymentType(employmentType.trim());

        jobService.createJob(job, recruiter);

        return "redirect:/jobs";
    }

    // VIEW JOBS
    @GetMapping("/jobs")
    public String listJobs(HttpSession session, Model model) {

        Recruiter recruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (recruiter == null) {
            return "redirect:/login";
        }

        model.addAttribute(
                "jobs",
                jobService.getJobsByRecruiter(recruiter)
        );

        return "jobs";
    }

    // EDIT JOB PAGE
    @GetMapping("/jobs/edit/{id}")
    public String showEditJob(
            @PathVariable("id") Long id,
            HttpSession session,
            Model model) {

        Recruiter recruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (recruiter == null) {
            return "redirect:/login";
        }

        Job job = jobRepository.findById(id);

        if (!isOwner(job, recruiter)) {
            return "redirect:/jobs";
        }

        model.addAttribute("job", job);
        return "edit-job";
    }

    // UPDATE JOB
    @PostMapping("/jobs/update/{id}")
    public String updateJob(
            @PathVariable("id") Long id,
            @RequestParam("title") String title,
            @RequestParam("description") String description,
            @RequestParam("requiredSkills") String requiredSkills,
            @RequestParam("location") String location,
            @RequestParam("employmentType") String employmentType,
            HttpSession session,
            Model model) {

        Recruiter recruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (recruiter == null) {
            return "redirect:/login";
        }

        Job job = jobRepository.findById(id);

        if (!isOwner(job, recruiter)) {
            return "redirect:/jobs";
        }

        if (title.isBlank() || description.isBlank()
                || requiredSkills.isBlank() || location.isBlank()
                || employmentType.isBlank()) {

            model.addAttribute("job", job);
            model.addAttribute("error", "All fields are required!");
            return "edit-job";
        }

        job.setTitle(title.trim());
        job.setDescription(description.trim());
        job.setRequiredSkills(requiredSkills.trim());
        job.setLocation(location.trim());
        job.setEmploymentType(employmentType.trim());

        jobService.createJob(job, recruiter);

        return "redirect:/jobs";
    }

    // DELETE JOB
    @PostMapping("/jobs/delete/{id}")
    public String deleteJob(
            @PathVariable("id") Long id,
            HttpSession session) {

        Recruiter recruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (recruiter == null) {
            return "redirect:/login";
        }

        Job job = jobRepository.findById(id);

        if (!isOwner(job, recruiter)) {
            return "redirect:/jobs";
        }

        jobService.deleteJob(id);

        return "redirect:/jobs";
    }
}
