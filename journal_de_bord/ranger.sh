#!/bin/bash

echo "--- Etape1 : créer deux sous-dossiers à un dossier ---"
mkdir -p agence/{mon_bureau/docs,mon_bureau/archives}
echo "--- Etape2 : copier un fichier d'un dossier vers un autre dossier ---"
cd accueil/charte.txt mon_bureau/docs
echo "--- Etape 3 : déplacer un fichier vers un autre emplacement en le renommant ---"
mv entrepot/a_ranger/vieux_rapport.txt mon_bureau/archives/rapport_2025.txt
echo "--- Etape 4 : supprimer un dossier et tout ce qu'il contient ---"
rm -r entrepot/a_jeter
echo "--- Etape 5 : crée un fichier vide ---"
touch mon_bureau/a_faire.txt

