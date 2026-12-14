<%@ page import="java.util.List" %>
<%@ page import="com.vas.model.Booking" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Redirect if accessed directly without data
    if (request.getAttribute("bookings") == null) {
        response.sendRedirect(request.getContextPath() + "/petOwner/bookings");
        return;
    }
    
    // Get bookings list from request
    List<Booking> bookings = (List<Booking>) request.getAttribute("bookings");
    String successMessage = (String) request.getAttribute("successMessage");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html>
<head>
    <title>My Appointments</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* Header Styles */
        h1 {
            color:#f57c2c; 
            font-size:2rem; 
            display:flex; 
            align-items:center; 
            gap:10px;
            padding: 20px 80px;
            margin: 0;
        }
        
        /* Table Container */
        .table-container {
            padding: 20px 80px;
        }
        
        /* Table Styles */
        table {
            background:white; 
            border-collapse:collapse; 
            width:100%; 
            border-radius:10px; 
            overflow:hidden; 
            box-shadow:0 4px 10px rgba(0,0,0,0.05);
            margin: 20px 0;
        }
        
        thead {
            background:#fff0e6;
        }
        
        th, td {
            padding: 15px;
            text-align: center;
            border-bottom: 1px solid #f0f0f0;
        }
        
        th {
            font-weight: bold;
            color: #ff7a3d;
        }
        
        /* Status Badges */
        .status-badge {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.9em;
            font-weight: bold;
            display: inline-block;
        }
        
        .status-scheduled {
            background-color: #E8F5E9;
            color: #2E7D32;
        }
        
        .status-completed {
            background-color: #E3F2FD;
            color: #1565C0;
        }
        
        .status-cancelled {
            background-color: #FFEBEE;
            color: #C62828;
        }
        
        .status-pending {
            background-color: #FFF3E0;
            color: #EF6C00;
        }
        
        /* Action Button */
        .manage-btn {
            background-color: #ff7a3d;
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            text-decoration: none;
            font-size: 0.9em;
            font-weight: bold;
            transition: background-color 0.3s;
        }
        
        .manage-btn:hover {
            background-color: #e5672f;
            text-decoration: none;
            color: white;
        }
        
        /* Book Appointment Button */
        .book-btn {
            display: inline-block;
            background-color: #4CAF50;
            color: white;
            padding: 12px 24px;
            border-radius: 25px;
            text-decoration: none;
            font-weight: bold;
            margin-top: 20px;
        }
        
        .book-btn:hover {
            background-color: #45a049;
        }
        
        /* Messages */
        .message {
            padding: 15px;
            margin: 20px auto;
            width: 80%;
            border-radius: 5px;
            text-align: center;
        }
        
        .success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 40px;
            color: #666;
        }
    </style>
</head>
<body>

<!--INCLUDE HEADER -->
<jsp:include page="header.jsp" />

<!-- Success Message -->
<% if (successMessage != null && !successMessage.isEmpty()) { %>
    <div class="message success">
        <i class="fas fa-check-circle"></i> <%= successMessage %>
    </div>
<% } %>

<!-- Error Message -->
<% if (error != null && !error.isEmpty()) { %>
    <div class="message error">
        <i class="fas fa-exclamation-circle"></i> <%= error %>
    </div>
<% } %>

<h1>
    <i class="fas fa-paw"></i> My Appointments
</h1>

<div class="table-container">
    <% if (bookings != null && !bookings.isEmpty()) { %>
        <table>
            <thead>
                <tr>
                    <th>Appointment ID</th>
                    <th>Date</th>
                    <th>Time</th>
                    <th>Pet</th>
                    <th>Pet Type</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% for (Booking booking : bookings) { %>
                    <tr>
                        <td>#<%= booking.getAppointmentId() %></td>
                        <td><%= booking.getDate() %></td>
                        <td><%= booking.getTime() %></td>
                        <td><%= booking.getPetName() != null ? booking.getPetName() : "N/A" %></td>
                        <td><%= booking.getAnimal() != null ? booking.getAnimal() : "N/A" %></td>
                        <td>
                            <% 
                                String status = booking.getStatus();
                                String statusClass = "status-pending";
                                if ("Scheduled".equals(status)) statusClass = "status-scheduled";
                                else if ("Completed".equals(status)) statusClass = "status-completed";
                                else if ("Cancelled".equals(status)) statusClass = "status-cancelled";
                            %>
                            <span class="status-badge <%= statusClass %>"><%= status %></span>
                        </td>
                        <td>
                            <a href="<%= request.getContextPath() %>/petOwner/bookingDetails?id=<%= booking.getAppointmentId() %>" 
                               class="manage-btn">Manage</a>
                        </td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    <% } else { %>
        <div class="empty-state">
            <i class="fas fa-calendar-times" style="font-size: 48px; color: #ccc; margin-bottom: 20px;"></i>
            <h3>No Appointments Found</h3>
            <p>You don't have any appointments scheduled yet.</p>
        </div>
    <% } %>

    <div style="text-align: center; margin-top: 30px;">
            <a href="bookAppointment.jsp" class="book-btn">
            <i class="fas fa-plus"></i> Book a New Appointment
        </a>
    </div>
</div>

</body>
</html>