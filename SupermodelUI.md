Ce fichier est un exécutable Windows (SupermodelUI.exe) servant de lanceur graphique portable (développé en PowerShell et compilé via PS2EXE) pour Supermodel, un émulateur d'arcade Sega Model 3.

Fonctionnalités principales extraites du code

• Détection portable : Recherche automatiquement Supermodel.exe et un dossier ROMs dans le répertoire où se trouve l'exécutable.
• Catalogue intégré : Reconnaît 40 jeux Sega Model 3 (ex. : Daytona USA 2, Scud Race, Sega Rally 2, Virtua Fighter 3, Star Wars Trilogy Arcade) et permet de filtrer entre les ROMs disponibles (Only available) ou la liste complète (All games).
• Options graphiques et système : Permet d'activer ou désactiver le mode plein écran (-fullscreen), le format 16:9 (-wide-screen), le multi-threading (-no-threads) et le moteur 3D (-new3d / -legacy3d).
• Gestion des contrôles : Permet de choisir le système d'entrée (xinput, dinput, rawinput), de lancer l'assistant de configuration en ligne de commande (-config-inputs) ou d'éditer manuellement le fichier Config\Supermodel.ini.
• Maintenance et personnalisation : Propose la suppression des sauvegardes (Clear NVRAMs) et trois thèmes d'interface (Sombre, Clair, Windows par défaut).

Sécurité et analyse

• Comportement : Le code source PowerShell est intégré en clair dans l'exécutable. Il ne contient aucune instruction suspecte, connexion réseau ou accès non sollicité au système.
• Utilisation : Pour fonctionner, il doit être placé dans le même dossier que Supermodel.exe (ou le chemin doit être indiqué via le menu File > Select Supermodel.exe...). Il est également possible d'extraire le script d'origine en ligne de commande via l'option -extract intégrée au compilateur.
