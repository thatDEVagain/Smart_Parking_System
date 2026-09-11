package com.smartparking.dao;

import com.smartparking.model.Admin;
import com.smartparking.util.DBConnection;
import com.smartparking.util.PasswordUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class AdminDAO {

    public Admin validate(String usernameOrEmail, String password) {
        String sql = "SELECT * FROM admins WHERE username = ? OR email = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, usernameOrEmail);
            ps.setString(2, usernameOrEmail);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String storedHash = rs.getString("password");
                    if (PasswordUtil.verifyPassword(password, storedHash)) {
                        Admin admin = new Admin();
                        admin.setId(rs.getInt("id"));
                        admin.setName(rs.getString("name"));
                        admin.setUsername(rs.getString("username"));
                        admin.setEmail(rs.getString("email"));
                        admin.setPassword(storedHash);
                        admin.setCreatedAt(rs.getTimestamp("created_at"));
                        return admin;
                    }
                }
            }
        } catch (SQLException e) {
            System.err.println("[AdminDAO.validate] Error: " + e.getMessage());
        }
        return null;
    }

    public Admin findByUsername(String username) {
        String sql = "SELECT * FROM admins WHERE username = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Admin admin = new Admin();
                    admin.setId(rs.getInt("id"));
                    admin.setName(rs.getString("name"));
                    admin.setUsername(rs.getString("username"));
                    admin.setEmail(rs.getString("email"));
                    admin.setPassword(rs.getString("password"));
                    admin.setCreatedAt(rs.getTimestamp("created_at"));
                    return admin;
                }
            }
        } catch (SQLException e) {
            System.err.println("[AdminDAO.findByUsername] Error: " + e.getMessage());
        }
        return null;
    }
}
