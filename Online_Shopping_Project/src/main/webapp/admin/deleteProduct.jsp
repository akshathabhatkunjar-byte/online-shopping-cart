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
Connection con = ConnectionProvider.getConnection();
PreparedStatement ps = con.prepareStatement("delete from product where id=?");
ps.setInt(1, id);
ps.executeUpdate();

response.sendRedirect("allproducts.jsp");
%>
