#!/usr/bin/env bash
# Jeu de devinette : trouver le nombre de fichiers dans le répertoire courant

function count_files {
    echo $(ls -1 | wc -l)
}

target=$(count_files)
guess=-1

echo "Bienvenue dans le jeu de devinette !"
echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while [[ $guess -ne $target ]]
do
    read -p "Votre estimation : " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Veuillez entrer un nombre entier valide."
    elif [[ $guess -lt $target ]]; then
        echo "Votre estimation est trop basse. Essayez encore !"
    elif [[ $guess -gt $target ]]; then
        echo "Votre estimation est trop haute. Essayez encore !"
    else
        echo "Félicitations ! Vous avez trouvé le bon nombre de fichiers ($target)."
    fi
done
