<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Connexion - Location de Voitures</title>
</head>
<body>
    <h1>Connexion</h1>

    <p style="color:red">${error}</p>

    <form method="POST" action="${pageContext.request.contextPath}/auth/login">
        <input type="hidden" name="action" value="login">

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
        <button type="submit">Se connecter</button>
    </form>

    <br>
    <a href="${pageContext.request.contextPath}/auth/register">Créer un compte</a>
</body>
</html>