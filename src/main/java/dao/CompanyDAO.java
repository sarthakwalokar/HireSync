package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Company;
import util.DBConnection;

public class CompanyDAO {

	public int addCompany(Company company) {

	    int companyId = 0;

	    String sql =
	        "INSERT INTO companies(company_name,website,location,description) VALUES(?,?,?,?)";

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps =
	         con.prepareStatement(sql,
	         PreparedStatement.RETURN_GENERATED_KEYS)) {

	        ps.setString(1, company.getCompanyName());
	        ps.setString(2, company.getWebsite());
	        ps.setString(3, company.getLocation());
	        ps.setString(4, company.getDescription());

	        int rows = ps.executeUpdate();

	        if(rows > 0){

	            ResultSet rs =
	                ps.getGeneratedKeys();

	            if(rs.next()){
	                companyId = rs.getInt(1);
	            }
	        }

	    } catch(Exception e){
	        e.printStackTrace();
	    }

	    return companyId;
	}

    public Company getCompanyById(int companyId) {

        Company company = null;

        String sql =
            "SELECT * FROM companies WHERE company_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, companyId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                company = new Company();

                company.setCompanyId(
                        rs.getInt("company_id"));

                company.setCompanyName(
                        rs.getString("company_name"));

                company.setWebsite(
                        rs.getString("website"));

                company.setLocation(
                        rs.getString("location"));

                company.setDescription(
                        rs.getString("description"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return company;
    }

    public boolean updateCompany(Company company) {

        String sql =
            "UPDATE companies SET company_name=?, website=?, location=?, description=? WHERE company_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, company.getCompanyName());
            ps.setString(2, company.getWebsite());
            ps.setString(3, company.getLocation());
            ps.setString(4, company.getDescription());
            ps.setInt(5, company.getCompanyId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    public List<Company> getAllCompanies() {

        List<Company> list = new ArrayList<>();

        try {
        	Connection con = DBConnection.getConnection();
            String sql = "SELECT * FROM company ORDER BY company_id DESC";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Company c = new Company();

                c.setCompanyId(rs.getInt("company_id"));
                c.setCompanyName(rs.getString("company_name"));
                c.setWebsite(rs.getString("website"));
                c.setLocation(rs.getString("location"));
                c.setDescription(rs.getString("description"));
                

                list.add(c);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}