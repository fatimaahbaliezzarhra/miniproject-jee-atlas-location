package ma.estkhenifra.location.dao;

import ma.estkhenifra.location.model.Voiture;
import java.util.List;

public interface VoitureDao {
    List<Voiture> findAll();
    List<Voiture> findByMarque(String marque);
    List<Voiture> findByIdCategorie(int idCategorie);
    Voiture findById(int id);
    void save(Voiture voiture);
    void delete(int id);
}