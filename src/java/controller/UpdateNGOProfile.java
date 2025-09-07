package controller;

import dto.NGOdto;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.Update_Model;

@WebServlet(name = "UpdateNGOProfile", urlPatterns = {"/UpdateNGOProfile"})
public class UpdateNGOProfile extends HttpServlet
{
    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        response.sendRedirect("login_citizen.jsp");
    }
    
    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        try {
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String number = request.getParameter("number");
            String location = request.getParameter("location");
            String headname = request.getParameter("headname");
            String domain = request.getParameter("domain");
            
            HttpSession session = request.getSession();
            Integer ngo_id = (Integer)session.getAttribute("ngo_id");
                                      
            NGOdto ngo = new NGOdto();
            ngo.setHeadname(headname);
            ngo.setDomain(domain);
            ngo.setName(name);
            ngo.setEmail(email);
            ngo.setLocation(location);
            ngo.setNumber(number);
            ngo.setNgo_id(ngo_id);
            
            Update_Model update = new Update_Model();
            boolean updated = update.UpdateNGO(ngo);
            
            if(updated)
            {
                session.setAttribute("updateSuccess", true);
                response.sendRedirect(request.getHeader("referer"));
            }
            else
            {
                response.sendRedirect("citizen_profile_update.jsp");
            }
        }
        catch (SQLException e)
        {
            System.out.println(e);
        }
    }
}