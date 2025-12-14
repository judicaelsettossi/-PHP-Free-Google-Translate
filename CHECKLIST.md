# ✅ Checklist de Mise en Place - MapOfPi

## 🎯 Mission
Reprendre le contrôle du projet Laravel et établir un workflow professionnel

**Temps estimé total:** 8-12 heures sur 4 jours

---

## 📅 JOUR 1 : Audit et Sécurisation (2-3h)

### Phase 1: Préparation
- [ ] Lire le fichier `RESUME_EXECUTIF.md` (15 min)
- [ ] Noter les accès SSH au serveur
- [ ] Avoir accès aux identifiants de base de données
- [ ] Avoir accès au cPanel/panneau d'administration

### Phase 2: Connexion et Diagnostic
- [ ] Se connecter au serveur: `ssh mapofpic@cp02`
- [ ] Se placer dans le répertoire home: `cd ~`
- [ ] Vérifier le chemin: `pwd`
- [ ] Lister les dossiers: `ls -la`

### Phase 3: Identification du Projet
- [ ] Vérifier la présence de `artisan`: `ls -la artisan`
- [ ] Vérifier la présence de `composer.json`: `cat composer.json | grep laravel`
- [ ] Vérifier la présence de `.env`: `ls -la .env`
- [ ] Identifier la structure des dossiers: `ls -la`

### Phase 4: Backup Critique (OBLIGATOIRE!)
- [ ] Créer un backup complet: `tar -czf backup_complet_$(date +%Y%m%d).tar.gz .`
- [ ] Vérifier la taille du backup: `ls -lh backup_*.tar.gz`
- [ ] Noter l'emplacement du backup
- [ ] **Optionnel:** Télécharger le backup sur votre machine locale

### Phase 5: Script de Diagnostic
- [ ] Transférer `diagnostic_serveur.sh` sur le serveur
- [ ] Rendre le script exécutable: `chmod +x diagnostic_serveur.sh`
- [ ] Exécuter le script: `./diagnostic_serveur.sh`
- [ ] Lire attentivement le rapport généré
- [ ] Noter tous les problèmes détectés

### Phase 6: Analyse des Problèmes
- [ ] `storage/` est-il dans `public_html/`? ❌ Doit être au niveau parent
- [ ] `.env` est-il dans `public_html/`? ❌ Doit être au niveau parent
- [ ] Y a-t-il des fichiers `.zip` dans `public_html/`? ❌ À supprimer
- [ ] Y a-t-il des fichiers `.backup` dans `public_html/`? ❌ À supprimer
- [ ] Y a-t-il un fichier `error_log` dans `public_html/`? ❌ À supprimer
- [ ] Y a-t-il des dossiers suspects (demo, nouv, cd, zia*, etc.)? ❌ À supprimer

### ✅ Résultat Jour 1
- [ ] Backup complet créé et sécurisé
- [ ] Structure du projet identifiée et documentée
- [ ] Liste complète des problèmes établie
- [ ] Rapport de diagnostic sauvegardé

---

## 📅 JOUR 2 : Nettoyage et Configuration Locale (3-4h)

### Phase 1: Nettoyage du Serveur
- [ ] **VÉRIFIER** que le backup du Jour 1 existe toujours
- [ ] Se connecter au serveur: `ssh mapofpic@cp02`
- [ ] Se placer dans `public_html`: `cd ~/public_html`

#### Nettoyage des Fichiers
- [ ] Supprimer les archives: `rm -f *.zip`
- [ ] Supprimer les backups: `rm -f *.backup *.old *.old.php`
- [ ] Supprimer les index de backup: `rm -f index.php.backup* index.old.php`
- [ ] Supprimer error_log: `rm -f error_log`

#### Nettoyage des Dossiers
- [ ] Supprimer dossier `demo`: `rm -rf demo/`
- [ ] Supprimer dossier `nouv`: `rm -rf nouv/`
- [ ] Supprimer dossier `cd`: `rm -rf cd/`
- [ ] Supprimer dossiers suspects `zia*`: `rm -rf zia*/`
- [ ] Supprimer dossiers suspects `ziv*`: `rm -rf ziv*/`
- [ ] Supprimer dossiers suspects `ziw*`: `rm -rf ziw*/`

#### Vérification
- [ ] Lister le contenu de `public_html`: `ls -la`
- [ ] Vérifier que seuls les fichiers légitimes restent
- [ ] Prendre une capture du contenu nettoyé

### Phase 2: Vérification de la Structure
- [ ] Retourner à la racine: `cd ~`
- [ ] Vérifier que `storage/` est au niveau racine: `ls -la storage/`
- [ ] Vérifier que `.env` est au niveau racine: `ls -la .env`
- [ ] Si `storage/` est dans `public_html/`, le déplacer: `mv public_html/storage ./`

### Phase 3: Installation des Outils Locaux

#### Windows
- [ ] Installer PHP 8.0+ (XAMPP, Laragon, ou manuel)
- [ ] Installer Composer: https://getcomposer.org/download/
- [ ] Installer Node.js: https://nodejs.org/
- [ ] Installer Git: https://git-scm.com/downloads
- [ ] Vérifier les installations: `php -v`, `composer -v`, `node -v`, `git --version`

#### macOS
- [ ] Installer Homebrew (si pas déjà fait)
- [ ] Installer PHP: `brew install php`
- [ ] Installer Composer: `brew install composer`
- [ ] Installer Node.js: `brew install node`
- [ ] Installer Git: `brew install git`
- [ ] Vérifier les installations

#### Linux/Ubuntu
- [ ] Installer PHP: `sudo apt install php8.1 php8.1-cli php8.1-common php8.1-mysql php8.1-zip php8.1-gd php8.1-mbstring php8.1-curl php8.1-xml php8.1-bcmath`
- [ ] Installer Composer: Voir COMMANDES_RAPIDES.md
- [ ] Installer Node.js: `curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -`
- [ ] Installer npm: `sudo apt install nodejs`
- [ ] Installer Git: `sudo apt install git`
- [ ] Vérifier les installations

### Phase 4: Téléchargement du Projet
- [ ] Créer un dossier local: `mkdir -p ~/projets/mapofpi`
- [ ] Se placer dans ce dossier: `cd ~/projets/mapofpi`
- [ ] Télécharger le projet avec rsync (voir COMMANDES_RAPIDES.md)
- [ ] OU télécharger avec SCP
- [ ] OU télécharger avec un client SFTP (FileZilla, WinSCP, etc.)
- [ ] Vérifier que tous les dossiers sont présents

### Phase 5: Configuration Locale
- [ ] Copier `.env` en `.env.production`: `cp .env .env.production`
- [ ] Copier `.env` en `.env.local`: `cp .env .env.local`
- [ ] Éditer `.env.local`:
  - [ ] `APP_ENV=local`
  - [ ] `APP_DEBUG=true`
  - [ ] `APP_URL=http://localhost:8000`
  - [ ] `DB_DATABASE=mapofpi_local`
  - [ ] `DB_USERNAME=root` (ou votre utilisateur MySQL local)
  - [ ] `DB_PASSWORD=` (votre mot de passe MySQL local)

### Phase 6: Installation des Dépendances
- [ ] Installer les dépendances PHP: `composer install`
- [ ] Installer les dépendances JavaScript: `npm install`
- [ ] Générer la clé d'application: `php artisan key:generate`
- [ ] Créer le lien symbolique: `php artisan storage:link`

### Phase 7: Base de Données Locale
- [ ] Démarrer MySQL/MariaDB localement
- [ ] Créer la base de données: `CREATE DATABASE mapofpi_local CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;`
- [ ] Exécuter les migrations: `php artisan migrate`
- [ ] **Optionnel:** Peupler avec des données: `php artisan db:seed`

### Phase 8: Test Local
- [ ] Démarrer le serveur: `php artisan serve`
- [ ] Dans un autre terminal, compiler les assets: `npm run dev`
- [ ] Ouvrir le navigateur: http://localhost:8000
- [ ] Vérifier que l'application fonctionne
- [ ] Tester la navigation
- [ ] Vérifier les logs en cas d'erreur: `tail -f storage/logs/laravel.log`

### ✅ Résultat Jour 2
- [ ] Serveur production nettoyé et sécurisé
- [ ] Environnement local installé et fonctionnel
- [ ] Application teste avec succès en local
- [ ] Base de données locale créée et migrée

---

## 📅 JOUR 3 : Versioning avec Git (1-2h)

### Phase 1: Initialisation Git en Local
- [ ] Se placer dans le projet: `cd ~/projets/mapofpi`
- [ ] Initialiser Git: `git init`
- [ ] Copier le fichier `.gitignore` fourni dans la racine
- [ ] Vérifier le statut: `git status`

### Phase 2: Premier Commit
- [ ] Ajouter tous les fichiers: `git add .`
- [ ] Vérifier ce qui sera commité: `git status`
- [ ] Faire le premier commit: `git commit -m "Initial commit - projet existant"`
- [ ] Vérifier le commit: `git log`

### Phase 3: Création du Repository Distant
- [ ] Choisir une plateforme: GitHub, GitLab, ou Bitbucket
- [ ] Créer un compte (si nécessaire)
- [ ] Créer un nouveau repository (privé recommandé)
- [ ] Noter l'URL du repository (ex: `https://github.com/votre-compte/mapofpi.git`)

### Phase 4: Connexion au Repository Distant
- [ ] Ajouter le remote: `git remote add origin [URL_REPO]`
- [ ] Vérifier le remote: `git remote -v`
- [ ] Pousser le code: `git push -u origin main` (ou `master`)
- [ ] Vérifier sur le site web que le code est bien en ligne

### Phase 5: Configuration Git sur le Serveur (Optionnel)
- [ ] Se connecter au serveur: `ssh mapofpic@cp02`
- [ ] Se placer à la racine: `cd ~`
- [ ] Initialiser Git: `git init`
- [ ] Ajouter le remote: `git remote add origin [URL_REPO]`
- [ ] Configurer Git:
  - [ ] `git config user.name "Votre Nom"`
  - [ ] `git config user.email "votre@email.com"`

### Phase 6: Documentation
- [ ] Créer un fichier `WORKFLOW.md` local documentant votre workflow
- [ ] Documenter les commandes fréquentes
- [ ] Documenter la procédure de déploiement
- [ ] Commiter la documentation: `git add WORKFLOW.md && git commit -m "Add workflow documentation" && git push`

### ✅ Résultat Jour 3
- [ ] Git configuré en local
- [ ] Repository distant créé et code poussé
- [ ] Git configuré sur le serveur (optionnel)
- [ ] Workflow documenté

---

## 📅 JOUR 4+ : Développement (Continu)

### Premier Développement
- [ ] Créer une nouvelle branche: `git checkout -b feature/ma-premiere-modif`
- [ ] Démarrer les serveurs locaux:
  - [ ] Terminal 1: `php artisan serve`
  - [ ] Terminal 2: `npm run watch`
- [ ] Identifier le fichier à modifier (voir STRUCTURE_RECOMMANDEE.md)
- [ ] Faire la modification
- [ ] Tester dans le navigateur: http://localhost:8000
- [ ] Vérifier qu'il n'y a pas d'erreurs dans les logs

### Versioning
- [ ] Vérifier les changements: `git status`
- [ ] Voir les différences: `git diff`
- [ ] Ajouter les fichiers: `git add .`
- [ ] Commiter: `git commit -m "Description claire du changement"`
- [ ] Pousser: `git push origin feature/ma-premiere-modif`

### Déploiement en Production
- [ ] Merger la branche dans main (localement ou via PR sur GitHub/GitLab)
- [ ] Se connecter au serveur: `ssh mapofpic@cp02`
- [ ] Créer un backup: `tar -czf backup_avant_maj_$(date +%Y%m%d_%H%M).tar.gz app/ resources/ config/ routes/ public_html/`
- [ ] Récupérer les changements: `git pull origin main`
- [ ] Installer les dépendances: `composer install --no-dev --optimize-autoloader`
- [ ] Compiler les assets: `npm run production`
- [ ] Exécuter les migrations (si BDD modifiée): `php artisan migrate --force`
- [ ] Vider les caches: `php artisan optimize:clear`
- [ ] Reconstruire les caches: `php artisan config:cache && php artisan route:cache && php artisan view:cache`
- [ ] Tester le site: https://mapofpi.ci
- [ ] Vérifier les logs: `tail -f storage/logs/laravel.log`

### En Cas de Problème
- [ ] Consulter `COMMANDES_RAPIDES.md - Résolution de Problèmes`
- [ ] Vérifier les logs Laravel: `tail -f storage/logs/laravel.log`
- [ ] Si nécessaire, restaurer le backup
- [ ] Chercher l'erreur sur Google/Stack Overflow
- [ ] Demander de l'aide sur les forums Laravel

### ✅ Résultat Jour 4+
- [ ] Première modification effectuée avec succès
- [ ] Workflow de développement maîtrisé
- [ ] Déploiement en production réussi
- [ ] Système de backup et rollback en place

---

## 🎯 Checklist de Sécurité Finale

### Serveur de Production
- [ ] `APP_DEBUG=false` dans `.env`
- [ ] `APP_ENV=production` dans `.env`
- [ ] `storage/` n'est PAS dans `public_html/`
- [ ] `.env` n'est PAS dans `public_html/`
- [ ] Aucun fichier `.zip`, `.backup`, `.old` dans `public_html/`
- [ ] Aucun dossier suspect dans `public_html/`
- [ ] `error_log` n'est PAS dans `public_html/`
- [ ] Permissions correctes: `chmod -R 775 storage bootstrap/cache`
- [ ] Fichier `.gitignore` configuré correctement
- [ ] Backup automatique en place (cron job ou script)

### Développement Local
- [ ] `APP_DEBUG=true` dans `.env.local`
- [ ] `APP_ENV=local` dans `.env.local`
- [ ] Base de données locale séparée de la production
- [ ] `.env` dans `.gitignore`
- [ ] Fichiers sensibles dans `.gitignore`
- [ ] Git configuré avec votre nom et email

### Workflow
- [ ] Toujours développer en local d'abord
- [ ] Toujours tester avant de déployer
- [ ] Toujours créer un backup avant déploiement
- [ ] Toujours versionner avec Git
- [ ] Toujours utiliser des messages de commit clairs
- [ ] Ne JAMAIS coder directement en production

---

## 📊 Suivi de Progression

### Statistiques
- Temps total passé: _____ heures
- Problèmes rencontrés: _____
- Problèmes résolus: _____
- Déploiements réussis: _____

### Notes Personnelles
```
Date: ___________
Remarques:






```

---

## 🎓 Compétences Acquises

À la fin de ce processus, vous saurez:

- [ ] Diagnostiquer et sécuriser un serveur Laravel
- [ ] Organiser un projet Laravel professionnel
- [ ] Développer en local avec un environnement configuré
- [ ] Utiliser Git pour le versioning
- [ ] Déployer en production de manière sécurisée
- [ ] Identifier et modifier les bons fichiers selon les besoins
- [ ] Résoudre les problèmes courants Laravel
- [ ] Maintenir un workflow professionnel

---

## 🎉 Félicitations!

Une fois toutes ces étapes complétées, vous aurez repris le contrôle total de votre projet!

**Prochaines étapes:**
1. Maintenir ce workflow pour tous vos développements futurs
2. Former d'autres membres de l'équipe si nécessaire
3. Améliorer progressivement le code et l'architecture
4. Mettre en place des tests automatisés
5. Configurer un CI/CD pour automatiser le déploiement

**Bon développement! 🚀**
