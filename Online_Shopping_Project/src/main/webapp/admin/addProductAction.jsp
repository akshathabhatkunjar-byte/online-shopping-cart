<%@ page import="java.sql.*" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>
<%
String admin = (String)session.getAttribute("admin");
if(admin == null){
    response.sendRedirect("../login.jsp");
    return;
}
%>


<%
String name = request.getParameter("name");
String category = request.getParameter("category");
int price = Integer.parseInt(request.getParameter("price"));
int stock = Integer.parseInt(request.getParameter("stock"));
String active = request.getParameter("active");

try {
    Connection con = ConnectionProvider.getConnection();
    PreparedStatement ps = con.prepareStatement(
        "insert into product(name,category,price,active,stock) values(?,?,?,?,?)"
    );
    ps.setString(1, name);
    ps.setString(2, category);
    ps.setInt(3, price);
    ps.setString(4, active);
    ps.setInt(5, stock);

    ps.executeUpdate();
    response.sendRedirect("addproducts.jsp?msg=done");
} catch (Exception e) {
    e.printStackTrace();
    response.sendRedirect("addproducts.jsp?msg=error");
}
%>
