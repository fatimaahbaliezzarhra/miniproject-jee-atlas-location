<%@ page import="java.util.List" %>
<%@ page import="ma.estkhenifra.location.model.Location" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Toutes les Locations - Superviseur</title>
</head>
<body>
    <h1>Toutes les Locations</h1>

    <table border="1" cellpadding="5" cellspacing="0">
        <thead>
            <tr>
                <th>ID</th>
                <th>Date Début</th>
                <th>Date Fin</th>
                <th>Montant Total</th>
                <th>Statut</th>
                <th>Client ID</th>
                <th>Voiture ID</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<ma.estkhenifra.location.model.Location> locations = (List<ma.estkhenifra.location.model.Location>) request.getAttribute("locations");
                if (locations != null) {
                    for (ma.estkhenifra.location.model.Location l : locations) {
            %>
            <tr>
                <td><%= l.getIdLocation() %></td>
                <td><%= l.getDateDebut() %></td>
                <td><%= l.getDateFin() %></td>
                <td><%= l.getMontantTotal() %></td>
                <td><%= l.getStatut() %></td>
                <td><%= l.getIdClient() %></td>
                <td><%= l.getIdVoiture() %></td>
            </tr>
            <%
                    }
                }
            %>
        </tbody>
    </table>

    <br>
    <a href="${pageContext.request.contextPath}/supervisor/dashboard">Retour au tableau de bord</a>
</body>
</html>