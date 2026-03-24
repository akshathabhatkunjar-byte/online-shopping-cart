<%@ include file="adminheader.jsp" %>
<%
String admin = (String)session.getAttribute("admin");
if(admin == null){
    response.sendRedirect("../login.jsp");
    return;
}
%>


<h2 align="center">WELCOME ADMIN</h2>

<%@ include file="adminfooter.jsp" %>
