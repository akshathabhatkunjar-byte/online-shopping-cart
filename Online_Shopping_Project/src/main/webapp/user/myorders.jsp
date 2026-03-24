<%@ page import="java.sql.*" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>
<%@ include file="userheader.jsp" %>

<div class="container">
<h2>My Orders</h2>

<table>
<tr>
<th>Product ID</th>
<th>Quantity</th>
<th>Total</th>
<th>Status</th>

<th>Delivery Date</th>

</tr>

<%
Connection con = ConnectionProvider.getConnection();
PreparedStatement ps = con.prepareStatement(
"select * from cart where email=? and status='ordered'"
);
ps.setString(1, session.getAttribute("email").toString());
ResultSet rs = ps.executeQuery();

while(rs.next()){
%>
<tr>
<td><%= rs.getInt("productid") %></td>
<td><%= rs.getInt("quantity") %></td>
<td><%= rs.getInt("total") %></td>
<td><%= rs.getString("status") %></td>
<td><%= rs.getString("deliverydate") %></td>
</tr>
<% } %>
</table>
</div>

<%@ include file="userfooter.jsp" %>
