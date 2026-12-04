# Retirer les dossiers

Script Windows (`.bat`) qui sort tous les fichiers des sous-dossiers vers le dossier où se trouve le script, puis supprime les sous-dossiers.

## Téléchargement

**[Page de téléchargement](https://ton-pseudo.github.io/retirer-les-dossiers)**

## Utilisation

1. Télécharger `4 Hen - Retirer les dossiers.bat` depuis la page de téléchargement.
2. Le placer dans le dossier à traiter.
3. Double-cliquer dessus.

## Attention

- **L'opération ne peut pas être annulée automatiquement.** Faites d'abord un essai sur une copie.
- **Tous** les sous-dossiers du dossier sont traités, puis supprimés. Ne le lancez pas à la racine d'un disque, sur le Bureau ou dans un dossier personnel sans avoir vérifié son contenu.
- Les fichiers cachés sont aussi déplacés.

## Fonctionnement

- Si deux fichiers portent le même nom, un suffixe est ajouté (`photo_1.jpg`, `photo_2.jpg`) : rien n'est écrasé.
- Si un déplacement échoue, aucun dossier n'est supprimé.
- Les noms contenant `! [] & % '` ou des caractères japonais sont pris en charge.

## Prérequis

Windows 10 ou 11 (PowerShell est déjà inclus).
