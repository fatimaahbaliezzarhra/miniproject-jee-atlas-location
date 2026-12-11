package ma.estkhenifra.location.dao;

import ma.estkhenifra.location.model.Client;

public interface ClientDao {
    void save(Client client);
    Client findById(int id);
    Client findByIdUtilisateur(int idUtilisateur);
}