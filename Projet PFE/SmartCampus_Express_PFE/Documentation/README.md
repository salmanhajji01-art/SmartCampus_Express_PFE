# SmartCampus Express – ENSA (Version Express)

## Prérequis
- PHP 8.1+
- Composer
- SQL Server 2019+ (+ extension sqlsrv pour PHP)
- Node (optionnel, non requis ici)
- Maven + JDK 17 pour l’application JavaFX

## Étapes d’installation

### 1) Base de données SQL Server
- Ouvrir SQL Server Management Studio
- Exécuter le script: `SQL_Server_Database/smartcampus.sql`
- (Optionnel) Exécuter `SQL_Server_Database/Stored_Procedures.sql`

### 2) Backend Laravel (API)
```
cd Laravel_Backend
composer install
cp .env.example .env
# Éditer .env pour DB_* si besoin
php artisan key:generate
php artisan serve
```
L’API sera disponible sur `http://127.0.0.1:8000/api`

Comptes de test :
- Admin: `admin@ensa.ac.ma` / `admin123`
- Prof: `karim@ensa.ac.ma` / `prof123`
- Étudiant: `sara@ensa.ac.ma` / `student123`

### 3) Frontend JS
Ouvrir `Frontend_JS/index.html` dans un navigateur (après avoir lancé l’API).

### 4) Application JavaFX
```
cd Java_Desktop_App
mvn javafx:run
```
Ou exécuter `MainApp` depuis IntelliJ/Eclipse.

## Modules livrés
- Authentification express (Basic)
- Cours, Notes, Annonces (API REST)
- Tableau de bord prof (JS)
- Application étudiant (JavaFX)
- SQL Server (tables + données de test + SP)

## Remarques
Cette version express vise la démonstration rapide. Pour une version production :
- Utiliser mots de passe hashés (bcrypt)
- Mettre en place Sanctum/Passport
- Écrire migrations Laravel
- Gérer rôles/permissions (spatie/laravel-permission)