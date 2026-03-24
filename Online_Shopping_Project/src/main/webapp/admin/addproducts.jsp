<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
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
    <h2>Add New Product</h2>

    <form action="addProductAction.jsp" method="post">

        <label>Product Name</label><br>
        <input type="text" name="name" required><br><br>

        <label>Category</label><br>
        <input type="text" name="category" required><br><br>

        <label>Price</label><br>
        <input type="number" name="price" required><br><br>

        <label>Stock</label><br>
        <input type="number" name="stock" required><br><br>

        <label>Active</label><br>
        <select name="active">
            <option value="yes">Yes</option>
            <option value="no">No</option>
        </select><br><br>

        <button type="submit">Add Product</button>

    </form>

    <!-- Success / Error Message -->
    <%
        String msg = request.getParameter("msg");
        if ("done".equals(msg)) {
    %>
        <p style="color:green; text-align:center;">Product Added Successfully!</p>
    <% } else if ("error".equals(msg)) { %>
        <p style="color:red; text-align:center;">Something went wrong!</p>
    <% } %>

</div>

<%@ include file="adminfooter.jsp" %>
