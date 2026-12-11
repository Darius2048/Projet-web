# Assistant documentaire PME

> Projet Web et IA, EPITA 2A (trinôme, 15 h)
> Équipe : **`<NOM D'ÉQUIPE À COMPLÉTER>`**

Plateforme web où chaque utilisateur dépose ses documents (TXT, PDF texte, DOCX), pose des questions en langage naturel et obtient une réponse générée par une IA **à partir de ses seuls documents** (RAG), avec les sources affichées. Si les documents ne permettent pas de répondre, l'assistant le dit.

## Équipe et rôles

| Rôle | Membre | Périmètre |
|------|--------|-----------|
| **A · Web & comptes** | David | Dépôt Git, HTTPS, comptes (inscription, validation e-mail, connexion, profil, mot de passe oublié), interface de chat, droits, quota/achat/factures côté interface, espace admin, test d'installation, guide utilisateur |
| **B · Documents & recherche** | Darius AKHBARI | Schéma SQL, extraction et découpage (TXT, PDF, DOCX), embeddings, stockage vectoriel, recherche top-K filtrée par propriétaire, API REST Bearer, corpus de démo |
| **C · IA & services** | Christina GAPY | Appels LLM, prompt RAG et sources, gestion des erreurs IA, traçage tokens et coûts, crédits, paiement simulé, factures PDF et XML, statistiques et journaux |

Relecture : `Relecture tournante`

## Production

| | |
|---|---|
| Dépôt GitHub | https://github.com/Darius2048/Projet-web |
| Prod (VPS de démo) | https://christina.gapy.13h37.io/ |
| Préprod | https://darius.akhbari.13h37.io/ |
| Responsable du déploiement | David |
| Relais | Christina GAPY |


## Premier test commun

Objectif du jalon H0 → H1 (à valider ensemble) :

- [ ] Le site répond en **HTTPS** sur le VPS de prod (A)
- [ ] Une phrase fournie est transformée en **vecteur** par le modèle d'embeddings (B)
- [ ] Le **LLM répond** à une question sur cette phrase (C)
- [ ] Comptes de test **Alice** et **Bruno** prêts (A)

Détail retenu par l'équipe : `<À COMPLÉTER>`

## Stack

| Couche | Choix |
|--------|-------|
| Infra (imposée) | Debian 13, Apache 2, PHP à jour, MariaDB (type `VECTOR`), HTTPS Let's Encrypt |
| Backend | Laravel (PHP) |
| Frontend | React + TypeScript (responsive) |
| Base de données | MariaDB |
| IA | Fournisseur configurable par `.env` (LLM et embeddings séparés) |
| CI/CD | GitHub Actions, un pipeline pour le backend et un pour le frontend |

## Structure du dépôt

```
.
├── backend/            # API Laravel (à initialiser)
├── frontend/           # SPA React + TypeScript (à initialiser)
├── database/           # Script SQL de création de base (livrable)
├── docs/               # Installation, guide utilisateur, architecture, RAG
├── .github/workflows/  # CI/CD backend et frontend
├── .env.example        # Variables d'environnement (modèle)
└── README.md
```

## Configuration

Copier `.env.example` en `.env` et le remplir. Le fichier `.env` contient les clés d'API : **il ne doit jamais être commité** (il est dans `.gitignore`). Changer de fournisseur IA ne doit demander que de modifier ces variables, jamais le code métier.

## Démarrage

À compléter quand `backend/` et `frontend/` seront initialisés. Voir [`docs/installation.md`](docs/installation.md).

## Livrables

- [ ] Code source commenté
- [ ] Script SQL de création de base (`database/`)
- [ ] Documentation d'installation (`docs/installation.md`)
- [ ] Guide utilisateur (`docs/guide-utilisateur.md`)
- [ ] Présentation de l'architecture et de la partie IA/RAG (`docs/`)
