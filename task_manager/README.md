# Task Manager — Application CLI de gestion de tâches (Dart)

Petite application en ligne de commande, écrite en Dart pur (sans Flutter),
qui permet d'ajouter, lister, terminer et supprimer des tâches. Les données
sont sauvegardées localement dans un fichier `tasks.json`.

## Structure du projet

```
task_manager/
├── bin/
│   └── main.dart              # Point d'entrée CLI (parsing des commandes)
├── lib/
│   ├── exceptions/
│   │   └── task_exceptions.dart   # Exceptions personnalisées
│   ├── models/
│   │   ├── json_serializable.dart # Interface (toJson)
│   │   ├── priority.dart          # Enum low/medium/high
│   │   ├── task.dart              # Classe abstraite Task
│   │   ├── simple_task.dart       # Task -> SimpleTask (héritage)
│   │   └── urgent_task.dart       # Task -> UrgentTask (héritage)
│   └── repository/
│       ├── repository.dart        # Interface générique Repository<T>
│       └── task_repository.dart   # Implémentation + persistance JSON
├── test/
│   └── task_repository_test.dart  # 7 tests unitaires (package:test)
├── pubspec.yaml
└── .gitignore
```

## Comment ça marche (pour ceux qui découvrent Dart)

- **Classe abstraite + héritage** : `Task` est abstraite (on ne peut pas
  créer un `Task` directement). `SimpleTask` et `UrgentTask` en héritent
  avec `extends` et redéfinissent `describe()`.
- **Interface** : `JsonSerializable` ne contient qu'une signature de
  méthode (`toJson()`). `Task` l'implémente avec `implements`.
- **Générique** : `Repository<T>` est une interface générique qui définit
  les opérations CRUD pour n'importe quel type. `TaskRepository` fait
  `implements Repository<Task>`.
- **Exceptions personnalisées** : `TaskNotFoundException` et
  `InvalidTaskException` sont levées par le dépôt en cas d'erreur.
- **Persistance** : `TaskRepository` lit/écrit un fichier JSON local
  (`tasks.json`) à chaque modification.

## Installer Dart

Si Dart n'est pas déjà installé sur ta machine :
https://dart.dev/get-dart

Vérifie ensuite avec :
```bash
dart --version
```

## Lancer l'application

```bash
cd task_manager
dart pub get

# Ajouter une tâche normale
dart run bin/main.dart add "Réviser Dart" --priority=high --due=2026-07-25

# Ajouter une tâche urgente
dart run bin/main.dart add "Rendre le rapport" --urgent="deadline du client"

# Lister les tâches (triées par priorité ou par date)
dart run bin/main.dart list --sort=priority
dart run bin/main.dart list --sort=date

# Marquer une tâche comme terminée (remplace <id> par l'id affiché par "list")
dart run bin/main.dart complete <id>

# Supprimer une tâche
dart run bin/main.dart delete <id>

# Aide
dart run bin/main.dart help
```

## Lancer les tests

```bash
dart pub get
dart test
```

Le projet contient 7 tests unitaires qui couvrent : l'ajout, la détection
d'id dupliqué, la recherche par id inexistant, la complétion d'une tâche,
la suppression, le comportement spécifique d'`UrgentTask`, la persistance
JSON (sauvegarde puis rechargement), et le tri par priorité.

## Publier le projet sur GitHub (pour la soumission)

```bash
cd task_manager
git init
git add .
git commit -m "Projet de certification Dart - gestion de tâches"
```

Ensuite, sur github.com : crée un nouveau dépôt **public** (bouton "New
repository"), sans README ni .gitignore (tu en as déjà), puis :

```bash
git branch -M main
git remote add origin https://github.com/<ton-utilisateur>/task_manager.git
git push -u origin main
```

Copie l'URL du dépôt (`https://github.com/<ton-utilisateur>/task_manager`)
et colle-la dans le champ "URL du dépôt GitHub" du formulaire de soumission
NextFlutter.
