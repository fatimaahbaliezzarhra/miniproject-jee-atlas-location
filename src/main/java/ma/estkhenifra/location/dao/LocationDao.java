package ma.estkhenifra.location.dao;
//implemented by Adam Chahid
import ma.estkhenifra.location.model.Location;
import java.util.List;

public interface LocationDao {
    void save(Location location);
    double getTotalRevenue();
    int getTotalRentals();
    double getRevenueToday();
    List<Location> findByClient(int idClient);
    List<Location> findAll();
    Location findById(int id);
    void updateStatus(int id, String status);
}
