
package in.com.gatepassentry.Controller;

import java.io.IOException;

import in.com.gatepassentry.dao.DBOperations;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/RegisterVisitor")
public class RegisterVisitor extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException, ServletException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("name") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String[] visitorNames = request.getParameterValues("visitorname");

        String mobile = request.getParameter("mobile");
        String purpose = request.getParameter("purpose");
        String vehiclenumber = request.getParameter("vehiclenumber");
        String email = request.getParameter("email");
        String address = request.getParameter("address");
        String persontomeet = request.getParameter("persontomeet");
        String flatnumber = request.getParameter("flatnumber");
        String visitortype = request.getParameter("visitortype");

        try {

            if (visitorNames == null || visitorNames.length == 0) {
                throw new Exception("Enter at least one visitor.");
            }

            if (mobile == null ||
                    !mobile.trim().matches("\\d{10,15}")) {
                throw new Exception("Enter a valid mobile number.");
            }

            for (String name : visitorNames) {

                if (name == null || name.trim().isEmpty()) {
                    throw new Exception("Visitor name cannot be empty.");
                }
            }

            if (persontomeet == null || persontomeet.trim().isEmpty()
                    || flatnumber == null || flatnumber.trim().isEmpty()) {
                throw new Exception("Resident name and flat number are required.");
            }

            if (purpose == null || purpose.trim().isEmpty()
                    || visitortype == null || visitortype.trim().isEmpty()) {
                throw new Exception("Select visitor type and purpose.");
            }

            DBOperations.registervisitors(
                    visitorNames,
                    mobile.trim(),
                    purpose,
                    vehiclenumber,
                    email,
                    address,
                    persontomeet,
                    flatnumber.trim(),
                    visitortype,
                    "SECURITY");

            session.setAttribute("success",
                    visitorNames.length +
                            " visitor(s) registered successfully. Waiting for resident approval.");

            response.sendRedirect(
                    request.getContextPath() + "/security/registerVisitor.jsp");

        } catch (Exception e) {

            e.printStackTrace();

            request.setAttribute("error", e.getMessage());

            request.getRequestDispatcher(
                    "/security/registerVisitor.jsp").forward(request, response);
        }
    }
}
