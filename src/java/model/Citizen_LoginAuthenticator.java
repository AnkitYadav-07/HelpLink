package model;

import db.DBConnector;
import dto.UserDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class Citizen_LoginAuthenticator
{
    public String isLogin(UserDTO user)
    {
        String email = user.getEmail();
        String password = user.getPassword();
        String tablePassword = null;
        String citizen_id = null;

        String query = "SELECT * FROM citizens WHERE email = ?";

        try
        {
            Connection con = DBConnector.getConnection(); // shared connection
            PreparedStatement pst = con.prepareStatement(query);
            pst.setString(1, email);

            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                tablePassword = rs.getString("password");
                citizen_id = rs.getString("citizen_id");
            }
        }
        catch (SQLException e)
        {
            e.printStackTrace();
        }

        if (email != null && password != null && !email.trim().equals("") && password.equals(tablePassword))
        {
            System.out.println("Login successful.");
            return citizen_id;
        }
        else
        {
            System.out.println("Login failed.");
            return null;
        }
    }
}