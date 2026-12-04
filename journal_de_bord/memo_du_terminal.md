# Lignes de commandes découvertes :

* echo "lemot" >> carnet.txt : Ecrit le mot entre guillemets dans un fichier.txt ;

* pwd : permet de savoir où l'on se situe dans nos dossiers ;

* cd + nom_du_dossier : permet de rentrer dans le dossier ;

* cat + nom_du_fichier.txt : permet de lire le fichier.txt ; 

* ls : liste les fichiers et dossiers ; 

* ls -a : découvre ce qui est caché ;

* ls -S | head -n 1 | cut -d'.' -f1 : ls -S : 
    - liste les fichiers triés par taille décroissante (le plus volumineux en premier). 
    - head -n 1 : garde uniquement la première ligne (le fichier le plus lourd).
    - cut -d'.' -f1 : coupe le nom au niveau du point et affiche uniquement la première partie (sans l'extension).

* cd - (vaut mieux cd .. pour revenir plusieurs fois en arrière) : pour revenir en arrière ; 

* clear : effacer tout le contenu du terminal ;

* head -n 5 nom_du_fichier : affiche les 5 premières lignes du fichier ;

* tail -n 5 nom_du_fichier : affiche les 5 dernières lignes du fichier ;

* sed -n '770,779p' nom_du_fichier : affiche 10 lignes 'au milieu' d'un fichier ;

* grep "mot" fichier.txt : retrouve la ligne avec le mot recherché d'un fichier.txt ;

* grep -n "erreur" fichier.txt : affiche le numéro de ligne ;

* grep -c "panier" fichier.txt : compte le nombre de fois où "panier" est apparu dans un fichier.txt ;

* grep -r "mot" : retrouve parmi tout un dossier et tous ses sous-dossiers, le chemmin d'un fichier contenant le texte "mot" ;

* less : affiche le contenu d'un fichier texte, page par page dans le terminal ;

* wc : compte le nombre de ligne, mots, caractères et octets ;

* find : sert à chercher un fichier à l'intérieur d'un dossier ;

* find . -iname "nom_du_fichier.txt" : retrouve le fichier dans un dossier avec d'innombrables sous-dossier ;

* mkdir -p "nom_du_dossier/nom_du_dossier" : créer un nouveau dossier dans un autre nouveau dossier ;

* mkdir sprint_{01..10} : crée dix dossiers allant de sprint_01 à sprint_10.

* cd nom_du_dossier/nom_du_fichier dossier_de_destination/sous-dossier_de_destination : copie un fichier vers un autre dossier de destination ;

* mv ancien_nom.txt nouveau_nom.txt : renomme le fichier ;

* mv emplacement/du/fichier.txt nouvel/emplacement/du/fichier.txt : déplace et supprime le fichier de l'ancien emplacement ;

* rm -r nom_du_dossier : supprime le dossier et tout ce qu'il contient ;

* touch dossier/nouveau_fichier.txt : créer un fichier à l'emplacement indiqué ;

* cut -d';' -f3 sorties.csv | sort | uniq -c | sort -nr | head -n 1 : 
    - cut -d' ' -f3 fichier.txt : extrait uniquement la 3e colonne (-f3). Ici, le séparateur est un espace (-d' '). Si vos colonnes sont séparées par un point-virgule ou une virgule (CSV) : remplacez -d' ' par -d';' ou -d','.
    - sort : trie les valeurs par ordre alphabétique (obligatoire pour regrouper les doublons avant uniq).
    - uniq -c : supprime les doublons et affiche le nombre d'occurrences (-c) devant chaque secteur.
    - sort -nr : trie les résultats par nombre (-n) du plus grand au plus petit (-r).
    - head -n 1 : affiche uniquement la première ligne (le secteur le plus fréquent).

* bash verifier.sh final > diplome.txt : télécharge dans un dossier un fichier.txt ;

* find nom_du_dossier -type f | wc -l : compte le nombre de fichier dans un dossier, sous dossiers compris.
    - chemin/du/dossier : le dossier cible (utilisez un . pour le dossier courant)
    - -type f : ne compte que les fichiers réguliers, sous dossier inclus (sans compter les dossiers eux-mêmes)
    - | wc -l : compte le nombre de lignes renvoyées par find.

* grep -i "mafate" sorties.csv | cut -d';' -f4 | awk '{somme += $1} END {print somme}' : 
    - grep -i "mafate" sorties.csv : filtre les lignes du fichier, -i ignore la casse (majuscule/minuscule), résultats transmis (|) : uniquement les lignes complètes contenant le mot "mafate".
    - cut -d';' -f4 : -d';' : indique que le séparateur est un point-virgule, -f4 : sélectionne le 4e champ, c'est-à-dire la 4e colonne.
    - awk '{somme += $1} END {print somme}' : additionne tous les nombres reçus et affiche le total, {somme += $1} : pour chaque ligne reçue, ajoute sa valeur ($1, devenue la 1ère et unique colonne après cut) à une variable nommée somme, END {print somme} : une fois que toutes les lignes ont été lues, affiche la valeur finale de somme.
    - le symbole | sert de tuyau pour envoyer le résultat d'une commande directement en entrée de la suivante.

* history | grep find : retrouve la ligne de commande utilisée sans la retaper.
ou history | grep etape5.

* git config --global user.name "username" : configure ton nom d'utilisateur, dans Git, pour chaque signature de commit ;

* git config --global user.email "useremail" : configure ton email dans Git, pour chaque signature de commit ;

* git status : permet d'afficher l'état actuel du répertoire de travail et de la zone de préparation d'un dépôt Git, sans modifier les fichiers ni l'historique.

* git init : permet de créer un nouveau dépôt Git vide ou de réinitialiser un dépôt existant dans le répertoire courant.

* git add : permet d'ajouter des modifications de votre répertoire de travail vers la zone de préparation (staging area ou index) afin de les inclure dans le prochain commit.

* git commit : permet d'enregistrer définitivement dans l'historique local du dépôt les modifications qui ont été préparées dans la zone d'index (staging area) via git add.

* git log : permet d'afficher l'historique des commits enregistrés dans le dépôt Git, du plus récent au plus ancien.

* git diff : permet d'afficher les différences ligne par ligne entre deux états de votre projet (modifications en cours, fichiers indexés, commits ou branches).

* git restore --fichier.ext : écrase vos modifications locales non indexées pour revenir à l'état du dernier commit (ou de l'index).

* git restore --staged nom_du_fichier : retire le fichier de la zone de préparation (annule un git add), tout en conservant vos modifications dans le fichier local.

* git switch nom_branche : permet de basculer d'une branche à une autre.

* git branch dossier/fichier : permet de lister, créer, renommer ou supprimer des branches dans votre dépôt Git. Contrairement à git switch, elle gère les branches sans basculer automatiquement dessus.

* git merge docs/objectifs (depuis la branche main): permet de fusionner l'historique d'une autre branche dans votre branche actuelle.

* git log : affiche l'historique des commits enregistrés dans votre dépôt Git, du plus récent au plus ancien.

* git show c16cb48 : permet d'afficher les détails complets d'un objet Git précis (le plus souvent un commit, mais aussi un tag ou un fichier à une version donnée), incluant ses métadonnées et le détail des modifications (diff).

* git remote add origin https://github.com/GersendeARMAND/journal_de_bord.git : ajoute un dépôt distant nommé origin, lié à votre dépôt GitHub.

* git push -u origin main : envoie la branche main sur GitHub et définit origin/main comme branche de suivi par défaut.

* git pull :  télécharge les modifications d'un dépôt distant et les intègre immédiatement dans votre branche locale actuelle. Elle combine git fetch (récupération des données) suivie d'une intégration (merge ou rebase).

