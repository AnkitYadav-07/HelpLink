package controller;

import dto.NGOdto;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.NGO_LoginAuthenticator;
import utils.PasswordHasher;

@WebServlet(name = "NGOLoginChecker", urlPatterns = {"/NGOLoginChecker"})
public class NGOLoginChecker extends HttpServlet
{
    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        response.sendRedirect("login_ngo.jsp");
    }
    
    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        String reg_number = request.getParameter("reg_number");
        String password = request.getParameter("password");
        String hashedPassword = PasswordHasher.hashPassword(password);

        NGOdto ngo = new NGOdto();
        ngo.setReg_number(reg_number);
        ngo.setPassword(hashedPassword);
        
        NGO_LoginAuthenticator Authenticator = new NGO_LoginAuthenticator();
        int Login = Authenticator.isLogin(ngo);
        
        if(Login!=0)
        {
            HttpSession session = request.getSession(true);
            session.setAttribute("reg_number" , reg_number);
            session.setAttribute("ngo_id", Login);
            response.sendRedirect("ngo_dashboard.jsp");
        }
        else
        {
            response.sendRedirect("login_ngo.jsp");
        }
    }
}