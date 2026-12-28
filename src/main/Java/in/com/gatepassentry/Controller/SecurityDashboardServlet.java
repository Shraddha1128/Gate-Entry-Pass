package in.com.gatepassentry.Controller;

import java.io.IOException;

import in.com.gatepassentry.dao.DBOperations;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/SecurityDashboard")
public class SecurityDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        HttpSession session = request.getSession(false);

        // must be logged in as a guard (login page is login.html)
        if (session == null
                || session.getAttribute("name") == null
                || !"SECURITY_GUARD".equals(session.getAttribute("role"))) {
            response.sendRedirect(request.getContextPath() + "/login.html");
            return;
        }

        try {
            request.setAttribute("totalCount", DBOperations.totalNumberofvisitors());
            request.setAttribute("todayVisitors", DBOperations.totalNumberofvisitorstodays());
            request.setAttribute("pendingRequests", DBOperations.totalNumberofvisitorsPending());
            request.setAttribute("approvedRequests", DBOperations.totalNumberofvisitorsapprovedToday());

            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate, max-age=0");
            response.setHeader("Pragma", "no-cache");
            response.setDateHeader("Expires", 0);

            request.getRequestDispatcher("/securitydashbaord.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("Unable to load security dashboard.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        doGet(request, response);
    }
}