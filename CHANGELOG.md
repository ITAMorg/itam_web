# Changelog

Toutes les modifications notables apportées à ce projet sont documentées dans ce fichier.

Le format est basé sur [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/),
et ce projet adhère au [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-05-04

### Ajouté
- Version finale destinée au dossier RNCP.
- Module reporting : tableaux de bord d'agrégation, exports.
- Consommation des endpoints `/api/stats` pour visualisations graphiques.

## [0.5.0] - 2026-04-27

### Ajouté
- Module de gestion des tickets : liste, détail, filtres, changement de statut.
- Assignation de tickets aux techniciens depuis le back-office.

## [0.4.0] - 2026-04-27

### Ajouté
- Module de gestion des assets : CRUD complet, filtres avancés.
- Module de gestion des types d'assets (icônes et couleurs personnalisables).
- Module de gestion des fournisseurs (nom, contact, adresse).

## [0.3.0] - 2026-04-23

### Ajouté
- Module de gestion des utilisateurs : création, édition, changement de rôle (ADMIN/TECHNICIAN/USER).
- Module de gestion des locations : bâtiments, étages, rattachement des assets et users.

## [0.2.0] - 2026-04-22

### Ajouté
- Shell du dashboard administrateur : navigation latérale, top bar, gestion des paramètres.
- Écran de paramètres du compte administrateur.

## [0.1.0] - 2026-04-21

### Ajouté
- Authentification via l'API `itam_api` (login, refresh, logout).
- Persistance des tokens JWT avec `flutter_secure_storage` + `TokenStore` singleton pour la fiabilité en environnement Web.
- Redirection automatique vers login si non authentifié.

### Sécurité
- Restriction d'accès au dashboard aux rôles ADMIN uniquement.
- Nettoyage des tokens et du cache au logout.

## [Fondations]

### Ajouté
- Initialisation du projet Flutter Web pour dashboard d'administration.
- Configuration du thème (dark theme partagé avec `itam_app` : `#222222` background, `#343434` surface, `#1D4ED8` primary).
- Configuration `go_router` pour la navigation.
- Tokens de design centralisés (`AppColors`, `AppTextStyles`).