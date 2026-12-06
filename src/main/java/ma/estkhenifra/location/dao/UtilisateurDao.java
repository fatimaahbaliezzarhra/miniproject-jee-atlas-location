package ma.estkhenifra.location.dao;

import ma.estkhenifra.location.model.Utilisateur;

public interface UtilisateurDao {
    Utilisateur findByEmail(String email);
    void save(Utilisateur utilisateur);
}