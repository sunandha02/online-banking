<%@ page import="javax.servlet.http.*,javax.servlet.*" %>
<%
    String user = (String) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.html");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Withdraw Money</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header><h1>Withdraw Funds</h1></header>

    <form action="WithdrawServlet" method="post" class="form">
        <input type="number" name="amount" placeholder="Enter Amount" required min="1"><br>
        <button type="submit" class="btn">Withdraw</button>
    </form>

    <a href="dashboard.jsp" class="btn">⬅ Back to Dashboard</a>
</body>
</html>

