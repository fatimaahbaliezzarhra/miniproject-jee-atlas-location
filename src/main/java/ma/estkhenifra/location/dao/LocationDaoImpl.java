package ma.estkhenifra.location.dao;
//implemented by Adam Chahid
import ma.estkhenifra.location.model.Location;
import ma.estkhenifra.location.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class LocationDaoImpl implements LocationDao {

    @Override
    public void save(Location location) {
        String sql = "INSERT INTO location (date_debut, date_fin, montant_total, statut, id_client, id_voiture) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
            stmt.setDate(1, location.getDateDebut());
            stmt.setDate(2, location.getDateFin());
            stmt.setBigDecimal(3, location.getMontantTotal());
            stmt.setString(4, location.getStatut());
            stmt.setInt(5, location.getIdClient());
            stmt.setInt(6, location.getIdVoiture());
            stmt.executeUpdate();
            try (ResultSet rs = stmt.getGeneratedKeys()) {
                if (rs.next()) {
                    location.setIdLocation(rs.getInt(1));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error saving location", e);
        }
    }

    @Override
    public List<Location> findByClient(int idClient) {
        String sql = "SELECT * FROM location WHERE id_client = ?";
        List<Location> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, idClient);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Location l = new Location();
                    l.setIdLocation(rs.getInt("id_location"));
                    l.setDateDebut(rs.getDate("date_debut"));
                    l.setDateFin(rs.getDate("date_fin"));
                    l.setMontantTotal(rs.getBigDecimal("montant_total"));
                    l.setStatut(rs.getString("statut"));
                    l.setIdClient(rs.getInt("id_client"));
                    l.setIdVoiture(rs.getInt("id_voiture"));
                    list.add(l);
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error finding locations by client", e);
        }
        return list;
    }

    @Override
    public List<Location> findAll() {
        String sql = "SELECT * FROM location";
        List<Location> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                Location l = new Location();
                l.setIdLocation(rs.getInt("id_location"));
                l.setDateDebut(rs.getDate("date_debut"));
                l.setDateFin(rs.getDate("date_fin"));
                l.setMontantTotal(rs.getBigDecimal("montant_total"));
                l.setStatut(rs.getString("statut"));
                l.setIdClient(rs.getInt("id_client"));
                l.setIdVoiture(rs.getInt("id_voiture"));
                list.add(l);
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error finding all locations", e);
        }
        return list;
    }
    @Override
    public double getTotalRevenue() {
        double total = 0;
        String sql = "SELECT COALESCE(SUM(montant_total), 0) FROM location WHERE statut IN ('RESERVE', 'EN_COURS', 'TERMINE')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                total = rs.getDouble(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return total;
    }

    @Override
    public int getTotalRentals() {
        int total = 0;
        String sql = "SELECT COUNT(*) FROM location WHERE statut IN ('RESERVE', 'EN_COURS', 'TERMINE')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                total = rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return total;
    }

    @Override
    public double getRevenueToday() {
        double total = 0;
        String sql = "SELECT COALESCE(SUM(montant_total), 0) FROM location WHERE DATE(date_debut) = CURDATE() AND statut IN ('RESERVE', 'EN_COURS', 'TERMINE')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                total = rs.getDouble(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return total;
    }
    
        @Override
    public Location findById(int id) {
        String sql = "SELECT * FROM location WHERE id_location = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Location l = new Location();
                    l.setIdLocation(rs.getInt("id_location"));
                    l.setDateDebut(rs.getDate("date_debut"));
                    l.setDateFin(rs.getDate("date_fin"));
                    l.setMontantTotal(rs.getBigDecimal("montant_total"));
                    l.setStatut(rs.getString("statut"));
                    l.setIdClient(rs.getInt("id_client"));
                    l.setIdVoiture(rs.getInt("id_voiture"));
                    return l;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error finding location by id", e);
        }
        return null;
    }

    @Override
    public void updateStatus(int id, String status) {
        String sql = "UPDATE location SET statut = ? WHERE id_location = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, id);
            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Error updating location status", e);
        }
    }
}
