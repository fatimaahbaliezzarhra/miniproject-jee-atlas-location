<!-- Implemented by Adam Chahid -->
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tableau de Bord - Superviseur - Atlas Location</title>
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
            <header class="content-header" style="margin-bottom: 24px;">
                <div class="content-title" style="flex-direction: column; align-items: flex-start; gap: 8px;">
                    <h1 style="font-size: 1.25rem;">Tableau de Bord Superviseur</h1>
                </div>
            </header>

            <div class="stats-grid">
                <article class="stat-card">
                    <div class="stat-icon primary">
                        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path></svg>
                    </div>
                    <div class="stat-content">
                        <div class="stat-value"><%= request.getAttribute("totalRevenue") != null ? request.getAttribute("totalRevenue") : "0.0" %> DH</div>
                        <div class="stat-label">Revenu Total Global</div>
                    </div>
                </article>

                <article class="stat-card">
                    <div class="stat-icon success">
                        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path></svg>
                    </div>
                    <div class="stat-content">
                        <div class="stat-value"><%= request.getAttribute("totalRentals") != null ? request.getAttribute("totalRentals") : "0" %></div>
                        <div class="stat-label">Total Locations</div>
                    </div>
                </article>

                <article class="stat-card">
                    <div class="stat-icon warning">
                        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path></svg>
                    </div>
                    <div class="stat-content">
                        <div class="stat-value"><%= request.getAttribute("revenueToday") != null ? request.getAttribute("revenueToday") : "0.0" %> DH</div>
                        <div class="stat-label">Revenu Aujourd'hui</div>
                    </div>
                </article>
            </div>

            <div class="section" style="margin-bottom: 16px;">
                <div class="section-header">
                    <h2 class="section-title">Actions Rapides</h2>
                </div>
                <div style="display: flex; gap: 12px; flex-wrap: wrap; padding: 0 20px 20px;">
                    <a href="${pageContext.request.contextPath}/supervisor/voitures?action=list" class="btn btn-primary" style="display: flex; align-items: center; gap: 8px;">
                        <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#ffffff" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="margin-right: 8px; vertical-align: middle;">
                            <path d="M19 17h2c.6 0 1-.4 1-1v-3c0-.9-.7-1.7-1.5-1.9C18.7 10.6 16 10 16 10s-1.3-1.4-2.2-2.3c-.5-.4-1.1-.7-1.8-.7H5c-.6 0-1.1.4-1.4.9l-1.4 2.9A3.7 3.7 0 0 0 2 12v4c0 .6.4 1 1 1h2"/>
                            <circle cx="7" cy="17" r="2"/>
                            <path d="M9 17h6"/>
                            <circle cx="17" cy="17" r="2"/>
                        </svg>
                        Gerer les Voitures
                    </a>
                    <a href="${pageContext.request.contextPath}/supervisor/locations?action=list" class="btn btn-outline" style="display: flex; align-items: center; gap: 8px;">
                        <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#ffffff" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="margin-right: 8px; vertical-align: middle;">
                            <path d="M19 17h2c.6 0 1-.4 1-1v-3c0-.9-.7-1.7-1.5-1.9C18.7 10.6 16 10 16 10s-1.3-1.4-2.2-2.3c-.5-.4-1.1-.7-1.8-.7H5c-.6 0-1.1.4-1.4.9l-1.4 2.9A3.7 3.7 0 0 0 2 12v4c0 .6.4 1 1 1h2"/>
                            <circle cx="7" cy="17" r="2"/>
                            <path d="M9 17h6"/>
                            <circle cx="17" cy="17" r="2"/>
                        </svg>
                        Voir toutes les Locations
                    </a>
                </div>
            </div>
        </main>
    </div>

</body>
</html>
