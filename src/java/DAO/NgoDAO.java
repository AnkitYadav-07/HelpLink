package dao;

import Distance.DistanceCalculator;
import db.DBConnector;
import dto.NGOdto;
import dto.ReportsDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class NgoDAO {

    public NGOdto getNearestNGO(double userLat, double userLng, String type)
    {
        System.out.println("Searching for nearest NGO...");
        NGOdto ob = null;

        ReportsDTO rep = new ReportsDTO();
        double shortestDistance = Double.MAX_VALUE;

        try {
            Connection con = DBConnector.getConnection();
            String query = "SELECT * FROM ngos";
            PreparedStatement pst = con.prepareStatement(query);
            ResultSet rs = pst.executeQuery();

            while (rs.next()) {
                double ngolat = rs.getDouble("latitude");
                double ngolong = rs.getDouble("longitude");
                String domain = rs.getString("domain");
                double distance = DistanceCalculator.calculateDistance(userLat, userLng, ngolat, ngolong);

                if (distance < shortestDistance && type.equals(domain)) {
                    System.out.println("Checking NGO: " + rs.getString("name") + " at lat=" + ngolat + ", long=" + ngolong);
                    System.out.println("Calculated distance: " + distance);

                    shortestDistance = distance;
                    ob = new NGOdto();
                    ob.setReg_number(rs.getString("ngo_id"));
                    ob.setName(rs.getString("name"));
                    ob.setNgolat(ngolat);
                    ob.setNgolong(ngolong);
                }
                else if(distance < shortestDistance && domain.equalsIgnoreCase("other"))
                {
                    System.out.println("Checking NGO: " + rs.getString("name") + " at lat=" + ngolat + ", long=" + ngolong);
                    System.out.println("Calculated distance: " + distance);

                    shortestDistance = distance;
                    ob = new NGOdto();
                    ob.setReg_number(rs.getString("ngo_id"));
                    ob.setName(rs.getString("name"));
                    ob.setNgolat(ngolat);
                    ob.setNgolong(ngolong);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace(); // Always log errors during development
        }
        return ob; // Return the selected nearest NGO
    }
}