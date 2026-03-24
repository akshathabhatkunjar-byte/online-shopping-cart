<%@ page import="java.sql.*" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>

<%
session.setAttribute("admin","true");

String email = request.getParameter("email");
String password = request.getParameter("password");

if(email.equals("admin@gmail.com") && password.equals("admin123")){
    session.setAttribute("email", email);
    response.sendRedirect("admin/adminhome.jsp");
} else {
    Connection con = ConnectionProvider.getConnection();
    PreparedStatement ps = con.prepareStatement(
        "select * from users where email=? and password=?"
    );
    ps.setString(1, email);
    ps.setString(2, password);

    ResultSet rs = ps.executeQuery();
    if(rs.next()){
        session.setAttribute("email", email);
        response.sendRedirect("user/home.jsp");
    } else {
        response.sendRedirect("login.jsp?msg=invalid");
    }
}
%>
