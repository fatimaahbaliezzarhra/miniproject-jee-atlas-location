package ma.estkhenifra.location.dao;

import ma.estkhenifra.location.model.Categorie;
import java.util.List;

public interface CategorieDao {
    List<Categorie> findAll();
}