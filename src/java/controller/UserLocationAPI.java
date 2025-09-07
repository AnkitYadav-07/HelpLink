package controller;

import dto.UserDTO;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.*;
import java.sql.SQLException;
import model.Citizen_Location;

@WebServlet("/api/location") // ✅ Registers this servlet to respond to POST requests at /api/location
public class UserLocationAPI extends HttpServlet {

    // ✅ Handles POST request from the frontend (fetch API)
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {

        try {
            // ✅ Retrieve latitude and longitude from the request body
            double lat = Double.parseDouble(request.getParameter("latitude"));   // e.g., 22.7196
            double lon = Double.parseDouble(request.getParameter("longitude"));  // e.g., 75.8577

            // ✅ Get the current user's session object
            HttpSession session = request.getSession();
            String citizen_id = (String) session.getAttribute("citizen_id");
            // ✅ Store the location values in the session so other servlets can use them later
            session.setAttribute("user_latitude", lat);
            session.setAttribute("user_longitude", lon);
            UserDTO user = new UserDTO();
            user.setLatitude(lat);
            user.setLongitude(lon);
            user.setCitizen_id(citizen_id);
            Citizen_Location loc = new Citizen_Location();
            boolean location = loc.getLocation(user);
            
            if(location)
            {
                System.out.println("Location Recieved");
            }
// ✅ Send a success message back to the frontend
            response.getWriter().write("Location received and saved.");
        } catch (SQLException e)
        {
            System.out.println(e);
        }
    }
}