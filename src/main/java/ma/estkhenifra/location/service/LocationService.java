package ma.estkhenifra.location.service;

import ma.estkhenifra.location.dao.LocationDao;
import ma.estkhenifra.location.dao.LocationDaoImpl;
import ma.estkhenifra.location.model.Location;

import java.sql.Date;
import java.util.List;

public class LocationService {

    private LocationDao locationDao = new LocationDaoImpl();

    public boolean isCarAvailable(int idVoiture, Date debut, Date fin) {
        List<Location> locations = locationDao.findAll();

        for (Location loc : locations) {
            if (loc.getIdVoiture() == idVoiture) {
                String statut = loc.getStatut();
                if ("RESERVE".equals(statut) || "EN_COURS".equals(statut)) {
                    Date existingStart = loc.getDateDebut();
                    Date existingEnd = loc.getDateFin();

                    // Overlap logic: newStart <= existingEnd AND newEnd >= existingStart
                    if (debut.compareTo(existingEnd) <= 0 && fin.compareTo(existingStart) >= 0) {
                        return false;
                    }
                }
            }
        }
        return true;
    }
}