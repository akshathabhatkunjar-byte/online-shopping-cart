<%@ page import="java.sql.*" %>
<%@ page import="java.util.Date" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>

<%
String email = session.getAttribute("email").toString();
Connection con = ConnectionProvider.getConnection();

PreparedStatement ps = con.prepareStatement(
"update cart set address=?,city=?,state=?,country=?,mobnum=?,orderdate=?,paymentmethod=?,transactionid=?,status='ordered' where email=? and status is null"
);

ps.setString(1, request.getParameter("address"));
ps.setString(2, request.getParameter("city"));
ps.setString(3, request.getParameter("state"));
ps.setString(4, request.getParameter("country"));
ps.setString(5, request.getParameter("mobnum"));
ps.setString(6, new Date().toString());
ps.setString(7, request.getParameter("payment"));
ps.setString(8, request.getParameter("tid"));
ps.setString(9, email);

ps.executeUpdate();

response.sendRedirect("myorders.jsp");
%>
