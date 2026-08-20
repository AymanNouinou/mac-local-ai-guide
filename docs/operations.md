# Exploitation et maintenance

## Démarrage

1. Vérifier que le SSD `data` est monté si `OLLAMA_MODELS` pointe vers celui-ci.
2. Ouvrir Ollama.
3. Vérifier l’API avec `curl http://localhost:11434/api/tags`.
4. Ouvrir Open WebUI Desktop ou lancer `docker compose up -d`.

## Arrêt

- Décharger un modèle : `ollama stop <modele>`.
- Arrêter Open WebUI Docker : `docker compose stop`.
- Arrêter complètement Ollama : barre des menus → Ollama → Quitter.

## Mise à jour

Sauvegarder Open WebUI avant toute mise à jour, puis modifier `OPEN_WEBUI_IMAGE` dans `.env` afin d’utiliser la version choisie.

```bash
./scripts/backup-open-webui.sh
docker compose pull
docker compose up -d
docker compose logs --tail 100 open-webui
```

Mettre à jour un seul composant à la fois et valider une conversation avant de poursuivre.

## Données à sauvegarder

- Volume Open WebUI : comptes, conversations, réglages et documents.
- Prompts, Modelfiles et configurations personnalisées.
- Fichier `.env`, dans un espace privé et sécurisé.

Les poids de modèles sont généralement retéléchargeables. Leur sauvegarde est facultative, sauf si le débit Internet ou la conservation d’une version précise le justifie.

## Vérification de la mémoire

Utiliser `ollama ps` et **Moniteur d’activité → Mémoire**. Une pression mémoire verte est normale. Si elle reste jaune ou rouge :

1. Décharger le modèle.
2. Réduire le contexte.
3. Fermer les applications lourdes.
4. Choisir un modèle plus petit.
