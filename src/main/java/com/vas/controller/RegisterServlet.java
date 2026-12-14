package com.vas.controller;

import com.vas.model.*;
import java.io.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String age = request.getParameter("age");
        String email = request.getParameter("email");
        String username = request.getParameter("username");

        System.out.println("Registering user: " + fullName + " (" + email + ")");

        response.sendRedirect("success.jsp");
    }
}