package ma.estkhenifra.location.web;
//implemented by Adam Chahid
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
import java.io.IOException;
import java.util.List;

@WebServlet({"/home"})
public class HomeServlet extends HttpServlet {

    private VoitureDao voitureDao = new VoitureDaoImpl();
    private CategorieDao categorieDao = new CategorieDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Voiture> voitures;

        String searchMarque = request.getParameter("searchMarque");
        String idCategorieParam = request.getParameter("idCategorie");

        if (searchMarque != null && !searchMarque.trim().isEmpty()) {
            voitures = voitureDao.findByMarque(searchMarque.trim());
        } else if (idCategorieParam != null && !idCategorieParam.isEmpty()) {
            try {
                int idCategorie = Integer.parseInt(idCategorieParam);
                voitures = voitureDao.findByIdCategorie(idCategorie);
            } catch (NumberFormatException e) {
                voitures = voitureDao.findAll();
            }
        } else {
            voitures = voitureDao.findAll();
        }

        List<Categorie> categories = categorieDao.findAll();

        request.setAttribute("voitures", voitures);
        request.setAttribute("categories", categories);
        request.setAttribute("searchMarque", searchMarque);
        request.setAttribute("selectedCategorie", idCategorieParam);

        request.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(request, response);
    }
}
