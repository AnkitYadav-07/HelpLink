package model;

import db.DBConnector;
import dto.UserDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class Citizen_RegistrationAuthenticator
{
    public boolean isRegister(UserDTO user)
    {
    String name = user.getName();
    String email = user.getEmail();
    String location = user.getLocation();
    String age = user.getAge();
    String number = user.getNumber();
    String password = user.getPassword();
    
    String query = "INSERT INTO citizens (name , email , age , password , number , location) VALUES (?,?,?,?,?,?)";
    
    try
    {
    Connection con = DBConnector.getConnection();
        System.out.println("Connected To Database");
        PreparedStatement pst = con.prepareStatement(query);
        pst.setString(1,name);
        pst.setString(2,email);
        pst.setString(3,age);
        pst.setString(4,password);
        pst.setString(5,number);
        pst.setString(6,location);
        
        int row = pst.executeUpdate();
        return row > 0;
    }
    catch(SQLException e)
    {
        System.out.println(e);
    }
    return false;
}
}