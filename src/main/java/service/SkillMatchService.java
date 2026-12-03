package service;

import java.util.Arrays;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;
import model.Candidate;
import model.Job;

/**
 * Computes a heuristic compatibility score (0-100) between a Candidate and a Job
 * based on overlapping skills and years of experience.
 */
public class SkillMatchService {

    public int calculateMatchScore(Candidate candidate, Job job) {
        if (candidate == null || job == null) {
            return 0;
        }

        int skillScore = computeSkillScore(candidate.getSkills(), job.getTitle(), job.getDescription());
        int expScore = computeExperienceScore(candidate.getExperienceYears(), job.getExperienceReq());

        return Math.min(100, Math.round(skillScore * 0.7f + expScore * 0.3f));
    }

    private int computeSkillScore(String candidateSkillsRaw, String jobTitle, String jobDescription) {
        if (candidateSkillsRaw == null || candidateSkillsRaw.trim().isEmpty()) {
            return 0;
        }
        String combinedJobText = ((jobTitle != null ? jobTitle : "") + " " +
                (jobDescription != null ? jobDescription : "")).toLowerCase(Locale.ROOT);

        Set<String> candidateSkills = new HashSet<>();
        for (String token : candidateSkillsRaw.split("[,;/|]+")) {
            String normalized = token.trim().toLowerCase(Locale.ROOT);
            if (!normalized.isEmpty()) {
                candidateSkills.add(normalized);
            }
        }

        if (candidateSkills.isEmpty()) {
            return 0;
        }

        int matched = 0;
        for (String skill : candidateSkills) {
            if (combinedJobText.contains(skill)) {
                matched++;
            }
        }

        return Math.round((matched * 100.0f) / candidateSkills.size());
    }

    private int computeExperienceScore(int candidateYears, int requiredYears) {
        if (requiredYears <= 0) {
            return 100;
        }
        if (candidateYears >= requiredYears) {
            return 100;
        }
        if (candidateYears <= 0) {
            return 20;
        }
        return Math.round((candidateYears * 100.0f) / requiredYears);
    }

    public Set<String> extractMatchedSkills(Candidate candidate, Job job) {
        Set<String> matches = new HashSet<>();
        if (candidate == null || job == null || candidate.getSkills() == null) {
            return matches;
        }
        String combinedJobText = ((job.getTitle() != null ? job.getTitle() : "") + " " +
                (job.getDescription() != null ? job.getDescription() : "")).toLowerCase(Locale.ROOT);

        Arrays.stream(candidate.getSkills().split("[,;/|]+"))
                .map(String::trim)
                .filter(s -> !s.isEmpty() && combinedJobText.contains(s.toLowerCase(Locale.ROOT)))
                .forEach(matches::add);
        return matches;
    }
}
