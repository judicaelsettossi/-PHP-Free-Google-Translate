#!/bin/bash

###############################################################################
# Script de Diagnostic et Nettoyage - MapOfPi Laravel
# 
# Ce script vous aide à:
# 1. Diagnostiquer la structure actuelle de votre serveur
# 2. Identifier les problèmes
# 3. Créer un backup
# 4. Nettoyer les fichiers inutiles (avec confirmation)
#
# UTILISATION:
# 1. Transférer ce script sur votre serveur:
#    scp diagnostic_serveur.sh mapofpic@cp02:~/
#
# 2. Se connecter au serveur:
#    ssh mapofpic@cp02
#
# 3. Rendre le script exécutable:
#    chmod +x diagnostic_serveur.sh
#
# 4. Exécuter le script:
#    ./diagnostic_serveur.sh
#
###############################################################################

# Couleurs pour l'affichage
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color
BOLD='\033[1m'

# Fonction pour afficher un titre
print_title() {
    echo ""
    echo -e "${BOLD}${BLUE}========================================${NC}"
    echo -e "${BOLD}${BLUE}$1${NC}"
    echo -e "${BOLD}${BLUE}========================================${NC}"
    echo ""
}

# Fonction pour afficher un succès
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

# Fonction pour afficher une erreur
print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Fonction pour afficher un avertissement
print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

# Fonction pour afficher une info
print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

# Fonction pour demander confirmation
confirm() {
    read -p "$1 (o/N): " response
    case "$response" in
        [oO][uU][iI]|[oO]) 
            return 0
            ;;
        *)
            return 1
            ;;
    esac
}

###############################################################################
# 1. INFORMATIONS GÉNÉRALES
###############################################################################

print_title "1. INFORMATIONS SYSTÈME"

echo "Utilisateur actuel: $(whoami)"
echo "Répertoire actuel: $(pwd)"
echo "Répertoire home: $HOME"
echo ""

print_info "Version PHP:"
php -v | head -1

print_info "Composer installé:"
if command -v composer &> /dev/null; then
    composer --version
    print_success "Composer est installé"
else
    print_error "Composer n'est PAS installé"
fi

print_info "Node.js installé:"
if command -v node &> /dev/null; then
    node --version
    npm --version
    print_success "Node.js et npm sont installés"
else
    print_error "Node.js n'est PAS installé"
fi

###############################################################################
# 2. ANALYSE DE LA STRUCTURE
###############################################################################

print_title "2. ANALYSE DE LA STRUCTURE DU PROJET"

cd ~

print_info "Structure des dossiers à la racine:"
ls -lah | grep "^d"

echo ""
print_info "Recherche de fichiers Laravel essentiels..."

if [ -f "artisan" ]; then
    print_success "Fichier 'artisan' trouvé - C'est bien un projet Laravel"
else
    print_warning "Fichier 'artisan' NON trouvé à la racine"
fi

if [ -f "composer.json" ]; then
    print_success "Fichier 'composer.json' trouvé"
    echo ""
    print_info "Version Laravel détectée:"
    cat composer.json | grep '"laravel/framework"' | head -1
else
    print_warning "Fichier 'composer.json' NON trouvé"
fi

if [ -f ".env" ]; then
    print_success "Fichier '.env' trouvé"
    echo ""
    print_info "Configuration détectée:"
    echo "  APP_NAME: $(grep '^APP_NAME' .env | cut -d '=' -f 2)"
    echo "  APP_ENV: $(grep '^APP_ENV' .env | cut -d '=' -f 2)"
    echo "  APP_DEBUG: $(grep '^APP_DEBUG' .env | cut -d '=' -f 2)"
    echo "  DB_DATABASE: $(grep '^DB_DATABASE' .env | cut -d '=' -f 2)"
else
    print_warning "Fichier '.env' NON trouvé"
fi

###############################################################################
# 3. ANALYSE DU DOSSIER PUBLIC
###############################################################################

print_title "3. ANALYSE DU DOSSIER PUBLIC (public_html)"

if [ -d "public_html" ]; then
    print_success "Dossier 'public_html' trouvé"
    
    cd public_html
    
    print_info "Contenu de public_html:"
    ls -lah
    
    echo ""
    print_info "Vérification du fichier index.php..."
    if [ -f "index.php" ]; then
        print_success "index.php existe"
        
        if grep -q "LARAVEL_START" index.php; then
            print_success "index.php est bien un fichier Laravel"
        else
            print_warning "index.php ne semble pas être un fichier Laravel standard"
        fi
    else
        print_error "index.php n'existe PAS!"
    fi
    
    cd ~
elif [ -d "public" ]; then
    print_info "Dossier 'public' trouvé (au lieu de public_html)"
else
    print_error "Aucun dossier public trouvé!"
fi

###############################################################################
# 4. DÉTECTION DES PROBLÈMES
###############################################################################

print_title "4. DÉTECTION DES PROBLÈMES"

PROBLEMS=0

# Vérifier si storage est dans public_html
if [ -d "public_html/storage" ]; then
    print_error "PROBLÈME: Le dossier 'storage' est dans public_html (DANGEREUX!)"
    PROBLEMS=$((PROBLEMS+1))
else
    print_success "OK: 'storage' n'est pas dans public_html"
fi

# Vérifier si .env est dans public_html
if [ -f "public_html/.env" ]; then
    print_error "PROBLÈME CRITIQUE: Le fichier '.env' est dans public_html (TRÈS DANGEREUX!)"
    PROBLEMS=$((PROBLEMS+1))
else
    print_success "OK: '.env' n'est pas dans public_html"
fi

# Vérifier les fichiers de backup
BACKUP_FILES=$(find public_html -maxdepth 1 -name "*.backup" -o -name "*.old" -o -name "*.old.php" -o -name "*.zip" 2>/dev/null | wc -l)
if [ $BACKUP_FILES -gt 0 ]; then
    print_warning "ATTENTION: $BACKUP_FILES fichiers de backup/archive détectés dans public_html"
    PROBLEMS=$((PROBLEMS+1))
    find public_html -maxdepth 1 \( -name "*.backup" -o -name "*.old" -o -name "*.old.php" -o -name "*.zip" \) 2>/dev/null | head -10
else
    print_success "OK: Pas de fichiers de backup suspects dans public_html"
fi

# Vérifier error_log
if [ -f "public_html/error_log" ]; then
    LOG_SIZE=$(du -h public_html/error_log | cut -f1)
    print_warning "ATTENTION: Fichier 'error_log' trouvé dans public_html (taille: $LOG_SIZE)"
    PROBLEMS=$((PROBLEMS+1))
else
    print_success "OK: Pas de fichier 'error_log' exposé"
fi

# Vérifier les permissions
print_info "Vérification des permissions..."
if [ -d "storage" ]; then
    STORAGE_PERMS=$(stat -c "%a" storage)
    if [ "$STORAGE_PERMS" = "775" ] || [ "$STORAGE_PERMS" = "777" ]; then
        print_success "OK: Permissions de 'storage' sont correctes ($STORAGE_PERMS)"
    else
        print_warning "ATTENTION: Permissions de 'storage' pourraient poser problème ($STORAGE_PERMS)"
    fi
fi

echo ""
if [ $PROBLEMS -eq 0 ]; then
    print_success "Aucun problème majeur détecté!"
else
    print_warning "⚠️  $PROBLEMS problème(s) détecté(s)"
fi

###############################################################################
# 5. RECOMMANDATIONS
###############################################################################

print_title "5. RECOMMANDATIONS"

echo "Basé sur l'analyse, voici les actions recommandées:"
echo ""

if [ -d "public_html/storage" ]; then
    echo "1. Déplacer le dossier 'storage' hors de public_html"
fi

if [ $BACKUP_FILES -gt 0 ]; then
    echo "2. Supprimer les fichiers de backup de public_html"
fi

if [ -f "public_html/error_log" ]; then
    echo "3. Supprimer ou déplacer le fichier error_log"
fi

if ! command -v composer &> /dev/null; then
    echo "4. Installer Composer pour gérer les dépendances"
fi

echo ""

###############################################################################
# 6. CRÉATION D'UN BACKUP
###############################################################################

print_title "6. CRÉATION D'UN BACKUP"

if confirm "Voulez-vous créer un backup complet avant toute modification?"; then
    BACKUP_NAME="backup_mapofpi_$(date +%Y%m%d_%H%M%S).tar.gz"
    
    print_info "Création du backup: $BACKUP_NAME"
    print_info "Cela peut prendre quelques minutes..."
    
    tar -czf "$BACKUP_NAME" \
        --exclude='node_modules' \
        --exclude='vendor' \
        --exclude='storage/logs/*' \
        --exclude='storage/framework/cache/*' \
        . 2>/dev/null
    
    if [ -f "$BACKUP_NAME" ]; then
        BACKUP_SIZE=$(du -h "$BACKUP_NAME" | cut -f1)
        print_success "Backup créé avec succès: $BACKUP_NAME (taille: $BACKUP_SIZE)"
        print_info "Conservez ce fichier en lieu sûr!"
    else
        print_error "Échec de la création du backup"
    fi
else
    print_warning "Backup non créé - Continuez à vos risques et périls"
fi

###############################################################################
# 7. NETTOYAGE (OPTIONNEL)
###############################################################################

print_title "7. NETTOYAGE DES FICHIERS INUTILES"

print_warning "Cette section va supprimer les fichiers potentiellement dangereux"
print_warning "Assurez-vous d'avoir créé un backup!"

if confirm "Voulez-vous procéder au nettoyage de public_html?"; then
    
    cd public_html
    
    print_info "Suppression des fichiers .zip dans public_html..."
    find . -maxdepth 1 -name "*.zip" -type f -delete 2>/dev/null
    print_success "Fichiers .zip supprimés"
    
    print_info "Suppression des fichiers .backup dans public_html..."
    find . -maxdepth 1 -name "*.backup" -type f -delete 2>/dev/null
    print_success "Fichiers .backup supprimés"
    
    print_info "Suppression des fichiers .old et .old.php dans public_html..."
    find . -maxdepth 1 \( -name "*.old" -o -name "*.old.php" \) -type f -delete 2>/dev/null
    print_success "Fichiers .old supprimés"
    
    if [ -f "error_log" ]; then
        if confirm "Supprimer error_log de public_html?"; then
            rm -f error_log
            print_success "error_log supprimé"
        fi
    fi
    
    # Suppression des dossiers suspects
    SUSPECT_DIRS=("demo" "nouv" "cd" "zia8JeTD" "zivOSgq9" "ziwTOPjv")
    
    for dir in "${SUSPECT_DIRS[@]}"; do
        if [ -d "$dir" ]; then
            if confirm "Supprimer le dossier suspect '$dir'?"; then
                rm -rf "$dir"
                print_success "Dossier '$dir' supprimé"
            fi
        fi
    done
    
    cd ~
    
    print_success "Nettoyage terminé!"
    
    echo ""
    print_info "Nouveau contenu de public_html:"
    ls -lah public_html/
    
else
    print_info "Nettoyage annulé"
fi

###############################################################################
# 8. RAPPORT FINAL
###############################################################################

print_title "8. RAPPORT FINAL"

echo "Le diagnostic est terminé."
echo ""
echo "Fichiers créés:"
if [ -f "$BACKUP_NAME" ]; then
    echo "  - Backup: ~/$BACKUP_NAME"
fi
echo ""

print_info "Prochaines étapes recommandées:"
echo ""
echo "1. Télécharger le backup sur votre machine locale:"
echo "   scp mapofpic@cp02:~/$BACKUP_NAME ."
echo ""
echo "2. Télécharger le projet complet pour développement local:"
echo "   rsync -avz --exclude 'node_modules' --exclude 'vendor' mapofpic@cp02:~/ ./mapofpi/"
echo ""
echo "3. Consulter les guides:"
echo "   - ANALYSE_PROJET.md"
echo "   - COMMANDES_RAPIDES.md"
echo "   - STRUCTURE_RECOMMANDEE.md"
echo ""
echo "4. Configurer Git pour le versioning"
echo ""

print_success "Diagnostic terminé avec succès!"
echo ""

###############################################################################
# FIN DU SCRIPT
###############################################################################
