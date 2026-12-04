Ce script est une interface graphique (GUI) écrite en PowerShell servant de lanceur (frontend) pour Supermodel, l'émulateur de borne d'arcade Sega Model 3.
Il permet de sélectionner et de lancer des jeux sans avoir à saisir de lignes de commande manuellement.

1. Configuration et catalogue des jeux

• Chemins par défaut : Le script pointe directement vers l'exécutable Supermodel.exe et un dossier ROMs situés sur le lecteur E:.
• Base de données intégrée : Il contient un dictionnaire de 40 titres officiels Sega Model 3 (comme Daytona USA 2, Scud Race, Sega Rally 2, Virtua Fighter 3, Star Wars Trilogy Arcade, etc.), associant le nom court du fichier .zip à son titre complet.

2. Interface graphique (Windows Forms)

La fenêtre principale (580 x 520 pixels) s'appuie sur les bibliothèques natives .NET (System.Windows.Forms et System.Drawing) et comprend :
• Une barre de menus :
	• File : Permet de changer le dossier des ROMs ou de quitter l'application.
	• Tools : Propose trois thèmes visuels (Black, White, Windows Default) ainsi qu'un outil pour vider les sauvegardes internes des jeux (Clear NVRAMs).
	• Help : Affiche les chemins actuellement configurés dans une boîte de dialogue About.
• La gestion des ROMs : Un champ affiche le dossier actif accompagné d'un bouton Parcourir... pour le modifier à la volée.
• Des filtres d'affichage : Deux boutons radio permettent d'afficher uniquement les jeux détectés dans le dossier (Only available, actif par défaut) ou l'intégralité du catalogue (All games).
• Une liste interactive : Affiche les jeux filtrés et indique le total en bas. Un double-clic sur un titre lance immédiatement la partie.

3. Options de lancement et exécution

Le panneau Launch Options traduit des cases à cocher en arguments de ligne de commande envoyés à Supermodel.exe lors du clic sur PLAY! :

Option dans l'interface	Paramètre envoyé à l'émulateur	Effet
Fullscreen	-fullscreen	Lance le jeu en plein écran.
Widescreen (16:9)	-wide-screen	Force l'affichage au format large.
Multi-threading (coché par défaut)	-multi-threaded	Utilise plusieurs cœurs du processeur.
New 3D Engine (coché par défaut)	-new3d (sinon -legacy3d)	Active le moteur de rendu 3D moderne de Supermodel.

Avant de démarrer le processus via Start-Process, le script vérifie systématiquement que l'exécutable et l'archive .zip du jeu sélectionné existent bien sur le disque afin d'éviter un plantage silencieux.
