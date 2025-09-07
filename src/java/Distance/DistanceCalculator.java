package Distance;

public class DistanceCalculator
{
    public static double calculateDistance(double userLat, double userLong, double ngolat, double ngolong) {
        final int R = 6371; // Earth's radius in kilometers
        System.out.println("Citizen: " + userLat + ", " + userLong);
System.out.println("NGO: " + ngolat + ", " + ngolong);

        double dLat = Math.toRadians(ngolat - userLat);
        double dLon = Math.toRadians(ngolong - userLong);

        double a = Math.sin(dLat / 2) * Math.sin(dLat / 2)
                 + Math.cos(Math.toRadians(userLat)) * Math.cos(Math.toRadians(ngolat))
                 * Math.sin(dLon / 2) * Math.sin(dLon / 2);

        double c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
        System.out.print(R*c);
        return R * c; // Distance in kilometers
    }
}