package dao;
import model.Resume;
import util.DBConnection;

import java.sql.*;
public class ResumeDao {
	public boolean resumeExists(int userId) {

	    boolean exists = false;

	    String query = "SELECT user_id FROM resume WHERE user_id = ?";

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(query)) {

	        ps.setInt(1, userId);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            exists = true;
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return exists;
	}
  public boolean addResume(Resume resume) {
	  boolean status=false;

	  String query="insert into resume (user_id,file_name,file_path)values (?,?,?)";
	
	  try( Connection con = DBConnection.getConnection();
			  
			  PreparedStatement ps=con.prepareStatement(query);) {
		  
		  
		  ps.setInt(1, resume.getUserId());
		  ps.setString(2, resume.getFileName());
		  ps.setString(3, resume.getFilePath());
		  
		  int row=ps.executeUpdate();
		  
		  if(row>0) {
			  status=true;
		  }
	  }catch(Exception e) {
		  e.printStackTrace();
	  }
	  return status;
  }
  public boolean updateResume(Resume resume) {

	    boolean status = false;

	    String query = "UPDATE resume SET file_name = ?, file_path = ? WHERE user_id = ?";

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(query)) {

	        ps.setString(1, resume.getFileName());
	        ps.setString(2, resume.getFilePath());
	        ps.setInt(3, resume.getUserId());

	        int rows = ps.executeUpdate();

	        if (rows > 0) {
	            status = true;
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return status;
	}
  public Resume getResumeByUserId(int userId) {
	    Resume resume = null;

	    try {
	        Connection con = DBConnection.getConnection();

	        String sql = "SELECT * FROM resume WHERE user_id=?";

	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setInt(1, userId);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            resume = new Resume();
	            resume.setUserId(rs.getInt("user_id"));
	            resume.setFileName(rs.getString("file_name"));
	            resume.setFilePath(rs.getString("file_path"));
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return resume;
	}
}
