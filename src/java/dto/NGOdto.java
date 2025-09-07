package dto;

public class NGOdto
{
    private String name,password,email,number,location,headname,reg_number,domain,latitude,longitude;
    private int ngo_id;
    private double ngolat,ngolong;

    public String getDomain()
    {
        return domain;
    }

    public double getNgolat() {
        return ngolat;
    }

    public void setNgolat(double ngolat) {
        this.ngolat = ngolat;
    }

    public double getNgolong() {
        return ngolong;
    }

    public void setNgolong(double ngolong) {
        this.ngolong = ngolong;
    }

    public String getLatitude()
    {
        return latitude;
    }

    public int getNgo_id()
    {
        return ngo_id;
    }

    public void setNgo_id(int ngo_id)
    {
        this.ngo_id = ngo_id;
    }

    public void setLatitude(String latitude)
    {
        this.latitude = latitude;
    }

    public String getLongitude()
    {
        return longitude;
    }

    public void setLongitude(String longitude)
    {
        this.longitude = longitude;
    }

    public void setDomain(String domain)
    {
        this.domain = domain;
    }

    public String getName()
    {
        return name;
    }

    public void setName(String name)
    {
        this.name = name;
    }

    public String getPassword()
    {
        return password;
    }

    public void setPassword(String password)
    {
        this.password = password;
    }

    public String getEmail()
    {
        return email;
    }

    public void setEmail(String email)
    {
        this.email = email;
    }

    public String getNumber()
    {
        return number;
    }

    public void setNumber(String number)
    {
        this.number = number;
    }

    public String getLocation()
    {
        return location;
    }

    public void setLocation(String location)
    {
        this.location = location;
    }

    public String getHeadname()
    {
        return headname;
    }

    public void setHeadname(String headname)
    {
        this.headname = headname;
    }

    public String getReg_number()
    {
        return reg_number;
    }

    public void setReg_number(String reg_number)
    {
        this.reg_number = reg_number;
    }
}