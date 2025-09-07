package controller;

import dto.UserDTO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Citizen_RegistrationAuthenticator;
import utils.PasswordHasher;

@WebServlet(name = "CitizenRegistrationChecker", urlPatterns = {"/CitizenRegistrationChecker"})
public class CitizenRegistrationChecker extends HttpServlet {

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("registration_citizen.jsp");
    }

    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("cname");
        String age = request.getParameter("cage");
        String email = request.getParameter("cemail");
        String password = PasswordHasher.hashPassword(request.getParameter("cpassword"));
        String number = request.getParameter("ccontact");
        String location = request.getParameter("clocation");

        UserDTO user = new UserDTO();
        user.setEmail(email);
        user.setAge(age);
        user.setPassword(password);
        user.setNumber(number);
        user.setLocation(location);
        user.setName(name);

        Citizen_RegistrationAuthenticator Reg = new Citizen_RegistrationAuthenticator();
        boolean res = Reg.isRegister(user);

        if (res) {
            request.setAttribute("popupMessage", "Registration Successful");
            request.setAttribute("popupType", "success");
            request.getRequestDispatcher("login_citizen.jsp").forward(request, response);
        } else {
            request.setAttribute("popupMessage", "User already exists!");
            request.setAttribute("popupType", "error");
            request.getRequestDispatcher("registration_citizen.jsp").forward(request, response);

        }
    }
}