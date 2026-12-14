/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.vas.controller;

import com.vas.model.Booking;
import com.vas.model.PetDetail;
import com.vas.model.PetOwner;
import com.vas.util.DatabaseConnection;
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

@WebServlet("/BookAppointmentServlet")
public class BookAppointmentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer ownerID = (Integer) session.getAttribute("ownerId");

        if (ownerID == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String petName = request.getParameter("petName");
        String animal = request.getParameter("animal");
        int age = Integer.parseInt(request.getParameter("age"));
        String gender = request.getParameter("gender");
        String breed = request.getParameter("breed");
        double weight = Double.parseDouble(request.getParameter("weight"));
        String datetime = request.getParameter("datetime");
        String service = request.getParameter("service");

        try (Connection con = DatabaseConnection.getConnection()) {

            // 🔹 GET NEXT petID
            int petID = 1;
            PreparedStatement ps1 = con.prepareStatement(
                "SELECT COALESCE(MAX(petID), 0) + 1 FROM PetDetail");
            ResultSet rs1 = ps1.executeQuery();
            if (rs1.next()) petID = rs1.getInt(1);

            // 🔹 INSERT PET
            PreparedStatement psPet = con.prepareStatement(
                "INSERT INTO PetDetail (petID, ownerID, name, age, animal, breed, weight, gender) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?)");
            psPet.setInt(1, petID);
            psPet.setInt(2, ownerID);
            psPet.setString(3, petName);
            psPet.setInt(4, age);
            psPet.setString(5, animal);
            psPet.setString(6, breed);
            psPet.setDouble(7, weight);
            psPet.setString(8, gender);
            psPet.executeUpdate();

            // 🔹 GET NEXT appointmentID
            int appointmentID = 1;
            PreparedStatement ps2 = con.prepareStatement(
                "SELECT COALESCE(MAX(appointmentID), 0) + 1 FROM Appointment");
            ResultSet rs2 = ps2.executeQuery();
            if (rs2.next()) appointmentID = rs2.getInt(1);

            // 🔹 INSERT APPOINTMENT
            PreparedStatement psApp = con.prepareStatement(
                "INSERT INTO Appointment (appointmentID, ownerID, petID, service, date, time, status) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?)");
            psApp.setInt(1, appointmentID);
            psApp.setInt(2, ownerID);
            psApp.setInt(3, petID);
            psApp.setString(4, service);
            psApp.setDate(5, java.sql.Date.valueOf(datetime.split("T")[0]));
            psApp.setTime(6, java.sql.Time.valueOf(datetime.split("T")[1] + ":00"));
            psApp.setString(7, "PENDING");
            psApp.executeUpdate();

            response.sendRedirect(request.getContextPath() + "/petOwner/bookings");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
