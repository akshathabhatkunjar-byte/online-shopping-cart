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

<div class="container">
    <h2>All Products</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Category</th>
            <th>Price</th>
            <th>Stock</th>
            <th>Active</th>
            <th>Edit</th>
            <th>Delete</th>
            
        </tr>

        <%
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            try {
                con = ConnectionProvider.getConnection();
                ps = con.prepareStatement("SELECT * FROM product");
                rs = ps.executeQuery();

                while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("category") %></td>
            <td>Rs. <%= rs.getInt("price") %></td>
          <td>
<%
int stock = rs.getInt("stock");
if(stock <= 5){
%>
    <span style="color:red;font-weight:bold;">
        <%= stock %> (Low)
    </span>
<%
}else{
%>
    <%= stock %>
<%
}
%>
</td>


            <td><%= rs.getString("active") %></td>
           <td>
    <a href="editproducts.jsp?id=<%=rs.getInt("id")%>" class="btn-edit">Edit</a>
</td>


            <td>
    <a href="deleteProduct.jsp?id=<%=rs.getInt("id")%>"
       onclick="return confirm('Are you sure you want to delete this product?');"
       class="btn-delete">Delete</a>
</td>

            
        </tr>
        <%
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>

    </table>

    <!-- Optional message display -->
    <%
        String msg = request.getParameter("msg");
        if ("updated".equals(msg)) {
    %>
        <p style="color:green; text-align:center;">Product Updated Successfully!</p>
    <% } %>

</div>

<%@ include file="adminfooter.jsp" %>
