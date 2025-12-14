# ⚡ Démarrage Ultra-Rapide - 1 Page

## 🎯 Objectif
Reprendre le contrôle de votre projet Laravel MapOfPi en 4 jours

---

## 📅 PLAN D'ACTION SIMPLIFIÉ

### **JOUR 1: Backup et Diagnostic** (2h)

```bash
# 1. Connexion
ssh mapofpic@cp02
cd ~

# 2. BACKUP OBLIGATOIRE
tar -czf backup_$(date +%Y%m%d).tar.gz .

# 3. Diagnostic (transférer d'abord diagnostic_serveur.sh)
chmod +x diagnostic_serveur.sh
./diagnostic_serveur.sh

# 4. Noter les problèmes détectés
```

**✅ Résultat:** Backup créé, problèmes identifiés

---

### **JOUR 2: Nettoyage et Config Locale** (3h)

```bash
# SUR SERVEUR: Nettoyer public_html
cd ~/public_html
rm -f *.zip *.backup *.old *.old.php error_log
rm -rf demo/ nouv/ cd/ zia*/ ziv*/ ziw*/

# SUR VOTRE MACHINE: Installer outils
# - PHP 8.0+, Composer, Node.js, Git

# Télécharger projet
mkdir ~/projets/mapofpi
cd ~/projets/mapofpi
rsync -avz --exclude 'node_modules' --exclude 'vendor' mapofpic@cp02:~/ ./

# Configurer
cp .env .env.local
nano .env.local  # Éditer pour local
composer install
npm install
php artisan key:generate

# Créer BDD locale et migrer
mysql -u root -p -e "CREATE DATABASE mapofpi_local"
php artisan migrate
```

**✅ Résultat:** Serveur nettoyé, projet fonctionne en local

---

### **JOUR 3: Git** (1h)

```bash
cd ~/projets/mapofpi

git init
git add .
git commit -m "Initial commit"

# Créer repo sur GitHub/GitLab
git remote add origin [URL_VOTRE_REPO]
git push -u origin main
```

**✅ Résultat:** Code versionné

---

### **JOUR 4+: Développement** (Continu)

```bash
# Workflow quotidien
php artisan serve        # Terminal 1
npm run watch           # Terminal 2

# Après modifications:
git add .
git commit -m "Description"
git push origin main

# Déployer en production:
ssh mapofpic@cp02
cd ~
tar -czf backup_$(date +%Y%m%d_%H%M).tar.gz app/ resources/ public_html/
git pull origin main
composer install --no-dev --optimize-autoloader
npm run production
php artisan migrate --force
php artisan optimize:clear
php artisan config:cache
```

**✅ Résultat:** Workflow professionnel établi

---

## 📁 FICHIERS À MODIFIER - AIDE RAPIDE

| Je veux... | Fichier |
|-----------|---------|
| Changer du texte | `resources/views/*.blade.php` |
| Modifier le style | `resources/css/app.css` → `npm run dev` |
| Ajouter une page | `routes/web.php` + Contrôleur + Vue |
| Logique métier | `app/Http/Controllers/` |
| Base de données | `php artisan make:migration` → `php artisan migrate` |
| Configuration | `.env` |

---

## 🔐 CHECKLIST SÉCURITÉ

- [ ] `APP_DEBUG=false` en production
- [ ] `storage/` HORS de `public_html/`
- [ ] `.env` HORS de `public_html/`
- [ ] Tous les `*.zip`, `*.backup`, `*.old` supprimés de `public_html/`
- [ ] Dossiers suspects supprimés
- [ ] `error_log` supprimé de `public_html/`
- [ ] Backups réguliers
- [ ] Git configuré

---

## 🆘 PROBLÈMES COURANTS

### "500 Internal Server Error"
```bash
tail -f storage/logs/laravel.log
chmod -R 775 storage bootstrap/cache
php artisan optimize:clear
```

### "Class not found"
```bash
composer dump-autoload
```

### "Mix manifest not found"
```bash
npm run production
```

### Modifications CSS/JS non visibles
```bash
npm run dev
# Navigateur: Ctrl+Shift+R (vider cache)
```

---

## 📚 DOCUMENTS COMPLETS DISPONIBLES

1. **README.md** - Point d'entrée
2. **INDEX.md** - Guide de tous les documents
3. **RESUME_EXECUTIF.md** - Plan détaillé 4 jours
4. **ANALYSE_PROJET.md** - Documentation complète
5. **COMMANDES_RAPIDES.md** - Référence quotidienne ⭐
6. **STRUCTURE_RECOMMANDEE.md** - Architecture Laravel
7. **CHECKLIST.md** - Suivi de progression
8. **WORKFLOW_VISUEL.md** - Diagrammes et flux
9. **diagnostic_serveur.sh** - Script automatisé
10. **.env.example** - Template configuration

---

## 🎯 COMMANDES LES PLUS UTILISÉES

### Développement Local
```bash
php artisan serve              # Démarrer serveur
npm run watch                  # Compiler assets
php artisan migrate            # Exécuter migrations
php artisan tinker             # Console interactive
tail -f storage/logs/laravel.log  # Voir logs
```

### Git
```bash
git status                     # Voir les changements
git add .                      # Ajouter fichiers
git commit -m "message"        # Commiter
git push origin main           # Pousser
```

### Déploiement
```bash
ssh mapofpic@cp02             # Connexion
git pull origin main          # Récupérer code
composer install --no-dev --optimize-autoloader
npm run production
php artisan migrate --force
php artisan optimize:clear
php artisan config:cache
```

---

## ⏱️ TEMPS ESTIMÉS

| Tâche | Temps |
|-------|-------|
| Modifier du texte | 5-10 min |
| Changer des couleurs | 10-20 min |
| Ajouter une page | 30-60 min |
| Déploiement complet | 15-20 min |

---

## 🚀 PRÊT À COMMENCER?

1. **Aujourd'hui:** Faire JOUR 1 (Backup + Diagnostic)
2. **Demain:** Faire JOUR 2 (Nettoyage + Local)
3. **Après-demain:** Faire JOUR 3 (Git)
4. **Ensuite:** Commencer à développer!

**Consultez les documents détaillés pour plus d'informations.**

---

## 📞 AIDE

- **Documentation Laravel:** https://laravel.com/docs
- **Grafikart (FR):** https://grafikart.fr/formations/laravel
- **Forum:** https://laracasts.com/discuss

---

**Bonne chance! 🎉**

_Pour le guide complet, consultez RESUME_EXECUTIF.md_
