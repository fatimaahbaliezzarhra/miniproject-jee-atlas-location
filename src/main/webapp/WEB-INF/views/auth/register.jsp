<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inscription - Atlas Location</title>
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
            <a href="${pageContext.request.contextPath}/home" class="btn btn-outline">Accueil</a>
        </div>
    </nav>

    <div class="page-container" style="padding: 40px 20px;">
        <main style="display: flex; align-items: center; justify-content: center; min-height: calc(100vh - 80px); padding: 20px;">
            <div class="table-card" style="width: 100%; max-width: 440px; padding: 32px;">
                <div style="text-align: center; margin-bottom: 24px;">
                    <h1 style="font-size: 1.5rem; font-weight: 700; color: #1e293b; margin-bottom: 8px;">Inscription</h1>
                    <p style="color: #64748b; font-size: 14px;">Creez votre compte Atlas Location</p>
                </div>

                <%
                    String error = (String) request.getAttribute("error");
                    if (error != null && !error.isEmpty()) {
                %>
                <div class="error-box" style="margin-bottom: 20px;">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="8" x2="12" y2="12"></line><line x1="12" y1="16" x2="12.01" y2="16"></line></svg>
                    <span>${error}</span>
                </div>
                <%
                    }
                %>

                <form method="POST" action="${pageContext.request.contextPath}/auth/register" style="display: flex; flex-direction: column; gap: 16px;">
                    <input type="hidden" name="action" value="register">

                    <div>
                        <label for="email" style="display: block; font-size: 12px; font-weight: 600; color: #1e293b; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.025em;">Email</label>
                        <input type="email" id="email" name="email" required autocomplete="email" class="form-control" value="${param.email}">
                    </div>

                    <div>
                        <label for="motDePasse" style="display: block; font-size: 12px; font-weight: 600; color: #1e293b; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.025em;">Mot de passe</label>
                        <input type="password" id="motDePasse" name="motDePasse" required autocomplete="new-password" class="form-control">
                    </div>

                    <div>
                        <label for="nom" style="display: block; font-size: 12px; font-weight: 600; color: #1e293b; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.025em;">Nom</label>
                        <input type="text" id="nom" name="nom" required autocomplete="family-name" class="form-control" value="${param.nom}">
                    </div>

                    <div>
                        <label for="prenom" style="display: block; font-size: 12px; font-weight: 600; color: #1e293b; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.025em;">Prenom</label>
                        <input type="text" id="prenom" name="prenom" required autocomplete="given-name" class="form-control" value="${param.prenom}">
                    </div>

                    <div>
                        <label for="telephone" style="display: block; font-size: 12px; font-weight: 600; color: #1e293b; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.025em;">Telephone</label>
                        <input type="tel" id="telephone" name="telephone" required autocomplete="tel" class="form-control" value="${param.telephone}">
                    </div>

                    <button type="submit" class="btn btn-primary" style="width: 100%; padding: 12px; margin-top: 8px;">S'inscrire</button>
                </form>

                <p style="text-align: center; margin-top: 20px; font-size: 13px; color: #64748b;">
                    Deja un compte ? <a href="${pageContext.request.contextPath}/auth/login" style="color: #2563eb; font-weight: 500; text-decoration: none;">Se connecter</a>
                </p>
            </div>
        </main>
    </div>

</body>
</html>