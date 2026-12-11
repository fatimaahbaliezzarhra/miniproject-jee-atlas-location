package ma.estkhenifra.location.dao;
//implemented by Adam Chahid
import ma.estkhenifra.location.model.Categorie;
import ma.estkhenifra.location.util.DBConnection;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CategorieDaoImpl implements CategorieDao {

    @Override
    public List<Categorie> findAll() {
        String sql = "SELECT * FROM categorie";
        List<Categorie> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                Categorie c = new Categorie();
                c.setIdCategorie(rs.getInt("id_categorie"));
                c.setLibelle(rs.getString("libelle"));
                c.setPrixBaseJour(rs.getBigDecimal("prix_base_jour"));
                list.add(c);
            }
        } catch (SQLException e) {
            throw new RuntimeException("Error finding all categories", e);
        }
        return list;
    }
}
