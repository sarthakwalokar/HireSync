package dao;

import java.sql.*;

import util.DBConnection;

public class AdminDao {

    public int getCount(String tableName) {

        int count = 0;

        String sql =
            "SELECT COUNT(*) FROM " + tableName;

        try(Connection con =
                DBConnection.getConnection();
            Statement st =
                con.createStatement();
            ResultSet rs =
                st.executeQuery(sql)) {

            if(rs.next()) {
                count = rs.getInt(1);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return count;
    }
}