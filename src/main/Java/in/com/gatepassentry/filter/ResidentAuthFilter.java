package in.com.gatepassentry.filter;

import java.io.IOException;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;

/**
 * Guards every resident page:
 *  1. must be logged in as RESIDENT
 *  2. profile must be complete (except on /CompleteProfile itself)
 * Add each new resident servlet URL to urlPatterns.
 */
@WebFilter(urlPatterns = {
        "/ResidentDashboard", "/CompleteProfile",
        "/MyVisitors", "/ResidentApprovals", "/ResidentPendingVisitors",
        "/ResidentVisitorHistory", "/ResidentInsideVisitors", "/ResidentProfile",
        "/ChangePassword"
})
public class ResidentAuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;
        String ctx = request.getContextPath();

        HttpSession session = request.getSession(false);
        boolean loggedIn = session != null
                && session.getAttribute("name") != null
                && "RESIDENT".equals(session.getAttribute("role"));

        if (!loggedIn) {
            response.sendRedirect(ctx + "/login.html");
            return;
        }

        boolean complete = Boolean.TRUE.equals(session.getAttribute("profileComplete"));
        boolean onProfilePage = "/CompleteProfile".equals(request.getServletPath());

        if (!complete && !onProfilePage) {
            response.sendRedirect(ctx + "/CompleteProfile");
            return;
        }

        // keep logged-in pages out of the browser cache (back button after logout)
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate, max-age=0");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);
        chain.doFilter(req, res);
    }
}