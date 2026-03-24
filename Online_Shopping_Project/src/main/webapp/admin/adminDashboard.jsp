<%@ page import="java.sql.*" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>
<%@ include file="adminheader.jsp" %>
<%
String admin = (String)session.getAttribute("admin");
if(admin == null){
    response.sendRedirect("../login.jsp");
    return;
}
%>


<link rel="stylesheet" href="../css/style.css">

<%
Connection con = ConnectionProvider.getConnection();

ResultSet p = con.prepareStatement("select count(*) from product").executeQuery();
p.next();

ResultSet o = con.prepareStatement("select count(*) from cart where status='ordered'").executeQuery();
o.next();

ResultSet u = con.prepareStatement("select count(*) from users").executeQuery();
u.next();

ResultSet l = con.prepareStatement("select count(*) from product where stock<=5").executeQuery();
l.next();
%>

<div class="container">
<h2>Admin Dashboard</h2>

<table>
<tr><th>Total Products</th><td><%= p.getInt(1) %></td></tr>
<tr><th>Total Users</th><td><%= u.getInt(1) %></td></tr>
<tr><th>New Orders</th><td><%= o.getInt(1) %></td></tr>
<tr><th>Low Stock Products</th><td><%= l.getInt(1) %></td></tr>
</table>
</div>

<%@ include file="adminfooter.jsp" %>
