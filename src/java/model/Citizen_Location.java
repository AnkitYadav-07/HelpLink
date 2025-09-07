package model;
import db.DBConnector;
import dto.UserDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class Citizen_Location
{
        public boolean getLocation(UserDTO user) throws SQLException
        {       
                double lat = user.getLatitude();
                double lon = user.getLongitude();
                String citizen_id = user.getCitizen_id();
                if (citizen_id == null)
                {
                       System.out.println("Citizen ID is NULL in session");
                }

                try
                {
                        Connection con = DBConnector.getConnection();
                        PreparedStatement pst = con.prepareStatement("UPDATE citizens SET latitude = ? , longitude = ? WHERE citizen_id=?");
                        
                        pst.setDouble(1, lat);
                        pst.setDouble(2, lon);
                        pst.setString(3, citizen_id);

                        int row = pst.executeUpdate();
                        System.out.println("Latitude: " + lat);
                        System.out.println("Longitude: " + lon);
                        System.out.println("Citizen ID: " + citizen_id);
                        System.out.println("Rows updated: " + row);
                        
                        if(row > 0)
                        {
                            return true;
                        }
                        return false;
                }
                catch(SQLException e)
                {
                        System.out.println(e);
                }
                return false;
        }
}