package com.vas.controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/petOwner/cancelBooking")
public class CancelBookingServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        
        String bookingId = req.getParameter("bookingId");
        
        if (bookingId != null && !bookingId.trim().isEmpty()) {
            // TODO: Implement actual cancellation logic here
            // Example: Update database, send confirmation email, etc.
            System.out.println("Cancelling booking ID: " + bookingId);
            
            // Store cancellation message in session for display
            req.getSession().setAttribute("message", 
                "Appointment " + bookingId + " has been cancelled successfully.");
        }
        
        // Redirect back to bookings list
        res.sendRedirect(req.getContextPath() + "/petOwner/bookings");
    }
}