package com.vas.controller;

import com.vas.model.BookingReceptionist;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;
import java.util.*;

@WebServlet("/ManageBookingServlet")
public class ManageBookingServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Dummy booking data
        List<BookingReceptionist> bookingList = new ArrayList<>();
        bookingList.add(new BookingReceptionist(1, "NORAIN BINTI ALI", "PENDING"));
        bookingList.add(new BookingReceptionist(2, "DANISH BIN AFIQ", "ACCEPTED"));
        bookingList.add(new BookingReceptionist(3, "HAIKAL BIN ZULKIFLE", "REJECTED"));

        // Filter status
        String filter = request.getParameter("status");

        List<BookingReceptionist> resultList = new ArrayList<>();

        if (filter == null || filter.equals("ALL")) {
            resultList = bookingList;
        } else {
            for (BookingReceptionist b : bookingList) {
                if (b.getStatus().equals(filter)) {
                    resultList.add(b);
                }
            }
        }

        request.setAttribute("bookingList", resultList);
        RequestDispatcher rd =
                request.getRequestDispatcher("/receptionist/manageBooking_Receptionist.jsp");
        rd.forward(request, response);
    }
}