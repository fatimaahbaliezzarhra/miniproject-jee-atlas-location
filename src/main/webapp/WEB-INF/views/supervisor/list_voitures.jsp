<!-- Implemented by Adam Chahid -->
<%@ page import="java.util.List" %>
<%@ page import="ma.estkhenifra.location.model.Categorie" %>
<%@ page import="ma.estkhenifra.location.model.Voiture" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Voitures - Superviseur - Atlas Location</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <!-- Top Navbar - EXACT COPY FROM dashboard.jsp -->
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
        <main class="main-content" role="main" style="padding: 0;">
            <header class="content-header" style="margin-bottom: 24px;">
                <div class="content-title" style="flex-wrap: wrap; gap: 12px;">
                    <h1 style="font-size: 1.25rem;">Liste des Voitures</h1>
                    <a href="${pageContext.request.contextPath}/supervisor/voitures?action=form" class="btn btn-primary" style="display: inline-block; width: auto; padding: 10px 20px; margin-bottom: 20px;">+ Ajouter une voiture</a>
                </div>
            </header>

            <div class="table-card">
                <%
                    String success = (String) session.getAttribute("success");
                    if (success != null) {
                        session.removeAttribute("success");
                %>
                <div style="background: #d1fae5; color: #065f46; padding: 10px; border-radius: 8px; margin-bottom: 15px;">${success}</div>
                <%
                    }
                %>
                <div class="filters-bar" style="border-bottom: none; padding-bottom: 0; margin-bottom: 20px;">
                    <form method="GET" action="${pageContext.request.contextPath}/supervisor/voitures" class="search-form">
                        <input type="hidden" name="action" value="list">
                        <input type="text" name="searchMarque" class="search-input" placeholder="Rechercher par marque..." value="${searchMarque}">
                        <button type="submit" class="btn btn-primary search-btn">Filtrer</button>
                        <a href="${pageContext.request.contextPath}/supervisor/voitures?action=list" class="btn btn-outline search-btn">Reset</a>
                    </form>
                </div>

                <div class="table-container">
                    <table class="data-table" role="table">
                        <thead>
                            <tr>
                                <th scope="col">ID</th>
                                <th scope="col">Immatriculation</th>
                                <th scope="col">Marque</th>
                                <th scope="col">Modele</th>
                                <th scope="col">Statut</th>
                                <th scope="col">Categorie</th>
                                <th scope="col">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                List<ma.estkhenifra.location.model.Voiture> voitures = (List<ma.estkhenifra.location.model.Voiture>) request.getAttribute("voitures");
                                List<ma.estkhenifra.location.model.Categorie> categories = (List<ma.estkhenifra.location.model.Categorie>) request.getAttribute("categories");
                                if (voitures != null && !voitures.isEmpty()) {
                                    for (Voiture v : voitures) {
                                        String catName = "";
                                        if (categories != null) {
                                            for (Categorie c : categories) {
                                                if (c.getIdCategorie() == v.getIdCategorie()) {
                                                    catName = c.getLibelle();
                                                    break;
                                                }
                                            }
                                        }
                                        // Build the URL outside the HTML tag to stop Eclipse from breaking
                                        String deleteUrl = request.getContextPath() + "/supervisor/voitures?action=delete&id=" + v.getIdVoiture();
%>
            <tr>
                <td><%= v.getIdVoiture() %></td>
                <td><%= v.getImmatriculation() %></td>
                <td><%= v.getMarque() %></td>
                <td><%= v.getModele() %></td>
                <td>
                    <span class="status-badge <%= "DISPONIBLE".equals(v.getStatut()) ? "badge-success" : "badge-danger" %>">
                        <%= v.getStatut() %>
                    </span>
                </td>
                <td><span class="category-badge"><%= catName.isEmpty() ? "Non définie" : catName %></span></td>
                <td>
                    <!-- Use the variable we built above, and add the confirm popup -->
                    <a href="<%= deleteUrl %>" class="action-btn" style="background: #fee2e2; color: #ef4444; padding: 6px 12px; font-size: 12px; text-decoration: none; border-radius: 4px;" onclick="return confirm('Êtes-vous sûr de vouloir supprimer cette voiture ?');">Supprimer</a>
                </td>
            </tr>
<%
        }
    } else {
%>
            <tr>
                <td colspan="7">
                    <div class="empty-state" style="text-align: center; padding: 40px;">
                        <div class="empty-icon" style="margin-bottom: 15px;">
                            <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="#9ca3af" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M19 17h2c.6 0 1-.4 1-1v-3c0-.9-.7-1.7-1.5-1.9C18.7 10.6 16 10 16 10s-1.3-1.4-2.2-2.3c-.5-.4-1.1-.7-1.8-.7H5c-.6 0-1.1.4-1.4.9l-1.4 2.9A3.7 3.7 0 0 0 2 12v4c0 .6.4 1 1 1h2"/>
                                <circle cx="7" cy="17" r="2"/>
                                <path d="M9 17h6"/>
                                <circle cx="17" cy="17" r="2"/>
                            </svg>
                        </div>
                        <h3 class="empty-title" style="color: #374151; margin-bottom: 5px;">Aucune voiture trouvée</h3>
                        <p class="empty-text" style="color: #6b7280;">Commencez par ajouter votre première voiture au parc.</p>
                    </div>
                </td>
            </tr>
<%
    }
%>
                        </tbody>
                    </table>
                </div>
            </div>

            <div style="text-align: center; margin-top: 30px; width: 100%;">
                <a href="${pageContext.request.contextPath}/supervisor/dashboard" class="btn btn-outline">Retour au tableau de bord</a>
            </div>
        </main>
    </div>

</body>
</html>
