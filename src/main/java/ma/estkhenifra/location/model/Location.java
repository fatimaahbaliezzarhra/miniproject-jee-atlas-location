package ma.estkhenifra.location.model;
//implemented by adam chahid
import java.math.BigDecimal;
import java.sql.Date;

public class Location {
    private int idLocation;
    private Date dateDebut;
    private Date dateFin;
    private BigDecimal montantTotal;
    private String statut;
    private int idClient;
    private int idVoiture;

    public Location() {}

    public Location(int idLocation, Date dateDebut, Date dateFin, BigDecimal montantTotal, String statut, int idClient, int idVoiture) {
        this.idLocation = idLocation;
        this.dateDebut = dateDebut;
        this.dateFin = dateFin;
        this.montantTotal = montantTotal;
        this.statut = statut;
        this.idClient = idClient;
        this.idVoiture = idVoiture;
    }

    public int getIdLocation() {
        return idLocation;
    }

    public void setIdLocation(int idLocation) {
        this.idLocation = idLocation;
    }

    public Date getDateDebut() {
        return dateDebut;
    }

    public void setDateDebut(Date dateDebut) {
        this.dateDebut = dateDebut;
    }

    public Date getDateFin() {
        return dateFin;
    }

    public void setDateFin(Date dateFin) {
        this.dateFin = dateFin;
    }

    public BigDecimal getMontantTotal() {
        return montantTotal;
    }

    public void setMontantTotal(BigDecimal montantTotal) {
        this.montantTotal = montantTotal;
    }

    public String getStatut() {
        return statut;
    }

    public void setStatut(String statut) {
        this.statut = statut;
    }

    public int getIdClient() {
        return idClient;
    }

    public void setIdClient(int idClient) {
        this.idClient = idClient;
    }

    public int getIdVoiture() {
        return idVoiture;
    }

    public void setIdVoiture(int idVoiture) {
        this.idVoiture = idVoiture;
    }
}
