<%@ page import="java.sql.*" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>

<%
String email = session.getAttribute("email").toString();

String mob = request.getParameter("mobnum");
String address = request.getParameter("address");
String city = request.getParameter("city");
String state = request.getParameter("state");
String country = request.getParameter("country");

Connection con = ConnectionProvider.getConnection();
PreparedStatement ps = con.prepareStatement(
    "UPDATE users SET mobnum=?, address=?, city=?, state=?, country=? WHERE email=?"
);

ps.setString(1, mob);
ps.setString(2, address);
ps.setString(3, city);
ps.setString(4, state);
ps.setString(5, country);
ps.setString(6, email);

ps.executeUpdate();

response.sendRedirect("changedetails.jsp?msg=updated");
%>
