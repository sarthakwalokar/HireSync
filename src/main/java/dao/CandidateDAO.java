package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import model.Candidate;
import util.DBConnection;

public class CandidateDAO {

    public Candidate getCandidateByUserId(int userId) {

        Candidate candidate = null;

        String sql = "SELECT * FROM candidates WHERE user_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                candidate = new Candidate();

                candidate.setCandidateId(rs.getInt("candidate_id"));
                candidate.setUserId(rs.getInt("user_id"));
                candidate.setHeadline(rs.getString("headline"));
                candidate.setEducation(rs.getString("education"));
                candidate.setExperienceYears(rs.getInt("experience_years"));
                candidate.setSkills(rs.getString("skills"));
                candidate.setLinkedInUrl(rs.getString("linkedin_url"));
                candidate.setGitUrl(rs.getString("github_url"));
                
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return candidate;
    }

    public boolean saveCandidate(Candidate candidate) {

        String sql = """
                INSERT INTO candidates
                (user_id, headline, education,
                 experience_years, skills,
                 linkedin_url, github_url)
                VALUES (?, ?, ?, ?, ?, ?, ?)
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, candidate.getUserId());
            ps.setString(2, candidate.getHeadline());
            ps.setString(3, candidate.getEducation());
            ps.setInt(4, candidate.getExperienceYears());
            ps.setString(5, candidate.getSkills());
            ps.setString(6, candidate.getLinkedInUrl());
            ps.setString(7, candidate.getGitUrl());
           

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public boolean updateCandidate(Candidate candidate) {

        String sql = """
                UPDATE candidates
                SET headline=?,
                    education=?,
                    experience_years=?,
                    skills=?,
                    linkedin_url=?,
                    github_url=?
                WHERE user_id=?
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, candidate.getHeadline());
            ps.setString(2, candidate.getEducation());
            ps.setInt(3, candidate.getExperienceYears());
            ps.setString(4, candidate.getSkills());
            ps.setString(5, candidate.getLinkedInUrl());
            ps.setString(6, candidate.getGitUrl());
            ps.setInt(7, candidate.getUserId());
            
            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}