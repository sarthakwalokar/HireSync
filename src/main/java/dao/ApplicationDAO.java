package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Application;
import util.DBConnection;

public class ApplicationDAO {
	public int getShortlistedCount(int candidateId){

	    int count = 0;

	    String sql =
	        "SELECT COUNT(*) " +
	        "FROM applications " +
	        "WHERE candidate_id=? " +
	        "AND status='SHORTLISTED'";

	    try(Connection con =
	            DBConnection.getConnection();
	        PreparedStatement ps =
	            con.prepareStatement(sql)){

	        ps.setInt(1, candidateId);

	        ResultSet rs =
	            ps.executeQuery();

	        if(rs.next()){
	            count = rs.getInt(1);
	        }

	    }catch(Exception e){
	        e.printStackTrace();
	    }

	    return count;
	}
	public int getTotalApplications(int candidateId){

	    int count = 0;

	    String sql =
	        "SELECT COUNT(*) " +
	        "FROM applications " +
	        "WHERE candidate_id=?";

	    try(Connection con =
	            DBConnection.getConnection();
	        PreparedStatement ps =
	            con.prepareStatement(sql)){

	        ps.setInt(1, candidateId);

	        ResultSet rs =
	            ps.executeQuery();

	        if(rs.next()){
	            count = rs.getInt(1);
	        }

	    }catch(Exception e){
	        e.printStackTrace();
	    }

	    return count;
	}
	public List<Application>
	getRecentApplicationsByRecruiter(int recruiterId) {

	    List<Application> list =
	            new ArrayList<>();

	    String sql =
	            "SELECT a.*, u.full_name, j.title " +
	            "FROM applications a " +
	            "JOIN users u ON a.user_id=u.user_id " +
	            "JOIN jobs j ON a.job_id=j.job_id " +
	            "WHERE j.recruiter_id=? " +
	            "ORDER BY a.applied_at DESC " +
	            "LIMIT 5";

	    try(Connection con =
	            DBConnection.getConnection();

	        PreparedStatement ps =
	            con.prepareStatement(sql)) {

	        ps.setInt(1, recruiterId);

	        ResultSet rs =
	                ps.executeQuery();

	        while(rs.next()) {

	            Application app =
	                    new Application();

	            app.setApplicationId(
	                    rs.getInt("application_id"));

	            app.setUserId(
	                    rs.getInt("user_id"));

	            app.setJobId(
	                    rs.getInt("job_id"));

	            app.setStatus(
	                    rs.getString("status"));

	            app.setAppliedAt(
	                    rs.getTimestamp("applied_at"));

	            app.setCandidateName(
	                    rs.getString("full_name"));

	            app.setJobTitle(
	                    rs.getString("title"));

	            list.add(app);
	        }

	    } catch(Exception e) {
	        e.printStackTrace();
	    }

	    return list;
	}
    public boolean applyJob(Application application) {

        String sql =
            "INSERT INTO applications(user_id,job_id,status) " +
            "VALUES(?,?,?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, application.getUserId());
            ps.setInt(2, application.getJobId());
            ps.setString(3, application.getStatus());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    public boolean updateStatus(int applicationId,
            String status) {

String sql =
"UPDATE applications SET status=? WHERE application_id=?";

try(Connection con =
DBConnection.getConnection();
PreparedStatement ps =
con.prepareStatement(sql)) {

ps.setString(1, status);
ps.setInt(2, applicationId);

return ps.executeUpdate() > 0;

} catch(Exception e) {
e.printStackTrace();
}

return false;
}
    public List<Application> getApplicantsByRecruiter(int recruiterId) {

        List<Application> list = new ArrayList<>();

        String sql =
            "SELECT a.*, u.full_name, u.email, j.title " +
            "FROM applications a " +
            "JOIN users u ON a.user_id = u.user_id " +
            "JOIN jobs j ON a.job_id = j.job_id " +
            "WHERE j.recruiter_id = ?";

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, recruiterId);

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {

                Application app = new Application();

                app.setApplicationId(rs.getInt("application_id"));
                app.setUserId(rs.getInt("user_id"));
                app.setJobId(rs.getInt("job_id"));
                app.setStatus(rs.getString("status"));
                app.setJobTitle(rs.getString("title"));

                // Add these fields in Application model
                app.setCandidateName(rs.getString("full_name"));
                app.setCandidateEmail(rs.getString("email"));

                list.add(app);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public List<Application> getApplicationsByUserId(int userId) {

        List<Application> list = new ArrayList<>();

        String sql =
            "SELECT a.*, j.title, c.company_name " +
            "FROM applications a " +
            "JOIN jobs j ON a.job_id = j.job_id " +
            "JOIN companies c ON j.company_id = c.company_id " +
            "WHERE a.user_id=? " +
            "ORDER BY a.applied_at DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Application app = new Application();

                app.setApplicationId(
                        rs.getInt("application_id"));

                app.setUserId(
                        rs.getInt("user_id"));

                app.setJobId(
                        rs.getInt("job_id"));

                app.setStatus(
                        rs.getString("status"));

                app.setAppliedAt(
                        rs.getTimestamp("applied_at"));

                app.setJobTitle(
                        rs.getString("title"));

                app.setCompanyName(
                        rs.getString("company_name"));

                list.add(app);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
      
    public boolean hasApplied(int userId, int jobId) {

        String sql =
            "SELECT COUNT(*) FROM applications WHERE user_id=? AND job_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, jobId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt(1) > 0;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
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
    public int getTotalApplicantsByRecruiter(
            int recruiterId) {

        int count = 0;

        String sql =
            "SELECT COUNT(*) " +
            "FROM applications a " +
            "JOIN jobs j ON a.job_id=j.job_id " +
            "WHERE j.recruiter_id=?";

        try(Connection con =
                DBConnection.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)) {

            ps.setInt(1, recruiterId);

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

    public Application getApplicationNotificationDetails(int applicationId) {
        String sql = "SELECT a.application_id, a.status, u.full_name, u.email, j.title "
                + "FROM applications a "
                + "JOIN users u ON a.user_id = u.user_id "
                + "JOIN jobs j ON a.job_id = j.job_id "
                + "WHERE a.application_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, applicationId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Application app = new Application();
                    app.setApplicationId(rs.getInt("application_id"));
                    app.setStatus(rs.getString("status"));
                    app.setCandidateName(rs.getString("full_name"));
                    app.setCandidateEmail(rs.getString("email"));
                    app.setJobTitle(rs.getString("title"));
                    return app;
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}