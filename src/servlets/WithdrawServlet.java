package servlets;
import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class WithdrawServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("user");
        double amount = Double.parseDouble(request.getParameter("amount"));

        try {
            Connection conn = DBConnection.getConnection();

            // Get current balance
            PreparedStatement ps1 = conn.prepareStatement("SELECT balance FROM users WHERE email = ?");
            ps1.setString(1, email);
            ResultSet rs = ps1.executeQuery();

            if (rs.next()) {
                double balance = rs.getDouble("balance");

                if (balance >= amount) {
                    PreparedStatement ps2 = conn.prepareStatement("UPDATE users SET balance = balance - ? WHERE email = ?");
                    ps2.setDouble(1, amount);
                    ps2.setString(2, email);
                    ps2.executeUpdate();
                    ps2.close();
                    response.sendRedirect("balance.jsp");
                } else {
                    response.getWriter().println("<h3>Insufficient Balance!</h3>");
                }
            }

            rs.close();
            ps1.close();
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

