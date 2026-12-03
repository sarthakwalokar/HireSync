package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Application;
import model.Job;
import util.DBConnection;

public class JobDAO {
	public List<Job>
	getRecentJobsByRecruiter(int recruiterId){

	    List<Job> list =
	            new ArrayList<>();

	    String sql =
	            "SELECT * FROM jobs " +
	            "WHERE recruiter_id=? " +
	            "ORDER BY created_at DESC " +
	            "LIMIT 5";

	    try(Connection con =
	            DBConnection.getConnection();

	        PreparedStatement ps =
	                con.prepareStatement(sql)) {

	        ps.setInt(1,recruiterId);

	        ResultSet rs =
	                ps.executeQuery();

	        while(rs.next()) {

	            Job job =
	                    new Job();

	            job.setJobId(
	                    rs.getInt("job_id"));

	            job.setTitle(
	                    rs.getString("title"));

	            list.add(job);
	        }

	    } catch(Exception e){
	        e.printStackTrace();
	    }

	    return list;
	}
	public boolean addJob(Job job) {

	    String sql =
	        "INSERT INTO jobs(recruiter_id,company_id,title,description,location,salary,experience_required,status) VALUES(?,?,?,?,?,?,?,?)";

	    try(Connection con = DBConnection.getConnection();
	        PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setInt(1, job.getRecruiterId());
	        ps.setInt(2, job.getCompanyId());
	        ps.setString(3, job.getTitle());
	        ps.setString(4, job.getDescription());
	        ps.setString(5, job.getLocation());
	        ps.setString(6, job.getSalary());
	        ps.setInt(7, job.getExperienceReq());
	        ps.setString(8, "OPEN");

	        return ps.executeUpdate() > 0;

	    } catch(Exception e) {
	        e.printStackTrace();
	    }

	    return false;
	}
	public boolean deleteJob(int jobId){

	    String sql =
	        "DELETE FROM jobs WHERE job_id=?";

	    try(Connection con =
	            DBConnection.getConnection();
	        PreparedStatement ps =
	            con.prepareStatement(sql)){

	        ps.setInt(1, jobId);

	        return ps.executeUpdate() > 0;

	    }catch(Exception e){
	        e.printStackTrace();
	    }

	    return false;
	}
    public List<Job> getAllJobs() {

        List<Job> jobs = new ArrayList<>();

        String sql =
            "SELECT j.*, c.company_name " +
            "FROM jobs j " +
            "JOIN companies c ON j.company_id = c.company_id " +
            "WHERE j.status='OPEN'";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Job job = new Job();

                job.setJobId(rs.getInt("job_id"));
                job.setRecruiterId(rs.getInt("recruiter_id"));
                job.setCompanyId(rs.getInt("company_id"));

                job.setTitle(rs.getString("title"));
                job.setDescription(rs.getString("description"));
                job.setLocation(rs.getString("location"));
                job.setSalary(rs.getString("salary"));
                job.setStatus(rs.getString("status"));

                job.setCompanyName(
                        rs.getString("company_name"));

                jobs.add(job);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return jobs;
    }

    public Job getJobById(int jobId) {

        Job job = null;

        String sql =
            "SELECT j.*, c.company_name " +
            "FROM jobs j " +
            "JOIN companies c ON j.company_id = c.company_id " +
            "WHERE j.job_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, jobId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                job = new Job();

                job.setJobId(rs.getInt("job_id"));
                job.setRecruiterId(rs.getInt("recruiter_id"));
                job.setCompanyId(rs.getInt("company_id"));

                job.setTitle(rs.getString("title"));
                job.setDescription(rs.getString("description"));
                job.setLocation(rs.getString("location"));
                job.setSalary(rs.getString("salary"));
                job.setStatus(rs.getString("status"));

                job.setCompanyName(
                        rs.getString("company_name"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return job;
    }
    public List<Job> getJobsByCompanyId(int companyId) {

        List<Job> jobs = new ArrayList<>();

        String sql =
            "SELECT j.*, c.company_name " +
            "FROM jobs j " +
            "JOIN companies c ON j.company_id = c.company_id " +
            "WHERE j.company_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, companyId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Job job = new Job();

                job.setJobId(
                        rs.getInt("job_id"));

                job.setRecruiterId(
                        rs.getInt("recruiter_id"));

                job.setCompanyId(
                        rs.getInt("company_id"));

                job.setTitle(
                        rs.getString("title"));

                job.setDescription(
                        rs.getString("description"));

                job.setLocation(
                        rs.getString("location"));

                job.setSalary(
                        rs.getString("salary"));

                job.setStatus(
                        rs.getString("status"));

                job.setCompanyName(
                        rs.getString("company_name"));

                jobs.add(job);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return jobs;
    }
    public boolean updateJob(Job job) {

        String sql =
            "UPDATE jobs SET title=?, description=?, location=?, salary=?, experience_required=?, status=? WHERE job_id=?";

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, job.getTitle());
            ps.setString(2, job.getDescription());
            ps.setString(3, job.getLocation());
            ps.setString(4, job.getSalary());
            ps.setInt(5, job.getExperienceReq());
            ps.setString(6, job.getStatus());
            ps.setInt(7, job.getJobId());

            return ps.executeUpdate() > 0;

        } catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    public List<Application> getApplicantsByRecruiter(int recruiterId){

        List<Application> list = new ArrayList<>();

        String sql =
        "SELECT a.*,u.full_name,u.email,j.title " +
        "FROM applications a " +
        "JOIN users u ON a.user_id=u.user_id " +
        "JOIN jobs j ON a.job_id=j.job_id " +
        "WHERE j.recruiter_id=?";

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){

            ps.setInt(1,recruiterId);

            ResultSet rs = ps.executeQuery();

            while(rs.next()){

                Application app = new Application();

                app.setApplicationId(
                    rs.getInt("application_id"));

                app.setJobId(
                    rs.getInt("job_id"));

                app.setUserId(
                    rs.getInt("user_id"));

                app.setStatus(
                    rs.getString("status"));

                app.setCandidateName(
                    rs.getString("full_name"));

                app.setCandidateEmail(
                    rs.getString("email"));

                app.setJobTitle(
                    rs.getString("title"));

                list.add(app);
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return list;
    }
    public int getTotalJobsByRecruiter(int recruiterId) {

        int count = 0;

        String sql =
            "SELECT COUNT(*) FROM jobs WHERE recruiter_id=?";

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
    public List<Job> searchJobs(String keyword){

        List<Job> jobs = new ArrayList<>();

    
        		String sql =
        	    "SELECT * FROM jobs " +
        	    "WHERE (title LIKE ? " +
        	    "OR location LIKE ?) " +
        	    "AND status = 'OPEN'";
        		
        try(Connection con =
                DBConnection.getConnection();
            PreparedStatement ps =
                con.prepareStatement(sql)){

            String key = "%" + keyword + "%";

            ps.setString(1, key);
            ps.setString(2, key);

            ResultSet rs = ps.executeQuery();

            while(rs.next()){

                Job job = new Job();

                job.setJobId(
                        rs.getInt("job_id"));

                job.setTitle(
                        rs.getString("title"));

                job.setDescription(
                        rs.getString("description"));

                job.setLocation(
                        rs.getString("location"));

                
                jobs.add(job);
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return jobs;
    }
    public List<Job> getRecentJobs() {

        List<Job> jobs = new ArrayList<>();

        String sql =
        		 "SELECT j.*, c.company_name " +
        		            "FROM jobs j " +
        		            "JOIN companies c ON j.company_id = c.company_id " +
        		            "WHERE j.status='OPEN' LIMIT 5";

        try(Connection con =
                DBConnection.getConnection();
            PreparedStatement ps =
                con.prepareStatement(sql);
            ResultSet rs =
                ps.executeQuery()) {

            while(rs.next()) {

                Job job = new Job();

                job.setJobId(
                        rs.getInt("job_id"));

                job.setTitle(
                        rs.getString("title"));

                job.setLocation(
                        rs.getString("location"));

                job.setDescription(
                        rs.getString("description"));

                jobs.add(job);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return jobs;
    }
    public List<Job> getJobsByRecruiter(int recruiterId){

        List<Job> jobs = new ArrayList<>();

        String sql =
            "SELECT * FROM jobs " +
            "WHERE recruiter_id=? " +
            "ORDER BY created_at DESC";

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)){

            ps.setInt(1, recruiterId);

            ResultSet rs = ps.executeQuery();

            while(rs.next()){

                Job job = new Job();

                job.setJobId(rs.getInt("job_id"));
                job.setTitle(rs.getString("title"));

                jobs.add(job);
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return jobs;
    }
}