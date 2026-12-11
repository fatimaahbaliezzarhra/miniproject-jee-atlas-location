//implemented by Adam Chahid
package ma.estkhenifra.location.web;

import ma.estkhenifra.location.dao.CategorieDao;
import ma.estkhenifra.location.dao.CategorieDaoImpl;
import ma.estkhenifra.location.dao.VoitureDao;
import ma.estkhenifra.location.dao.VoitureDaoImpl;
import ma.estkhenifra.location.model.Categorie;
import ma.estkhenifra.location.model.Voiture;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/supervisor/voitures")
public class VoitureServlet extends HttpServlet {

    private VoitureDao voitureDao = new VoitureDaoImpl();
    private CategorieDao categorieDao = new CategorieDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if (action == null || "list".equals(action)) {
            handleList(request, response);
        } else if ("form".equals(action)) {
            handleForm(request, response);
        } else if ("delete".equals(action)) {
            handleDelete(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String immatriculation = request.getParameter("immatriculation");
        String marque = request.getParameter("marque");
        String modele = request.getParameter("modele");
        String idCategorieStr = request.getParameter("id_categorie");

        if (immatriculation == null || immatriculation.isEmpty()
                || marque == null || marque.isEmpty()
                || modele == null || modele.isEmpty()
                || idCategorieStr == null || idCategorieStr.isEmpty()) {
            request.setAttribute("error", "Tous les champs sont obligatoires");
            handleForm(request, response);
            return;
        }

        Voiture voiture = new Voiture();
        voiture.setImmatriculation(immatriculation);
        voiture.setMarque(marque);
        voiture.setModele(modele);
        voiture.setStatut("DISPONIBLE");
        voiture.setIdCategorie(Integer.parseInt(idCategorieStr));

        voitureDao.save(voiture);

        request.getSession().setAttribute("success", "Voiture ajoutée avec succès !");
        response.sendRedirect(request.getContextPath() + "/supervisor/voitures?action=list");
    }

    private void handleList(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String searchMarque = request.getParameter("searchMarque");
        List<Voiture> voitures;

        if (searchMarque != null && !searchMarque.isEmpty()) {
            voitures = voitureDao.findByMarque(searchMarque);
        } else {
            voitures = voitureDao.findAll();
        }

        request.setAttribute("voitures", voitures);
        request.setAttribute("searchMarque", searchMarque);

        List<Categorie> categories = categorieDao.findAll();
        request.setAttribute("categories", categories);

        request.getRequestDispatcher("/WEB-INF/views/supervisor/list_voitures.jsp").forward(request, response);
    }

    private void handleForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Categorie> categories = categorieDao.findAll();
        request.setAttribute("categories", categories);
        request.getRequestDispatcher("/WEB-INF/views/supervisor/form_voiture.jsp").forward(request, response);
    }

    private void handleDelete(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String idStr = request.getParameter("id");
        if (idStr != null && !idStr.isEmpty()) {
            try {
                int id = Integer.parseInt(idStr);
                voitureDao.delete(id);
                request.getSession().setAttribute("success", "Voiture supprimée avec succès !");
            } catch (NumberFormatException e) {
                request.getSession().setAttribute("error", "ID invalide");
            }
        }
        response.sendRedirect(request.getContextPath() + "/supervisor/voitures?action=list");
    }
}
