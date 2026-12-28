package in.com.gatepassentry.Controller;

import java.io.IOException;

import in.com.gatepassentry.dao.ResidentDAO;
import in.com.gatepassentry.model.Resident;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CompleteProfile")
public class CompleteProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = (String) request.getSession(false).getAttribute("email");
        request.setAttribute("resident", new ResidentDAO().findByEmail(email));
        request.getRequestDispatcher("/completeProfile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        String email = (String) session.getAttribute("email");

        String flat = trim(request.getParameter("flatnumber")).toUpperCase();
        String mobile = trim(request.getParameter("mobile"));
        String family = trim(request.getParameter("familymembers"));
        String vehicle = trim(request.getParameter("vehiclenumber")).toUpperCase();
        String emergency = trim(request.getParameter("emergencycontact"));

        ResidentDAO dao = new ResidentDAO();
        Resident r = dao.findByEmail(email);

        // keep what the user typed so the form can be shown again on error
        r.setFlatNumber(flat);
        r.setMobile(mobile);
        r.setVehicleNumber(vehicle.isEmpty() ? null : vehicle);
        r.setEmergencyContact(emergency);

        String error = null;
        Integer members = null;
        try {
            members = Integer.valueOf(family);
            r.setFamilyMembers(members);
        } catch (NumberFormatException e) {
            error = "Enter the number of family members as a whole number.";
        }

        if (error == null && !flat.matches("[A-Z0-9\\-/]{1,20}")) {
            error = "Flat number can use letters, digits, - and / only (for example A-101).";
        } else if (error == null && (members < 1 || members > 20)) {
            error = "Family members must be between 1 and 20.";
        } else if (error == null && !mobile.matches("[6-9][0-9]{9}")) {
            error = "Enter a valid 10-digit mobile number.";
        } else if (error == null && !emergency.matches("[6-9][0-9]{9}")) {
            error = "Enter a valid 10-digit emergency contact number.";
        } else if (error == null && !vehicle.isEmpty() && !vehicle.matches("[A-Z0-9 \\-]{4,20}")) {
            error = "Vehicle number looks invalid (for example TS09AB1234).";
        } else if (error == null && dao.flatTakenByOther(flat, email)) {
            error = "Flat " + flat + " is already registered to another resident.";
        }

        if (error != null) {
            request.setAttribute("error", error);
            request.setAttribute("resident", r);
            request.getRequestDispatcher("/completeProfile.jsp").forward(request, response);
            return;
        }

        r.setProfileCompleted(true);
        dao.update(r);

        session.setAttribute("profileComplete", true);
        session.setAttribute("flatnumber", flat);

        response.sendRedirect(request.getContextPath() + "/ResidentDashboard");
    }

    private static String trim(String s) {
        return s == null ? "" : s.trim();
    }
}