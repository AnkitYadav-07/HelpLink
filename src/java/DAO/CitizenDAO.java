package dao;

import db.DBConnector;
import dto.NGOdto;
import dto.UserDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class CitizenDAO
{
    public UserDTO getCitizenByEmail(String email)
    {
        UserDTO user = null;
        try {
            Connection con = DBConnector.getConnection();
            PreparedStatement pst = con.prepareStatement("SELECT citizen_id, name, number FROM citizens WHERE email = ?");
            pst.setString(1, email);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                user = new UserDTO();
                user.setEmail(email);
                user.setCitizen_id(rs.getString("citizen_id"));
                user.setName(rs.getString("name"));
                user.setNumber(rs.getString("number"));
            }

        } catch (Exception e) {
            System.out.println("Error in CitizenDAO: " + e);
        }
        return user;
    }
}