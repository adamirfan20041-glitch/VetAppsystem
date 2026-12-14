package com.vas.controller;

import com.vas.model.Payment;
import java.io.IOException;
import java.util.ArrayList;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/managePayment")
public class ManagePaymentServlet extends HttpServlet {

    private static ArrayList<Payment> paymentList = new ArrayList<>();

    @Override
    public void init() {
        if (paymentList.isEmpty()) {
            paymentList.add(new Payment("CB001", "PAID"));
            paymentList.add(new Payment("DSB002", "UNPAID"));
            paymentList.add(new Payment("DSB003", "PAID"));
            paymentList.add(new Payment("NB004", "UNPAID"));
            paymentList.add(new Payment("NB005", "UNPAID"));
            paymentList.add(new Payment("GB006", "PAID"));
            paymentList.add(new Payment("GB007", "UNPAID"));
            paymentList.add(new Payment("KT008", "PAID"));
            paymentList.add(new Payment("KT009", "UNPAID"));
            paymentList.add(new Payment("MJ010", "UNPAID"));
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String search = request.getParameter("search");
        String filter = request.getParameter("filter");

        ArrayList<Payment> filteredList = new ArrayList<>();

        for (Payment p : paymentList) {

            boolean matchSearch = (search == null || search.isEmpty())
                    || p.getUserId().toLowerCase().contains(search.toLowerCase());

            boolean matchFilter = (filter == null || filter.equals("ALL"))
                    || p.getStatus().equals(filter);

            if (matchSearch && matchFilter) {
                filteredList.add(p);
            }
        }

        request.setAttribute("payments", filteredList);
        request.setAttribute("search", search);
        request.setAttribute("filter", filter);

        request.getRequestDispatcher("/receptionist/managePayment.jsp")
       .forward(request, response);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userId = request.getParameter("userId");
        String search = request.getParameter("search");
        String filter = request.getParameter("filter");

        for (Payment p : paymentList) {
            if (p.getUserId().equals(userId)) {
                p.setStatus("PAID");
                break;
            }
        }

        response.sendRedirect("managePayment?search=" +
                (search == null ? "" : search) +
                "&filter=" +
                (filter == null ? "ALL" : filter));
    }
}
