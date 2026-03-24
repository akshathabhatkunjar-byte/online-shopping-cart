<%@ page import="java.sql.*" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>
<%@ include file="userheader.jsp" %>

<div class="container">
<h2>Available Products</h2>

<table>
<tr>
    <th>Name</th>
    <th>Category</th>
    <th>Price</th>
    <th>Add</th>
</tr>

<%
Connection con = ConnectionProvider.getConnection();
PreparedStatement ps = con.prepareStatement(
    "select * from product where active='yes'"
);
ResultSet rs = ps.executeQuery();
while(rs.next()){
%>
<tr>
<td><%= rs.getString("name") %></td>
<td><%= rs.getString("category") %></td>
<td>₹<%= rs.getInt("price") %></td>
<td>
    <form action="addToCart.jsp" method="post">
        <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
        <button>Add to Cart</button>
    </form>
</td>
</tr>
<% } %>

</table>
</div>

<%@ include file="userfooter.jsp" %>
