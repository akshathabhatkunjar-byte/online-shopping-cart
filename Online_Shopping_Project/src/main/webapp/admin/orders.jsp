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


<div class="container">
<h2>Orders Received</h2>

<table>
<tr>
<th>Email</th>
<th>Product ID</th>
<th>Quantity</th>
<th>Total</th>
<th>Action</th>
</tr>

<%
Connection con = ConnectionProvider.getConnection();
PreparedStatement ps = con.prepareStatement(
    "select * from cart where status='ordered'"
);
ResultSet rs = ps.executeQuery();

while(rs.next()){
%>
<tr>
<td><%= rs.getString("email") %></td>
<td><%= rs.getInt("productid") %></td>
<td><%= rs.getInt("quantity") %></td>
<td><%= rs.getInt("total") %></td>
<td>
<a href="acceptOrder.jsp?id=<%= rs.getInt("productid") %>&email=<%= rs.getString("email") %>">Accept</a> |
<a href="cancelOrder.jsp?id=<%= rs.getInt("productid") %>&email=<%= rs.getString("email") %>">Cancel</a> |
<a href="declineOrder.jsp?id=<%= rs.getInt("productid") %>&email=<%= rs.getString("email") %>">Decline</a>
</td>
</tr>
<% } %>
</table>
</div>

<%@ include file="adminfooter.jsp" %>
