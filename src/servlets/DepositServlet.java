package servlets;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class DepositServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("user");
        double amount = Double.parseDouble(request.getParameter("amount"));

        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement("UPDATE users SET balance = balance + ? WHERE email = ?");
            ps.setDouble(1, amount);
            ps.setString(2, email);
            ps.executeUpdate();

            ps.close();
            conn.close();

            response.sendRedirect("balance.jsp");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

