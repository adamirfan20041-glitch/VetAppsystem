<%@ page import="java.util.*, com.vas.model.BookingReceptionist" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Booking</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f7f6f1;
        }

        /* ===== NAVBAR ===== */
        .navbar {
            background-color: #fffaf1;
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #eee;
        }

        .nav-links a {
            margin: 0 20px;
            text-decoration: none;
            font-weight: bold;
            color: #ff7a3d;
        }

        /* ===== PAGE ===== */
        .content {
            padding: 40px;
        }

        h2 {
            color: #ff7a3d;
            font-size: 28px;
            margin-bottom: 25px;
        }

        /* ===== FILTER CHIPS ===== */
        .filters {
            margin-bottom: 30px;
        }

        .filters a {
            display: inline-block;
            padding: 8px 18px;
            margin-right: 12px;
            border-radius: 20px;
            background-color: #f9c7a8;
            color: black;
            text-decoration: none;
            font-weight: bold;
            border: 1px dashed #333;
        }

        .filters a span {
            background-color: white;
            padding: 2px 8px;
            border-radius: 12px;
            margin-left: 6px;
            font-size: 12px;
        }

  
        .booking-card {
            background-color: #f6bfa3;
            border-radius: 14px;
            padding: 16px 22px;
            margin-bottom: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            
        }

        .booking-left {
            display: flex;
            gap: 15px;
            align-items: center;
            font-size: 18px;
        }

        .booking-left span {
            font-weight: bold;
        }

       .status {
            width: 100px;    
            text-align: center;
            padding: 6px 0;
            border-radius: 20px;
            font-weight: bold;
            color: white;
            font-size: 14px;
        }


        .PENDING {
            background-color: #9e9e9e;
        }

        .ACCEPTED {
            background-color: #7bc47f;
        }

        .REJECTED {
            background-color: #f06b6b;
        }
    </style>
</head>

<body>

<!-- ===== NAVBAR ===== -->
<div class="navbar">
    <div class="nav-links">
        <a href="#">About Us</a>
        <a href="#">Pets</a>
        <a href="#">Calendar</a>
        <a href="#">Bookings</a>
        <a href="#">Edit</a>
    </div>
</div>

<!-- ===== CONTENT ===== -->
<div class="content">

    <h2>MANAGE BOOKING APPOINTMENT</h2>

    <!-- FILTERS -->
    <div class="filters">
        <a href="ManageBookingServlet?status=ALL">ALL <span>3</span></a>
        <a href="ManageBookingServlet?status=PENDING">PENDING <span>1</span></a>
        <a href="ManageBookingServlet?status=ACCEPTED">ACCEPTED <span>1</span></a>
        <a href="ManageBookingServlet?status=REJECTED">REJECTED <span>1</span></a>
    </div>

    <!-- BOOKINGS -->
    <%
        List<BookingReceptionist> list = (List<BookingReceptionist>) request.getAttribute("bookingList");
        int no = 1;
        if (list != null) {
            for (BookingReceptionist b : list) {
    %>
    <div class="booking-card">
        <div class="booking-left">
            <span><%= no++ %></span>
            <span><%= b.getCustomerName() %></span>
        </div>

        <a href="viewBooking_Receptionist.jsp" style="text-decoration:none;">
            <div class="status <%= b.getStatus() %>">
                <%= b.getStatus() %>
            </div>
        </a>
    </div>
    <%
            }
        }
    %>

</div>

</body>
</html>
