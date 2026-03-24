<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login | Online Shopping</title>
<link rel="stylesheet" href="css/login.css">
</head>
<body>
<%
String msg = request.getParameter("msg");
if("invalid".equals(msg)){
%>
<p style="color:red;font-size:14px;">Invalid Email or Password</p>
<%
}
%>


<div class="login-container">
    <div class="login-box">
        <h2>Online Shopping</h2>
        <p class="subtitle">Login to your account</p>

        <form action="loginaction.jsp" method="post">
            <div class="input-group">
                <input type="email" name="email" required>
                <label>Email</label>
            </div>

            <div class="input-group">
                <input type="password" name="password" required>
                <label>Password</label>
            </div>

            <button type="submit" class="btn">Login</button>

            <div class="links">
                <a href="forgotPassword.jsp">Forgot Password?</a>
            </div>

            <div class="signup">
                New user? <a href="signup.jsp">Create an account</a>
            </div>
        </form>
    </div>
</div>

</body>
</html>
