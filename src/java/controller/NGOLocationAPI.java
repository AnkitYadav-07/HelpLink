package controller;

import dto.NGOdto;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.*;
import model.NGO_Location;

@WebServlet("/api/location1") // ✅ Registers this servlet to respond to POST requests at /api/location
public class NGOLocationAPI extends HttpServlet {

    // ✅ Handles POST request from the frontend (fetch API)
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {

        // ✅ Retrieve latitude and longitude from the request body
        String lat = request.getParameter("latitude");   // e.g., 22.7196
        String lon = request.getParameter("longitude");  // e.g., 75.8577
        // ✅ Get the current user's session object
        HttpSession session = request.getSession();
        String reg_number = (String) session.getAttribute("reg_number");
        // ✅ Store the location values in the session so other servlets can use them later
        session.setAttribute("user_latitude", lat);
        session.setAttribute("user_longitude", lon);
        NGOdto ngo = new NGOdto();
        ngo.setLatitude(lat);
        ngo.setLongitude(lon);
        ngo.setReg_number(reg_number);
        NGO_Location loc = new NGO_Location();
        boolean location = loc.getLocation(ngo);
        if(location)
        {
            System.out.println("Location Recieved");
        }
        // ✅ Send a success message back to the frontend
        response.getWriter().write("Location received and saved.");
    }
}