/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import model.User;
import utils.DbContext;

/**
 *
 * @author Doan PC
 */
public class UserDAO {

    // Use findByUsernameOrEmail for both customers and staffs
    
    public User findByUsernameOrEmail(String usernameOrEmail) {
        if (usernameOrEmail == null) return null;

        // Try customers first
        String sqlCustomer = "SELECT id, username, password_hash, fullname, email FROM Customers WHERE username = ? OR email = ?";
        try (DbContext db = new DbContext()) {
            Connection conn = db.getConnection();
            if (conn == null) return null;

            try (PreparedStatement ps = conn.prepareStatement(sqlCustomer)) {
                ps.setString(1, usernameOrEmail);
                ps.setString(2, usernameOrEmail);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        User u = new User(
                                rs.getInt("id"),
                                rs.getString("username"),
                                rs.getString("password_hash"),
                                rs.getString("fullname"),
                                rs.getString("email"),
                                false
                        );
                        return u;
                    }
                }
            }

            // Try staffs
            String sqlStaff = "SELECT id, username, password_hash, fullname, email FROM Staffs WHERE username = ? OR email = ?";
            try (PreparedStatement ps2 = conn.prepareStatement(sqlStaff)) {
                ps2.setString(1, usernameOrEmail);
                ps2.setString(2, usernameOrEmail);
                try (ResultSet rs2 = ps2.executeQuery()) {
                    if (rs2.next()) {
                        User u = new User(
                                rs2.getInt("id"),
                                rs2.getString("username"),
                                rs2.getString("password_hash"),
                                rs2.getString("fullname"),
                                rs2.getString("email"),
                                true
                        );
                        return u;
                    }
                }
            }

        } catch (Exception ex) {
            ex.printStackTrace();
        }

        return null;
    }
}
