package ma.estkhenifra.location.model;
//implemented by adam chahid
import java.math.BigDecimal;

public class Categorie {
    private int idCategorie;
    private String libelle;
    private BigDecimal prixBaseJour;

    public Categorie() {}

    public Categorie(int idCategorie, String libelle, BigDecimal prixBaseJour) {
        this.idCategorie = idCategorie;
        this.libelle = libelle;
        this.prixBaseJour = prixBaseJour;
    }

    public int getIdCategorie() {
        return idCategorie;
    }

    public void setIdCategorie(int idCategorie) {
        this.idCategorie = idCategorie;
    }

    public String getLibelle() {
        return libelle;
    }

    public void setLibelle(String libelle) {
        this.libelle = libelle;
    }

    public BigDecimal getPrixBaseJour() {
        return prixBaseJour;
    }

    public void setPrixBaseJour(BigDecimal prixBaseJour) {
        this.prixBaseJour = prixBaseJour;
    }
}
