<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Inscription - Location de Voitures</title>
</head>
<body>
    <h1>Inscription</h1>

    <p style="color:red">${error}</p>

    <form method="POST" action="${pageContext.request.contextPath}/auth/register">
        <input type="hidden" name="action" value="register">

        <div>
            <label>Email: </label>
            <input type="email" name="email" required>
        </div>
        <br>
        <div>
            <label>Mot de passe: </label>
            <input type="password" name="motDePasse" required>
        </div>
        <br>
        <div>
            <label>Nom: </label>
            <input type="text" name="nom" required>
        </div>
        <br>
        <div>
            <label>Prénom: </label>
            <input type="text" name="prenom" required>
        </div>
        <br>
        <div>
            <label>Téléphone: </label>
            <input type="text" name="telephone" required>
        </div>
        <br>
        <button type="submit">S'inscrire</button>
    </form>

    <br>
    <a href="${pageContext.request.contextPath}/auth/login">Déjà un compte ? Connectez-vous</a>
</body>
</html>