<!-- Implemented by Adam Chahid -->
<%@ page import="java.util.List" %>
<%@ page import="ma.estkhenifra.location.model.Voiture" %>
<%@ page import="ma.estkhenifra.location.model.Categorie" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/style.css">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Atlas Location - Tableau de Bord</title>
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
                        ${sessionScope.client.prenom} ${sessionScope.client.nom}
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

    <div style="display: flex; gap: 20px; align-items: flex-start; padding: 20px; max-width: 1200px; margin: 0 auto;">

        <!-- LEFT SIDEBAR -->
        <div style="flex: 0 0 250px; background: #ffffff; padding: 20px; border-radius: 12px; box-shadow: 0 4px 6px rgba(0,0,0,0.05);">
            <h3>Catégories</h3>
            <form method="GET" action="${pageContext.request.contextPath}/home">
                <%
                    List<Categorie> categories = (List<Categorie>) request.getAttribute("categories");
                    String selectedCategorie = (String) request.getAttribute("selectedCategorie");
                %>
                <%
                    if (categories != null && !categories.isEmpty()) {
                        for (Categorie c : categories) {
                %>
                <div style="margin-bottom: 10px;">
                    <label style="display: flex; align-items: center; gap: 10px; cursor: pointer;">
                        <input type="checkbox" name="idCategorie" value="<%= c.getIdCategorie() %>" <%= selectedCategorie != null && selectedCategorie.equals(String.valueOf(c.getIdCategorie())) ? "checked" : "" %> style="width: 16px; height: 16px; accent-color: #2563eb;">
                        <span><%= c.getLibelle() %></span>
                    </label>
                </div>
                <%
                            }
                        } else {
                %>
                <p style="color: #6b7280; font-size: 13px;">Aucune catégorie</p>
                <%
                        }
                %>
                <button type="submit" class="btn btn-primary" style="width: 100%; margin-top: 15px;">Filtrer</button>
                <a href="${pageContext.request.contextPath}/home" class="btn btn-outline" style="display: block; text-align: center; width: 100%; margin-top: 10px;">Réinitialiser</a>
            </form>
        </div>

        <!-- RIGHT MAIN CONTENT -->
        <div style="flex: 1; background: #ffffff; padding: 20px; border-radius: 12px; box-shadow: 0 4px 6px rgba(0,0,0,0.05);">

            <!-- SEARCH BAR ON TOP -->
            <form method="GET" action="${pageContext.request.contextPath}/home" style="display: flex; gap: 10px; margin-bottom: 20px;">
                <input type="hidden" name="action" value="list">
                <input type="text" name="searchMarque" class="form-control" placeholder="Rechercher une voiture par marque..." value="${searchMarque}" style="flex: 1;">
                <button type="submit" class="btn btn-primary">Rechercher</button>
            </form>

            <h2 style="font-size: 1.25rem; font-weight: 700; color: #1e293b; margin-bottom: 16px;">Voitures Trouvées</h2>
            <table class="data-table" style="width: 100%; border-collapse: collapse;">
                <thead>
                    <tr>
                        <th scope="col" style="padding: 12px 16px; text-align: left; font-weight: 600; font-size: 11px; text-transform: uppercase; letter-spacing: 0.05em; color: #64748b; border-bottom: 2px solid #e5e7eb; white-space: nowrap;">Marque & Modèle</th>
                        <th scope="col" style="padding: 12px 16px; text-align: left; font-weight: 600; font-size: 11px; text-transform: uppercase; letter-spacing: 0.05em; color: #64748b; border-bottom: 2px solid #e5e7eb; white-space: nowrap;">Immatriculation</th>
                        <th scope="col" style="padding: 12px 16px; text-align: left; font-weight: 600; font-size: 11px; text-transform: uppercase; letter-spacing: 0.05em; color: #64748b; border-bottom: 2px solid #e5e7eb; white-space: nowrap;">Catégorie</th>
                        <th scope="col" style="padding: 12px 16px; text-align: left; font-weight: 600; font-size: 11px; text-transform: uppercase; letter-spacing: 0.05em; color: #64748b; border-bottom: 2px solid #e5e7eb; white-space: nowrap;">Prix/Jour</th>
                        <th scope="col" style="padding: 12px 16px; text-align: left; font-weight: 600; font-size: 11px; text-transform: uppercase; letter-spacing: 0.05em; color: #64748b; border-bottom: 2px solid #e5e7eb; white-space: nowrap;">Statut</th>
                        <th scope="col" style="padding: 12px 16px; text-align: left; font-weight: 600; font-size: 11px; text-transform: uppercase; letter-spacing: 0.05em; color: #64748b; border-bottom: 2px solid #e5e7eb; white-space: nowrap;">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<Voiture> voitures = (List<Voiture>) request.getAttribute("voitures");
                        categories = (List<Categorie>) request.getAttribute("categories");

                        if (voitures != null && !voitures.isEmpty()) {
                            for (Voiture v : voitures) {
                                String catName = "";
                                String catPrice = "";
                                if (categories != null) {
                                    for (Categorie c : categories) {
                                        if (c.getIdCategorie() == v.getIdCategorie()) {
                                            catName = c.getLibelle();
                                            catPrice = c.getPrixBaseJour() != null ? c.getPrixBaseJour().toString() : "";
                                            break;
                                        }
                                    }
                                }
                                String statut = v.getStatut();
                                String statusClass = "status-maintenance";
                                boolean isAvailable = "DISPONIBLE".equals(statut);
                                boolean isRented = "LOUE".equals(statut);

                                if (isAvailable) statusClass = "status-disponible";
                                else if (isRented) statusClass = "status-loue";
                        %>
                        <tr>
                            <td style="padding: 12px 16px; border-bottom: 1px solid #f1f5f9;">
                                <div style="display: flex; flex-direction: column; gap: 2px;">
                                    <span style="font-weight: 600; color: #1e293b; font-size: 14px;"><%= v.getMarque() %> <%= v.getModele() %></span>
                                    <span style="font-size: 12px; color: #64748b;"><%= v.getImmatriculation() %></span>
                                </div>
                            </td>
                            <td style="padding: 12px 16px; border-bottom: 1px solid #f1f5f9;"><%= v.getImmatriculation() %></td>
                            <td style="padding: 12px 16px; border-bottom: 1px solid #f1f5f9;">
                                <span style="display: inline-block; padding: 4px 8px; font-size: 11px; font-weight: 500; border-radius: 4px; background: #dbeafe; color: #2563eb;"><%= catName.isEmpty() ? "Non définie" : catName %></span>
                            </td>
                            <td style="padding: 12px 16px; border-bottom: 1px solid #f1f5f9; font-weight: 600; color: #1e293b;"><%= catPrice.isEmpty() ? "-" : catPrice + " DH" %></td>
                            <td style="padding: 12px 16px; border-bottom: 1px solid #f1f5f9;">
                                <span class="status-badge <%= statusClass %>" style="display: inline-flex; align-items: center; gap: 4px; padding: 4px 10px; font-size: 12px; font-weight: 600; border-radius: 6px; text-transform: capitalize;"><%= v.getStatut() %></span>
                            </td>
                            <td style="padding: 12px 16px;">
                                <%
                                    if (isAvailable) {
                                    // Build the URL here to prevent compilation errors
                                    String rentUrl = request.getContextPath() + "/client/location?action=rent&idVoiture=" + v.getIdVoiture();
                            %>
                            <a href="<%= rentUrl %>" class="btn btn-primary" style="padding: 6px 12px; font-size: 12px; text-decoration: none; border-radius: 6px; display: inline-block;">Réserver</a>
                            <%
                                } else if (isRented) {
                            %>
                            <button disabled style="background: #e5e7eb; color: #94a3b8; padding: 6px 12px; font-size: 12px; font-weight: 600; border: none; border-radius: 6px; cursor: not-allowed;">Indisponible</button>
                            <%
                                } else {
                            %>
                            <button disabled style="background: #fef3c7; color: #d97706; padding: 6px 12px; font-size: 12px; font-weight: 600; border: none; border-radius: 6px; cursor: not-allowed;">En maintenance</button>
                            <%
                                }
                            %>
                        </td>
                    </tr>
                    <%
                            }
                        } else {
                    %>
                    <tr>
                        <td colspan="6" style="padding: 40px; text-align: center;">
                            <div style="text-align: center; padding: 40px;">
                                <div style="margin-bottom: 16px;">
                                    <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="#9ca3af" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M19 17h2c.6 0 1-.4 1-1v-3c0-.9-.7-1.7-1.5-1.9C18.7 10.6 16 10 16 10s-1.3-1.4-2.2-2.3c-.5-.4-1.1-.7-1.8-.7H5c-.6 0-1.1.4-1.4.9l-1.4 2.9A3.7 3.7 0 0 0 2 12v4c0 .6.4 1 1 1h2"/>
                                        <circle cx="7" cy="17" r="2"/>
                                        <path d="M9 17h6"/>
                                        <circle cx="17" cy="17" r="2"/>
                                    </svg>
                                </div>
                                <h3 style="color: #374151; margin-bottom: 5px; font-size: 1rem; font-weight: 600;">Aucune voiture trouvée</h3>
                                <p style="color: #6b7280; font-size: 13px;">Le parc automobile est vide pour le moment.</p>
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

    <script>
        // Checkbox visual toggle for category items
        document.addEventListener('DOMContentLoaded', function() {
            const checkboxes = document.querySelectorAll('input[name="idCategorie"]');

            checkboxes.forEach(function(checkbox) {
                checkbox.addEventListener('change', function() {
                    // Could add AJAX filtering here if needed
                });
            });
        });
    </script>

</body>
</html>
