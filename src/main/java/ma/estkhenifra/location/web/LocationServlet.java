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

        // Allow unauthenticated users to view the rental form just for price calculatio if thebutton was clicked it would take them to the quth
        if ("rent".equals(action)) {
            handleRentForm(request, response);
            return;
        }

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/auth/login");
            return;
        }

        if ("dashboard".equals(action) || action == null) {
            handleDashboard(request, response, user);
        } else if ("cancel".equals(action)) {
            handleCancel(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        HttpSession session = request.getSession(false);
        Utilisateur user = (session != null) ? (Utilisateur) session.getAttribute("user") : null;

        if ("confirm".equals(action)) {
            // Handle reservation confirmation
            if (user == null) {
                // User must be logged in to confirm
                response.sendRedirect(request.getContextPath() + "/auth/login?message=Veuillez vous connecter pour confirmer la reservation");
                return;
            }
            handleConfirmReservation(request, response, user);
            return;
        }

        // Default handling (should not reach here for other actions)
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
            Client client = clientDao.findByIdUtilisateur(user.getIdUtilisateur());
            if (client == null) {
                request.setAttribute("error", "Client non trouvé");
                handleRentForm(request, response);
                return;
            }

            Voiture voiture = voitureDao.findById(idVoiture);
            if (voiture == null) {
                request.setAttribute("error", "Voiture non trouvée");
                handleRentForm(request, response);
                return;
            }

            // Get category price we need CategorieDao for this
            ma.estkhenifra.location.dao.CategorieDao categorieDao = new ma.estkhenifra.location.dao.CategorieDaoImpl();
            ma.estkhenifra.location.model.Categorie cat = null;
            List<ma.estkhenifra.location.model.Categorie> categories = categorieDao.findAll();
            for (ma.estkhenifra.location.model.Categorie c : categories) {
                if (c.getIdCategorie() == voiture.getIdCategorie()) {
                    cat = c;
                    break;
                }
            }

            // Calculate days
            long days = ChronoUnit.DAYS.between(dateDebut.toLocalDate(), dateFin.toLocalDate()) + 1;
            if (days <= 0) days = 1;

            BigDecimal prixParJour = null;
            if (cat != null) {
                prixParJour = cat.getPrixBaseJour();
            }

            // Calculate total price
            BigDecimal montantTotal = (prixParJour != null ? prixParJour : BigDecimal.ZERO).multiply(new BigDecimal(days));

            // Set attributes for the price calculator in the JSP
            request.setAttribute("prixParJour", prixParJour);
            request.setAttribute("montantTotal", montantTotal);
            request.setAttribute("nbJours", days);
            request.setAttribute("idVoiture", idVoiture);
            request.setAttribute("voitureMarque", voiture.getMarque());
            request.setAttribute("voitureModele", voiture.getModele());

            Location location = new Location();
            location.setDateDebut(dateDebut);
            location.setDateFin(dateFin);
            location.setStatut("RESERVE");
            location.setIdClient(client.getIdClient());
            location.setIdVoiture(idVoiture);
            location.setMontantTotal(montantTotal);

            locationDao.save(location);

            response.sendRedirect(request.getContextPath() + "/client/location?action=dashboard");

        } catch (Exception e) {
            request.setAttribute("error", "Erreur: " + e.getMessage());
            handleRentForm(request, response);
        }
    }

    private void handleConfirmReservation(HttpServletRequest request, HttpServletResponse response, Utilisateur user) throws ServletException, IOException {
        String idVoitureStr = request.getParameter("id_voiture");
        String dateDebutStr = request.getParameter("date_debut");
        String dateFinStr = request.getParameter("date_fin");
        String montantTotalStr = request.getParameter("montant_total");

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

            // Get client for this user - DEBUG
            System.out.println("DEBUG: Logged in user ID is: " + user.getIdUtilisateur());
            Client client = clientDao.findByIdUtilisateur(user.getIdUtilisateur());
            System.out.println("DEBUG: Client found is: " + client);
            if (client == null) {
                request.setAttribute("error", "Client non trouvé");
                handleRentForm(request, response);
                return;
            }

            // Get voiture
            Voiture voiture = voitureDao.findById(idVoiture);
            if (voiture == null) {
                request.setAttribute("error", "Voiture non trouvée");
                handleRentForm(request, response);
                return;
            }

            // Use montantTotal from form if provided, otherwise calculate it
            BigDecimal montantTotal = null;
            if (montantTotalStr != null && !montantTotalStr.isEmpty()) {
                montantTotal = new BigDecimal(montantTotalStr);
            } else {
                // Fallback: calculate from category price
                ma.estkhenifra.location.dao.CategorieDao categorieDao = new ma.estkhenifra.location.dao.CategorieDaoImpl();
                List<ma.estkhenifra.location.model.Categorie> categories = categorieDao.findAll();
                for (ma.estkhenifra.location.model.Categorie c : categories) {
                    if (c.getIdCategorie() == voiture.getIdCategorie()) {
                        BigDecimal prixParJour = c.getPrixBaseJour();
                        long days = ChronoUnit.DAYS.between(dateDebut.toLocalDate(), dateFin.toLocalDate()) + 1;
                        if (days <= 0) days = 1;
                        montantTotal = prixParJour.multiply(new BigDecimal(days));
                        break;
                    }
                }
            }

            if (montantTotal == null) {
                montantTotal = BigDecimal.ZERO;
            }

            Location location = new Location();
            location.setDateDebut(dateDebut);
            location.setDateFin(dateFin);
            location.setStatut("RESERVE");
            location.setIdClient(client.getIdClient());
            location.setIdVoiture(idVoiture);
            location.setMontantTotal(montantTotal);

            // Save with transaction management
            locationService.saveWithTransaction(location);

            request.getSession().setAttribute("success", "Réservation confirmée avec succès !");
            response.sendRedirect(request.getContextPath() + "/client/location?action=dashboard");

        } catch (Exception e) {
            request.setAttribute("error", "Erreur: " + e.getMessage());
            handleRentForm(request, response);
        }
    }

    private void handleRentForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Voiture> voitures = voitureDao.findAll();
        request.setAttribute("voitures", voitures);

        // Get the selected car ID from the URL parameter (for price calculator)
        String idVoitureStr = request.getParameter("idVoiture");
        if (idVoitureStr != null && !idVoitureStr.isEmpty()) {
            try {
                int idVoiture = Integer.parseInt(idVoitureStr);
                Voiture selectedVoiture = voitureDao.findById(idVoiture);
                if (selectedVoiture != null) {
                    request.setAttribute("selectedVoiture", selectedVoiture);

                    // Get the daily price from the category
                    ma.estkhenifra.location.dao.CategorieDao categorieDao = new ma.estkhenifra.location.dao.CategorieDaoImpl();
                    List<ma.estkhenifra.location.model.Categorie> categories = categorieDao.findAll();
                    for (ma.estkhenifra.location.model.Categorie c : categories) {
                        if (c.getIdCategorie() == selectedVoiture.getIdCategorie()) {
                            request.setAttribute("prixParJour", c.getPrixBaseJour());
                            break;
                        }
                    }
                }
            } catch (NumberFormatException e) {
                // Ignore invalid ID
            }
        }

        request.getRequestDispatcher("/WEB-INF/views/client/form_location.jsp").forward(request, response);
    }

    private void handleDashboard(HttpServletRequest request, HttpServletResponse response, Utilisateur user) throws ServletException, IOException {
        System.out.println("DEBUG Dashboard: User ID = " + user.getIdUtilisateur());
        Client client = clientDao.findByIdUtilisateur(user.getIdUtilisateur());
        System.out.println("DEBUG Dashboard: Client found = " + client);
        if (client != null) {
            System.out.println("DEBUG Dashboard: Client ID = " + client.getIdClient());
            List<Location> locations = locationDao.findByClient(client.getIdClient());
            System.out.println("DEBUG Dashboard: Locations found = " + (locations != null ? locations.size() : 0));
            request.setAttribute("locations", locations);
            request.setAttribute("client", client);
        } else {
            System.out.println("DEBUG Dashboard: Client is null!");
        }
        request.getRequestDispatcher("/WEB-INF/views/client/dashboard.jsp").forward(request, response);
    }
    private void handleCancel(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            try {
                int id = Integer.parseInt(idStr);
                Location location = locationDao.findById(id);
                if (location != null && "RESERVE".equals(location.getStatut())) {
                    locationDao.updateStatus(id, "ANNULE");
                }
            } catch (NumberFormatException e) {
                // Ignore invalid ID
            }
        }
        response.sendRedirect(request.getContextPath() + "/client/location?action=dashboard");
    }
}