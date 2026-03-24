<form action="orderAction.jsp" method="post" class="container">
<h2>Order Details</h2>

Address: <input type="text" name="address" required><br><br>
City: <input type="text" name="city" required><br><br>
State: <input type="text" name="state" required><br><br>
Country: <input type="text" name="country" required><br><br>
Mobile: <input type="text" name="mobnum" required><br><br>

Payment Method:
<select name="payment">
<option>COD</option>
<option>UPI</option>
<option>Card</option>
</select><br><br>

Transaction Id: <input type="text" name="tid"><br><br>

<button>Confirm Order</button>
</form>
