package dto;

public class ReportsDTO
{
    String description , image , type , location , NGO_id ,Status;

    public String getStatus()
    {
        return Status;
    }

    public void setStatus(String Status)
    {
        this.Status = Status;
    }

    public String getDescription()
    {
        return description;
    }

    public String getNGO_id()
    {
        return NGO_id;
    }

    public void setNGO_id(String NGO_id)
    {
        this.NGO_id = NGO_id;
    }

    public void setDescription(String description)
    {
        this.description = description;
    }

    public String getImage()
    {
        return image;
    }

    public void setImage(String image) 
    {
        this.image = image;
    }

    public String getType()
    {
        return type;
    }

    public void setType(String type)
    {
        this.type = type;
    }

    public String getLocation()
    {
        return location;
    }

    public void setLocation(String location)
    {
        this.location = location;
    }
}