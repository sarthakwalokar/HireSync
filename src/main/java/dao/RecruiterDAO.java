package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import model.Recruiter;
import util.DBConnection;

public class RecruiterDAO {
	
	public int getStatusCountByRecruiter(
	        int recruiterId,
	        String status) {

	    int count = 0;

	    String sql =
	        "SELECT COUNT(*) " +
	        "FROM applications a " +
	        "JOIN jobs j ON a.job_id=j.job_id " +
	        "WHERE j.recruiter_id=? " +
	        "AND a.status=?";

	    try(Connection con =
	            DBConnection.getConnection();

	        PreparedStatement ps =
	            con.prepareStatement(sql)) {

	        ps.setInt(1, recruiterId);
	        ps.setString(2, status);

	        ResultSet rs =
	            ps.executeQuery();

	        if(rs.next()) {

	            count = rs.getInt(1);
	        }

	    } catch(Exception e) {
	        e.printStackTrace();
	    }

	    return count;
	}
    public boolean saveRecruiter(Recruiter recruiter) {

        String sql =
            "INSERT INTO recruiters(user_id,company_id,designation,linkedin_url,phone,experience_years) VALUES(?,?,?,?,?,?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, recruiter.getUserId());
            ps.setInt(2, recruiter.getCompanyId());
            ps.setString(3, recruiter.getDesignation());
            ps.setString(4, recruiter.getLinkedinUrl());
            ps.setString(5, recruiter.getPhone());
            ps.setInt(6, recruiter.getExperienceYears());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public Recruiter getRecruiterByUserId(int userId) {

        Recruiter recruiter = null;

        String sql =
            "SELECT * FROM recruiters WHERE user_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                recruiter = new Recruiter();

                recruiter.setRecruiterId(rs.getInt("recruiter_id"));
                recruiter.setUserId(rs.getInt("user_id"));
                recruiter.setCompanyId(rs.getInt("company_id"));
                recruiter.setDesignation(rs.getString("designation"));

                recruiter.setLinkedinUrl(
                        rs.getString("linkedin_url"));

                recruiter.setPhone(
                        rs.getString("phone"));

                recruiter.setExperienceYears(
                        rs.getInt("experience_years"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return recruiter;
    }

    public Recruiter getRecruiterById(int recruiterId) {

        Recruiter recruiter = null;

        String sql =
            "SELECT * FROM recruiters WHERE recruiter_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, recruiterId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                recruiter = new Recruiter();

                recruiter.setRecruiterId(rs.getInt("recruiter_id"));
                recruiter.setUserId(rs.getInt("user_id"));
                recruiter.setCompanyId(rs.getInt("company_id"));
                recruiter.setDesignation(rs.getString("designation"));

                recruiter.setLinkedinUrl(
                        rs.getString("linkedin_url"));

                recruiter.setPhone(
                        rs.getString("phone"));

                recruiter.setExperienceYears(
                        rs.getInt("experience_years"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return recruiter;
    }

    public boolean updateRecruiter(Recruiter recruiter) {

        String sql =
            "UPDATE recruiters SET company_id=?, designation=?, linkedin_url=?, phone=?, experience_years=? WHERE recruiter_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, recruiter.getCompanyId());
            ps.setString(2, recruiter.getDesignation());
            ps.setString(3, recruiter.getLinkedinUrl());
            ps.setString(4, recruiter.getPhone());
            ps.setInt(5, recruiter.getExperienceYears());
            ps.setInt(6, recruiter.getRecruiterId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    
}