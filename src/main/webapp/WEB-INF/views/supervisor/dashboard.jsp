<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Tableau de Bord - Superviseur</title>
</head>
<body>
    <h1>Tableau de Bord Superviseur</h1>
    <p>Bienvenue, Superviseur !</p>

    <h2>Statistiques</h2>
    <table border="1" cellpadding="10" cellspacing="0">
        <tr>
            <th>Indicateur</th>
            <th>Valeur</th>
        </tr>
        <tr>
            <td>Revenu Total Global (MAD)</td>
            <!-- The Servlet will pass this attribute -->
            <td><%= request.getAttribute("totalRevenue") != null ? request.getAttribute("totalRevenue") : "0.0" %></td>
        </tr>
        <tr>
            <td>Nombre total de locations</td>
            <td><%= request.getAttribute("totalRentals") != null ? request.getAttribute("totalRentals") : "0" %></td>
        </tr>
        <tr>
            <td>Revenu d'aujourd'hui (MAD)</td>
            <td><%= request.getAttribute("revenueToday") != null ? request.getAttribute("revenueToday") : "0.0" %></td>
        </tr>
    </table>

    <br><hr><br>

    <h2>Actions</h2>
    <ul>
        <li><a href="${pageContext.request.contextPath}/supervisor/voitures?action=list">Gérer les Voitures</a></li>
        <li><a href="${pageContext.request.contextPath}/supervisor/locations?action=list">Voir toutes les Locations</a></li>
    </ul>

    <br>
    <form method="POST" action="${pageContext.request.contextPath}/auth/logout">
        <input type="hidden" name="action" value="logout">
        <button type="submit">Déconnexion</button>
    </form>
</body>
</html>