<!-- Implemented by Adam Chahid -->
<%@ page import="java.util.List" %>
<%@ page import="ma.estkhenifra.location.model.Categorie" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajouter une Voiture - Superviseur - Atlas Location</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <!-- Top Navbar -->
    <nav class="navbar" role="navigation" aria-label="Navigation principale">
        <a href="${pageContext.request.contextPath}/home" class="navbar-brand" aria-label="Atlas Location - Accueil">
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="#ffffff" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="margin-right: 8px;">
                <path d="M19 17h2c.6 0 1-.4 1-1v-3c0-.9-.7-1.7-1.5-1.9C18.7 10.6 16 10 16 10s-1.3-1.4-2.2-2.3c-.5-.4-1.1-.7-1.8-.7H5c-.6 0-1.1.4-1.4.9l-1.4 2.9A3.7 3.7 0 0 0 2 12v4c0 .6.4 1 1 1h2"/>
                <circle cx="7" cy="17" r="2"/>
                <path d="M9 17h6"/>
                <circle cx="17" cy="17" r="2"/>
            </svg>
            <span>Atlas Location</span>
        </a>
        <div class="navbar-actions">
            <div style="display: flex; align-items: center; gap: 15px;">
                <% if (session.getAttribute("user") != null) { %>
                    <span style="color: white;">
                        Superviseur
                        <span style="background: #dbeafe; color: #2563eb; padding: 2px 8px; border-radius: 9999px; font-size: 12px; font-weight: 600; margin-left: 8px; text-transform: uppercase;">Superviseur</span>
                    </span>
                    <form method="POST" action="${pageContext.request.contextPath}/auth/logout" style="display: inline;">
                        <input type="hidden" name="action" value="logout">
                        <button type="submit" class="btn btn-outline">Déconnexion</button>
                    </form>
                <% } else { %>
                    <a href="${pageContext.request.contextPath}/auth/login" class="btn btn-primary">Connexion</a>
                <% } %>
            </div>
        </div>
    </nav>

    <div class="page-container" style="padding: 40px 20px;">
        <main class="main-content" role="main" style="padding: 0; max-width: 600px; margin: 0 auto;">
            <header class="content-header" style="margin-bottom: 24px;">
                <h1 style="font-size: 1.25rem;">Ajouter une Voiture</h1>
            </header>

            <div class="table-card" style="padding: 24px;">
                <%
                    String error = (String) request.getAttribute("error");
                    if (error != null && !error.isEmpty()) {
                %>
                <div class="error-box">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
                    <span>${error}</span>
                </div>
                <%
                    }
                %>

                <form method="POST" action="${pageContext.request.contextPath}/supervisor/voitures" style="display: flex; flex-direction: column; gap: 20px;">
                    <div>
                        <label for="immatriculation" style="display: block; font-size: 12px; font-weight: 600; color: #1e293b; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.025em;">Immatriculation</label>
                        <input type="text" id="immatriculation" name="immatriculation" required autocomplete="off" class="form-control" value="${param.immatriculation}">
                    </div>

                    <div>
                        <label for="marque" style="display: block; font-size: 12px; font-weight: 600; color: #1e293b; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.025em;">Marque</label>
                        <input type="text" id="marque" name="marque" required autocomplete="off" class="form-control" value="${param.marque}">
                    </div>

                    <div>
                        <label for="modele" style="display: block; font-size: 12px; font-weight: 600; color: #1e293b; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.025em;">Modele</label>
                        <input type="text" id="modele" name="modele" required autocomplete="off" class="form-control" value="${param.modele}">
                    </div>

                    <div>
                        <label for="id_categorie" style="display: block; font-size: 12px; font-weight: 600; color: #1e293b; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.025em;">Categorie</label>
                        <select id="id_categorie" name="id_categorie" required class="form-control">
                            <option value="">-- Selectionner une categorie --</option>
                            <%
                                List<ma.estkhenifra.location.model.Categorie> categories = (List<ma.estkhenifra.location.model.Categorie>) request.getAttribute("categories");
                                if (categories != null) {
                                    for (ma.estkhenifra.location.model.Categorie c : categories) {
                            %>
                            <option value="<%= c.getIdCategorie() %>"><%= c.getLibelle() %> (<%= c.getPrixBaseJour() %> DH/jour)</option>
                            <%
                                    }
                                }
                            %>
                        </select>
                    </div>

                    <div style="display: flex; gap: 12px; margin-top: 8px;">
                        <button type="submit" class="btn btn-primary" style="flex: 1; padding: 12px;">Enregistrer</button>
                        <a href="${pageContext.request.contextPath}/supervisor/voitures?action=list" class="btn btn-outline" style="flex: 1; text-align: center; padding: 12px;">Annuler</a>
                    </div>
                </form>
            </div>

            <div style="margin-top: 20px; text-align: center;">
                <a href="${pageContext.request.contextPath}/supervisor/dashboard" class="btn btn-outline">Retour au tableau de bord</a>
            </div>
        </main>
    </div>

</body>
</html>
