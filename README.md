# 🏠 MapOfPi - Guide de Mise à Jour et Organisation du Projet

> Guide complet pour identifier les fichiers à modifier et établir un workflow professionnel de développement

## 📋 Table des Matières

1. [Introduction](#introduction)
2. [Documents Disponibles](#documents-disponibles)
3. [Démarrage Rapide](#démarrage-rapide)
4. [Structure du Projet](#structure-du-projet)
5. [Workflow de Développement](#workflow-de-développement)
6. [Support](#support)

---

## 🎯 Introduction

Ce repository contient la documentation complète pour vous aider à:

- ✅ **Identifier les fichiers à modifier** pour vos mises à jour
- ✅ **Organiser un workflow professionnel** entre développement local et production
- ✅ **Sécuriser votre serveur** en nettoyant les fichiers dangereux
- ✅ **Établir un système de versioning** avec Git
- ✅ **Comprendre la structure Laravel** de votre application

**Contexte:** Vous avez hérité d'un projet Laravel mal organisé où l'ancien développeur a tout mélangé. Ce guide vous aide à reprendre le contrôle.

---

## 📚 Documents Disponibles

### 1. 🚀 **RESUME_EXECUTIF.md** - COMMENCEZ ICI
> Vue d'ensemble et plan d'action en 4 jours

**À lire si:** Vous voulez une vue rapide de ce qu'il faut faire

**Contient:**
- Analyse de la situation actuelle
- Plan d'action en 4 étapes
- Scénarios d'utilisation fréquents
- Checklist de sécurité

### 2. 📖 **ANALYSE_PROJET.md** - Guide Complet
> Analyse détaillée avec toutes les explications

**À lire si:** Vous voulez comprendre en profondeur

**Contient:**
- Problèmes identifiés et solutions
- Fichiers à modifier selon les besoins
- Workflow local → production détaillé
- Sécurité et bonnes pratiques
- Plan d'action immédiat

### 3. ⚡ **COMMANDES_RAPIDES.md** - Référence Pratique
> Toutes les commandes nécessaires, prêtes à l'emploi

**À utiliser comme:** Antisèche quotidienne

**Contient:**
- Commandes de diagnostic
- Commandes de nettoyage
- Configuration d'environnement
- Déploiement
- Résolution de problèmes

### 4. 📂 **STRUCTURE_RECOMMANDEE.md** - Architecture
> Structure complète d'un projet Laravel bien organisé

**À consulter quand:** Vous cherchez où se trouve un type de fichier

**Contient:**
- Arborescence complète avec explications
- Fichiers critiques à modifier
- Exemples de code
- Scénarios de modification

### 5. 🔧 **diagnostic_serveur.sh** - Script Automatisé
> Script bash pour diagnostiquer et nettoyer automatiquement

**À utiliser quand:** Vous voulez gagner du temps

**Fonctionnalités:**
- Diagnostic automatique de votre serveur
- Détection des problèmes
- Création de backup
- Nettoyage des fichiers dangereux

### 6. ⚙️ **.env.example** - Configuration
> Template de configuration pour Laravel

**À utiliser pour:** Configurer vos environnements

---

## 🚀 Démarrage Rapide

### Option 1: Je veux comprendre d'abord (Recommandé)

```
1. Lire RESUME_EXECUTIF.md (15 min)
2. Suivre le plan d'action Jour 1
3. Utiliser diagnostic_serveur.sh
4. Consulter COMMANDES_RAPIDES.md au besoin
```

### Option 2: Je veux agir immédiatement

```bash
# 1. Se connecter au serveur
ssh mapofpic@cp02

# 2. Créer un backup
cd ~
tar -czf backup_$(date +%Y%m%d).tar.gz .

# 3. Télécharger et exécuter le script de diagnostic
# (Transférer d'abord diagnostic_serveur.sh depuis ce repo)
chmod +x diagnostic_serveur.sh
./diagnostic_serveur.sh

# 4. Suivre les instructions du script
```

### Option 3: Je veux juste savoir quoi modifier

**Consultez directement:** [STRUCTURE_RECOMMANDEE.md - Section "Fichiers Critiques"](STRUCTURE_RECOMMANDEE.md#-fichiers-critiques-à-modifier-selon-les-besoins)

---

## 📁 Structure du Projet

Votre projet Laravel devrait ressembler à ceci:

```
/home/mapofpic/                      # Racine (HORS web public)
├── app/                             # Code source
│   ├── Http/Controllers/            # Logique des pages
│   └── Models/                      # Modèles de données
├── config/                          # Configuration
├── database/                        # Migrations, seeders
├── resources/                       # Vues, assets
│   ├── views/                       # Templates Blade
│   ├── css/                         # Styles
│   └── js/                          # JavaScript
├── routes/                          # Définition des routes
│   ├── web.php                      # Routes principales
│   └── api.php                      # Routes API
├── public_html/                     # Dossier public (seul accessible web)
│   ├── index.php                    # Point d'entrée
│   ├── css/                         # Assets compilés
│   ├── js/                          # Assets compilés
│   └── images/                      # Images
├── storage/                         # Logs, cache (HORS public!)
├── .env                             # Configuration
└── composer.json                    # Dépendances PHP
```

**➡️ Pour plus de détails:** [STRUCTURE_RECOMMANDEE.md](STRUCTURE_RECOMMANDEE.md)

---

## 🔄 Workflow de Développement

### Schéma Simple

```
┌─────────────────┐
│  1. LOCAL       │  Développement & Tests
│  Développer     │  http://localhost:8000
└────────┬────────┘
         │
         │ git commit & push
         │
┌────────▼────────┐
│  2. GIT         │  Versioning
│  Repository     │  GitHub/GitLab
└────────┬────────┘
         │
         │ git pull
         │
┌────────▼────────┐
│  3. PRODUCTION  │  Serveur Live
│  Déployer       │  https://mapofpi.ci
└─────────────────┘
```

### Étapes Détaillées

#### En Local (Votre Machine)

```bash
# Démarrer les serveurs
php artisan serve        # Terminal 1
npm run watch           # Terminal 2

# Faire vos modifications
# Tester sur http://localhost:8000

# Versionner
git add .
git commit -m "Description"
git push origin main
```

#### En Production (Serveur)

```bash
# Se connecter
ssh mapofpic@cp02

# Récupérer les changements
git pull origin main

# Mettre à jour
composer install --no-dev --optimize-autoloader
npm run production
php artisan migrate --force
php artisan optimize:clear
php artisan config:cache
```

**➡️ Pour plus de détails:** [COMMANDES_RAPIDES.md - Section Déploiement](COMMANDES_RAPIDES.md#-déploiement-vers-production)

---

## 📝 Fichiers à Modifier - Aide Rapide

| Je veux... | Fichier à modifier | Commande |
|-----------|-------------------|----------|
| Changer du texte | `resources/views/*.blade.php` | - |
| Modifier le style | `resources/css/app.css` | `npm run dev` |
| Ajouter une page | `routes/web.php` + contrôleur + vue | `php artisan make:controller` |
| Modifier la logique | `app/Http/Controllers/` | - |
| Changer la BDD | Créer migration | `php artisan make:migration` |
| Ajouter une route API | `routes/api.php` | - |
| Configurer l'app | `.env` | - |

**➡️ Pour tous les scénarios:** [STRUCTURE_RECOMMANDEE.md - Section Scénarios](STRUCTURE_RECOMMANDEE.md#-scénarios-de-modification-courants)

---

## 🔐 Sécurité - Points Critiques

### ⚠️ À Vérifier Immédiatement

- [ ] Le dossier `storage/` n'est PAS dans `public_html/`
- [ ] Le fichier `.env` n'est PAS dans `public_html/`
- [ ] Supprimer tous les `*.zip`, `*.backup`, `*.old` de `public_html/`
- [ ] `APP_DEBUG=false` en production (fichier `.env`)
- [ ] Supprimer les dossiers suspects (demo, nouv, cd, zia*, ziv*, ziw*)

**➡️ Script automatique:** Utiliser [diagnostic_serveur.sh](diagnostic_serveur.sh)

---

## 🛠️ Outils Nécessaires

### Pour Développer en Local

| Outil | Version | Lien |
|-------|---------|------|
| PHP | 8.0+ | https://www.php.net/downloads |
| Composer | Dernière | https://getcomposer.org/download/ |
| Node.js | 16+ | https://nodejs.org/ |
| Git | Dernière | https://git-scm.com/downloads |

**➡️ Instructions d'installation:** [COMMANDES_RAPIDES.md - Configuration](COMMANDES_RAPIDES.md#-configuration-environnement-local)

---

## 📞 Support

### Documentation Laravel
- Site officiel: https://laravel.com/docs
- Laracasts (tutoriels): https://laracasts.com
- Forum: https://laracasts.com/discuss

### Tutoriels en Français
- Grafikart: https://grafikart.fr/formations/laravel
- Laravel-France: https://laravel-france.com

### En Cas de Problème

1. **Consulter:** [COMMANDES_RAPIDES.md - Résolution de Problèmes](COMMANDES_RAPIDES.md#-résolution-de-problèmes-courants)
2. **Vérifier les logs:** `tail -f storage/logs/laravel.log`
3. **Chercher l'erreur** sur Google ou Stack Overflow

---

## 🎯 Prochaines Étapes

### Vous êtes prêt à commencer!

1. **Jour 1 (Aujourd'hui):** Lire [RESUME_EXECUTIF.md](RESUME_EXECUTIF.md) et faire le diagnostic
2. **Jour 2:** Nettoyer le serveur et configurer l'environnement local
3. **Jour 3:** Mettre en place Git
4. **Jour 4+:** Commencer vos développements!

---

## 📜 Licence

Ce guide est fourni en tant que documentation d'aide. Le projet Laravel MapOfPi conserve sa propre licence.

---

## 🙏 Contribution

Si vous trouvez des erreurs ou souhaitez améliorer cette documentation, n'hésitez pas à proposer des modifications.

---

**Bon courage avec votre projet! 🚀**

_Dernière mise à jour: Décembre 2025_

