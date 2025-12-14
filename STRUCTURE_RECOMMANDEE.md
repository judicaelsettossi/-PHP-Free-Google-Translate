# 📂 Structure Recommandée du Projet Laravel

## 🎯 Architecture Complète

```
/home/mapofpic/                          # Racine du projet (HORS web public)
│
├── 📁 app/                              # ⚙️ CODE SOURCE PRINCIPAL
│   ├── Console/                         # Commandes artisan personnalisées
│   │   ├── Commands/                    # Vos commandes CLI
│   │   └── Kernel.php                   # Planification des tâches
│   │
│   ├── Exceptions/                      # Gestion des exceptions
│   │   └── Handler.php                  # Handler global des erreurs
│   │
│   ├── Http/                            # ⭐ LOGIQUE WEB
│   │   ├── Controllers/                 # 🔥 Contrôleurs (logique métier)
│   │   │   ├── Api/                     # Contrôleurs API
│   │   │   ├── Auth/                    # Authentification
│   │   │   ├── Admin/                   # Back-office admin
│   │   │   ├── HomeController.php       # Page d'accueil
│   │   │   └── ...                      # Autres contrôleurs
│   │   │
│   │   ├── Middleware/                  # Middlewares (filtres)
│   │   │   ├── Authenticate.php         # Vérification authentification
│   │   │   ├── CheckRole.php            # Vérification des rôles
│   │   │   └── ...
│   │   │
│   │   ├── Requests/                    # Validation des formulaires
│   │   │   ├── StoreUserRequest.php     # Validation création user
│   │   │   └── ...
│   │   │
│   │   └── Kernel.php                   # Configuration HTTP
│   │
│   ├── Models/                          # 🗄️ MODÈLES (BDD)
│   │   ├── User.php                     # Modèle Utilisateur
│   │   ├── Property.php                 # Exemple: Propriété immobilière
│   │   ├── Transaction.php              # Exemple: Transaction
│   │   └── ...
│   │
│   ├── Providers/                       # Service Providers
│   │   ├── AppServiceProvider.php       # Provider principal
│   │   ├── AuthServiceProvider.php      # Configuration auth
│   │   └── RouteServiceProvider.php     # Configuration routes
│   │
│   ├── Services/                        # 🔧 LOGIQUE MÉTIER COMPLEXE
│   │   ├── PaymentService.php           # Service de paiement
│   │   ├── NotificationService.php      # Service de notifications
│   │   └── ...
│   │
│   └── View/                            # View Composers/Components
│       └── Components/                  # Composants Blade
│
├── 📁 bootstrap/                        # Fichiers de démarrage Laravel
│   ├── app.php                          # Bootstrap de l'application
│   └── cache/                           # Cache des services/packages
│       ├── packages.php
│       └── services.php
│
├── 📁 config/                           # ⚙️ FICHIERS DE CONFIGURATION
│   ├── app.php                          # Configuration générale
│   ├── database.php                     # Configuration BDD
│   ├── mail.php                         # Configuration email
│   ├── filesystems.php                  # Stockage de fichiers
│   ├── services.php                     # Services tiers (APIs)
│   └── ...
│
├── 📁 database/                         # 🗄️ BASE DE DONNÉES
│   ├── factories/                       # Factories pour tests
│   │   └── UserFactory.php
│   │
│   ├── migrations/                      # 🔥 MIGRATIONS (structure BDD)
│   │   ├── 2014_10_12_000000_create_users_table.php
│   │   ├── 2024_01_15_create_properties_table.php
│   │   └── ...
│   │
│   ├── seeders/                         # Données initiales
│   │   ├── DatabaseSeeder.php
│   │   └── UsersTableSeeder.php
│   │
│   └── .gitkeep
│
├── 📁 public_html/                      # 🌐 DOSSIER PUBLIC (accessible web)
│   │                                    # ⚠️ Seul dossier accessible depuis internet!
│   ├── index.php                        # ⭐ Point d'entrée principal
│   ├── .htaccess                        # Configuration Apache/nginx
│   │
│   ├── 📁 css/                          # Styles compilés
│   │   └── app.css
│   │
│   ├── 📁 js/                           # JavaScript compilé
│   │   └── app.js
│   │
│   ├── 📁 images/                       # Images publiques
│   │   ├── logo.png
│   │   └── ...
│   │
│   ├── 📁 build/                        # Assets compilés (Vite/Mix)
│   │   └── manifest.json
│   │
│   ├── favicon.ico
│   ├── robots.txt
│   └── sitemap.xml
│
├── 📁 resources/                        # 🎨 RESSOURCES NON COMPILÉES
│   ├── css/                             # CSS source (ou sass/)
│   │   └── app.css
│   │
│   ├── js/                              # JavaScript source
│   │   ├── app.js
│   │   ├── bootstrap.js
│   │   └── components/
│   │
│   ├── lang/                            # Traductions
│   │   ├── en/
│   │   └── fr/
│   │
│   └── views/                           # 🔥 VUES BLADE (templates)
│       ├── layouts/                     # Templates de base
│       │   ├── app.blade.php            # Layout principal
│       │   ├── admin.blade.php          # Layout admin
│       │   └── guest.blade.php          # Layout invités
│       │
│       ├── components/                  # Composants réutilisables
│       │   ├── button.blade.php
│       │   ├── card.blade.php
│       │   └── navbar.blade.php
│       │
│       ├── auth/                        # Pages d'authentification
│       │   ├── login.blade.php
│       │   ├── register.blade.php
│       │   └── forgot-password.blade.php
│       │
│       ├── home.blade.php               # Page d'accueil
│       ├── about.blade.php              # À propos
│       └── ...
│
├── 📁 routes/                           # 🔥 DÉFINITION DES ROUTES
│   ├── web.php                          # Routes web principales
│   ├── api.php                          # Routes API
│   ├── console.php                      # Commandes console
│   └── channels.php                     # Broadcasting channels
│
├── 📁 storage/                          # 💾 STOCKAGE PRIVÉ (HORS public_html!)
│   ├── app/                             # Fichiers applicatifs
│   │   ├── public/                      # Fichiers accessibles via storage:link
│   │   └── private/                     # Fichiers privés
│   │
│   ├── framework/                       # Fichiers Laravel internes
│   │   ├── cache/
│   │   ├── sessions/
│   │   └── views/                       # Vues Blade compilées
│   │
│   └── logs/                            # 📝 LOGS (erreurs, debug)
│       └── laravel.log
│
├── 📁 tests/                            # 🧪 TESTS
│   ├── Feature/                         # Tests fonctionnels
│   └── Unit/                            # Tests unitaires
│
├── 📁 vendor/                           # Dépendances PHP (Composer)
│   └── ...                              # ⚠️ NE PAS MODIFIER - géré par Composer
│
├── 📁 node_modules/                     # Dépendances JavaScript (npm)
│   └── ...                              # ⚠️ NE PAS MODIFIER - géré par npm
│
├── .env                                 # 🔐 CONFIGURATION ENVIRONNEMENT
├── .env.example                         # Template de configuration
├── .gitignore                           # Fichiers ignorés par Git
├── artisan                              # CLI Laravel
├── composer.json                        # Dépendances PHP
├── composer.lock                        # Versions exactes PHP
├── package.json                         # Dépendances JavaScript
├── package-lock.json                    # Versions exactes JavaScript
├── phpunit.xml                          # Configuration tests
├── vite.config.js                       # Configuration Vite (ou webpack.mix.js)
└── README.md                            # Documentation du projet
```

---

## 🔥 Fichiers Critiques à Modifier Selon les Besoins

### 1. Routes (`routes/`)

**Quand modifier:** Ajouter/modifier des URLs

```php
// routes/web.php
Route::get('/', [HomeController::class, 'index'])->name('home');
Route::get('/proprietes', [PropertyController::class, 'index'])->name('properties.index');
Route::get('/proprietes/{id}', [PropertyController::class, 'show'])->name('properties.show');

// Routes protégées par authentification
Route::middleware(['auth'])->group(function () {
    Route::get('/dashboard', [DashboardController::class, 'index'])->name('dashboard');
    Route::resource('properties', PropertyController::class);
});

// Routes API
// routes/api.php
Route::prefix('v1')->group(function () {
    Route::get('/properties', [Api\PropertyController::class, 'index']);
    Route::get('/properties/{id}', [Api\PropertyController::class, 'show']);
});
```

### 2. Contrôleurs (`app/Http/Controllers/`)

**Quand modifier:** Logique métier, traitement des requêtes

```php
// app/Http/Controllers/PropertyController.php
<?php

namespace App\Http\Controllers;

use App\Models\Property;
use Illuminate\Http\Request;

class PropertyController extends Controller
{
    // Afficher la liste
    public function index()
    {
        $properties = Property::latest()->paginate(12);
        return view('properties.index', compact('properties'));
    }

    // Afficher un détail
    public function show($id)
    {
        $property = Property::findOrFail($id);
        return view('properties.show', compact('property'));
    }

    // Formulaire de création
    public function create()
    {
        return view('properties.create');
    }

    // Enregistrer
    public function store(Request $request)
    {
        $validated = $request->validate([
            'title' => 'required|max:255',
            'price' => 'required|numeric',
            'description' => 'required',
        ]);

        Property::create($validated);
        
        return redirect()->route('properties.index')
            ->with('success', 'Propriété créée avec succès!');
    }
}
```

### 3. Modèles (`app/Models/`)

**Quand modifier:** Structure des données, relations BDD

```php
// app/Models/Property.php
<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Property extends Model
{
    use HasFactory;

    protected $fillable = [
        'title',
        'description',
        'price',
        'address',
        'city',
        'status',
        'user_id',
    ];

    protected $casts = [
        'price' => 'decimal:2',
        'created_at' => 'datetime',
    ];

    // Relation: une propriété appartient à un utilisateur
    public function user()
    {
        return $this->belongsTo(User::class);
    }

    // Relation: une propriété a plusieurs images
    public function images()
    {
        return $this->hasMany(PropertyImage::class);
    }
}
```

### 4. Vues Blade (`resources/views/`)

**Quand modifier:** Interface utilisateur, HTML

```blade
{{-- resources/views/properties/index.blade.php --}}
@extends('layouts.app')

@section('title', 'Propriétés disponibles')

@section('content')
<div class="container">
    <h1>Nos Propriétés</h1>
    
    <div class="row">
        @foreach($properties as $property)
            <div class="col-md-4 mb-4">
                <div class="card">
                    <img src="{{ $property->image_url }}" class="card-img-top" alt="{{ $property->title }}">
                    <div class="card-body">
                        <h5 class="card-title">{{ $property->title }}</h5>
                        <p class="card-text">{{ Str::limit($property->description, 100) }}</p>
                        <p class="price">{{ number_format($property->price, 0, ',', ' ') }} FCFA</p>
                        <a href="{{ route('properties.show', $property->id) }}" class="btn btn-primary">
                            Voir les détails
                        </a>
                    </div>
                </div>
            </div>
        @endforeach
    </div>
    
    {{ $properties->links() }}
</div>
@endsection
```

### 5. Migrations (`database/migrations/`)

**Quand modifier:** Structure de la base de données

```php
// database/migrations/2024_01_15_create_properties_table.php
<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up()
    {
        Schema::create('properties', function (Blueprint $table) {
            $table->id();
            $table->string('title');
            $table->text('description');
            $table->decimal('price', 12, 2);
            $table->string('address');
            $table->string('city');
            $table->enum('status', ['disponible', 'vendu', 'loué'])->default('disponible');
            $table->foreignId('user_id')->constrained()->onDelete('cascade');
            $table->timestamps();
            
            $table->index(['status', 'city']);
        });
    }

    public function down()
    {
        Schema::dropIfExists('properties');
    }
};
```

### 6. Configuration (`.env`)

**Quand modifier:** Paramètres d'environnement

```env
# Application
APP_NAME="MapOfPi"
APP_ENV=production
APP_KEY=base64:...
APP_DEBUG=false
APP_URL=https://mapofpi.ci

# Base de données
DB_CONNECTION=mysql
DB_HOST=localhost
DB_PORT=3306
DB_DATABASE=mapofpi_prod
DB_USERNAME=mapofpi_user
DB_PASSWORD=mot_de_passe_securise

# Mail
MAIL_MAILER=smtp
MAIL_HOST=smtp.gmail.com
MAIL_PORT=587
MAIL_USERNAME=contact@mapofpi.ci
MAIL_PASSWORD=votre_mot_de_passe
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS=contact@mapofpi.ci
MAIL_FROM_NAME="${APP_NAME}"

# Services Tiers
STRIPE_KEY=pk_...
STRIPE_SECRET=sk_...
```

---

## 📊 Scénarios de Modification Courants

### Scénario 1: Ajouter une Nouvelle Page

**Étapes:**

1. **Créer une route** (`routes/web.php`)
   ```php
   Route::get('/contact', [ContactController::class, 'index'])->name('contact');
   ```

2. **Créer le contrôleur**
   ```bash
   php artisan make:controller ContactController
   ```

3. **Créer la vue** (`resources/views/contact.blade.php`)

4. **Ajouter au menu** (dans le layout)

### Scénario 2: Modifier l'Apparence (CSS/JS)

**Fichiers à modifier:**
- `resources/css/app.css` ou `resources/sass/app.scss`
- `resources/js/app.js`
- Exécuter `npm run dev` ou `npm run watch`

### Scénario 3: Ajouter un Champ à une Table

**Étapes:**

1. **Créer une migration**
   ```bash
   php artisan make:migration add_surface_to_properties_table
   ```

2. **Éditer la migration**
   ```php
   public function up() {
       Schema::table('properties', function (Blueprint $table) {
           $table->integer('surface')->after('price')->nullable();
       });
   }
   ```

3. **Exécuter la migration**
   ```bash
   php artisan migrate
   ```

4. **Mettre à jour le modèle** (ajouter 'surface' dans $fillable)

5. **Mettre à jour les vues** (afficher le nouveau champ)

### Scénario 4: Créer une API REST

**Étapes:**

1. **Créer le contrôleur API**
   ```bash
   php artisan make:controller Api/PropertyController --api
   ```

2. **Définir les routes** (`routes/api.php`)
   ```php
   Route::apiResource('properties', PropertyController::class);
   ```

3. **Créer une ressource API** (optionnel, pour formater la réponse)
   ```bash
   php artisan make:resource PropertyResource
   ```

---

## 🚫 Fichiers à NE JAMAIS Modifier Manuellement

- ❌ `vendor/` - Géré par Composer
- ❌ `node_modules/` - Géré par npm
- ❌ `storage/framework/cache/` - Cache Laravel
- ❌ `storage/framework/sessions/` - Sessions Laravel
- ❌ `storage/framework/views/` - Vues compilées
- ❌ `bootstrap/cache/` - Cache de bootstrap
- ❌ `public/storage/` - Lien symbolique

---

## 📋 Checklist de Sécurité

### Fichiers/Dossiers qui NE DOIVENT PAS être dans public_html:

- [ ] ❌ `storage/` (doit être au niveau parent)
- [ ] ❌ `.env` (doit être au niveau parent)
- [ ] ❌ `vendor/` (doit être au niveau parent)
- [ ] ❌ `app/` (doit être au niveau parent)
- [ ] ❌ `config/` (doit être au niveau parent)
- [ ] ❌ Fichiers `.zip`, `.backup`, `.old`

### Fichiers qui DOIVENT être dans public_html:

- [ ] ✅ `index.php`
- [ ] ✅ `.htaccess` (si Apache)
- [ ] ✅ `robots.txt`
- [ ] ✅ `favicon.ico`
- [ ] ✅ Assets compilés (CSS, JS, images)

---

## 🎯 Bonnes Pratiques

1. **Ne jamais coder directement en production**
   - Toujours développer en local
   - Tester avant de déployer

2. **Utiliser Git pour tout versionner**
   - Commits fréquents avec messages clairs
   - Branches pour chaque fonctionnalité

3. **Respecter les conventions Laravel**
   - Noms de fichiers en PascalCase pour les classes
   - Noms de méthodes en camelCase
   - Noms de tables au pluriel, modèles au singulier

4. **Séparer la logique**
   - Contrôleurs: orchestration
   - Modèles: données
   - Services: logique métier complexe
   - Vues: présentation uniquement

5. **Toujours valider les entrées utilisateur**
   - Utiliser les Form Requests
   - Validation côté serveur obligatoire

6. **Optimiser pour la production**
   - `composer install --no-dev --optimize-autoloader`
   - `npm run production`
   - `php artisan config:cache`
   - `php artisan route:cache`
   - `php artisan view:cache`

---

Cette structure est la base standard d'une application Laravel. Adaptez-la selon vos besoins spécifiques!
