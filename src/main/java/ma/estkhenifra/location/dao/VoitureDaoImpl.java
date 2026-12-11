package ma.estkhenifra.location.dao;

import ma.estkhenifra.location.model.Categorie;
import ma.estkhenifra.location.model.Voiture;
import ma.estkhenifra.location.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class VoitureDaoImpl implements VoitureDao {

    private Categorie mapCategorie(ResultSet rs) throws SQLException {
        Categorie cat = new Categorie();
        cat.setIdCategorie(rs.getInt("id_categorie"));
        cat.setLibelle(rs.getString("libelle"));
        cat.setPrixBaseJour(rs.getBigDecimal("prix_base_jour"));
        return cat;
    }

    private Voiture mapVoiture(ResultSet rs) throws SQLException {
        Voiture v = new Voiture();
        v.setIdVoiture(rs.getInt("id_voiture"));
        v.setImmatriculation(rs.getString("immatriculation"));
        v.setMarque(rs.getString("marque"));
        v.setModele(rs.getString("modele"));
        v.setStatut(rs.getString("statut"));
        v.setIdCategorie(rs.getInt("id_categorie"));
        v.setCategorie(mapCategorie(rs));
        return v;
    }

    @Override
    public List<Voiture> findAll() {
        String sql = "SELECT v.*, c.libelle, c.prix_base_jour, c.id_categorie FROM voiture v JOIN categorie c ON v.id_categorie = c.id_categorie ORDER BY CASE WHEN v.statut = 'DISPONIBLE' THEN 1 ELSE 2 END";
        List<Voiture> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                list.add(mapVoiture(rs));
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error finding all voitures", e);
        }
        return list;
    }

    @Override
    public List<Voiture> findByMarque(String marque) {
        List<Voiture> voitures = new ArrayList<>();
        String sql = "SELECT v.*, c.libelle, c.prix_base_jour, c.id_categorie FROM voiture v JOIN categorie c ON v.id_categorie = c.id_categorie WHERE v.marque LIKE ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + marque + "%");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                voitures.add(mapVoiture(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return voitures;
    }

    @Override
    public Voiture findById(int id) {
        String sql = "SELECT v.*, c.libelle, c.prix_base_jour, c.id_categorie FROM voiture v JOIN categorie c ON v.id_categorie = c.id_categorie WHERE v.id_voiture = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return mapVoiture(rs);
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

    @Override
    public List<Voiture> findByIdCategorie(int idCategorie) {
        String sql = "SELECT v.*, c.libelle, c.prix_base_jour, c.id_categorie FROM voiture v JOIN categorie c ON v.id_categorie = c.id_categorie WHERE v.id_categorie = ? ORDER BY CASE WHEN v.statut = 'DISPONIBLE' THEN 1 ELSE 2 END";
        List<Voiture> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, idCategorie);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    list.add(mapVoiture(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error finding voitures by category", e);
        }
        return list;
    }
}