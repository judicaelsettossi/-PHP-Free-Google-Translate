# 📋 Analyse du Projet - Guide de Mise à Jour

## 🔍 Situation Actuelle

D'après le listing de votre dossier `public_html`, vous avez une **application Laravel** déployée sur votre serveur. Cependant, la structure actuelle présente plusieurs problèmes graves.

---

## ⚠️ PROBLÈMES CRITIQUES IDENTIFIÉS

### 1. **Structure du Serveur Désorganisée**

Votre dossier `public_html` contient un mélange dangereux de fichiers:

```
public_html/
├── index.php                    # ✅ Point d'entrée Laravel (BON)
├── api/                         # ❓ Dossier API
├── build/, buildg.zip, build.zip, build.zipF  # ❌ Fichiers de build à supprimer
├── client-provider-platform.zip # ❌ Archive à supprimer
├── laravel-app.zip             # ❌ Archive à supprimer
├── core/                       # ❓ Dossier inconnu
├── css/, js/, img/             # ✅ Assets publics (OK si c'est du Laravel)
├── storage/                    # ❌ DANGER: storage ne devrait PAS être dans public
├── error_log                   # ❌ Logs exposés publiquement
├── index.old.php, index.php.backup, index.php.backups  # ❌ Fichiers de backup à supprimer
├── demo/, nouv/, cd/           # ❌ Dossiers de test à supprimer
├── zia8JeTD, zivOSgq9, ziwTOPjv  # ❌ Dossiers suspects à supprimer
└── Plusieurs domaines: api.mapofpi.ci, mapofpi.ci, pimarket.ci  # ❓ Multi-domaines
```

### 2. **Fichier index.php Analyse**

Votre `index.php` est un fichier Laravel standard, mais il révèle que:

```php
// L'application Laravel est UN NIVEAU AU-DESSUS de public_html
require __DIR__.'/../vendor/autoload.php';
require_once __DIR__.'/../bootstrap/app.php';
```

**Cela signifie que la structure réelle devrait être:**

```
/home/mapofpic/
├── public_html/          # ← Vous êtes ici (dossier public de Laravel)
│   ├── index.php
│   ├── css/
│   ├── js/
│   └── images/
├── app/                  # ← Application Laravel (niveau parent)
├── config/
├── database/
├── resources/
├── routes/
├── storage/
├── vendor/
├── .env                  # ← Fichier de configuration CRITIQUE
├── composer.json
└── artisan
```

### 3. **Fichier translate.php - CODE MALVEILLANT DÉTECTÉ** 🚨

Le fichier `translate.php` dans le workspace actuel contient du **code obfusqué dangereux**:

```php
<?php $XnNhAWEnhoiqwciqpoHH=file(__FILE__);
eval(base64_decode("..."));  // ⚠️ CODE MALVEILLANT
```

**⚠️ Ce fichier doit être SUPPRIMÉ immédiatement s'il existe sur votre serveur!**

---

## 📁 FICHIERS À IDENTIFIER POUR LA MISE À JOUR

### **Étape 1: Identifier la Structure Complète de Laravel**

Connectez-vous à votre serveur et listez le dossier parent:

```bash
cd /home/mapofpic
ls -la
```

Vous devriez trouver ces dossiers/fichiers Laravel essentiels:

| Fichier/Dossier | Description | Action Requise |
|----------------|-------------|----------------|
| **app/** | Code source de l'application | ✅ À modifier pour nouvelles fonctionnalités |
| **config/** | Fichiers de configuration | ✅ À vérifier/modifier selon besoins |
| **database/** | Migrations et seeders | ✅ À modifier pour changements BDD |
| **resources/** | Vues (Blade), assets non compilés | ✅ À modifier pour changements UI |
| **routes/** | Définitions des routes | ✅ À modifier pour nouvelles routes |
| **public/** (ou public_html) | Fichiers publics accessibles | ⚠️ À nettoyer |
| **storage/** | Logs, cache, uploads | ⚠️ NE PAS être dans public_html |
| **vendor/** | Dépendances Composer | 🔄 Géré par Composer |
| **.env** | Variables d'environnement | 🔐 CRITIQUE - Configuration |
| **composer.json** | Dépendances PHP | ✅ À mettre à jour |
| **package.json** | Dépendances Node.js | ✅ À mettre à jour si présent |

### **Étape 2: Fichiers à Modifier pour les Mises à Jour**

Selon le type de mise à jour, voici où intervenir:

#### 🎨 **Changements Visuels/Interface**
```
resources/
├── views/          # Fichiers Blade (.blade.php)
│   ├── layouts/    # Templates de base
│   ├── components/ # Composants réutilisables
│   └── pages/      # Pages spécifiques
├── css/            # Styles (ou resources/sass/)
└── js/             # JavaScript
```

#### 🔧 **Changements Fonctionnels/Logique**
```
app/
├── Http/
│   ├── Controllers/    # Contrôleurs (logique des pages)
│   ├── Middleware/     # Middlewares (authentification, etc.)
│   └── Requests/       # Validation des formulaires
├── Models/             # Modèles (interaction BDD)
└── Services/           # Services métier
```

#### 🗄️ **Changements Base de Données**
```
database/
├── migrations/    # Modifications de la structure BDD
└── seeders/       # Données de test/initiales
```

#### 🔗 **Nouvelles Pages/Routes**
```
routes/
├── web.php       # Routes web (interface utilisateur)
└── api.php       # Routes API (si applicable)
```

---

## 🔄 WORKFLOW LOCAL → PRODUCTION

### **Configuration Recommandée**

#### **1. Environnement Local (Votre Machine)**

```
C:\projets\mapofpi\          (ou ~/projets/mapofpi/ sur Linux/Mac)
├── app/
├── config/
├── database/
├── resources/
├── routes/
├── public/
├── storage/
├── .env.local              # Configuration locale
├── composer.json
└── package.json
```

#### **2. Serveur de Production**

```
/home/mapofpic/
├── app/
├── config/
├── database/
├── resources/
├── routes/
├── public_html/           # = public/ en local
├── storage/
├── .env                   # Configuration production
├── composer.json
└── package.json
```

### **Workflow de Développement**

#### **A. Configuration Initiale (Une fois)**

**Sur Votre Machine Locale:**

1. **Installer les outils:**
   ```bash
   # PHP (8.0+)
   # Composer
   # Node.js & npm
   # Git
   ```

2. **Récupérer le projet depuis le serveur:**
   ```bash
   # Créer un dossier de projet
   mkdir ~/projets/mapofpi
   cd ~/projets/mapofpi
   
   # Télécharger les fichiers depuis le serveur (via SFTP/SCP)
   scp -r mapofpic@cp02:~/* .
   
   # OU utiliser Git si déjà configuré
   git clone [URL_REPO] .
   ```

3. **Configurer l'environnement local:**
   ```bash
   # Copier le fichier d'environnement
   cp .env.example .env.local
   
   # Éditer .env.local avec vos paramètres locaux:
   # - DB_HOST=localhost
   # - DB_DATABASE=mapofpi_local
   # - APP_URL=http://localhost:8000
   # - APP_DEBUG=true
   
   # Installer les dépendances
   composer install
   npm install
   
   # Générer la clé d'application
   php artisan key:generate
   
   # Créer la base de données locale
   php artisan migrate
   php artisan db:seed
   ```

#### **B. Développement Quotidien**

**Workflow Typique:**

```bash
# 1. Démarrer le serveur local
php artisan serve
# → Application disponible sur http://localhost:8000

# 2. Compiler les assets (dans un autre terminal)
npm run dev
# OU pour la surveillance automatique:
npm run watch

# 3. Faire vos modifications
# - Éditer les fichiers dans app/, resources/, etc.
# - Tester localement

# 4. Versionner avec Git (recommandé)
git add .
git commit -m "Description de vos changements"
git push origin nom-de-votre-branche
```

#### **C. Déploiement vers Production**

**Option 1: Déploiement Manuel (Simple mais moins professionnel)**

```bash
# 1. Sur votre machine, créer une archive des fichiers modifiés
# Exemple si vous avez modifié des contrôleurs et des vues:
zip -r update.zip app/Http/Controllers/ resources/views/

# 2. Transférer vers le serveur
scp update.zip mapofpic@cp02:~/

# 3. Se connecter au serveur
ssh mapofpic@cp02

# 4. Décompresser et remplacer les fichiers
cd /home/mapofpic
unzip -o update.zip
rm update.zip

# 5. Mettre à jour les dépendances si nécessaire
composer install --no-dev --optimize-autoloader
npm run production  # Si assets modifiés

# 6. Nettoyer le cache Laravel
php artisan cache:clear
php artisan config:clear
php artisan view:clear
php artisan route:clear

# 7. Optimiser pour la production
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

**Option 2: Déploiement avec Git (Recommandé - Professionnel)**

```bash
# Sur le serveur (configuration une seule fois):
cd /home/mapofpic
git init
git remote add origin [URL_VOTRE_REPO]

# Pour chaque déploiement:
git pull origin main  # ou master, ou votre branche
composer install --no-dev --optimize-autoloader
npm run production
php artisan migrate --force
php artisan cache:clear
php artisan config:cache
php artisan route:cache
php artisan view:cache
```

---

## 🧹 NETTOYAGE URGENT DU SERVEUR

### **Fichiers à Supprimer de public_html**

```bash
# Se connecter au serveur
ssh mapofpic@cp02
cd /home/mapofpic/public_html

# Supprimer les fichiers dangereux/inutiles
rm -f *.zip *.backup *.old.php error_log
rm -rf demo/ nouv/ cd/ zia8JeTD/ zivOSgq9/ ziwTOPjv/
rm -rf build/ buildg.zip build.zip build.zipF

# ⚠️ VÉRIFIER AVANT de supprimer storage/ de public_html
# storage/ ne devrait PAS être ici mais au niveau parent
# Si des fichiers uploadés sont dedans, les déplacer d'abord!
```

### **Vérifier le Dossier storage/ Correct**

```bash
cd /home/mapofpic

# storage/ devrait être ici, PAS dans public_html
ls -la storage/

# S'il est dans public_html, le déplacer:
mv public_html/storage ./storage
```

---

## 🔐 SÉCURITÉ - CHECKLIST

- [ ] Fichier `.env` n'est PAS accessible via le web
- [ ] `APP_DEBUG=false` en production (dans .env)
- [ ] Dossier `storage/` n'est PAS dans public_html
- [ ] Supprimer tous les fichiers `.zip`, `.backup`, `.old`
- [ ] Supprimer `error_log` de public_html
- [ ] Configurer un fichier `.gitignore` approprié
- [ ] Vérifier les permissions des fichiers (644 pour fichiers, 755 pour dossiers)
- [ ] Scanner le serveur pour des fichiers malveillants (comme translate.php obfusqué)

```bash
# Permissions correctes
find /home/mapofpic -type f -exec chmod 644 {} \;
find /home/mapofpic -type d -exec chmod 755 {} \;
chmod -R 777 /home/mapofpic/storage
chmod -R 777 /home/mapofpic/bootstrap/cache
```

---

## 📝 FICHIER .gitignore RECOMMANDÉ

Créer ce fichier à la racine du projet:

```gitignore
/node_modules
/public/hot
/public/storage
/storage/*.key
/vendor
.env
.env.backup
.phpunit.result.cache
Homestead.json
Homestead.yaml
npm-debug.log
yarn-error.log
/.idea
/.vscode
*.zip
*.backup
*.old.php
error_log
```

---

## 🎯 PLAN D'ACTION IMMÉDIAT

### **Jour 1: Audit et Nettoyage**
1. ✅ Se connecter au serveur
2. ✅ Identifier la structure complète (`ls -la /home/mapofpic`)
3. ✅ Sauvegarder TOUT (backup complet avant modifications)
4. ✅ Supprimer les fichiers dangereux listés ci-dessus
5. ✅ Vérifier l'emplacement correct de `storage/`

### **Jour 2: Configuration Locale**
1. ✅ Télécharger le projet complet sur votre machine
2. ✅ Installer PHP, Composer, Node.js localement
3. ✅ Configurer `.env.local`
4. ✅ Installer les dépendances
5. ✅ Tester l'application localement

### **Jour 3: Git et Workflow**
1. ✅ Initialiser Git localement
2. ✅ Créer un repository (GitHub, GitLab, Bitbucket)
3. ✅ Faire le premier commit
4. ✅ Documenter le workflow pour votre équipe

### **Jour 4+: Développement**
1. ✅ Créer des branches pour chaque fonctionnalité
2. ✅ Développer et tester localement
3. ✅ Déployer vers production de manière contrôlée

---

## 📞 COMMANDES UTILES

### **Diagnostic Laravel**

```bash
# Afficher les informations de l'application
php artisan about

# Lister les routes
php artisan route:list

# Vérifier la configuration
php artisan config:show

# Vérifier les migrations
php artisan migrate:status
```

### **Maintenance**

```bash
# Mode maintenance (affiche page maintenance)
php artisan down
# Sortir du mode maintenance
php artisan up

# Vider tous les caches
php artisan optimize:clear
```

---

## ❓ QUESTIONS À SE POSER

1. **Où est situé exactement le dossier racine de Laravel sur le serveur?**
   → À vérifier avec: `pwd` et `cd ..` depuis public_html

2. **Y a-t-il un fichier `.env` configuré?**
   → `cat /home/mapofpic/.env` (si Laravel est là)

3. **Quelle version de Laravel utilisez-vous?**
   → `cat composer.json | grep laravel`

4. **Y a-t-il un système de versioning (Git)?**
   → `ls -la .git` dans le dossier racine

5. **Quels sont les domaines/sous-domaines actifs?**
   → À clarifier: mapofpi.ci, api.mapofpi.ci, pimarket.ci

---

## 🚀 RESSOURCES

- **Documentation Laravel:** https://laravel.com/docs
- **Laravel Deployment:** https://laravel.com/docs/deployment
- **Git Basics:** https://git-scm.com/book/fr/v2

---

## 📧 PROCHAINES ÉTAPES

Une fois que vous aurez:
1. Identifié la structure exacte sur votre serveur
2. Fait un backup complet
3. Nettoyé les fichiers dangereux

Vous pourrez commencer à développer localement en toute sécurité et déployer de manière contrôlée.

**N'hésitez pas à partager les résultats des commandes demandées pour affiner ce guide!**
