<%@ page import="java.sql.*" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>

<%
String email = session.getAttribute("email").toString();
String subject = request.getParameter("subject");
String message = request.getParameter("message");

Connection con = ConnectionProvider.getConnection();
PreparedStatement ps = con.prepareStatement(
    "INSERT INTO message(email, subject, message, createddate) VALUES(?,?,?,CURDATE())"
);

ps.setString(1, email);
ps.setString(2, subject);
ps.setString(3, message);
ps.executeUpdate();

response.sendRedirect("messageUs.jsp?msg=sent");
%>
