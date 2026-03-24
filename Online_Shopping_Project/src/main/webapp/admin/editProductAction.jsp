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
int id = Integer.parseInt(request.getParameter("id"));
String name = request.getParameter("name");
String category = request.getParameter("category");
int price = Integer.parseInt(request.getParameter("price"));
int stock = Integer.parseInt(request.getParameter("stock"));
String active = request.getParameter("active");

Connection con = ConnectionProvider.getConnection();
PreparedStatement ps = con.prepareStatement(
"update product set name=?,category=?,price=?,stock=?,active=? where id=?");

ps.setString(1, name);
ps.setString(2, category);
ps.setInt(3, price);
ps.setInt(4, stock);
ps.setString(5, active);
ps.setInt(6, id);
ps.executeUpdate();

response.sendRedirect("allproducts.jsp?msg=updated");
%>
