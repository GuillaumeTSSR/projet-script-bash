
#!/bin/bash

# 1. Demander à l'utilisateur où stocker le contenu
echo "Où voulez-vous stocker le contenu ? (Entrez le chemin complet)"

# 2. Récupérer l'emplacement dans une variable
read emplacement

# 3. Se déplacer dans l'emplacement
cd "$emplacement" || { echo "Erreur : impossible d'accéder à $emplacement"; exit 1; }

# 4. Créer un dossier s'il n'existe pas
mkdir -p collection_films

# Définir le chemin du fichier
fichier_collection="collection_films/collection.txt"

# BONUS 1 : Vérifier si le fichier existe, sinon le créer
if [ ! -f "$fichier_collection" ]; then
    echo "Le fichier collection.txt n'existe pas. Création en cours..."
    touch "$fichier_collection"
    echo "=== MA COLLECTION DE FILMS ===" > "$fichier_collection"
    echo "" >> "$fichier_collection"
else
    echo "Le fichier collection.txt existe déjà. Utilisation du fichier existant."
fi

# BONUS 2 : Boucle pour ajouter plusieurs films
continuer="oui"

while [ "$continuer" = "oui" ] || [ "$continuer" = "o" ]; do
    # 6. Demander le nom du film à ajouter
    echo ""
    echo "Quel est le nom du film à ajouter ?"
    
    # 7. Récupérer le nom du film
    read nom_film
    
    # 8. Ajouter le nom du film dans le fichier
    if [ -n "$nom_film" ]; then
        echo "- $nom_film" >> "$fichier_collection"
        echo "✓ Film '$nom_film' ajouté avec succès !"
    else
        echo "⚠ Aucun nom de film saisi."
    fi
    
    # Demander si l'utilisateur veut ajouter un autre film
    echo ""
    echo "Voulez-vous ajouter un autre film ? (oui/non)"
    read continuer
    
    # Convertir en minuscules pour la comparaison
    continuer=$(echo "$continuer" | tr '[:upper:]' '[:lower:]')
done

echo ""
echo "==================================="
echo "Votre collection a été mise à jour !"
echo "Fichier : $emplacement/$fichier_collection"
echo "==================================="

# Afficher le contenu du fichier
echo ""
echo "Contenu de votre collection :"
cat "$fichier_collection"
