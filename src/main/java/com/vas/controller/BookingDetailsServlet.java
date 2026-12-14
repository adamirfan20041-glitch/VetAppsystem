package com.vas.controller;

import com.vas.model.Booking;
import com.vas.model.PetDetail;
import com.vas.model.PetOwner;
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

@WebServlet("/petOwner/bookingDetails")
public class BookingDetailsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        Integer ownerId = (Integer) session.getAttribute("ownerId");

        if (ownerId == null) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String appointmentIdStr = req.getParameter("id");
        if (appointmentIdStr == null || appointmentIdStr.isEmpty()) {
            res.sendRedirect(req.getContextPath() + "/petOwner/bookings");
            return;
        }

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            con = DriverManager.getConnection(
                    "jdbc:derby://localhost:1527/VAS", "app", "app");

            String sql = "SELECT a.APPOINTMENTID, a.DATE, a.TIME, a.STATUS, "
                       + "p.PETID, p.NAME as PET_NAME, p.ANIMAL, p.BREED, "
                       + "po.OWNERID, po.USERNAME, po.EMAIL, po.CONTACTNUM, "
                       + "po.MEMBERSHIPSTATUS, po.POINTS "
                       + "FROM APPOINTMENT a "
                       + "INNER JOIN PETDETAIL p ON a.PETID = p.PETID "
                       + "INNER JOIN PETOWNER po ON a.OWNERID = po.OWNERID "
                       + "WHERE a.APPOINTMENTID = ? AND a.OWNERID = ?";

            ps = con.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(appointmentIdStr));
            ps.setInt(2, ownerId);

            rs = ps.executeQuery();

            if (rs.next()) {
                // Booking object
                Booking booking = new Booking(
                        rs.getInt("APPOINTMENTID"),
                        rs.getInt("OWNERID"),
                        rs.getInt("PETID"),
                        rs.getString("DATE"),
                        rs.getString("TIME"),
                        rs.getString("STATUS")
                );
                booking.setPetName(rs.getString("PET_NAME"));
                booking.setAnimal(rs.getString("ANIMAL"));
                booking.setBreed(rs.getString("BREED"));

                // PetDetail object
                PetDetail pet = new PetDetail();
                pet.setPetId(rs.getInt("PETID"));
                pet.setName(rs.getString("PET_NAME"));
                pet.setAnimal(rs.getString("ANIMAL"));
                pet.setBreed(rs.getString("BREED"));

                // PetOwner object
                PetOwner owner = new PetOwner();
                owner.setOwnerId(rs.getInt("OWNERID"));
                owner.setUsername(rs.getString("USERNAME"));
                owner.setEmail(rs.getString("EMAIL"));
                owner.setContactNum(rs.getString("CONTACTNUM"));
                owner.setMembershipStatus(rs.getBoolean("MEMBERSHIPSTATUS"));
                owner.setPoints(rs.getInt("POINTS"));

                // Set objects to request
                req.setAttribute("booking", booking);
                req.setAttribute("pet", pet);
                req.setAttribute("owner", owner);

            } else {
                req.setAttribute("error", "Appointment not found or access denied.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Error fetching appointment details: " + e.getMessage());
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        req.getRequestDispatcher("/petOwner/bookingDetails.jsp").forward(req, res);
    }
}
