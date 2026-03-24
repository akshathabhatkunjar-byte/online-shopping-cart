<%@ page import="java.sql.*" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>

<%
String email = session.getAttribute("email").toString();
int pid = Integer.parseInt(request.getParameter("pid"));

Connection con = ConnectionProvider.getConnection();

// get product price
PreparedStatement ps1 = con.prepareStatement(
    "select price from product where id=?"
);
ps1.setInt(1, pid);
ResultSet rs = ps1.executeQuery();
rs.next();
int price = rs.getInt(1);

// update cart
PreparedStatement ps2 = con.prepareStatement(
    "update cart set quantity=quantity+1, total=total+? where email=? and productid=? and status is null"
);
ps2.setInt(1, price);
ps2.setString(2, email);
ps2.setInt(3, pid);
ps2.executeUpdate();

response.sendRedirect("mycart.jsp");
%>
