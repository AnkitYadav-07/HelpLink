package controller;

import dto.NGOdto;
import java.io.IOException;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.NGO_RegistrationAuthenticator;
import utils.PasswordHasher;

@WebServlet(name = "NGORegistrationChecker", urlPatterns = {"/NGORegistrationChecker"})
public class NGORegistrationChecker extends HttpServlet
{
    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        response.sendRedirect("registration_ngo.jsp");
    }
    
     @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        try {
            String name = request.getParameter("ngoname");
            String email = request.getParameter("ngoemail");
            String location = request.getParameter("ngolocation");
            String reg_number = request.getParameter("regnumber");
            String number = request.getParameter("ngocontact");
            String headname = request.getParameter("headname");
            String password = PasswordHasher.hashPassword(request.getParameter("ngopassword"));
            String domain = request.getParameter("domain");
            
            NGOdto ngo = new NGOdto();
            ngo.setEmail(email);
            ngo.setHeadname(headname);
            ngo.setNumber(number);
            ngo.setName(name);
            ngo.setPassword(password);
            ngo.setReg_number(reg_number);
            ngo.setLocation(location);
            ngo.setDomain(domain);
            
            NGO_RegistrationAuthenticator reg = new NGO_RegistrationAuthenticator();
            boolean res = reg.isRegister(ngo);
            
            if(res)
            {
                response.sendRedirect("login_ngo.jsp");
            }
            else
            {
                response.sendRedirect("registration_ngo.jsp");
            }
        } catch (SQLException ex) {
            Logger.getLogger(NGORegistrationChecker.class.getName()).log(Level.SEVERE, null, ex);
        }
        
    }
}