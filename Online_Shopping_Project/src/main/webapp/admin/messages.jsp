<%@ page import="java.sql.*" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>
<%@ include file="adminheader.jsp" %>

<h2>Messages Received</h2>

<table>
<tr>
<th>Email</th>
<th>Subject</th>
<th>Message</th>
<th>Date</th>
</tr>

<%
Connection con = ConnectionProvider.getConnection();
PreparedStatement ps = con.prepareStatement("SELECT * FROM message ORDER BY id DESC");
ResultSet rs = ps.executeQuery();

while(rs.next()){
%>
<tr>
<td><%= rs.getString("email") %></td>
<td><%= rs.getString("subject") %></td>
<td><%= rs.getString("message") %></td>
<td><%= rs.getDate("createddate") %></td>
</tr>
<% } %>

</table>

<%@ include file="adminfooter.jsp" %>
