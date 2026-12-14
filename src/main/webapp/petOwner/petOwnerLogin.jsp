<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login Page</title>
        <link rel="stylesheet" href="../css/login.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    </head>
    <body>

        <nav class="navbar">
            <div class="nav-links">
                <a href="css/about.jsp">About Us</a>
                <a href="css/contact.jsp">Contact Us</a>
                <a href="signUp.jsp">Sign Up</a>
            </div>
            <a href="index.html" class="home-button">
                <div class="circle">
                    <i class="fa-solid fa-house"></i>
                </div>
            </a>
        </nav>

        <div class="login-container">
            <div class="welcome-container">
                <img src="cat_paw.png" class="paw">
                <h1 class="welcome">Welcome</h1>
                <img src="cat_paw.png" class="paw">
            </div>

            <p class="clinic">PawPal Vet Clinic</p>

            <%
                String msg = request.getParameter("msg");
                if ("sent".equals(msg)) {
            %>
            <div class="success">
                Password reset link has been sent to your email.
            </div>
            <%
                }
            %>


            <form action="LoginServlet" method="post">
                <div class="form-group">
                    <label>Username : </label>
                    <input type="text" name="username" required>
                </div>

                <div class="form-group">
                    <label>Password : </label>
                    <input type="password" name="password" required>
                </div>

                <a href="forgotPassword.jsp" class="forgot">Forgot password?</a>

                <button type="submit" class="btn-login">Login</button>
            </form>

            <%-- Display error message --%>
            <%
                String error = (String) request.getAttribute("error");
                if (error != null) {
            %>

            <p class="error"><%= error%></p>

            <%
                }
            %> 

        </div>
    </body>
</html>
