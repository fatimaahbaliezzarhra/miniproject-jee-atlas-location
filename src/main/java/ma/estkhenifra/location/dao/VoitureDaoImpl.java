package ma.estkhenifra.location.dao;

import ma.estkhenifra.location.model.Voiture;
import ma.estkhenifra.location.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class VoitureDaoImpl implements VoitureDao {

    @Override
    public List<Voiture> findAll() {
        String sql = "SELECT * FROM voiture";
        List<Voiture> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                Voiture v = new Voiture();
                v.setIdVoiture(rs.getInt("id_voiture"));
                v.setImmatriculation(rs.getString("immatriculation"));
                v.setMarque(rs.getString("marque"));
                v.setModele(rs.getString("modele"));
                v.setStatut(rs.getString("statut"));
                v.setIdCategorie(rs.getInt("id_categorie"));
                list.add(v);
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error finding all voitures", e);
        }
        return list;
    }

    @Override
    public List<Voiture> findByMarque(String marque) {
        List<Voiture> voitures = new ArrayList<>();
        String sql = "SELECT * FROM voiture WHERE marque LIKE ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setString(1, "%" + marque + "%"); // % for similarmatches
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Voiture v = new Voiture();
                v.setIdVoiture(rs.getInt("id_voiture"));
                v.setImmatriculation(rs.getString("immatriculation"));
                v.setMarque(rs.getString("marque"));
                v.setModele(rs.getString("modele"));
                v.setStatut(rs.getString("statut"));
                v.setIdCategorie(rs.getInt("id_categorie"));
                voitures.add(v);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return voitures;
    }
    
    @Override
    public Voiture findById(int id) {
        String sql = "SELECT * FROM voiture WHERE id_voiture = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Voiture v = new Voiture();
                    v.setIdVoiture(rs.getInt("id_voiture"));
                    v.setImmatriculation(rs.getString("immatriculation"));
                    v.setMarque(rs.getString("marque"));
                    v.setModele(rs.getString("modele"));
                    v.setStatut(rs.getString("statut"));
                    v.setIdCategorie(rs.getInt("id_categorie"));
                    return v;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error finding voiture by id", e);
        }
        return null;
    }

    @Override
    public void save(Voiture voiture) {
        String sql = "INSERT INTO voiture (immatriculation, marque, modele, statut, id_categorie) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
            stmt.setString(1, voiture.getImmatriculation());
            stmt.setString(2, voiture.getMarque());
            stmt.setString(3, voiture.getModele());
            stmt.setString(4, voiture.getStatut());
            stmt.setInt(5, voiture.getIdCategorie());
            stmt.executeUpdate();
            try (ResultSet rs = stmt.getGeneratedKeys()) {
                if (rs.next()) {
                    voiture.setIdVoiture(rs.getInt(1));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error saving voiture", e);
        }
    }

    @Override
    public void delete(int id) {
        String sql = "DELETE FROM voiture WHERE id_voiture = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Error deleting voiture", e);
        }
    }
}