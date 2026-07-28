# Gestionnaire de tâches en ligne de commande (Dart)

Application console en Dart permettant de gérer une liste de tâches : ajouter, lister, marquer comme terminée, supprimer.

## Fonctionnalités

- Ajouter une nouvelle tâche  
- Lister toutes les tâches (avec leur statut)  
- Marquer une tâche comme terminée  
- Supprimer une tâche  
- (Optionnel) Sauvegarder les tâches dans un fichier pour les retrouver au prochain lancement

## Prérequis

- Dart installé sur ta machine  
  Voir : https://dart.dev/get-dart

## Installation

```bash
git clone https://github.com/TON_USER/gestionnaire-taches-dart.git
cd gestionnaire-taches-dart
```

## Utilisation

Depuis le dossier du projet, lance le programme avec :

```bash
dart run main.dart
```

(Adapte `main.dart` si ton fichier principal a un autre nom, par ex. `task_manager.dart`.)

Exemple d’interaction :

```text
=== Gestionnaire de tâches ===

1. Ajouter une tâche
2. Lister les tâches
3. Marquer une tâche comme terminée
4. Supprimer une tâche
5. Quitter

Choix : 1
Nom de la tâche : Réviser le cours de Dart

Tâche ajoutée avec succès.
```

Tu peux ensuite :

- lister les tâches pour voir celles que tu as ajoutées  
- les marquer comme terminées  
- les supprimer quand elles ne sont plus nécessaires  

## Structure du projet (optionnel)

- `main.dart` : point d’entrée de l’application  
- (ajoute ici d’autres fichiers importants si tu en as, par ex. `task.dart`, `storage.dart`, etc.)

## Auteur

Levi Ouattara – Étudiant BTS IDA
