package model;

import db.DBConnector;
import dto.NGOdto;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class NGO_Location
{
    public boolean getLocation(NGOdto ngo)
    {       
                String lat = ngo.getLatitude();
                String lon = ngo.getLongitude();
                String reg_number = ngo.getReg_number();
                if (reg_number == null)
                {
                       System.out.println("Registration Number is NULL in session");
                }
                try
                {
                        Connection con = DBConnector.getConnection();
                        PreparedStatement pst = con.prepareStatement("UPDATE ngos SET latitude = ? , longitude = ? WHERE reg_number = ?");
                        
                        pst.setString(1, lat);
                        pst.setString(2, lon);
                        pst.setString(3, reg_number);

                        int row = pst.executeUpdate();
                        System.out.println("Latitude: " + lat);
                        System.out.println("Longitude: " + lon);
                        System.out.println("Reg_Number: " + reg_number);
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