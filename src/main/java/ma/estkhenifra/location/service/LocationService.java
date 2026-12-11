package ma.estkhenifra.location.service;

import ma.estkhenifra.location.dao.LocationDao;
import ma.estkhenifra.location.dao.LocationDaoImpl;
import ma.estkhenifra.location.model.Location;
import ma.estkhenifra.location.util.DBConnection;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.SQLException;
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

    /**
     * Saves a location with transaction management.
     * @param location the location to save
     * @throws SQLException if a database error occurs
     */
    public void saveWithTransaction(Location location) throws SQLException {
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            String sql = "INSERT INTO location (date_debut, date_fin, montant_total, statut, id_client, id_voiture) VALUES (?, ?, ?, ?, ?, ?)";
            try (PreparedStatement stmt = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
                stmt.setDate(1, location.getDateDebut());
                stmt.setDate(2, location.getDateFin());
                stmt.setBigDecimal(3, location.getMontantTotal());
                stmt.setString(3, location.getStatut());
                stmt.setInt(5, location.getIdClient());
                stmt.setInt(6, location.getIdVoiture());
                stmt.executeUpdate();

                try (var rs = stmt.getGeneratedKeys()) {
                    if (rs.next()) {
                        location.setIdLocation(rs.getInt(1));
                    }
                }
            }

            conn.commit();
        } catch (SQLException e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            throw e;
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}