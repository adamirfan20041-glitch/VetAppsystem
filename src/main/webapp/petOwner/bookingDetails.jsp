<%@ page import="com.vas.model.Booking" %>
<%@ page import="com.vas.model.PetDetail" %>
<%@ page import="com.vas.model.PetOwner" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    Booking booking = (Booking) request.getAttribute("booking");
    PetDetail pet = (PetDetail) request.getAttribute("pet");

    if (booking == null) {
        response.sendRedirect(request.getContextPath() + "/petOwner/bookings");
        return;
    }

    String status = booking.getStatus() != null
            ? booking.getStatus().trim().toLowerCase()
            : "";
%>

<!DOCTYPE html>
<html>
<head>
    <title>Appointment Details</title>

    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body {
            background: #f4f6fb;
            font-family: 'Segoe UI', sans-serif;
        }

        .page-title {
            margin: 30px;
            text-align: center;
            color: #ff7a3d;
            font-size: 32px;
            font-weight: bold;
        }

        .appointment-card {
            width: 65%;
            margin: auto;
            background: linear-gradient(135deg, #9ab2d4, #7f9ac5);
            border-radius: 20px;
            padding: 35px 45px;
            color: white;
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }

        .appointment-card h2 {
            margin-top: 0;
            border-bottom: 2px solid rgba(255,255,255,0.4);
            padding-bottom: 10px;
        }

        .details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px 60px;
            margin-top: 25px;
            font-size: 17px;
        }

        .details span {
            background: rgba(255,255,255,0.15);
            padding: 10px 15px;
            border-radius: 10px;
        }

        .status-scheduled { color: #b2ff59; font-weight: bold; }
        .status-completed { color: #81d4fa; font-weight: bold; }
        .status-cancelled { color: #ff8a80; font-weight: bold; }
        .status-other { color: #ffd54f; font-weight: bold; }

        .btn-area {
            text-align: center;
            margin-top: 30px;
        }

        .btn-cancel {
            background-color: #ff5252;
            color: white;
            border: none;
            padding: 14px 36px;
            font-size: 16px;
            font-weight: bold;
            border-radius: 30px;
            cursor: pointer;
            transition: all 0.3s;
        }

        .btn-cancel:hover {
            background-color: #e53935;
            transform: scale(1.05);
        }

        .note {
            margin-top: 18px;
            text-align: center;
            font-size: 14px;
            opacity: 0.9;
        }

        .back-link {
            display: block;
            text-align: center;
            margin: 25px 0;
            font-weight: bold;
            color: #ff7a3d;
            text-decoration: none;
        }

        .back-link:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<jsp:include page="header.jsp" />

<div class="page-title">
    <i class="fas fa-calendar-check"></i> Appointment Details
</div>

<div class="appointment-card">
    <h2>📋 Appointment Information</h2>

    <div class="details">
        <span>🐾 <b>ID:</b> #<%= booking.getAppointmentId() %></span>
        <span>📅 <b>Date:</b> <%= booking.getDate() %></span>
        <span>⏰ <b>Time:</b> <%= booking.getTime() %></span>

        <span>
            📌 <b>Status:</b>
            <%
                String statusClass = "status-other";
                if ("scheduled".equals(status)) statusClass = "status-scheduled";
                else if ("completed".equals(status)) statusClass = "status-completed";
                else if ("cancelled".equals(status)) statusClass = "status-cancelled";
            %>
            <span class="<%= statusClass %>"><%= booking.getStatus() %></span>
        </span>

        <span>🐶 <b>Pet Name:</b> <%= pet != null ? pet.getName() : "N/A" %></span>
        <span>🐾 <b>Animal:</b> <%= pet != null ? pet.getAnimal() : "N/A" %></span>
        <span>🧬 <b>Breed:</b> <%= pet != null ? pet.getBreed() : "N/A" %></span>
    </div>

    <% if ("scheduled".equals(status) || "pending".equals(status)) { %>
        <div class="btn-area">
            <form action="<%= request.getContextPath() %>/petOwner/cancelBooking"
                  method="post"
                  onsubmit="return confirm('Are you sure you want to cancel this appointment?');">
                <input type="hidden" name="appointmentId"
                       value="<%= booking.getAppointmentId() %>">
                <button type="submit" class="btn-cancel">
                    <i class="fas fa-times-circle"></i> CANCEL APPOINTMENT
                </button>
            </form>
        </div>
    <% } %>

    <div class="note">
        ℹ To make changes, cancel this appointment and book a new one.
    </div>
</div>

<a href="<%= request.getContextPath() %>/petOwner/bookings" class="back-link">
    <i class="fas fa-arrow-left"></i> Back to Appointments
</a>

</body>
</html>
