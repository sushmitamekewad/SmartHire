package com.smarthire.controller;

import com.smarthire.entity.Candidate;
import com.smarthire.entity.Job;
import com.smarthire.entity.Recruiter;
import com.smarthire.repository.JobRepository;
import com.smarthire.service.CandidateService;
import com.smarthire.service.ResumeService;

import jakarta.servlet.http.HttpSession;

import org.springframework.http.ContentDisposition;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;
import java.util.List;

@Controller
public class CandidateController {

    private final CandidateService candidateService;
    private final ResumeService resumeService;
    private final JobRepository jobRepository;

    public CandidateController(
            CandidateService candidateService,
            ResumeService resumeService,
            JobRepository jobRepository) {

        this.candidateService = candidateService;
        this.resumeService = resumeService;
        this.jobRepository = jobRepository;
    }

    // CHECK JOB OWNERSHIP
    private boolean isJobOwnedByRecruiter(Job job, Recruiter recruiter) {

        return job != null
                && recruiter != null
                && job.getRecruiter() != null
                && job.getRecruiter().getId().equals(recruiter.getId());
    }

    // VIEW ALL CANDIDATES
    @GetMapping("/candidates")
    public String candidatesHome(
            HttpSession session,
            Model model) {

        Recruiter recruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (recruiter == null) {
            return "redirect:/login";
        }

        List<Candidate> candidates =
                candidateService.getAllCandidatesByRecruiter(recruiter.getId());

        model.addAttribute("candidates", candidates);

        return "all-candidates";
    }

    // SHOW RESUME UPLOAD PAGE
    @GetMapping("/candidates/upload/{jobId}")
    public String showUploadPage(
            @PathVariable("jobId") Long jobId,
            HttpSession session,
            Model model) {

        Recruiter recruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (recruiter == null) {
            return "redirect:/login";
        }

        Job job = jobRepository.findById(jobId);

        if (!isJobOwnedByRecruiter(job, recruiter)) {
            return "redirect:/jobs";
        }

        model.addAttribute("job", job);

        return "upload-resume";
    }

    // UPLOAD RESUME
    @PostMapping("/candidates/upload/{jobId}")
    public String uploadResume(
            @PathVariable("jobId") Long jobId,
            @RequestParam("candidateName") String candidateName,
            @RequestParam("email") String email,
            @RequestParam("resume") MultipartFile resume,
            HttpSession session,
            Model model) {

        Recruiter recruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (recruiter == null) {
            return "redirect:/login";
        }

        Job job = jobRepository.findById(jobId);

        if (!isJobOwnedByRecruiter(job, recruiter)) {
            return "redirect:/jobs";
        }

        try {

            String extractedText = resumeService.extractText(resume);

            List<String> skills =
                    resumeService.extractSkills(extractedText);

            double matchScore =
                    resumeService.calculateMatchScore(
                            skills,
                            job.getRequiredSkills()
                    );

            Candidate candidate = new Candidate();

            candidate.setCandidateName(candidateName);
            candidate.setEmail(email);
            candidate.setResumeFileName(resume.getOriginalFilename());
            candidate.setResumeData(resume.getBytes());
            candidate.setExtractedText(extractedText);
            candidate.setSkills(String.join(", ", skills));
            candidate.setMatchScore(matchScore);
            candidate.setStatus("Pending");
            candidate.setJob(job);

            candidateService.saveCandidate(candidate);

            return "redirect:/candidates/job/" + jobId;

        } catch (IOException | RuntimeException e) {

            model.addAttribute("job", job);
            model.addAttribute("error", e.getMessage());

            return "upload-resume";
        }
    }

    // VIEW CANDIDATES FOR A PARTICULAR JOB
    @GetMapping("/candidates/job/{jobId}")
    public String viewCandidates(
            @PathVariable("jobId") Long jobId,
            HttpSession session,
            Model model) {

        Recruiter recruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (recruiter == null) {
            return "redirect:/login";
        }

        Job job = jobRepository.findById(jobId);

        if (!isJobOwnedByRecruiter(job, recruiter)) {
            return "redirect:/jobs";
        }

        List<Candidate> candidates =
                candidateService.getCandidatesByJob(job);

        model.addAttribute("job", job);
        model.addAttribute("candidates", candidates);

        return "candidates";
    }

    // VIEW CANDIDATE DETAILS
    @GetMapping("/candidates/details/{id}")
    public String candidateDetails(
            @PathVariable("id") Long id,
            HttpSession session,
            Model model) {

        Recruiter recruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (recruiter == null) {
            return "redirect:/login";
        }

        Candidate candidate =
                candidateService.getCandidateById(id);

        if (candidate == null ||
                !isJobOwnedByRecruiter(candidate.getJob(), recruiter)) {

            return "redirect:/jobs";
        }

        // GET CANDIDATE SKILLS
        List<String> candidateSkills;

        if (candidate.getSkills() != null &&
                !candidate.getSkills().isBlank()) {

            candidateSkills = Arrays.stream(
                    candidate.getSkills().split(",")
            ).map(String::trim).toList();

        } else {
            candidateSkills = List.of();
        }

        // GET MATCHED SKILLS
        List<String> matchedSkills =
                resumeService.getMatchedSkills(
                        candidateSkills,
                        candidate.getJob().getRequiredSkills()
                );

        // GET MISSING SKILLS
        List<String> missingSkills =
                resumeService.getMissingSkills(
                        candidateSkills,
                        candidate.getJob().getRequiredSkills()
                );

        // GET SCREENING RESULT
        String screeningResult =
                resumeService.getScreeningResult(
                        candidate.getMatchScore()
                );

        model.addAttribute("candidate", candidate);
        model.addAttribute("matchedSkills", matchedSkills);
        model.addAttribute("missingSkills", missingSkills);
        model.addAttribute("screeningResult", screeningResult);

        return "candidate-details";
    }

    // DOWNLOAD RESUME PDF
    @GetMapping("/candidates/download/{id}")
    public ResponseEntity<byte[]> downloadResume(
            @PathVariable("id") Long id,
            HttpSession session) {

        Recruiter recruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (recruiter == null) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).build();
        }

        Candidate candidate =
                candidateService.getCandidateById(id);

        if (candidate == null ||
                !isJobOwnedByRecruiter(candidate.getJob(), recruiter)) {

            return ResponseEntity.notFound().build();
        }

        byte[] resumeData = candidate.getResumeData();

        if (resumeData == null || resumeData.length == 0) {
            return ResponseEntity.notFound().build();
        }

        String filename = candidate.getResumeFileName();

        if (filename == null || filename.isBlank()) {
            filename = "resume.pdf";
        }

        filename = filename.replace("\"", "")
                .replace("\r", "")
                .replace("\n", "");

        HttpHeaders headers = new HttpHeaders();

        headers.setContentType(MediaType.APPLICATION_PDF);

        headers.setContentDisposition(
                ContentDisposition.attachment()
                        .filename(filename, StandardCharsets.UTF_8)
                        .build()
        );

        return new ResponseEntity<>(
                resumeData,
                headers,
                HttpStatus.OK
        );
    }

    // SHORTLIST CANDIDATE
    @PostMapping("/candidates/status/{id}/shortlist")
    public String shortlistCandidate(
            @PathVariable("id") Long id,
            HttpSession session) {

        Recruiter recruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (recruiter == null) {
            return "redirect:/login";
        }

        Candidate candidate =
                candidateService.getCandidateById(id);

        if (candidate == null ||
                !isJobOwnedByRecruiter(candidate.getJob(), recruiter)) {

            return "redirect:/jobs";
        }

        Long jobId = candidate.getJob().getId();

        candidateService.updateCandidateStatus(id, "Shortlisted");

        return "redirect:/candidates/job/" + jobId;
    }

    // REJECT CANDIDATE
    @PostMapping("/candidates/status/{id}/reject")
    public String rejectCandidate(
            @PathVariable("id") Long id,
            HttpSession session) {

        Recruiter recruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (recruiter == null) {
            return "redirect:/login";
        }

        Candidate candidate =
                candidateService.getCandidateById(id);

        if (candidate == null ||
                !isJobOwnedByRecruiter(candidate.getJob(), recruiter)) {

            return "redirect:/jobs";
        }

        Long jobId = candidate.getJob().getId();

        candidateService.updateCandidateStatus(id, "Rejected");

        return "redirect:/candidates/job/" + jobId;
    }

    // DELETE CANDIDATE
    @PostMapping("/candidates/delete/{id}")
    public String deleteCandidate(
            @PathVariable("id") Long id,
            HttpSession session) {

        Recruiter recruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (recruiter == null) {
            return "redirect:/login";
        }

        Candidate candidate =
                candidateService.getCandidateById(id);

        if (candidate == null ||
                !isJobOwnedByRecruiter(candidate.getJob(), recruiter)) {

            return "redirect:/jobs";
        }

        Long jobId = candidate.getJob().getId();

        candidateService.deleteCandidate(id);

        return "redirect:/candidates/job/" + jobId;
    }
}
