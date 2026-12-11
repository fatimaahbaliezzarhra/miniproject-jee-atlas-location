# Atlas Location

Application web de gestion de location de voitures développée en Java EE (Architecture MVC).

## 🛠️ Technologies utilisées
- **Langage :** Java 17
- **Serveur d'application :** Apache Tomcat 10 (Jakarta EE)
- **Base de données :** MySQL 8
- **Frontend :** JSP, HTML, CSS, JavaScript
- **Architecture :** MVC en couches (Web, Service, DAO)

## 📋 Prérequis
- JDK 17 installé
- Apache Tomcat 10 configuré dans Eclipse (ou IntelliJ)
- MySQL 8 installé et en cours d'exécution
- Le connecteur MySQL JDBC (`mysql-connector-j.jar`) ajouté dans le dossier `WEB-INF/lib`

## 🚀 Installation et Déploiement

### 1. Base de données
1. Ouvrez MySQL Workbench.
2. Exécutez le script `schema.sql` pour créer la base de données et les tables et insérer les données de test.

### 2. Configuration de la connexion
Ouvrez le fichier `src/main/java/ma/estkhenifra/location/util/DBConnection.java` et vérifiez que les identifiants correspondent à votre configuration MySQL locale :
- `URL = "jdbc:mysql://localhost:3306/location_voitures"`
- `USER = "root"` 
- `PASSWORD = "0000"`

### 3. Lancement de l'application
1. Importez le projet dans Eclipse (File > Import > Existing Projects into Workspace).
2. Ajoutez le projet à votre serveur Tomcat 10.
3. Démarrez le serveur.
4. Accédez à l'application via : `http://localhost:8080/AtlasLocation/`

## 🔐 Comptes de démonstration
Pour tester l'application, voici les comptes créés par défaut dans le script `schema.sql` :

**Superviseur (Admin) :**
- Email : `admin@estkhenifra.ma`
- Mot de passe : `admin123`

**Client :**
- Email : `fatima@gmail.com`
- Mot de passe : `client123`

## 👥 Auteurs
- Fatima Ezzahra Ahbali
- Adam Chahid
