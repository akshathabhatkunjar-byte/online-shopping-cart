<%@ page import="java.sql.*" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>

<%
Connection con = ConnectionProvider.getConnection();
PreparedStatement ps = con.prepareStatement(
"update users set password=? where email=? and securityQuestion=? and answer=?"
);

ps.setString(1, request.getParameter("newPassword"));
ps.setString(2, request.getParameter("email"));
ps.setString(3, request.getParameter("securityQuestion"));
ps.setString(4, request.getParameter("answer"));

int i = ps.executeUpdate();
if(i>0)
    response.sendRedirect("login.jsp?msg=resetSuccess");
else
    response.sendRedirect("forgotPassword.jsp?msg=invalid");
%>
