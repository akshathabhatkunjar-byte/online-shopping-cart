<%@ page import="java.sql.*" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>

<%
String email = session.getAttribute("email").toString();
int pid = Integer.parseInt(request.getParameter("pid"));

Connection con = ConnectionProvider.getConnection();

// check quantity
PreparedStatement ps1 = con.prepareStatement(
    "select quantity,price from cart where email=? and productid=? and status is null"
);
ps1.setString(1, email);
ps1.setInt(2, pid);
ResultSet rs = ps1.executeQuery();
rs.next();

int qty = rs.getInt("quantity");
int price = rs.getInt("price");

if(qty > 1){
    PreparedStatement ps2 = con.prepareStatement(
        "update cart set quantity=quantity-1, total=total-? where email=? and productid=?"
    );
    ps2.setInt(1, price);
    ps2.setString(2, email);
    ps2.setInt(3, pid);
    ps2.executeUpdate();
} else {
    PreparedStatement ps3 = con.prepareStatement(
        "delete from cart where email=? and productid=?"
    );
    ps3.setString(1, email);
    ps3.setInt(2, pid);
    ps3.executeUpdate();
}

response.sendRedirect("mycart.jsp");
%>
