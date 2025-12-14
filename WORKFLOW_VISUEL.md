# 🎨 Workflow Visuel - MapOfPi Laravel

## 📐 Architecture Actuelle vs Recommandée

### ❌ AVANT (Problématique)

```
┌─────────────────────────────────────────┐
│         public_html/ (MÉLANGÉ!)         │
│  ┌───────────────────────────────────┐  │
│  │ ✅ index.php (Laravel)            │  │
│  │ ✅ css/, js/, images/             │  │
│  │ ❌ storage/ (DANGEREUX!)          │  │
│  │ ❌ *.zip (Archives)                │  │
│  │ ❌ *.backup (Backups exposés)     │  │
│  │ ❌ error_log (Logs exposés)       │  │
│  │ ❌ demo/, nouv/, cd/               │  │
│  │ ❌ zia*, ziv*, ziw* (Suspects)    │  │
│  └───────────────────────────────────┘  │
└─────────────────────────────────────────┘
        ↑
    ACCESSIBLE
    PAR LE WEB
    (TRÈS DANGEREUX!)


Développement: 
  - Modifications DIRECTEMENT en production 😱
  - Pas de tests
  - Pas de versioning
  - Risque élevé de tout casser
```

### ✅ APRÈS (Professionnel)

```
/home/mapofpic/  (Racine - NON accessible web)
├── app/                    # Code source
├── config/                 # Configuration
├── database/               # Migrations
├── resources/              # Vues, CSS, JS sources
├── routes/                 # Routes
├── storage/                # Logs, cache (SÉCURISÉ)
├── vendor/                 # Dépendances
├── .env                    # Config (SÉCURISÉ)
├── composer.json           
└── public_html/            # SEUL dossier web
    ├── index.php           # Point d'entrée Laravel
    ├── css/                # Assets compilés
    ├── js/                 # Assets compilés
    ├── images/             # Images publiques
    └── favicon.ico


Développement:
  1. Développer EN LOCAL 🏠
  2. Tester EN LOCAL ✓
  3. Versionner avec Git 📝
  4. Déployer EN PRODUCTION 🚀
```

---

## 🔄 Workflow Complet: Local → Git → Production

### Vue d'Ensemble

```
┌─────────────────────────────────────────────────────────────┐
│                    MACHINE LOCALE                           │
│  ┌────────────────────────────────────────────────────┐     │
│  │  ~/projets/mapofpi/                                │     │
│  │                                                     │     │
│  │  Terminal 1:  php artisan serve                    │     │
│  │  Terminal 2:  npm run watch                        │     │
│  │                                                     │     │
│  │  Navigateur: http://localhost:8000                 │     │
│  │                                                     │     │
│  │  1. Modifier les fichiers                          │     │
│  │  2. Tester dans le navigateur                      │     │
│  │  3. Vérifier qu'il n'y a pas d'erreurs            │     │
│  └────────────────────────────────────────────────────┘     │
└──────────────────────┬──────────────────────────────────────┘
                       │
                       │ git add .
                       │ git commit -m "..."
                       │ git push origin main
                       ↓
┌─────────────────────────────────────────────────────────────┐
│                    GIT REPOSITORY                           │
│  ┌────────────────────────────────────────────────────┐     │
│  │  GitHub / GitLab / Bitbucket                       │     │
│  │                                                     │     │
│  │  - Historique de tous les changements              │     │
│  │  - Backup automatique du code                      │     │
│  │  - Collaboration possible                          │     │
│  │  - Branches pour fonctionnalités                   │     │
│  └────────────────────────────────────────────────────┘     │
└──────────────────────┬──────────────────────────────────────┘
                       │
                       │ ssh mapofpic@cp02
                       │ git pull origin main
                       │ composer install
                       │ npm run production
                       ↓
┌─────────────────────────────────────────────────────────────┐
│                 SERVEUR PRODUCTION                          │
│  ┌────────────────────────────────────────────────────┐     │
│  │  /home/mapofpic/                                   │     │
│  │                                                     │     │
│  │  - Application Laravel                             │     │
│  │  - Base de données production                      │     │
│  │  - Fichiers uploadés par les utilisateurs          │     │
│  │                                                     │     │
│  │  Accessible via: https://mapofpi.ci                │     │
│  └────────────────────────────────────────────────────┘     │
└─────────────────────────────────────────────────────────────┘
```

---

## 🎯 Workflow Quotidien Détaillé

### 🌅 MATIN: Démarrage

```
┌──────────────┐
│ 1. PULL      │  Récupérer les derniers changements
└──────┬───────┘
       │
       │  $ cd ~/projets/mapofpi
       │  $ git pull origin main
       │
┌──────▼───────┐
│ 2. UPDATE    │  Mettre à jour les dépendances (si besoin)
└──────┬───────┘
       │
       │  $ composer install
       │  $ npm install
       │
┌──────▼───────┐
│ 3. START     │  Démarrer les serveurs locaux
└──────────────┘
       
       Terminal 1: $ php artisan serve
       Terminal 2: $ npm run watch
       
       ✓ Prêt à développer!
```

### 💻 DÉVELOPPEMENT: Modification

```
┌─────────────────────────────────────────────────────────────┐
│                    TYPES DE MODIFICATIONS                   │
└─────────────────────────────────────────────────────────────┘

🎨 Modifier l'Apparence
  └─→ resources/views/*.blade.php   (HTML)
  └─→ resources/css/app.css          (Styles)
  └─→ resources/js/app.js            (JavaScript)
  
  Compile automatiquement avec: npm run watch

⚙️ Modifier la Logique
  └─→ app/Http/Controllers/          (Logique métier)
  └─→ app/Models/                    (Données)
  └─→ routes/web.php                 (URLs)
  
  Rafraîchir le navigateur pour voir les changements

🗄️ Modifier la Base de Données
  └─→ Créer migration: php artisan make:migration ...
  └─→ Éditer: database/migrations/...
  └─→ Exécuter: php artisan migrate
  
  Tester avec: php artisan tinker

┌─────────────────────────────────────────────────────────────┐
│                    CYCLE DE DÉVELOPPEMENT                   │
└─────────────────────────────────────────────────────────────┘

1. Modifier un fichier
   ↓
2. Sauvegarder (Ctrl+S)
   ↓
3. Recharger le navigateur (F5 ou Ctrl+R)
   ↓
4. Vérifier le résultat
   ↓
5. Si OK → Continuer
   Si KO → Vérifier les logs (Terminal 1 ou storage/logs/laravel.log)
   ↓
6. Répéter pour chaque modification
```

### 🌆 SOIR: Versioning et Sauvegarde

```
┌──────────────┐
│ 1. STATUS    │  Voir les fichiers modifiés
└──────┬───────┘
       │
       │  $ git status
       │  $ git diff
       │
┌──────▼───────┐
│ 2. ADD       │  Ajouter les fichiers
└──────┬───────┘
       │
       │  $ git add .
       │
┌──────▼───────┐
│ 3. COMMIT    │  Enregistrer les changements
└──────┬───────┘
       │
       │  $ git commit -m "Description claire des changements"
       │
┌──────▼───────┐
│ 4. PUSH      │  Envoyer vers le repository distant
└──────────────┘
       
       $ git push origin main
       
       ✓ Changements sauvegardés!
```

### 🚀 DÉPLOIEMENT: Mise en Production

```
⚠️  TOUJOURS FAIRE UN BACKUP AVANT!

┌──────────────┐
│ 1. SSH       │  Se connecter au serveur
└──────┬───────┘
       │
       │  $ ssh mapofpic@cp02
       │
┌──────▼───────┐
│ 2. BACKUP    │  Créer une sauvegarde
└──────┬───────┘
       │
       │  $ tar -czf backup_$(date +%Y%m%d_%H%M).tar.gz \
       │      app/ resources/ config/ routes/ public_html/
       │
┌──────▼───────┐
│ 3. PULL      │  Récupérer les changements
└──────┬───────┘
       │
       │  $ git pull origin main
       │
┌──────▼───────┐
│ 4. UPDATE    │  Mettre à jour l'application
└──────┬───────┘
       │
       │  $ composer install --no-dev --optimize-autoloader
       │  $ npm run production
       │  $ php artisan migrate --force
       │
┌──────▼───────┐
│ 5. CACHE     │  Optimiser les caches
└──────┬───────┘
       │
       │  $ php artisan optimize:clear
       │  $ php artisan config:cache
       │  $ php artisan route:cache
       │  $ php artisan view:cache
       │
┌──────▼───────┐
│ 6. TEST      │  Vérifier le site
└──────────────┘
       
       Ouvrir: https://mapofpi.ci
       Vérifier: Navigation, fonctionnalités
       Logs: $ tail -f storage/logs/laravel.log
       
       ✓ Déploiement terminé!
```

---

## 🗂️ Flux de Modification par Type de Tâche

### Tâche 1: Modifier le Texte d'une Page

```
📄 resources/views/home.blade.php
   ↓ Modifier le texte HTML
   ↓ Sauvegarder
   ↓ Recharger le navigateur
   ↓ Vérifier
   ↓ git commit & push
   ↓ Déployer en production
```

### Tâche 2: Changer les Couleurs du Site

```
🎨 resources/css/app.css
   ↓ Modifier les couleurs CSS
   ↓ Sauvegarder (npm run watch compile automatiquement)
   ↓ Recharger le navigateur (Ctrl+Shift+R pour vider cache)
   ↓ Vérifier
   ↓ git commit & push
   ↓ Déployer avec: npm run production
```

### Tâche 3: Ajouter une Nouvelle Page

```
1️⃣ routes/web.php
   ↓ Route::get('/nouvelle-page', [Controller::class, 'index']);

2️⃣ Terminal
   ↓ php artisan make:controller NouvellePageController

3️⃣ app/Http/Controllers/NouvellePageController.php
   ↓ Ajouter la méthode index() qui retourne une vue

4️⃣ resources/views/nouvelle-page.blade.php
   ↓ Créer le template HTML

5️⃣ Tester
   ↓ http://localhost:8000/nouvelle-page

6️⃣ Déployer
   ↓ git commit & push → production
```

### Tâche 4: Ajouter un Champ à la Base de Données

```
1️⃣ Terminal
   ↓ php artisan make:migration add_telephone_to_users_table

2️⃣ database/migrations/2024_xx_xx_xxx_add_telephone_to_users_table.php
   ↓ Schema::table('users', function($table) {
   ↓     $table->string('telephone')->nullable();
   ↓ });

3️⃣ Terminal Local
   ↓ php artisan migrate

4️⃣ app/Models/User.php
   ↓ Ajouter 'telephone' dans $fillable

5️⃣ resources/views/profile.blade.php
   ↓ Ajouter un champ pour afficher/éditer le téléphone

6️⃣ app/Http/Controllers/ProfileController.php
   ↓ Mettre à jour la validation et la logique

7️⃣ Tester localement

8️⃣ Déployer
   ↓ git commit & push
   ↓ Production: git pull && php artisan migrate --force
```

---

## 🔄 Gestion des Branches Git (Avancé)

### Workflow avec Branches

```
main (production)
 │
 ├─→ feature/nouvelle-fonctionnalite
 │       │
 │       ├─→ Développer
 │       ├─→ Tester
 │       ├─→ Commit
 │       │
 │       └─→ Merge dans main → Déployer
 │
 ├─→ fix/correction-bug
 │       │
 │       ├─→ Corriger
 │       ├─→ Tester
 │       │
 │       └─→ Merge dans main → Déployer (urgent)
 │
 └─→ dev/test-experimental
         │
         └─→ Expérimentation (peut être abandonné)
```

### Commandes

```bash
# Créer une nouvelle branche
$ git checkout -b feature/ma-nouvelle-fonctionnalite

# Développer, commiter...
$ git add .
$ git commit -m "Ajout de la nouvelle fonctionnalité"

# Revenir sur main
$ git checkout main

# Merger la branche
$ git merge feature/ma-nouvelle-fonctionnalite

# Pousser
$ git push origin main

# Supprimer la branche (si terminée)
$ git branch -d feature/ma-nouvelle-fonctionnalite
```

---

## ⏱️ Estimation des Temps

### Tâches Courantes

| Tâche | Temps Développement | Temps Déploiement | Total |
|-------|---------------------|-------------------|-------|
| Modifier du texte | 5-10 min | 2-3 min | 7-13 min |
| Changer des couleurs | 10-20 min | 2-3 min | 12-23 min |
| Ajouter une page simple | 30-60 min | 2-3 min | 32-63 min |
| Ajouter un champ BDD | 20-40 min | 5 min | 25-45 min |
| Nouvelle fonctionnalité complexe | 2-8 heures | 5-10 min | 2-8h |
| Refactoring majeur | 1-3 jours | 10-20 min | 1-3 jours |

### Déploiement Complet

```
Préparation (local)
  - Test final                      : 10 min
  - Compilation production          : 5 min
  - Git commit & push              : 2 min
                                     --------
                                     17 min

Déploiement (serveur)
  - Connexion SSH                   : 1 min
  - Backup                          : 2 min
  - Git pull                        : 1 min
  - Composer & npm                  : 3-5 min
  - Migrations                      : 1 min
  - Cache clear & rebuild           : 2 min
  - Vérification                    : 5 min
                                     --------
                                     15-17 min

TOTAL                              : 32-34 min
```

---

## 🎯 Points Clés à Retenir

### ✅ À TOUJOURS FAIRE

```
☑️  Développer en LOCAL d'abord
☑️  Tester AVANT de déployer
☑️  Créer un BACKUP avant déploiement
☑️  Utiliser Git pour TOUT versionner
☑️  Écrire des messages de commit CLAIRS
☑️  Vérifier les logs après déploiement
```

### ❌ À NE JAMAIS FAIRE

```
☒  Coder directement en PRODUCTION
☒  Déployer sans tester
☒  Modifier la BDD sans migration
☒  Commiter le fichier .env
☒  Supprimer des fichiers sans backup
☒  Ignorer les erreurs dans les logs
```

---

## 📚 Références Rapides

### Commandes Essentielles

| Action | Commande |
|--------|----------|
| Démarrer serveur local | `php artisan serve` |
| Compiler assets | `npm run dev` |
| Surveiller changements | `npm run watch` |
| Voir statut Git | `git status` |
| Commiter | `git commit -m "message"` |
| Pousser | `git push origin main` |
| Vider caches Laravel | `php artisan optimize:clear` |
| Voir logs | `tail -f storage/logs/laravel.log` |

### Fichiers Fréquents

| Modification | Fichier |
|--------------|---------|
| Texte des pages | `resources/views/*.blade.php` |
| Styles | `resources/css/app.css` |
| JavaScript | `resources/js/app.js` |
| Routes | `routes/web.php` |
| Logique | `app/Http/Controllers/` |
| Base de données | `database/migrations/` |
| Configuration | `.env` |

---

**Ce workflow vous permet de travailler de manière professionnelle, sécurisée et efficace! 🚀**

_Pour plus de détails sur chaque étape, consultez les autres documents._
