<%@ page import="java.sql.*" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>

<%
String admin = (String) session.getAttribute("admin");
if (admin == null) {
    response.sendRedirect("../login.jsp");
    return;
}

String email = request.getParameter("email");
String pidStr = request.getParameter("id");

if (email == null || pidStr == null) {
    out.println("Invalid request");
    return;
}

int pid = Integer.parseInt(pidStr);

Connection con = ConnectionProvider.getConnection();
PreparedStatement ps = con.prepareStatement(
    "update cart set status='accepted', deliverydate=DATE_ADD(CURDATE(), INTERVAL 7 DAY) where email=? and productid=?"
);

ps.setString(1, email);
ps.setInt(2, pid);

ps.executeUpdate();

response.sendRedirect("orders.jsp");
%>
