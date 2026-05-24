/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

import dao.UserDAO;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import model.User;

/**
 * Authentication service: hashes password and verifies against DB password_hash
 */
public class AuthService {

    private final UserDAO userDAO = new UserDAO();

    public User authenticate(String usernameOrEmail, String password) {
        if (usernameOrEmail == null || password == null) return null;

        User user = userDAO.findByUsernameOrEmail(usernameOrEmail.trim());
        if (user == null) return null;

        String hashed = sha256Hex(password);
        if (hashed != null && hashed.equalsIgnoreCase(user.getPasswordHash())) {
            return user;
        }
        return null;
    }

    private String sha256Hex(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] digest = md.digest(input.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : digest) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (Exception ex) {
            ex.printStackTrace();
            return null;
        }
    }
}
