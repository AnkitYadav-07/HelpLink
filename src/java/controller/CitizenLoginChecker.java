package controller;

import dto.UserDTO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Citizen_LoginAuthenticator;
import utils.PasswordHasher;

@WebServlet(name = "CitizenLoginChecker", urlPatterns = {"/CitizenLoginChecker"})
public class CitizenLoginChecker extends HttpServlet
{
    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        response.sendRedirect("login_citizen.jsp");
    }
    
    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String hashedpassword = PasswordHasher.hashPassword(password);
        

        UserDTO user =new UserDTO();
        user.setEmail(email);
        user.setPassword(hashedpassword);
        
        
        Citizen_LoginAuthenticator Authenticator = new Citizen_LoginAuthenticator();
        String Citizen_id = Authenticator.isLogin(user);
        
        if(Citizen_id!=null)
        {
            HttpSession session = request.getSession(true);
            session.setAttribute("email",email);
            session.setAttribute("citizen_id",Citizen_id);
            response.sendRedirect("citizen_dashboard.jsp");
        }
        else
        {
            response.sendRedirect("login_citizen.jsp");
        }
    }
}