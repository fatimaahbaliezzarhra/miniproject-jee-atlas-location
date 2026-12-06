<%@ page import="java.util.List" %>
<%@ page import="ma.estkhenifra.location.model.Categorie" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ajouter une Voiture - Superviseur</title>
</head>
<body>
    <h1>Ajouter une Voiture</h1>

    <p style="color:red">${error}</p>

    <form method="POST" action="${pageContext.request.contextPath}/supervisor/voitures">
        <div>
            <label>Immatriculation: </label>
            <input type="text" name="immatriculation" required>
        </div>
        <br>
        <div>
            <label>Marque: </label>
            <input type="text" name="marque" required>
        </div>
        <br>
        <div>
            <label>Modèle: </label>
            <input type="text" name="modele" required>
        </div>
        <br>
        <div>
            <label>Catégorie: </label>
            <select name="id_categorie" required>
                <option value="">-- Sélectionner une catégorie --</option>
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
        <br>
        <button type="submit">Enregistrer</button>
        <a href="${pageContext.request.contextPath}/supervisor/voitures?action=list">Annuler</a>
    </form>

    <br>
    <a href="${pageContext.request.contextPath}/supervisor/dashboard">Retour au tableau de bord</a>
</body>
</html>