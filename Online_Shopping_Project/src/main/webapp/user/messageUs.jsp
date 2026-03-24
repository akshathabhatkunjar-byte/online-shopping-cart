<%@ include file="userheader.jsp" %>

<div class="container">
<h2>Message Us</h2>

<form action="messageUsAction.jsp" method="post">
    <input type="text" name="subject" placeholder="Subject" required>
    <textarea name="message" placeholder="Write your message" required></textarea>
    <button type="submit">Send Message</button>
</form>
</div>

<%@ include file="userfooter.jsp" %>
