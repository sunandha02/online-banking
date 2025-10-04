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
    <title>Dashboard - Online Banking</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header><h1>Welcome, <%= user %> 👋</h1></header>
    <section class="container">
        <a href="deposit.jsp" class="btn">Deposit</a>
        <a href="withdraw.jsp" class="btn">Withdraw</a>
        <a href="balance.jsp" class="btn">Check Balance</a>
        <a href="LogoutServlet" class="btn">Logout</a>
    </section>
</body>
</html>

