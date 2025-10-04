<%@ page import="java.sql.*,javax.servlet.http.*,javax.servlet.*" %>
<%@ page import="servlets.DBConnection" %>
<%
    String user = (String) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.html");
        return;
    }

    double balance = 0.0;

    try {
        Connection conn = DBConnection.getConnection();
        PreparedStatement ps = conn.prepareStatement("SELECT balance FROM users WHERE email = ?");
        ps.setString(1, user);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            balance = rs.getDouble("balance");
        }

        rs.close();
        ps.close();
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Account Balance</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header><h1>Your Current Balance</h1></header>

    <section class="container">
        <h2>💰 ₹ <%= balance %></h2>
        <a href="dashboard.jsp" class="btn">⬅ Back to Dashboard</a>
    </section>
</body>
</html>

