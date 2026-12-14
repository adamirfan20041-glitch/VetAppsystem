package com.vas.controller;

import com.vas.model.Booking;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/petOwner/bookings")
public class BookingListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        Integer ownerId = (Integer) session.getAttribute("ownerId");

        if (ownerId == null) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        List<Booking> bookingList = new ArrayList<>();
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("org.apache.derby.jdbc.ClientDriver");
            con = DriverManager.getConnection(
                    "jdbc:derby://localhost:1527/VAS", "app", "app");

            String sql = "SELECT a.APPOINTMENTID, a.OWNERID, a.PETID, a.DATE, a.TIME, a.STATUS, "
                       + "p.NAME as PET_NAME, p.ANIMAL, p.BREED, "
                       + "po.USERNAME as OWNER_NAME "
                       + "FROM APPOINTMENT a "
                       + "INNER JOIN PETDETAIL p ON a.PETID = p.PETID "
                       + "INNER JOIN PETOWNER po ON a.OWNERID = po.OWNERID "
                       + "WHERE a.OWNERID = ? "
                       + "ORDER BY a.DATE DESC, a.TIME DESC";

            ps = con.prepareStatement(sql);
            ps.setInt(1, ownerId);
            rs = ps.executeQuery();

            while (rs.next()) {
                Booking booking = new Booking(
                        rs.getInt("APPOINTMENTID"),
                        rs.getInt("OWNERID"),
                        rs.getInt("PETID"),
                        rs.getString("DATE"),
                        rs.getString("TIME"),
                        rs.getString("STATUS"),
                        rs.getString("PET_NAME"),
                        rs.getString("ANIMAL"),
                        rs.getString("BREED"),
                        rs.getString("OWNER_NAME")
                );
                bookingList.add(booking);
            }

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Error fetching appointments: " + e.getMessage());
        } finally {
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        // Get any session message (success)
        String message = (String) session.getAttribute("message");
        if (message != null) {
            req.setAttribute("successMessage", message); // MATCHED with JSP
            session.removeAttribute("message");
        }

        req.setAttribute("bookings", bookingList);
        req.getRequestDispatcher("/petOwner/viewBookings.jsp").forward(req, res);
    }
}
