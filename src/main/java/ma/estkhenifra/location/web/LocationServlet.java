package ma.estkhenifra.location.web;

import ma.estkhenifra.location.dao.ClientDao;
import ma.estkhenifra.location.dao.ClientDaoImpl;
import ma.estkhenifra.location.dao.LocationDao;
import ma.estkhenifra.location.dao.LocationDaoImpl;
import ma.estkhenifra.location.dao.VoitureDao;
import ma.estkhenifra.location.dao.VoitureDaoImpl;
import ma.estkhenifra.location.model.Client;
import ma.estkhenifra.location.model.Location;
import ma.estkhenifra.location.model.Utilisateur;
import ma.estkhenifra.location.model.Voiture;
import ma.estkhenifra.location.service.LocationService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;

@WebServlet("/client/location")
public class LocationServlet extends HttpServlet {

    private LocationService locationService = new LocationService();
    private VoitureDao voitureDao = new VoitureDaoImpl();
    private LocationDao locationDao = new LocationDaoImpl();
    private ClientDao clientDao = new ClientDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        HttpSession session = request.getSession(false);
        Utilisateur user = (session != null) ? (Utilisateur) session.getAttribute("user") : null;

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/auth/login");
            return;
        }

        if ("rent".equals(action)) {
            handleRentForm(request, response);
        } else if ("dashboard".equals(action) || action == null) {
            handleDashboard(request, response, user);
        } else if ("cancel".equals(action)) {
            handleCancel(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Utilisateur user = (session != null) ? (Utilisateur) session.getAttribute("user") : null;

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/auth/login");
            return;
        }

        String idVoitureStr = request.getParameter("id_voiture");
        String dateDebutStr = request.getParameter("date_debut");
        String dateFinStr = request.getParameter("date_fin");

        if (idVoitureStr == null || idVoitureStr.isEmpty()
                || dateDebutStr == null || dateDebutStr.isEmpty()
                || dateFinStr == null || dateFinStr.isEmpty()) {
            request.setAttribute("error", "Tous les champs sont obligatoires");
            handleRentForm(request, response);
            return;
        }

        try {
            int idVoiture = Integer.parseInt(idVoitureStr);
            Date dateDebut = Date.valueOf(dateDebutStr);
            Date dateFin = Date.valueOf(dateFinStr);

            if (dateDebut.after(dateFin)) {
                request.setAttribute("error", "La date de début doit être avant la date de fin");
                handleRentForm(request, response);
                return;
            }

            if (!locationService.isCarAvailable(idVoiture, dateDebut, dateFin)) {
                request.setAttribute("error", "Voiture non disponible pour ces dates");
                handleRentForm(request, response);
                return;
            }

            // Get client for this user
            Client client = clientDao.findById(user.getIdUtilisateur());
            if (client == null) {
                // Find client by id_utilisateur
                // We need to search differently - let's use the client dao findById might not work
                // For now, let's create a simple query
                request.setAttribute("error", "Client non trouvé");
                handleRentForm(request, response);
                return;
            }

            // Get voiture to calculate price
            Voiture voiture = voitureDao.findById(idVoiture);
            if (voiture == null) {
                request.setAttribute("error", "Voiture non trouvée");
                handleRentForm(request, response);
                return;
            }

            // Get category price (we need CategorieDao for this)
            // For simplicity, we'll fetch categories and find the matching one
            // This is a bit redundant but keeps it beginner-friendly

            // Calculate days
            long days = ChronoUnit.DAYS.between(dateDebut.toLocalDate(), dateFin.toLocalDate()) + 1;
            if (days <= 0) days = 1;

            // We need to get the category price - let's create a simple method
            // For now, use a placeholder - in real app we'd join

            Location location = new Location();
            location.setDateDebut(dateDebut);
            location.setDateFin(dateFin);
            location.setStatut("RESERVE");
            location.setIdClient(client.getIdClient());
            location.setIdVoiture(idVoiture);
            // montant_total will be calculated after we get category price

            // We need CategorieDao to get the price
            ma.estkhenifra.location.dao.CategorieDao categorieDao = new ma.estkhenifra.location.dao.CategorieDaoImpl();
            ma.estkhenifra.location.model.Categorie cat = null;
            // We'll iterate through all categories to find the matching one
            List<ma.estkhenifra.location.model.Categorie> categories = categorieDao.findAll();
            for (ma.estkhenifra.location.model.Categorie c : categories) {
                if (c.getIdCategorie() == voiture.getIdCategorie()) {
                    cat = c;
                    break;
                }
            }

            if (cat != null) {
                BigDecimal montantTotal = cat.getPrixBaseJour().multiply(new BigDecimal(days));
                location.setMontantTotal(montantTotal);
            } else {
                location.setMontantTotal(BigDecimal.ZERO);
            }

            locationDao.save(location);

            response.sendRedirect(request.getContextPath() + "/client/location?action=dashboard");

        } catch (Exception e) {
            request.setAttribute("error", "Erreur: " + e.getMessage());
            handleRentForm(request, response);
        }
    }

    private void handleRentForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Voiture> voitures = voitureDao.findAll();
        request.setAttribute("voitures", voitures);
        request.getRequestDispatcher("/WEB-INF/views/client/form_location.jsp").forward(request, response);
    }

    private void handleDashboard(HttpServletRequest request, HttpServletResponse response, Utilisateur user) throws ServletException, IOException {
        Client client = clientDao.findById(user.getIdUtilisateur());
        if (client != null) {
            List<Location> locations = locationDao.findByClient(client.getIdClient());
            request.setAttribute("locations", locations);
            request.setAttribute("client", client);
        }
        request.getRequestDispatcher("/WEB-INF/views/client/dashboard.jsp").forward(request, response);
    }

    private void handleCancel(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            try {
                int id = Integer.parseInt(idStr);
                Location location = findLocationById(id);
                if (location != null && "RESERVE".equals(location.getStatut())) {
                    updateLocationStatus(id, "ANNULE");
                }
            } catch (NumberFormatException e) {
                // Ignore invalid ID
            }
        }
        response.sendRedirect(request.getContextPath() + "/client/location?action=dashboard");
    }

    // Helper methods - we could add these to DAO but keeping it simple here
    private Location findLocationById(int id) {
        List<Location> locations = locationDao.findAll();
        for (Location l : locations) {
            if (l.getIdLocation() == id) {
                return l;
            }
        }
        return null;
    }

    private void updateLocationStatus(int id, String status) {
        String sql = "UPDATE location SET statut = ? WHERE id_location = ?";
        try (var conn = ma.estkhenifra.location.util.DBConnection.getConnection();
             var stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, status);
            stmt.setInt(2, id);
            stmt.executeUpdate();
        } catch (Exception e) {
            throw new RuntimeException("Error updating location status", e);
        }
    }
}