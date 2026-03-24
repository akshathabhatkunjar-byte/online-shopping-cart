<%@ page import="java.sql.*" %>
<%@ page import="com.online.shopping.ConnectionProvider" %>

<%
String email = session.getAttribute("email").toString();
int id = Integer.parseInt(request.getParameter("id"));

Connection con = ConnectionProvider.getConnection();

// Get product price
PreparedStatement ps1 = con.prepareStatement(
    "select price from product where id=?"
);
ps1.setInt(1, id);
ResultSet rs = ps1.executeQuery();
rs.next();
int price = rs.getInt(1);

// Check if already in cart
PreparedStatement ps2 = con.prepareStatement(
    "select * from cart where email=? and productid=? and status is null"
);
ps2.setString(1, email);
ps2.setInt(2, id);
ResultSet rs2 = ps2.executeQuery();

if(rs2.next()){
    PreparedStatement ps3 = con.prepareStatement(
        "update cart set quantity=quantity+1, total=total+? where email=? and productid=? and status is null"
    );
    ps3.setInt(1, price);
    ps3.setString(2, email);
    ps3.setInt(3, id);
    ps3.executeUpdate();
} else {
    PreparedStatement ps4 = con.prepareStatement(
        "insert into cart(email,productid,quantity,price,total) values(?,?,?,?,?)"
    );
    ps4.setString(1, email);
    ps4.setInt(2, id);
    ps4.setInt(3, 1);
    ps4.setInt(4, price);
    ps4.setInt(5, price);
    ps4.executeUpdate();
}

response.sendRedirect("mycart.jsp");
%>
