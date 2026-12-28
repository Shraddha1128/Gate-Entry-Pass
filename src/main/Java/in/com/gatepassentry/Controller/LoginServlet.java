package in.com.gatepassentry.Controller;

import java.io.IOException;

import in.com.gatepassentry.dao.DBOperations;
import in.com.gatepassentry.dao.ResidentDAO;
import in.com.gatepassentry.model.Resident;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String ctx = request.getContextPath();
        String email = request.getParameter("email") == null ? "" : request.getParameter("email").trim().toLowerCase();
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        if (email.isEmpty() || password == null || role == null) {
            response.sendRedirect(ctx + "/login.html?error=1");
            return;
        }

        try {
            String name = DBOperations.Login(email, role, password);

            if (name == null) {
                response.sendRedirect(ctx + "/login.html?error=1");
                return;
            }

            // new session on every login (prevents session fixation)
            HttpSession old = request.getSession(false);
            if (old != null) old.invalidate();
            HttpSession session = request.getSession(true);

            session.setAttribute("name", name);
            session.setAttribute("email", email);
            session.setAttribute("role", role);

            switch (role) {
                case "ADMIN":
                    response.sendRedirect(ctx + "/adminDashboard.jsp");
                    break;

                case "RESIDENT":
                    Resident r = new ResidentDAO().findOrCreate(name, email);
                    session.setAttribute("profileComplete", r.isProfileCompleted());
                    if (r.isProfileCompleted()) {
                        session.setAttribute("flatnumber", r.getFlatNumber());
                    }
                    response.sendRedirect(ctx + "/ResidentDashboard");
                    break;

                case "SECURITY_GUARD":
                    response.sendRedirect(ctx + "/SecurityDashboard");
                    break;

                default:
                    session.invalidate();
                    response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid role");
            }

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Login failed", e);
        }
    }
}