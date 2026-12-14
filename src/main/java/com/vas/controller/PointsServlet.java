package com.vas.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/petOwner/points")
public class PointsServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        
        HttpSession session = req.getSession(false);
        
        // Check if session exists
        if (session == null) {
            System.out.println("DEBUG: No session found, redirecting to login");
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        
        Integer ownerId = (Integer) session.getAttribute("ownerId");
        
        // Debug logging
        System.out.println("DEBUG: Session ID: " + session.getId());
        System.out.println("DEBUG: ownerId from session: " + ownerId);
        
        // Redirect to login if not logged in
        if (ownerId == null) {
            System.out.println("DEBUG: ownerId is null, redirecting to login");
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            // Load driver
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            
            // Establish connection
            con = DriverManager.getConnection(
                    "jdbc:derby://localhost:1527/VAS", "app", "app");
            System.out.println("DEBUG: Database connection established");
            
            // SQL query to get user points and info
            String sql = "SELECT POINTS, USERNAME, EMAIL, MEMBERSHIPSTATUS " +
                        "FROM PETOWNER WHERE OWNERID = ?";
            
            ps = con.prepareStatement(sql);
            ps.setInt(1, ownerId);
            rs = ps.executeQuery();
            
            if (rs.next()) {
                // Get values from result set
                int points = rs.getInt("POINTS");
                String username = rs.getString("USERNAME");
                String email = rs.getString("EMAIL");
                boolean membershipStatus = rs.getBoolean("MEMBERSHIPSTATUS");
                
                // Debug logging
                System.out.println("DEBUG: Retrieved from DB - " +
                                 "Points: " + points + ", " +
                                 "Username: " + username + ", " +
                                 "Email: " + email + ", " +
                                 "Membership: " + membershipStatus);
                
                // Set request attributes
                req.setAttribute("points", points);
                req.setAttribute("username", username);
                req.setAttribute("email", email);
                req.setAttribute("membershipStatus", membershipStatus);
                
            } else {
                System.out.println("DEBUG: No user found with ownerId: " + ownerId);
                req.setAttribute("error", "User profile not found. Please contact support.");
            }
            
        } catch (ClassNotFoundException e) {
            System.err.println("DEBUG: Derby driver not found");
            e.printStackTrace();
            req.setAttribute("error", "System error: Database driver not available.");
        } catch (Exception e) {
            System.err.println("DEBUG: Database error occurred");
            e.printStackTrace();
            req.setAttribute("error", "Error loading membership points. Please try again later.");
        } finally {
            // Close resources
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        
        // Forward to JSP
        req.getRequestDispatcher("/petOwner/points.jsp").forward(req, res);
    }
}