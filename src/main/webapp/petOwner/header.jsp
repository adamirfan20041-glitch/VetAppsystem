<%-- 
    Document   : header
    Created on : 3 Jan 2026, 3:52:37 pm
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<style>
    /* ===== NAVBAR ===== */
    .navbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        background: #fff7ef;
        border-bottom: 1px solid #ddd;
        padding: 25px 80px;
        width: 100%;
        height: 5rem;
        box-sizing: border-box;
    }

    .nav-left a {
        font-size: 1.4rem;
        margin-right: 50px;
        color: #f57c2c;
        font-weight: 600;
        text-decoration: none;
    }

    .nav-left a:hover {
        color: #cc6600;
        transition: 0.5s;
        text-decoration: none;
    }

    .nav-right a {
        display: inline-flex;
        align-items: center;
        justify-content: center;
    }

    .home-icon {
        font-size: 1.6rem;
        color: #f57c2c;
        text-decoration: none;
    }

    .home-icon:hover {
        color: #e96b1f;
        font-size: 2rem;
        transition: 0.3s;
    }
</style>
<div class="navbar">
    <div class="nav-left">
        <a href="viewBookings.jsp">Appointments</a>
        <a href="notificationPage.jsp">Notifications</a>
        <a href="points.jsp">Membership Points</a>
        <a href="#">Logout</a>
    </div>

    <div class="nav-right">
        <a href="home.jsp" class="home-icon">🏠</a>
    </div>
</div>
