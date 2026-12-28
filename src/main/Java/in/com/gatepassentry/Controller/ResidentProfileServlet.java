package in.com.gatepassentry.Controller;
import java.io.IOException;
import in.com.gatepassentry.dao.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/ResidentProfile")
public class ResidentProfileServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = (String) request.getSession(false).getAttribute("email");
        request.setAttribute("resident", new ResidentDAO().findByEmail(email));
        request.getRequestDispatcher("/residentProfile.jsp").forward(request, response);
    }
}
