<%@ page import="java.sql.*" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>
<%@ include file="userheader.jsp" %>

<%
String email = session.getAttribute("email").toString();
Connection con = ConnectionProvider.getConnection();
PreparedStatement ps = con.prepareStatement(
    "SELECT mobnum,address,city,state,country FROM users WHERE email=?"
);
ps.setString(1, email);
ResultSet rs = ps.executeQuery();
rs.next();
%>

<div class="container">
<h2 style="text-align:center;">Change Details</h2>

<form action="changeDetailsAction.jsp" method="post">
<table class="form-table">
<tr>
    <td>Mobile Number</td>
    <td><input type="text" name="mobnum" value="<%= rs.getString("mobnum") %>" required></td>
</tr>

<tr>
    <td>Address</td>
    <td><input type="text" name="address" value="<%= rs.getString("address") %>" required></td>
</tr>

<tr>
    <td>City</td>
    <td><input type="text" name="city" value="<%= rs.getString("city") %>" required></td>
</tr>

<tr>
    <td>State</td>
    <td><input type="text" name="state" value="<%= rs.getString("state") %>" required></td>
</tr>

<tr>
    <td>Country</td>
    <td><input type="text" name="country" value="<%= rs.getString("country") %>" required></td>
</tr>

<tr>
    <td colspan="2" style="text-align:center;">
        <button type="submit" class="btn">Update</button>
    </td>
</tr>
</table>
</form>
</div>

<%@ include file="userfooter.jsp" %>
