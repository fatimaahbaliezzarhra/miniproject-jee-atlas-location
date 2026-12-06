<%@ page import="java.util.List" %>
<%@ page import="ma.estkhenifra.location.model.Categorie" %>
<%@ page import="ma.estkhenifra.location.model.Voiture" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion des Voitures - Superviseur</title>
</head>
<body>
    <h1>Liste des Voitures</h1>

    <a href="${pageContext.request.contextPath}/supervisor/voitures?action=form">Ajouter une voiture</a>
    <br><br>

    <form method="GET" action="${pageContext.request.contextPath}/supervisor/voitures">
        <input type="hidden" name="action" value="list">
        <label>Rechercher par marque: </label>
        <input type="text" name="searchMarque" value="${searchMarque}">
        <button type="submit">Filtrer</button>
    </form>
    <br>

    <table border="1" cellpadding="5" cellspacing="0">
        <thead>
            <tr>
                <th>ID</th>
                <th>Immatriculation</th>
                <th>Marque</th>
                <th>Modèle</th>
                <th>Statut</th>
                <th>Catégorie</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<ma.estkhenifra.location.model.Voiture> voitures = (List<ma.estkhenifra.location.model.Voiture>) request.getAttribute("voitures");
                List<ma.estkhenifra.location.model.Categorie> categories = (List<ma.estkhenifra.location.model.Categorie>) request.getAttribute("categories");
                if (voitures != null) {
                    for (ma.estkhenifra.location.model.Voiture v : voitures) {
            %>
            <tr>
                <td><%= v.getIdVoiture() %></td>
                <td><%= v.getImmatriculation() %></td>
                <td><%= v.getMarque() %></td>
                <td><%= v.getModele() %></td>
                <td><%= v.getStatut() %></td>
                <td>
                    <%
                        String catName = "";
                        List<Categorie> cats = (List<Categorie>) request.getAttribute("categories");
                        if (cats != null) {
                            for (ma.estkhenifra.location.model.Categorie c : cats) {
                                if (c.getIdCategorie() == v.getIdCategorie()) {
                                    catName = c.getLibelle();
                                    break;
                                }
                            }
                        }
                        out.print(catName.isEmpty()? "Non définie" : catName);
                    %>
                </td>
                <td>
                    <a href="${pageContext.request.contextPath}/supervisor/voitures?action=delete&id=<%= v.getIdVoiture() %>" onclick="return confirm('Supprimer cette voiture ?');">Supprimer</a>
                </td>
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