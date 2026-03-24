<%@ page import="java.sql.*" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>
<%@ include file="userheader.jsp" %>

<div class="container">
<h2>My Cart</h2>

<table>
<tr>
<th>Product</th>
<th>Quantity</th>
<th>Price</th>
<th>Total</th>
<th>Remove</th>
<th>Quantity</th>
<th>Action</th>


</tr>

<%
String email = session.getAttribute("email").toString();
Connection con = ConnectionProvider.getConnection();

PreparedStatement ps = con.prepareStatement(
"select c.productid, p.name, c.quantity, c.price, c.total " +
"from cart c inner join product p on c.productid=p.id " +
"where c.email=? and c.status is null"
);

ps.setString(1, email);
ResultSet rs = ps.executeQuery();

int grandTotal = 0;
while(rs.next()){
    grandTotal += rs.getInt("total");
%>
<tr>
<td><%= rs.getString("name") %></td>
<td><%= rs.getInt("quantity") %></td>
<td><%= rs.getInt("price") %></td>
<td><%= rs.getInt("total") %></td>
<td>
    <a href="removeFromCart.jsp?pid=<%= rs.getInt("productid") %>">
        <button style="background:red">Remove</button>
    </a>
</td>
<td><%= rs.getInt("quantity") %></td>

<td>
 <a href="incQuantity.jsp?pid=<%= rs.getInt("productid") %>">+</a>
 |
 <a href="decQuantity.jsp?pid=<%= rs.getInt("productid") %>">-</a>
 |
 <a href="removeFromCart.jsp?pid=<%= rs.getInt("productid") %>">Remove</a>
</td>


</tr>
<% } %>
</table>

<h3>Total Amount: ₹<%= grandTotal %></h3>

<a href="checkout.jsp"><button>Place Order</button></a>
</div>

<%@ include file="userfooter.jsp" %>
