<%@ page import="java.sql.*" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>

<%
String email = session.getAttribute("email").toString();
int pid = Integer.parseInt(request.getParameter("pid"));

Connection con = ConnectionProvider.getConnection();
PreparedStatement ps = con.prepareStatement(
    "delete from cart where email=? and productid=? and status is null"
);

ps.setString(1, email);
ps.setInt(2, pid);
ps.executeUpdate();

response.sendRedirect("mycart.jsp");
%>
