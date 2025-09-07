package model;

import db.DBConnector;
import dto.NGOdto;
import dto.UserDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.http.HttpSession;

public class Update_Model
{
    public boolean UpdateCitizen(UserDTO user) throws SQLException
    {   
        String name = user.getName();
        String age = user.getAge();
        String number = user.getNumber();
        String location = user.getLocation();
        String email = user.getEmail();
        String citizen_id = user.getCitizen_id();
        
     try
        {
            Connection con = DBConnector.getConnection();
            String query = "UPDATE citizens SET name=? ,email=? ,number=? ,location=? ,age=? WHERE citizen_id=?"; 
            PreparedStatement pst = con.prepareStatement(query);
            pst.setString(1, name);
            pst.setString(2, email);
            pst.setString(3, number);
            pst.setString(4, location);
            pst.setString(5, age);
            pst.setString(6, citizen_id);
            
            int row = pst.executeUpdate();
            if(row > 0)
            {
                System.out.println("Update Successfull");
                return true;
            }
            else
            {
                System.out.println("Update Unsuccessfull");
                return false;
            }
        }
     catch(SQLException e)
     {
         System.out.println(e);
     }
     return false;
    }
    
    public boolean UpdateNGO(UserDTO user) throws SQLException
    {   
        String name = user.getName();
        String age = user.getAge();
        String number = user.getNumber();
        String location = user.getLocation();
        String email = user.getEmail();
        String citizen_id = user.getCitizen_id();
        
     try
        {
            Connection con = DBConnector.getConnection();
            String query = "UPDATE citizens SET name=? ,email=? ,number=? ,location=? ,age=? WHERE citizen_id=?"; 
            PreparedStatement pst = con.prepareStatement(query);
            pst.setString(1, name);
            pst.setString(2, email);
            pst.setString(3, number);
            pst.setString(4, location);
            pst.setString(5, age);
            pst.setString(6, citizen_id);
            
            int row = pst.executeUpdate();
            if(row > 0)
            {
                System.out.println("Update Successfull");
                return true;
            }
            else
            {
                System.out.println("Update Unsuccessfull");
                return false;
            }
        }
     catch(SQLException e)
     {
         System.out.println(e);
     }
     return false;
    }
    
    
    public boolean UpdateNGO(NGOdto ngo) throws SQLException
    {   
        String name = ngo.getName();
        String domain = ngo.getDomain();
        String headname = ngo.getHeadname();
        String number = ngo.getNumber();
        String location = ngo.getLocation();
        String email = ngo.getEmail();
        int ngo_id = ngo.getNgo_id();
        
     try
        {
            Connection con = DBConnector.getConnection();
            String query = "UPDATE ngos SET name=? ,email=? ,number=? ,location=? ,headname=? ,domain=? WHERE ngo_id=?"; 
            PreparedStatement pst = con.prepareStatement(query);
            pst.setString(1, name);
            pst.setString(2, email);
            pst.setString(3, number);
            pst.setString(4, location);
            pst.setString(5, headname);
            pst.setString(6, domain);
            pst.setInt(7, ngo_id);
            
            int row = pst.executeUpdate();
            if(row > 0)
            {
                System.out.println("Update Successfull");
                return true;
            }
            else
            {
                System.out.println("Update Unsuccessfull");
                return false;
            }
        }
     catch(SQLException e)
     {
         System.out.println(e);
     }
     return false;
    }
}