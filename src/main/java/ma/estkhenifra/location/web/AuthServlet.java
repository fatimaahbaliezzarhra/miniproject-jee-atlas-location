package ma.estkhenifra.location.web;

import ma.estkhenifra.location.dao.ClientDao;
import ma.estkhenifra.location.dao.ClientDaoImpl;
import ma.estkhenifra.location.dao.UtilisateurDao;
import ma.estkhenifra.location.dao.UtilisateurDaoImpl;
import ma.estkhenifra.location.model.Client;
import ma.estkhenifra.location.model.Utilisateur;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/auth/*")
public class AuthServlet extends HttpServlet {

    private UtilisateurDao utilisateurDao = new UtilisateurDaoImpl();
    private ClientDao clientDao = new ClientDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String path = request.getPathInfo();

        if (path == null || path.equals("/login")) {
            request.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(request, response);
        } else if (path.equals("/register")) {
            request.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(request, response);
        } else if (path.equals("/logout")) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            response.sendRedirect(request.getContextPath() + "/auth/login");
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("login".equals(action)) {
            handleLogin(request, response);
        } else if ("register".equals(action)) {
            handleRegister(request, response);
        } else if ("logout".equals(action)){
        	HttpSession session = request.getSession(false);
        	if (session != null) session.invalidate();
        	response.sendRedirect(request.getContextPath() + "/auth/login");
        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
        }
    }

    private void handleLogin(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String motDePasse = request.getParameter("motDePasse");

        Utilisateur utilisateur = utilisateurDao.findByEmail(email);

        if (utilisateur != null && utilisateur.getMotDePasse().equals(motDePasse)) {
            HttpSession session = request.getSession();
            session.setAttribute("user", utilisateur);

            String role = utilisateur.getRole();
            if ("CLIENT".equals(role)) {
                // Fetch client profile and store in session
                Client client = clientDao.findByIdUtilisateur(utilisateur.getIdUtilisateur());
                if (client != null) {
                    session.setAttribute("client", client);
                }
            }

            if ("SUPERVISOR".equals(role)) {
                response.sendRedirect(request.getContextPath() + "/supervisor/dashboard");
            } else {
                response.sendRedirect(request.getContextPath() + "/client/location");
            }
        } else {
            request.setAttribute("error", "Email ou mot de passe incorrect");
            request.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(request, response);
        }
    }

    private void handleRegister(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String motDePasse = request.getParameter("motDePasse");
        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        String telephone = request.getParameter("telephone");

        if (email == null || email.isEmpty() || motDePasse == null || motDePasse.isEmpty()
                || nom == null || nom.isEmpty() || prenom == null || prenom.isEmpty()
                || telephone == null || telephone.isEmpty()) {
            request.setAttribute("error", "Tous les champs sont obligatoires");
            request.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(request, response);
            return;
        }

        Utilisateur existing = utilisateurDao.findByEmail(email);
        if (existing != null) {
            request.setAttribute("error", "Cet email est déjà utilisé");
            request.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(request, response);
            return;
        }

        Utilisateur utilisateur = new Utilisateur();
        utilisateur.setEmail(email);
        utilisateur.setMotDePasse(motDePasse);
        utilisateur.setRole("CLIENT");
        utilisateurDao.save(utilisateur);

        Client client = new Client();
        client.setNom(nom);
        client.setPrenom(prenom);
        client.setTelephone(telephone);
        client.setIdUtilisateur(utilisateur.getIdUtilisateur());
        clientDao.save(client);

        response.sendRedirect(request.getContextPath() + "/auth/login");
    }
}