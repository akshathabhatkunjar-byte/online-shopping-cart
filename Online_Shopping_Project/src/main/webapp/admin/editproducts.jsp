<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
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
String idStr = request.getParameter("id");

if (idStr == null) {
    response.sendRedirect("allproducts.jsp?msg=invalidId");
    return;
}

int id = Integer.parseInt(idStr);

Connection con = ConnectionProvider.getConnection();
PreparedStatement ps = con.prepareStatement("select * from product where id=?");
ps.setInt(1, id);
ResultSet rs = ps.executeQuery();

if (!rs.next()) {
    response.sendRedirect("allproducts.jsp?msg=productNotFound");
    return;
}
%>

<div class="container">
<h2>Edit Product</h2>

<form action="editProductAction.jsp" method="post">
<input type="hidden" name="id" value="<%= id %>">

Name:<br>
<input type="text" name="name" value="<%= rs.getString("name") %>" required><br><br>

Category:<br>
<input type="text" name="category" value="<%= rs.getString("category") %>" required><br><br>

Price:<br>
<input type="number" name="price" value="<%= rs.getInt("price") %>" required><br><br>

Stock:<br>
<input type="number" name="stock" value="<%= rs.getInt("stock") %>" required><br><br>

Active:<br>
<select name="active">
  <option value="yes" <%= rs.getString("active").equals("yes")?"selected":"" %>>Yes</option>
  <option value="no" <%= rs.getString("active").equals("no")?"selected":"" %>>No</option>
</select><br><br>

<button type="submit">Update Product</button>
</form>
</div>

<%@ include file="adminfooter.jsp" %>
