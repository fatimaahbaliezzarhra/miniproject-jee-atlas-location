package ma.estkhenifra.location.model;

public class Voiture {
    private int idVoiture;
    private String immatriculation;
    private String marque;
    private String modele;
    private String statut;
    private int idCategorie;
    private Categorie categorie;

    public Voiture() {}

    public Voiture(int idVoiture, String immatriculation, String marque, String modele, String statut, int idCategorie) {
        this.idVoiture = idVoiture;
        this.immatriculation = immatriculation;
        this.marque = marque;
        this.modele = modele;
        this.statut = statut;
        this.idCategorie = idCategorie;
    }

    public int getIdVoiture() {
        return idVoiture;
    }

    public void setIdVoiture(int idVoiture) {
        this.idVoiture = idVoiture;
    }

    public String getImmatriculation() {
        return immatriculation;
    }

    public void setImmatriculation(String immatriculation) {
        this.immatriculation = immatriculation;
    }

    public String getMarque() {
        return marque;
    }

    public void setMarque(String marque) {
        this.marque = marque;
    }

    public String getModele() {
        return modele;
    }

    public void setModele(String modele) {
        this.modele = modele;
    }

    public String getStatut() {
        return statut;
    }

    public void setStatut(String statut) {
        this.statut = statut;
    }

    public int getIdCategorie() {
        return idCategorie;
    }

    public void setIdCategorie(int idCategorie) {
        this.idCategorie = idCategorie;
    }

    public Categorie getCategorie() {
        return categorie;
    }

    public void setCategorie(Categorie categorie) {
        this.categorie = categorie;
    }
}