<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, javax.servlet.http.*" %>
<!DOCTYPE html>
<html>
<head>
<title>Payment Mode</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">
<%
String title = request.getParameter("title");
String lang = request.getParameter("language");
String date = request.getParameter("date");
String time = request.getParameter("time");
String seats = request.getParameter("seats");
String total = request.getParameter("total");
String theater = request.getParameter("theater");
String city = request.getParameter("city");

HttpSession session1 = request.getSession();
String username = (String) session1.getAttribute("username");
String email = (String) session1.getAttribute("email");

if(username == null) username = "Guest";
if(email == null) email = "Not Available";

Connection con = null;
PreparedStatement ps = null;

try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/mtbsystem", "root", "Pooja@123"
    );

    String sql = "INSERT INTO booking_details VALUES (NULL,?,?,?,?,?,?,?,?,?,?)";
    ps = con.prepareStatement(sql);

    ps.setString(1, username);
    ps.setString(2, email);
    ps.setString(3, title);
    ps.setString(4, lang);
    ps.setString(5, date);
    ps.setString(6, time);
    ps.setString(7, seats);
    ps.setString(8, theater);
    ps.setString(9, city);
    ps.setInt(10, Integer.parseInt(total));

    ps.executeUpdate();

} catch(Exception e){
    out.println("DB Error: " + e.getMessage());
}
%>
<div class="container mt-5">
    <div class="card shadow p-4">
        <h3 class="text-center text-danger mb-3">Select Payment Method</h3>
        <h5 class="text-center">Movie: <%= title %></h5>
        <h5 class="text-center"> <%= theater %>, <%= city %></h5>
        <h5 class="text-center text-success">Total: ₹<%= total %></h5>
        <hr>
        <form action="success.jsp">
            <input type="hidden" name="title" value="<%= title %>">
            <input type="hidden" name="total" value="<%= total %>">
            <div class="form-check mb-3">
                <input class="form-check-input" type="radio" name="payment" value="UPI" required>
                <label class="form-check-label">💳 UPI</label>
            </div>
            <div class="form-check mb-3">
                <input class="form-check-input" type="radio" name="payment" value="Card">
                <label class="form-check-label">💳 Credit / Debit Card</label>
            </div>
            <div class="form-check mb-3">
                <input class="form-check-input" type="radio" name="payment" value="NetBanking">
                <label class="form-check-label">🏦 Net Banking</label>
            </div>
            <div class="form-check mb-3">
                <input class="form-check-input" type="radio" name="payment" value="Cash">
                <label class="form-check-label">💵 Cash on Counter</label>
            </div>
            <div class="text-center mt-4">
                <button type="submit" class="btn btn-success px-4">
                    Proceed
                </button>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
</body>
</html>