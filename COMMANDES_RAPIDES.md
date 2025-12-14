# 🚀 Commandes Rapides - Référence

## 📋 Diagnostic Initial du Serveur

```bash
# 1. Se connecter au serveur
ssh mapofpic@cp02

# 2. Aller au dossier parent de public_html
cd ~
pwd  # Affiche le chemin actuel

# 3. Lister tous les fichiers (y compris cachés)
ls -la

# 4. Vérifier si c'est un projet Laravel
cat composer.json | grep laravel
cat artisan | head -5

# 5. Vérifier la version de PHP
php -v

# 6. Vérifier si Composer est installé
composer --version

# 7. Vérifier la configuration .env
cat .env | head -20  # Affiche les 20 premières lignes
```

---

## 🧹 Nettoyage du Serveur

```bash
# Se placer dans public_html
cd ~/public_html

# ⚠️ FAIRE UN BACKUP D'ABORD!
cd ~
tar -czf backup_$(date +%Y%m%d).tar.gz public_html/ app/ config/ database/ resources/ routes/ storage/ .env

# Supprimer les fichiers dangereux de public_html
cd ~/public_html
rm -f *.zip
rm -f *.backup
rm -f *.old.php
rm -f index.php.backups
rm -f error_log

# Supprimer les dossiers suspects
rm -rf demo/
rm -rf nouv/
rm -rf cd/
rm -rf zia8JeTD/
rm -rf zivOSgq9/
rm -rf ziwTOPjv/
rm -rf build/
rm -f buildg.zip build.zip build.zipF

# Vérifier ce qui reste
ls -la
```

---

## 🔧 Configuration Environnement Local

### Installation sur Windows

```powershell
# Installer Chocolatey (si pas déjà fait)
# Ouvrir PowerShell en Administrateur et exécuter:
Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))

# Installer les outils nécessaires
choco install php composer nodejs git -y

# Vérifier les installations
php -v
composer -v
node -v
npm -v
git --version
```

### Installation sur Linux/Ubuntu

```bash
# Mettre à jour le système
sudo apt update
sudo apt upgrade -y

# Installer PHP et extensions
sudo apt install php8.1 php8.1-cli php8.1-common php8.1-mysql php8.1-zip php8.1-gd php8.1-mbstring php8.1-curl php8.1-xml php8.1-bcmath -y

# Installer Composer
curl -sS https://getcomposer.org/installer | php
sudo mv composer.phar /usr/local/bin/composer

# Installer Node.js et npm
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install nodejs -y

# Installer Git
sudo apt install git -y

# Vérifier les installations
php -v
composer -v
node -v
npm -v
git --version
```

### Installation sur macOS

```bash
# Installer Homebrew (si pas déjà fait)
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Installer les outils nécessaires
brew install php composer node git

# Vérifier les installations
php -v
composer -v
node -v
npm -v
git --version
```

---

## 📥 Récupérer le Projet du Serveur

### Option 1: Avec rsync (Recommandé)

```bash
# Sur votre machine locale
mkdir -p ~/projets/mapofpi
cd ~/projets/mapofpi

# Télécharger tout sauf les gros dossiers
rsync -avz --progress \
  --exclude 'node_modules' \
  --exclude 'vendor' \
  --exclude 'storage/logs/*' \
  --exclude 'storage/framework/cache/*' \
  mapofpic@cp02:~/ ./
```

### Option 2: Avec SCP

```bash
# Sur votre machine locale
mkdir -p ~/projets/mapofpi
cd ~/projets/mapofpi

# Télécharger le projet (cela peut prendre du temps)
scp -r mapofpic@cp02:~/* ./
```

### Option 3: Avec SFTP (Interface graphique)

**Logiciels recommandés:**
- **Windows:** WinSCP, FileZilla
- **macOS:** Cyberduck, FileZilla
- **Linux:** FileZilla

**Paramètres de connexion:**
- Hôte: cp02
- Utilisateur: mapofpic
- Port: 22 (SSH)
- Télécharger tous les dossiers sauf `node_modules` et `vendor`

---

## ⚙️ Configuration Locale du Projet

```bash
# Se placer dans le dossier du projet
cd ~/projets/mapofpi

# Créer le fichier .env local
cp .env .env.production.backup  # Sauvegarder la config production
cp .env .env.local

# Éditer .env.local avec vos paramètres locaux
nano .env.local
# OU
code .env.local  # Si vous utilisez VS Code

# Paramètres typiques pour .env.local:
# APP_ENV=local
# APP_DEBUG=true
# APP_URL=http://localhost:8000
# 
# DB_CONNECTION=mysql
# DB_HOST=127.0.0.1
# DB_PORT=3306
# DB_DATABASE=mapofpi_local
# DB_USERNAME=root
# DB_PASSWORD=votre_mot_de_passe

# Installer les dépendances PHP
composer install

# Installer les dépendances JavaScript
npm install

# Générer la clé d'application
php artisan key:generate

# Créer un lien symbolique pour storage
php artisan storage:link

# Créer la base de données locale (dans MySQL)
# Méthode 1: Via la ligne de commande
mysql -u root -p -e "CREATE DATABASE mapofpi_local CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"

# Méthode 2: Via un client graphique (phpMyAdmin, MySQL Workbench, etc.)

# Exécuter les migrations
php artisan migrate

# (Optionnel) Peupler la base avec des données de test
php artisan db:seed
```

---

## 🚀 Lancer le Projet en Local

### Terminal 1: Serveur PHP

```bash
cd ~/projets/mapofpi

# Démarrer le serveur de développement
php artisan serve

# Le site sera accessible sur: http://localhost:8000
# Pour utiliser un autre port:
# php artisan serve --port=8080
```

### Terminal 2: Compilation des Assets

```bash
cd ~/projets/mapofpi

# Option 1: Compiler une fois
npm run dev

# Option 2: Compiler et surveiller les changements (RECOMMANDÉ)
npm run watch

# Option 3: Compiler pour la production
npm run production
```

### Terminal 3: File d'attente (si utilisée)

```bash
cd ~/projets/mapofpi

# Si votre application utilise des jobs/queues
php artisan queue:work
```

---

## 💻 Développement Quotidien

### Workflow Typique

```bash
# 1. Mettre à jour depuis Git (si configuré)
git pull origin main

# 2. Mettre à jour les dépendances si nécessaire
composer install
npm install

# 3. Démarrer les serveurs
php artisan serve &
npm run watch &

# 4. Faire vos modifications dans les fichiers

# 5. Tester vos changements sur http://localhost:8000

# 6. Versionner avec Git
git status
git add .
git commit -m "Description de vos changements"
git push origin main
```

### Commandes de Cache

```bash
# Vider tous les caches
php artisan optimize:clear

# OU individuellement:
php artisan cache:clear      # Cache applicatif
php artisan config:clear     # Cache de configuration
php artisan route:clear      # Cache des routes
php artisan view:clear       # Cache des vues Blade

# Reconstruire les caches (production seulement)
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

---

## 🚢 Déploiement vers Production

### Préparation avant Déploiement

```bash
# 1. Tester localement
php artisan test  # Si des tests existent

# 2. Vérifier les erreurs de syntaxe
composer validate
npm run production  # Compiler les assets pour production

# 3. Vérifier que tout est commité
git status

# 4. Commit et push
git add .
git commit -m "Description des changements"
git push origin main
```

### Déploiement Manuel

```bash
# Sur votre machine locale:

# 1. Créer une archive des fichiers modifiés
# Exemple si vous avez modifié des contrôleurs et des vues:
cd ~/projets/mapofpi
zip -r update_$(date +%Y%m%d_%H%M).zip \
  app/Http/Controllers/ \
  resources/views/ \
  config/ \
  routes/ \
  public/css/ \
  public/js/

# 2. Transférer vers le serveur
scp update_*.zip mapofpic@cp02:~/

# 3. Se connecter au serveur
ssh mapofpic@cp02

# 4. Backup avant déploiement
cd ~
tar -czf backup_avant_maj_$(date +%Y%m%d_%H%M).tar.gz app/ resources/ config/ routes/ public/

# 5. Décompresser et remplacer
unzip -o update_*.zip
rm update_*.zip

# 6. Mettre à jour les dépendances
composer install --no-dev --optimize-autoloader

# 7. Compiler les assets
npm run production

# 8. Exécuter les migrations (si BDD modifiée)
php artisan migrate --force

# 9. Nettoyer et reconstruire les caches
php artisan optimize:clear
php artisan config:cache
php artisan route:cache
php artisan view:cache

# 10. Vérifier que tout fonctionne
php artisan about
```

### Déploiement avec Git (Plus professionnel)

```bash
# SUR LE SERVEUR (Configuration initiale - une seule fois):
ssh mapofpic@cp02
cd ~

# Si Git n'est pas encore configuré:
git init
git remote add origin https://github.com/votre-compte/votre-repo.git
# OU avec SSH:
# git remote add origin git@github.com:votre-compte/votre-repo.git

# Premier commit
git add .
git commit -m "Initial commit - projet existant"
git push -u origin main

# POUR CHAQUE DÉPLOIEMENT:
ssh mapofpic@cp02
cd ~

# 1. Backup
tar -czf backup_$(date +%Y%m%d_%H%M).tar.gz app/ resources/ config/ routes/ public/ .env

# 2. Récupérer les dernières modifications
git pull origin main

# 3. Installer les dépendances
composer install --no-dev --optimize-autoloader
npm install --production
npm run production

# 4. Migrations
php artisan migrate --force

# 5. Optimisations
php artisan optimize:clear
php artisan config:cache
php artisan route:cache
php artisan view:cache

# 6. Redémarrer les services si nécessaire
# (dépend de votre configuration serveur)
```

---

## 🗄️ Gestion de la Base de Données

### Créer une Migration

```bash
# Créer une nouvelle table
php artisan make:migration create_nom_table_table

# Ajouter une colonne à une table existante
php artisan make:migration add_colonne_to_nom_table_table

# Éditer le fichier créé dans database/migrations/
# Puis exécuter:
php artisan migrate
```

### Rollback de Migration

```bash
# Annuler la dernière migration
php artisan migrate:rollback

# Annuler les X dernières migrations
php artisan migrate:rollback --step=X

# Tout réinitialiser et re-migrer
php artisan migrate:fresh

# Tout réinitialiser, re-migrer et peupler
php artisan migrate:fresh --seed
```

### Export/Import de Base de Données

```bash
# EXPORT depuis le serveur
ssh mapofpic@cp02
mysqldump -u nom_utilisateur -p nom_base_donnees > backup_$(date +%Y%m%d).sql
# Télécharger le fichier SQL sur votre machine

# IMPORT en local
mysql -u root -p mapofpi_local < backup_20231214.sql
```

---

## 🔍 Débogage

### Afficher les Erreurs Laravel

```bash
# Voir les logs en temps réel
tail -f storage/logs/laravel.log

# Voir les dernières erreurs
tail -n 100 storage/logs/laravel.log

# Effacer les logs
> storage/logs/laravel.log
```

### Mode Debug

```bash
# Dans .env, s'assurer que:
APP_DEBUG=true  # En local
APP_DEBUG=false # En production

# Puis:
php artisan config:clear
```

### Tinker (Console Interactive)

```bash
# Lancer la console interactive Laravel
php artisan tinker

# Exemples de commandes dans Tinker:
>>> User::all();  # Lister tous les utilisateurs
>>> User::find(1);  # Trouver l'utilisateur ID 1
>>> DB::table('users')->count();  # Compter les utilisateurs
>>> exit  # Quitter
```

---

## 📊 Maintenance et Monitoring

### Vérifier l'État de l'Application

```bash
# Informations générales
php artisan about

# Lister les routes
php artisan route:list

# Vérifier les migrations
php artisan migrate:status

# Statistiques de cache
php artisan cache:table
```

### Mode Maintenance

```bash
# Activer le mode maintenance (affiche page "En maintenance")
php artisan down

# Avec un message personnalisé
php artisan down --message="Maintenance en cours, retour dans 1h"

# Avec un secret pour accéder quand même
php artisan down --secret="mon-secret-123"
# Puis accéder à: https://mapofpi.ci/mon-secret-123

# Désactiver le mode maintenance
php artisan up
```

### Permissions (si problèmes)

```bash
# Sur le serveur
cd ~

# Réparer les permissions
sudo chown -R mapofpic:mapofpic ./
chmod -R 755 ./
chmod -R 775 storage bootstrap/cache
```

---

## 🆘 Résolution de Problèmes Courants

### "500 Internal Server Error"

```bash
# 1. Vérifier les logs
tail -f storage/logs/laravel.log

# 2. Vérifier les permissions
chmod -R 775 storage bootstrap/cache

# 3. Régénérer la clé d'application
php artisan key:generate

# 4. Vider les caches
php artisan optimize:clear
```

### "Class not found"

```bash
# Régénérer l'autoload de Composer
composer dump-autoload

# Si ça persiste:
composer install --optimize-autoloader
```

### "Mix manifest not found"

```bash
# Recompiler les assets
npm run dev
# OU pour la production:
npm run production
```

### Base de Données Inaccessible

```bash
# Vérifier la configuration dans .env:
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=nom_base
DB_USERNAME=utilisateur
DB_PASSWORD=mot_de_passe

# Tester la connexion
php artisan tinker
>>> DB::connection()->getPdo();
```

---

## 📚 Ressources et Documentation

### Documentation Officielle
- Laravel: https://laravel.com/docs
- Composer: https://getcomposer.org/doc/
- npm: https://docs.npmjs.com/

### Tutoriels Recommandés (Français)
- Grafikart Laravel: https://grafikart.fr/formations/laravel
- Laravel-France: https://laravel-france.com/

### Communauté
- Forum Laravel: https://laracasts.com/discuss
- Stack Overflow: https://stackoverflow.com/questions/tagged/laravel

---

## 🎯 Checklist Avant Chaque Déploiement

- [ ] Tests locaux passent ✅
- [ ] Pas d'erreurs dans les logs ✅
- [ ] Assets compilés (`npm run production`) ✅
- [ ] Backup de production créé ✅
- [ ] Migrations testées en local ✅
- [ ] `.env` de production configuré correctement ✅
- [ ] `APP_DEBUG=false` en production ✅
- [ ] Git commit et push effectués ✅
- [ ] Notification à l'équipe si downtime prévu ✅

---

Gardez ce fichier à portée de main pour une référence rapide! 🚀
