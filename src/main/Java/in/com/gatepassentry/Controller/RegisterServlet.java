package in.com.gatepassentry.Controller;

import java.io.IOException;
// import in.com.gatepassentry.dao.*;
import in.com.gatepassentry.dao.DBOperations;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/** Public sign-up. It only creates RESIDENT accounts; admins and guards are created by an admin. */
@WebServlet("/Register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String ctx = request.getContextPath();
        String name = trim(request.getParameter("name"));
        String email = trim(request.getParameter("email")).toLowerCase();
        String password = request.getParameter("password");
        String confirm = request.getParameter("confirmpassword");

        if (name.isEmpty() || !email.matches("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$")) {
            response.sendRedirect(ctx + "/register.html?error=invalid");
            return;
        }
        if (password == null || password.length() < 8) {
            response.sendRedirect(ctx + "/register.html?error=weak");
            return;
        }
        if (!password.equals(confirm)) {
            response.sendRedirect(ctx + "/register.html?error=mismatch");
            return;
        }

        try {
            if (DBOperations.emailExists(email)) {
                response.sendRedirect(ctx + "/register.html?error=exists");
                return;
            }
            DBOperations.Register(name, email, "RESIDENT", password);
            response.sendRedirect(ctx + "/login.html?registered=1");
        } catch (Exception ex) {
            ex.printStackTrace();
            response.sendRedirect(ctx + "/register.html?error=server");
        }
    }

    private static String trim(String s) {
        return s == null ? "" : s.trim();
    }
}