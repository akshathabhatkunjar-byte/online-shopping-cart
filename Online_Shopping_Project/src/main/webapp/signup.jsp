<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
 <link rel="stylesheet" type="text/css" href="css/signup-style.css">
</head>
<body>
<div class="container">
    <div class="form-box">
    <% String msg=request.getParameter("msg"); 
if("valid".equals(msg))
{%>
<h2>Successfully registered</h2>
	
<%}
if("invalid".equals(msg))
{%>
<h2>Something went wrong...</h2>
	
<%}
%>
        <h2>Online Shopping</h2>
        <p class="desc">The Online Shopping System is the application that 
           allows the users to shop online without going to the shops to buy them.</p>

        <form action="signupAction.jsp" method="post">
            <input type="text" name="name" placeholder="Enter Name" required>
            <input type="email" name="email" placeholder="Enter Email" required>
            <input type="text" name="mobile" placeholder="Enter Mobile Number" required>

            <select name="question" required>
                <option selected disabled>What was your first Car ?</option>
                <option>What is your pet name?</option>
                <option>In what city were you born?</option>
            </select>

            <input type="text" name="answer" placeholder="Enter Answer" required>
            <input type="password" name="password" placeholder="Enter Password" required>

            <button type="submit" class="btn">Signup</button>
        </form><br><br/>
       <a href="login.jsp" class="login-link">Login</a>
       
        
    </div>
     
</div>


</body>
</html>