# Dépannage rapide

| Symptôme | Vérification | Action sûre |
|---|---|---|
| Le modèle ne répond plus | `ollama ps` et `curl http://localhost:11434/api/tags` | Quitter puis rouvrir Ollama ; consulter `~/.ollama/logs/server.log`. |
| `Ctrl+C` ne fait rien | Ollama a-t-il été lancé comme application ? | Quitter via l’icône de la barre des menus. |
| Open WebUI ne voit aucun modèle | Vérifier l’URL Ollama | Desktop : `localhost`; Docker : `host.docker.internal`. |
| Le Mac devient lent | Moniteur d’activité et `ollama ps` | Décharger le modèle, réduire le contexte et fermer les applications lourdes. |
| Le disque interne grossit | `launchctl getenv OLLAMA_MODELS` et `du -sh ~/.ollama/models` | Vérifier que le SSD est monté et que le chemin est correct avant tout `pull`. |
| Le conteneur ne démarre pas | `docker compose logs --tail 100 open-webui` | Corriger `.env`, puis relancer `docker compose up -d`. |

## Open WebUI Docker ne joint pas Ollama

Tester d’abord :

```bash
curl http://localhost:11434/api/tags
docker compose logs --tail 100 open-webui
```

Dans certaines configurations, Docker peut nécessiter qu’Ollama écoute au-delà de `localhost` :

```bash
launchctl setenv OLLAMA_HOST "0.0.0.0:11434"
```

Cette modification rend potentiellement l’API accessible sur le réseau local. N’utiliser ce réglage que sur un réseau de confiance, avec le pare-feu actif, puis revenir à `localhost` lorsqu’il n’est plus nécessaire.

Pour annuler :

```bash
launchctl unsetenv OLLAMA_HOST
```

Quitter et relancer Ollama après chaque changement.
