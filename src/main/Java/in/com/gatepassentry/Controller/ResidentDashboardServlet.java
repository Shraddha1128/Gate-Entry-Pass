package in.com.gatepassentry.Controller;

import java.io.IOException;

import in.com.gatepassentry.dao.ResidentDAO;
import in.com.gatepassentry.dao.ResidentStatsDAO;

import in.com.gatepassentry.model.Resident;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ResidentDashboard")
public class ResidentDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ResidentAuthFilter has already checked login, role and profile
        HttpSession session = request.getSession(false);
        String email = (String) session.getAttribute("email");

        Resident resident = new ResidentDAO().findByEmail(email);
        if (resident == null || !resident.isProfileCompleted()) {
            response.sendRedirect(request.getContextPath() + "/CompleteProfile");
            return;
        }

        ResidentStatsDAO stats = new ResidentStatsDAO();
        String flat = resident.getFlatNumber();

        request.setAttribute("resident", resident);
        request.setAttribute("totalVisitors", stats.total(flat));
        request.setAttribute("todayVisitors", stats.today(flat));
        request.setAttribute("pendingRequests", stats.pending(flat));
        request.setAttribute("approvedRequests", stats.approved(flat));

        request.getRequestDispatcher("/residentDashboard.jsp").forward(request, response);
    }
}