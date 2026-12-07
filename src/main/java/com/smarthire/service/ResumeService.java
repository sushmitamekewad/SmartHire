package com.smarthire.service;

import org.apache.pdfbox.Loader;
import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.text.PDFTextStripper;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.regex.Pattern;

@Service
public class ResumeService {

    private static final List<String> SKILL_LIST = List.of(
            "spring boot",
            "machine learning",
            "deep learning",
            "rest api",
            "javascript",
            "tensorflow",
            "mongodb",
            "hibernate",
            "angular",
            "python",
            "spring",
            "mysql",
            "docker",
            "react",
            "java",
            "sql",
            "html",
            "css",
            "aws",
            "git",
            "node.js",
            "c++",
            "c"
    );

    // EXTRACT TEXT FROM PDF
    public String extractText(MultipartFile file) throws IOException {

        if (file == null || file.isEmpty()) {
            throw new IllegalArgumentException("Please upload a resume.");
        }

        String filename = file.getOriginalFilename();

        if (filename == null ||
                !filename.toLowerCase().endsWith(".pdf")) {
            throw new IllegalArgumentException("Only PDF files are allowed.");
        }

        try (PDDocument document = Loader.loadPDF(file.getBytes())) {

            PDFTextStripper stripper = new PDFTextStripper();
            return stripper.getText(document);
        }
    }

    // EXTRACT SKILLS FROM RESUME
    public List<String> extractSkills(String text) {

        Set<String> extractedSkills = new LinkedHashSet<>();

        if (text == null || text.isBlank()) {
            return new ArrayList<>();
        }

        String lowerText = text.toLowerCase();

        for (String skill : SKILL_LIST) {

            String regex;

            if (skill.equals("c")) {
                regex = "(?<![a-z0-9])c(?![a-z0-9+])";
            } else {
                regex = "(?<![a-z0-9])"
                        + Pattern.quote(skill)
                        + "(?![a-z0-9])";
            }

            if (Pattern.compile(regex).matcher(lowerText).find()) {
                extractedSkills.add(skill);
            }
        }

        return new ArrayList<>(extractedSkills);
    }

    // CONVERT REQUIRED SKILLS INTO A CLEAN LIST
    public List<String> getRequiredSkills(String requiredSkills) {

        Set<String> skills = new LinkedHashSet<>();

        if (requiredSkills == null || requiredSkills.isBlank()) {
            return new ArrayList<>();
        }

        for (String skill : requiredSkills.split(",")) {

            String cleaned = skill.trim().toLowerCase();

            if (!cleaned.isEmpty()) {
                skills.add(cleaned);
            }
        }

        return new ArrayList<>(skills);
    }

    // GET MATCHED SKILLS
    public List<String> getMatchedSkills(
            List<String> candidateSkills,
            String requiredSkills) {

        List<String> required = getRequiredSkills(requiredSkills);
        Set<String> candidate = normalizeSkills(candidateSkills);

        List<String> matched = new ArrayList<>();

        for (String skill : required) {
            if (candidate.contains(skill)) {
                matched.add(skill);
            }
        }

        return matched;
    }

    // GET MISSING SKILLS
    public List<String> getMissingSkills(
            List<String> candidateSkills,
            String requiredSkills) {

        List<String> required = getRequiredSkills(requiredSkills);
        Set<String> candidate = normalizeSkills(candidateSkills);

        List<String> missing = new ArrayList<>();

        for (String skill : required) {
            if (!candidate.contains(skill)) {
                missing.add(skill);
            }
        }

        return missing;
    }

    // NORMALIZE CANDIDATE SKILLS
    private Set<String> normalizeSkills(List<String> candidateSkills) {

        Set<String> normalized = new LinkedHashSet<>();

        if (candidateSkills == null) {
            return normalized;
        }

        for (String skill : candidateSkills) {

            if (skill != null && !skill.isBlank()) {
                normalized.add(skill.trim().toLowerCase());
            }
        }

        return normalized;
    }

    // CALCULATE MATCH PERCENTAGE
    public double calculateMatchScore(
            List<String> candidateSkills,
            String requiredSkills) {

        List<String> required = getRequiredSkills(requiredSkills);

        if (required.isEmpty()) {
            return 0.0;
        }

        List<String> matched =
                getMatchedSkills(candidateSkills, requiredSkills);

        double score = (matched.size() * 100.0) / required.size();

        return Math.round(score * 100.0) / 100.0;
    }

    // SCREENING EVALUATION
    public String getScreeningResult(double score) {

        if (score >= 80) {
            return "Excellent Match";
        } else if (score >= 60) {
            return "Good Match";
        } else if (score >= 40) {
            return "Average Match";
        } else {
            return "Low Match";
        }
    }
}
