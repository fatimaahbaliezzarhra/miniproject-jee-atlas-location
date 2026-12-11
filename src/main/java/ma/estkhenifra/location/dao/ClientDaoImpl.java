package ma.estkhenifra.location.dao;

import ma.estkhenifra.location.model.Client;
import ma.estkhenifra.location.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class ClientDaoImpl implements ClientDao {

    @Override
    public void save(Client client) {
        String sql = "INSERT INTO client (nom, prenom, telephone, id_utilisateur) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
            stmt.setString(1, client.getNom());
            stmt.setString(2, client.getPrenom());
            stmt.setString(3, client.getTelephone());
            stmt.setInt(4, client.getIdUtilisateur());
            stmt.executeUpdate();
            try (ResultSet rs = stmt.getGeneratedKeys()) {
                if (rs.next()) {
                    client.setIdClient(rs.getInt(1));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error saving client", e);
        }
    }

    @Override
    public Client findById(int id) {
        String sql = "SELECT * FROM client WHERE id_client = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Client c = new Client();
                    c.setIdClient(rs.getInt("id_client"));
                    c.setNom(rs.getString("nom"));
                    c.setPrenom(rs.getString("prenom"));
                    c.setTelephone(rs.getString("telephone"));
                    c.setIdUtilisateur(rs.getInt("id_utilisateur"));
                    return c;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error finding client by id", e);
        }
        return null;
    }

    @Override
    public Client findByIdUtilisateur(int idUtilisateur) {
        String sql = "SELECT * FROM client WHERE id_utilisateur = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, idUtilisateur);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Client c = new Client();
                    c.setIdClient(rs.getInt("id_client"));
                    c.setNom(rs.getString("nom"));
                    c.setPrenom(rs.getString("prenom"));
                    c.setTelephone(rs.getString("telephone"));
                    c.setIdUtilisateur(rs.getInt("id_utilisateur"));
                    return c;
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error finding client by idUtilisateur", e);
        }
        return null;
    }
}