package model;

import db.DBConnector;
import dto.NGOdto;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class NGO_RegistrationAuthenticator
{
    public boolean isRegister(NGOdto ngo) throws SQLException
    {
        String name = ngo.getName();
        String location = ngo.getLocation();
        String password = ngo.getPassword();
        String reg_number = ngo.getReg_number();
        String number = ngo.getNumber();
        String headname = ngo.getHeadname();
        String email = ngo.getEmail();
        String domain = ngo.getDomain();
        
        try
        {   
            String query = "INSERT INTO ngos (name , email , location , password , number , headname , reg_number , domain) VALUES (?,?,?,?,?,?,?,?)";
            Connection con = DBConnector.getConnection();
            PreparedStatement pst1 = con.prepareStatement("SELECT * FROM ngos WHERE reg_number = ?");
            pst1.setString(1, reg_number);
            ResultSet rs = pst1.executeQuery();
            if(rs.next())
            {
                return false;
            }
            else
            {
            PreparedStatement pst = con.prepareStatement(query);
            
            pst.setString(1, name);
            pst.setString(2, email);
            pst.setString(3, location);
            pst.setString(4, password);
            pst.setString(5, number);
            pst.setString(6, headname);
            pst.setString(7, reg_number);
            pst.setString(8, domain);
            
            int row = pst.executeUpdate();
                System.out.println("Successfull");
            return row > 0;
        }
        }
        catch(SQLException e)
    {
        System.out.println(e);
    }
        System.out.println("UnSuccessFull");
        return false;       
    }
}