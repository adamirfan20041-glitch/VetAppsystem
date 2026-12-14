<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login Page</title>
              <link rel="stylesheet" href="../css/login.css">
    </head>
    <body>
        
        <div class="login-container">
            <div class="welcome-container">
                <img src="cat_paw.png" class="paw">
                <h1 class="welcome">Welcome</h1>
                <img src="cat_paw.png" class="paw">
            </div>
            
            <p class="clinic">PawPal Vet Clinic</p>
            
            <form action="LoginServlet" method="post">
                <div class="form-group">
                    <label>Username : </label>
                    <input type="text" name="username" required>
                </div>
                
                <div class="form-group">
                    <label>Password : </label>
                    <input type="password" name="password" required>
                </div>
                
                <a href="#" class="forgot">Forgot password?</a>
                
                <button type="submit" class="btn-login">Login</button>
            </form>
            
            <%-- Display error message --%>
            <%
                String error = (String) request.getAttribute("error"); 
                if(error != null){
            %>
            
            <p class="error"><%= error %></p>
            
            <%   
                }
            %> 
            
        </div>
    </body>
</html>
