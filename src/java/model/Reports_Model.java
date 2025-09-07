package model;

import dao.NgoDAO;
import db.DBConnector;
import dto.NGOdto;
import dto.ReportsDTO;
import dto.UserDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class Reports_Model {

    public boolean isReported(ReportsDTO rep, UserDTO user) throws SQLException {
        String name = user.getName();
        String number = user.getNumber();
        String citizen_id = user.getCitizen_id();
        String type = rep.getType();
        String description = rep.getDescription();
        String image = rep.getImage();
        String location = rep.getLocation();
        double latitude = user.getLatitude();
        double longitude = user.getLongitude();
        
        NgoDAO ngoDAO = new NgoDAO();
        NGOdto nearestNGO = ngoDAO.getNearestNGO(latitude, longitude, type);
        String id = nearestNGO.getReg_number(); // make sure this is not null

        try {
            Connection con = DBConnector.getConnection();
            String query = "INSERT INTO reports (name , number , citizen_id , type , description , image , location , latitude , longitude , ngo_id)VALUES(?,?,?,?,?,?,?,?,?,?)";
            PreparedStatement pst = con.prepareStatement(query);
            pst.setString(1, name);
            pst.setString(2, number);
            pst.setString(3, citizen_id);
            pst.setString(4, type);
            pst.setString(5, description);
            pst.setString(6, image);
            pst.setString(7, location);
            pst.setDouble(8, latitude);
            pst.setDouble(9, longitude);
            pst.setString(10, id);
            int row = pst.executeUpdate();
            System.out.println("Successfull");
            return row > 0;
        } catch (SQLException e) {
            System.out.println(e);
        }
        return false;
    }
}