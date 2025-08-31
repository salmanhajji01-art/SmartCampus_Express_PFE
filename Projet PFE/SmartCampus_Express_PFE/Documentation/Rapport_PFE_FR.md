# Rapport PFE – SmartCampus Express (ENSA)

## 1. Résumé
SmartCampus Express est une plateforme minimaliste de gestion universitaire permettant la consultation des notes, la gestion des cours et la diffusion d'annonces.

## 2. Contexte et objectifs
- Centraliser des fonctionnalités clés : authentification, cours, notes, annonces.
- Proposer une architecture multi-technologies : Laravel (API), JavaFX (client étudiant), JavaScript (tableau de bord prof), SQL Server (BDD).

## 3. Architecture
- **Backend (Laravel)** : expose des endpoints REST.
- **Base de données (SQL Server)** : tables `users`, `courses`, `grades`, `announcements`.
- **Frontend (JavaScript)** : tableau de bord pour enseignants.
- **Client lourd (JavaFX)** : application pour étudiants.
- **Schéma d’authentification** : Basic Auth express pour démo.

## 4. Modèle de données
Tables principales et relations simples (student -> grades -> courses).
Voir `SQL_Server_Database/smartcampus.sql`.

## 5. API (extraits)
- `POST /api/login` : connexion
- `GET /api/courses` : liste des cours
- `GET /api/grades` : notes (étudiant voit ses notes)
- `GET /api/announcements` : annonces
- `POST /api/announcements` : créer une annonce

## 6. Installation & exécution
Voir README.md pour les étapes détaillées.



## 7. Améliorations futures
- Sécurité (hash de mots de passe, tokens)
- Rôles/permissions avancés
- Migrations Laravel
- Tests unitaires et CI/CD

## 8. Conclusion
Le projet démontre l’intégration cohérente de Laravel, Java, JavaScript et SQL Server dans un use-case universitaire.