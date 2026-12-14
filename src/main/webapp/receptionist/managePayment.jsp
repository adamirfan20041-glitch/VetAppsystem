<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.pet.model.Payment"%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Payment</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/payment.css">

</head>
<body>

<div class="navbar">
    <div class="logo">Title Page</div>
    <div class="menu">
        <a href="#">Appointments</a>
        <a class="active">Payment</a>
        <a href="#">Notifications</a>
        <a href="#">Membership Points</a>
        <a href="#">Logout</a>
    </div>
    <div class="home">🏠</div>
</div>

<div class="container">
    <h1>MANAGE PAYMENT</h1>

    <!-- SEARCH & FILTER -->
    <form method="get" action="managePayment" class="toolbar">
        <input type="text" name="search"
               placeholder="Search User ID"
               value="<%= request.getAttribute("search") != null ? request.getAttribute("search") : "" %>">

        <select name="filter">
            <%
                String f = (String) request.getAttribute("filter");
                if (f == null) f = "ALL";
            %>
            <option value="ALL" <%= f.equals("ALL") ? "selected" : "" %>>ALL</option>
            <option value="PAID" <%= f.equals("PAID") ? "selected" : "" %>>PAID</option>
            <option value="UNPAID" <%= f.equals("UNPAID") ? "selected" : "" %>>UNPAID</option>
        </select>

        <button class="search-btn">Search</button>
    </form>

    <table>
        <tr>
            <th>USER ID</th>
            <th>Status</th>
            <th>Action</th>
        </tr>

        <%
            ArrayList<Payment> list =
                (ArrayList<Payment>) request.getAttribute("payments");

            if (list != null && !list.isEmpty()) {
                for (Payment p : list) {
        %>
        <tr>
            <td><%= p.getUserId() %></td>

            <td class="<%= p.getStatus().equals("PAID") ? "paid" : "unpaid" %>">
                <%= p.getStatus() %>
            </td>

            <td class="action-cell">
                <% if (p.getStatus().equals("PAID")) { %>
                    <span class="icon paid-icon">✔</span>
                    <span class="icon print">🖨</span>
                <% } else { %>
                    <span class="icon unpaid-icon">✖</span>

                    <form action="managePayment" method="post" class="inline-form">
                        <input type="hidden" name="userId" value="<%= p.getUserId() %>">
                        <input type="hidden" name="search" value="<%= request.getAttribute("search") %>">
                        <input type="hidden" name="filter" value="<%= f %>">
                        <button class="pay-btn">TO PAY</button>
                    </form>
                <% } %>
            </td>
        </tr>
        <% } } else { %>
        <tr>
            <td colspan="3">No records found</td>
        </tr>
        <% } %>
    </table>
</div>

</body>
</html>
