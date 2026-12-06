<%@ page import="java.util.List" %>
<%@ page import="ma.estkhenifra.location.model.Location" %>
<%@ page import="ma.estkhenifra.location.model.Voiture" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Mon Espace Client - Location de Voitures</title>
</head>
<body>
    <h1>Mon Espace Client</h1>

    <%
        ma.estkhenifra.location.model.Client client = (ma.estkhenifra.location.model.Client) request.getAttribute("client");
        if (client != null) {
    %>
    <p>Bienvenue, <strong><%= client.getPrenom() %> <%= client.getNom() %></strong></p>
    <%
        }
    %>

    <br>
    <a href="${pageContext.request.contextPath}/client/location?action=rent">Louer une nouvelle voiture</a>
    <br><br>

    <h2>Mes Locations</h2>

    <table border="1" cellpadding="5" cellspacing="0">
        <thead>
            <tr>
                <th>Voiture</th>
                <th>Date Début</th>
                <th>Date Fin</th>
                <th>Montant Total</th>
                <th>Statut</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<ma.estkhenifra.location.model.Location> locations = (List<ma.estkhenifra.location.model.Location>) request.getAttribute("locations");
                List<ma.estkhenifra.location.model.Voiture> voitures = (List<ma.estkhenifra.location.model.Voiture>) request.getAttribute("voitures");
                if (locations != null) {
                    for (ma.estkhenifra.location.model.Location l : locations) {
            %>
            <tr>
                <td>
                    <%
                        String voitureInfo = "Voiture #" + l.getIdVoiture();
                        if (voitures != null) {
                            for (ma.estkhenifra.location.model.Voiture v : voitures) {
                                if (v.getIdVoiture() == l.getIdVoiture()) {
                                    voitureInfo = v.getMarque() + " " + v.getModele() + " (" + v.getImmatriculation() + ")";
                                    break;
                                }
                            }
                        }
                        out.print(voitureInfo);
                    %>
                </td>
                <td><%= l.getDateDebut() %></td>
                <td><%= l.getDateFin() %></td>
                <td><%= l.getMontantTotal() %> DH</td>
                <td><%= l.getStatut() %></td>
                <td>
                    <%
                        if ("RESERVE".equals(l.getStatut())) {
                    %>
                    <a href="${pageContext.request.contextPath}/client/location?action=cancel&id=<%= l.getIdLocation() %>" onclick="return confirm('Annuler cette réservation ?');">Annuler</a>
                    <%
                        } else {
                            out.print("-");
                        }
                    %>
                </td>
            </tr>
            <%
                    }
                }
            %>
        </tbody>
    </table>

    <br>
    <form method="POST" action="${pageContext.request.contextPath}/auth/logout">
        <input type="hidden" name="action" value="logout">
        <button type="submit">Déconnexion</button>
    </form>
</body>
</html>