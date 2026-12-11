<%@ page import="java.util.List" %>
<%@ page import="ma.estkhenifra.location.model.Location" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Toutes les Locations - Superviseur - Atlas Location</title>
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
        <main class="main-content" role="main" style="padding: 0;">
            <%
                String success = (String) session.getAttribute("success");
                if (success != null) {
                    session.removeAttribute("success");
            %>
            <div style="background: #d1fae5; color: #065f46; padding: 10px; border-radius: 8px; margin-bottom: 15px;">${success}</div>
            <%
                }
            %>
            <header class="content-header" style="margin-bottom: 24px;">
                <h1 style="font-size: 1.25rem;">Toutes les Locations</h1>
            </header>

            <div class="table-card">
                <div class="table-container">
                    <table class="data-table" role="table">
                        <thead>
                            <tr>
                                <th scope="col">ID</th>
                                <th scope="col">Date Debut</th>
                                <th scope="col">Date Fin</th>
                                <th scope="col">Montant Total</th>
                                <th scope="col">Statut</th>
                                <th scope="col">Client ID</th>
                                <th scope="col">Voiture ID</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                List<ma.estkhenifra.location.model.Location> locations = (List<ma.estkhenifra.location.model.Location>) request.getAttribute("locations");
                                if (locations != null && !locations.isEmpty()) {
                                    for (ma.estkhenifra.location.model.Location l : locations) {
                                        String statut = l.getStatut();
                                        String statusClass = "status-maintenance";
                                        if ("RESERVE".equals(statut)) statusClass = "status-disponible";
                                        else if ("EN_COURS".equals(statut) || "LOUE".equals(statut)) statusClass = "status-loue";
                                        else if ("TERMINE".equals(statut)) statusClass = "status-maintenance";
                                        else if ("ANNULE".equals(statut)) statusClass = "status-maintenance";
                            %>
                            <tr>
                                <td><%= l.getIdLocation() %></td>
                                <td><%= l.getDateDebut() %></td>
                                <td><%= l.getDateFin() %></td>
                                <td class="price-cell"><%= l.getMontantTotal() %> DH</td>
                                <td><span class="status-badge <%= statusClass %>"><%= statut %></span></td>
                                <td><%= l.getIdClient() %></td>
                                <td><%= l.getIdVoiture() %></td>
                            </tr>
                            <%
                                    }
                                } else {
                            %>
                            <tr>
                                <td colspan="7">
                                    <div class="empty-state">
                                        <div class="empty-icon" aria-hidden="true">
                                            <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                                                <path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path>
                                                <polyline points="3.27 6.96 12 12.01 20.73 6.96"></polyline>
                                                <line x1="12" y1="22.08" x2="12" y2="12"></line>
                                            </svg>
                                        </div>
                                        <h3 class="empty-title">Aucune location</h3>
                                        <p class="empty-text">Aucune location trouvee pour le moment.</p>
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