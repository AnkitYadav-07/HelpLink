package model;

import db.DBConnector;
import dto.NGOdto;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class NGO_LoginAuthenticator
{
    public int isLogin(NGOdto ngo)
    {
        String reg_number = ngo.getReg_number();
        String password = ngo.getPassword();
        String tablepassword = null;
        int ngo_id = 0;
        
        String query = "SELECT password,ngo_id FROM ngos WHERE reg_number = ?";
        
        try
        {
            Connection con = DBConnector.getConnection();
            PreparedStatement pst = con.prepareStatement(query);
            
            pst.setString(1 , reg_number);
            System.out.println("Reg_Number : "+reg_number);
            System.out.println("Password : "+password);
            
            ResultSet rs = pst.executeQuery();
            
            if(rs.next())
            {
                tablepassword = rs.getString("password");
                ngo_id = rs.getInt("ngo_id");
            }
        }
        catch(SQLException e)
        {
            System.out.println(e);
        }
        if(reg_number!=null && password!=null && !reg_number.trim().equals("") && password.equals(tablepassword))
        {
            return ngo_id;
        }
        return 0;
    }        
}