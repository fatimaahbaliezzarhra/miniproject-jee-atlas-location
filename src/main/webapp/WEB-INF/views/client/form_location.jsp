<%@ page import="java.util.List" %>
<%@ page import="ma.estkhenifra.location.model.Voiture" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Louer une Voiture - Client</title>
</head>
<body>
    <h1>Louer une Voiture</h1>

    <p style="color:red">${error}</p>

    <form method="POST" action="${pageContext.request.contextPath}/client/location">
        <div>
            <label>Voiture: </label>
            <select name="id_voiture" required>
                <option value="">-- Sélectionner une voiture --</option>
                <%
                    List<ma.estkhenifra.location.model.Voiture> voitures = (List<ma.estkhenifra.location.model.Voiture>) request.getAttribute("voitures");
                    if (voitures != null) {
                        for (ma.estkhenifra.location.model.Voiture v : voitures) {
                %>
                <option value="<%= v.getIdVoiture() %>"><%= v.getMarque() %> <%= v.getModele() %> - <%= v.getImmatriculation() %> (<%= v.getStatut() %>)</option>
                <%
                        }
                    }
                %>
            </select>
        </div>
        <br>
        <div>
            <label>Date de début: </label>
            <input type="date" name="date_debut" required>
        </div>
        <br>
        <div>
            <label>Date de fin: </label>
            <input type="date" name="date_fin" required>
        </div>
        <br>
        <button type="submit">Réserver</button>
        <a href="${pageContext.request.contextPath}/client/location?action=dashboard">Annuler</a>
    </form>

    <br>
    <a href="${pageContext.request.contextPath}/client/location?action=dashboard">Retour au tableau de bord</a>
</body>
</html>