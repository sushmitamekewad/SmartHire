package com.smarthire.controller;

import com.smarthire.entity.Recruiter;
import com.smarthire.service.RecruiterService;
import com.smarthire.service.JobService;
import com.smarthire.service.CandidateService;

import jakarta.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class AuthController {

    private final RecruiterService recruiterService;
    private final JobService jobService;
    private final CandidateService candidateService;

    public AuthController(
            RecruiterService recruiterService,
            JobService jobService,
            CandidateService candidateService) {

        this.recruiterService = recruiterService;
        this.jobService = jobService;
        this.candidateService = candidateService;
    }

    // HOME
    @GetMapping("/")
    public String home() {
        return "redirect:/login";
    }

    // REGISTER
    @GetMapping("/register")
    public String showRegisterPage() {
        return "register";
    }

    @PostMapping("/register")
    public String register(
            @RequestParam("fullName") String fullName,
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            @RequestParam("companyName") String companyName,
            Model model) {

        String result = recruiterService.registerRecruiter(
                fullName, email, password, companyName);

        if (result.equals("Registration successful!")) {
            return "redirect:/login";
        }

        model.addAttribute("error", result);
        return "register";
    }

    // LOGIN
    @GetMapping("/login")
    public String showLoginPage() {
        return "login";
    }

    @PostMapping("/login")
    public String login(
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {

        Recruiter recruiter = recruiterService.login(email, password);

        if (recruiter != null) {
            session.setAttribute("loggedInRecruiter", recruiter);
            return "redirect:/dashboard";
        }

        model.addAttribute("error", "Invalid email or password!");
        return "login";
    }

    // DASHBOARD
    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {

        Recruiter recruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (recruiter == null) {
            return "redirect:/login";
        }

        Long recruiterId = recruiter.getId();

        model.addAttribute("recruiter", recruiter);

        // MAIN STATISTICS
        model.addAttribute("totalJobs",
                jobService.getTotalJobs(recruiterId));

        model.addAttribute("totalCandidates",
                candidateService.getTotalCandidates(recruiterId));

        model.addAttribute("shortlistedCandidates",
                candidateService.getShortlistedCandidates(recruiterId));

        model.addAttribute("averageMatchScore",
                String.format("%.2f",
                        candidateService.getAverageMatchScore(recruiterId)));

        // CANDIDATE STATUS
        model.addAttribute("pendingCandidates",
                candidateService.getPendingCandidates(recruiterId));

        model.addAttribute("rejectedCandidates",
                candidateService.getRejectedCandidates(recruiterId));

        // MATCH SCORE ANALYTICS
        model.addAttribute("lowMatchCandidates",
                candidateService.getLowMatchCandidates(recruiterId));

        model.addAttribute("mediumMatchCandidates",
                candidateService.getMediumMatchCandidates(recruiterId));

        model.addAttribute("highMatchCandidates",
                candidateService.getHighMatchCandidates(recruiterId));

        return "dashboard";
    }

    // PROFILE PAGE
    @GetMapping("/profile")
    public String showProfile(HttpSession session, Model model) {

        Recruiter sessionRecruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (sessionRecruiter == null) {
            return "redirect:/login";
        }

        Recruiter recruiter =
                recruiterService.getRecruiterById(sessionRecruiter.getId());

        if (recruiter == null) {
            session.invalidate();
            return "redirect:/login";
        }

        session.setAttribute("loggedInRecruiter", recruiter);
        model.addAttribute("recruiter", recruiter);

        return "profile";
    }

    // UPDATE PROFILE
    @PostMapping("/profile/update")
    public String updateProfile(
            @RequestParam("fullName") String fullName,
            @RequestParam("email") String email,
            @RequestParam("companyName") String companyName,
            HttpSession session,
            Model model) {

        Recruiter sessionRecruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (sessionRecruiter == null) {
            return "redirect:/login";
        }

        String result = recruiterService.updateProfile(
                sessionRecruiter.getId(),
                fullName,
                email,
                companyName
        );

        Recruiter updatedRecruiter =
                recruiterService.getRecruiterById(sessionRecruiter.getId());

        if (updatedRecruiter != null) {
            session.setAttribute("loggedInRecruiter", updatedRecruiter);
            model.addAttribute("recruiter", updatedRecruiter);
        }

        if (result.equals("Profile updated successfully!")) {
            model.addAttribute("message", result);
        } else {
            model.addAttribute("error", result);
        }

        return "profile";
    }

    // CHANGE PASSWORD
    @PostMapping("/profile/change-password")
    public String changePassword(
            @RequestParam("currentPassword") String currentPassword,
            @RequestParam("newPassword") String newPassword,
            @RequestParam("confirmPassword") String confirmPassword,
            HttpSession session,
            Model model) {

        Recruiter sessionRecruiter =
                (Recruiter) session.getAttribute("loggedInRecruiter");

        if (sessionRecruiter == null) {
            return "redirect:/login";
        }

        String result = recruiterService.changePassword(
                sessionRecruiter.getId(),
                currentPassword,
                newPassword,
                confirmPassword
        );

        Recruiter updatedRecruiter =
                recruiterService.getRecruiterById(sessionRecruiter.getId());

        if (updatedRecruiter != null) {
            session.setAttribute("loggedInRecruiter", updatedRecruiter);
            model.addAttribute("recruiter", updatedRecruiter);
        }

        if (result.equals("Password changed successfully!")) {
            model.addAttribute("passwordMessage", result);
        } else {
            model.addAttribute("passwordError", result);
        }

        return "profile";
    }

    // LOGOUT
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}
