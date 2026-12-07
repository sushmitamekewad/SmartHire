package com.smarthire.service;

import com.smarthire.entity.Recruiter;
import com.smarthire.repository.RecruiterRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class RecruiterService {

    private final RecruiterRepository recruiterRepository;

    public RecruiterService(RecruiterRepository recruiterRepository) {
        this.recruiterRepository = recruiterRepository;
    }

    // Recruiter Registration
    public String registerRecruiter(
            String fullName,
            String email,
            String password,
            String companyName) {

        if (recruiterRepository.findByEmail(email) != null) {
            return "Email already registered!";
        }

        Recruiter recruiter = new Recruiter();
        recruiter.setFullName(fullName);
        recruiter.setEmail(email);
        recruiter.setPassword(password);
        recruiter.setCompanyName(companyName);

        recruiterRepository.save(recruiter);

        return "Registration successful!";
    }

    // Recruiter Login
    public Recruiter login(String email, String password) {

        Recruiter recruiter = recruiterRepository.findByEmail(email);

        if (recruiter != null &&
                recruiter.getPassword().equals(password)) {
            return recruiter;
        }

        return null;
    }

    // Get recruiter by ID
    public Recruiter getRecruiterById(Long id) {
        return recruiterRepository.findById(id);
    }

    // Update recruiter profile
    public String updateProfile(
            Long recruiterId,
            String fullName,
            String email,
            String companyName) {

        if (fullName == null || fullName.trim().isEmpty() ||
                email == null || email.trim().isEmpty() ||
                companyName == null || companyName.trim().isEmpty()) {
            return "All fields are required!";
        }

        Recruiter recruiter = recruiterRepository.findById(recruiterId);

        if (recruiter == null) {
            return "Recruiter not found!";
        }

        if (recruiterRepository.existsByEmailAndIdNot(email.trim(), recruiterId)) {
            return "Email is already registered with another account!";
        }

        recruiter.setFullName(fullName.trim());
        recruiter.setEmail(email.trim());
        recruiter.setCompanyName(companyName.trim());

        recruiterRepository.save(recruiter);

        return "Profile updated successfully!";
    }

    // Change recruiter password
    public String changePassword(
            Long recruiterId,
            String currentPassword,
            String newPassword,
            String confirmPassword) {

        Recruiter recruiter = recruiterRepository.findById(recruiterId);

        if (recruiter == null) {
            return "Recruiter not found!";
        }

        if (currentPassword == null ||
                !recruiter.getPassword().equals(currentPassword)) {
            return "Current password is incorrect!";
        }

        if (newPassword == null || newPassword.length() < 8) {
            return "New password must contain at least 8 characters!";
        }

        if (!newPassword.equals(confirmPassword)) {
            return "New passwords do not match!";
        }

        recruiter.setPassword(newPassword);
        recruiterRepository.save(recruiter);

        return "Password changed successfully!";
    }
}
