# Assistant documentaire PME

> Projet Web et IA, EPITA 2A (trinôme, 15 h)
> Équipe : David MVOULA, Darius AKHBARI, Christina GAPY

Plateforme web où chaque utilisateur dépose ses documents (TXT, PDF texte, DOCX), pose des questions en langage naturel et obtient une réponse générée par une IA **à partir de ses seuls documents** (RAG), avec les sources affichées. Si les documents ne permettent pas de répondre, l'assistant le dit.

## Équipe et rôles

| Rôle | Membre | Périmètre |
|------|--------|-----------|
| **A · Web & comptes** | David MVOULA | Dépôt Git, HTTPS, comptes (inscription, validation e-mail, connexion, profil, mot de passe oublié), interface de chat, droits, quota/achat/factures côté interface, espace admin, test d'installation, guide utilisateur |
| **B · Documents & recherche** | Darius AKHBARI | Schéma SQL, extraction et découpage (TXT, PDF, DOCX), embeddings, stockage vectoriel, recherche top-K filtrée par propriétaire, API REST Bearer, corpus de démo |
| **C · IA & services** | Christina GAPY | Appels LLM, prompt RAG et sources, gestion des erreurs IA, traçage tokens et coûts, crédits, paiement simulé, factures PDF et XML, statistiques et journaux |

Relecture : tournante (chaque contribution est relue par un autre membre).

## Production

| | |
|---|---|
| Dépôt GitHub | https://github.com/Darius2048/Projet-web |
| Prod (VPS de démo) | https://christina.gapy.13h37.io/ |
| Préprod | https://darius.akhbari.13h37.io/ |
| Responsable du déploiement | David MVOULA |
| Relais | Christina GAPY |

## Premier test commun

Objectif du jalon H0 → H1 (à valider ensemble) :

- [ ] Le site répond en **HTTPS** sur le VPS de prod (A)
- [ ] Une phrase fournie est transformée en **vecteur** par le modèle d'embeddings (B)
- [ ] Le **LLM répond** à une question sur cette phrase (C)
- [ ] Comptes de test **Alice** et **Bruno** prêts (A)

## Stack

| Couche | Choix |
|--------|-------|
| Infra (imposée) | Debian 13, Apache 2, PHP ≥ 8.3, MariaDB ≥ 11.7 (type `VECTOR`), HTTPS Let's Encrypt |
| Backend | Laravel 13 (PHP ≥ 8.3, Composer 2) |
| Frontend | React 19 + TypeScript 7, bundler Vite 8 (Node.js 20.19+ ou 22.12+) |
| Base de données | MariaDB, aussi en développement local (pas de SQLite : le type `VECTOR` est propre à MariaDB) |
| IA | Fournisseur configurable par `backend/.env` (LLM et embeddings séparés, variables `AI_*`) |
| CI/CD | GitHub Actions, un pipeline pour le backend et un pour le frontend (**à mettre en place**) |

Deux `package.json` coexistent :

- `frontend/package.json` : la SPA React, c'est-à-dire l'interface utilisée par les utilisateurs.
- `backend/package.json` : le pipeline Vite + Tailwind fourni par Laravel pour ses vues Blade (pages d'e-mail, pages d'erreur). Il n'est pas nécessaire pour faire tourner l'API.

## Structure du dépôt

```
.
├── backend/            # API Laravel 13
│   └── .env.example    # Variables du backend : base de données, IA, mail (modèle)
├── frontend/           # SPA React 19 + TypeScript (Vite)
│   └── .env.example    # Variables du frontend : URL de l'API (modèle)
├── database/           # Script SQL de création de base (livrable)
├── docs/               # Installation, guide utilisateur, architecture, RAG
├── .gitignore          # Ignore tous les .env, quel que soit le dossier
└── README.md
```

Le dossier `.github/workflows/` (CI/CD) sera ajouté avec les pipelines.

## Configuration

Chaque application a son propre fichier d'environnement :

| Modèle à copier | Fichier à créer | Contenu |
|-----------------|-----------------|---------|
| `backend/.env.example` | `backend/.env` | Clé de l'application, connexion MariaDB, fournisseurs IA (`AI_LLM_*`, `AI_EMBEDDING_*`), mail |
| `frontend/.env.example` | `frontend/.env` | `VITE_API_URL`, l'URL de l'API Laravel |

Les fichiers `.env` contiennent les clés d'API : **ils ne doivent jamais être commités**. Le `.gitignore` racine les ignore dans tous les dossiers, seuls les `.env.example` sont suivis. Changer de fournisseur IA ne doit demander que de modifier les variables `AI_*`, jamais le code métier.

> Les variables du frontend (`VITE_*`) sont intégrées au JavaScript envoyé au navigateur : n'y mettez **jamais** de clé d'API.

## Démarrage (développement local)

Prérequis : PHP ≥ 8.3 avec l'extension `pdo_mysql` activée, Composer 2, Node.js 20.19+ ou 22.12+, et un serveur MariaDB ≥ 11.7 avec une base vide.

**Backend** (API sur http://localhost:8000) :

```bash
cd backend
composer install
cp .env.example .env          # puis renseigner DB_* et AI_*
php artisan key:generate
php artisan migrate
php artisan serve
```

**Frontend** (SPA sur http://localhost:5173) :

```bash
cd frontend
npm install
cp .env.example .env
npm run dev
```

L'installation complète sur le serveur (Debian 13, Apache 2, HTTPS) est décrite dans [`docs/installation.md`](docs/installation.md).

## Livrables

- [ ] Code source commenté
- [ ] Script SQL de création de base (`database/`)
- [ ] Documentation d'installation (`docs/installation.md`)
- [ ] Guide utilisateur (`docs/guide-utilisateur.md`)
- [ ] Présentation de l'architecture et de la partie IA/RAG (`docs/`)
