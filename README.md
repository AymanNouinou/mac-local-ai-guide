# IA locale sur Mac mini M4

Guide pratique et reproductible pour installer, exploiter et maintenir un environnement d’IA locale sur un Mac Apple Silicon.

Configuration de référence : **Mac mini M4, 16 Go de mémoire unifiée, Ollama, Qwen, Open WebUI et SSD externe**.

> État du guide : août 2026. Les noms de modèles et les procédures de mise à jour évoluent ; vérifier les notes de version officielles avant une mise à niveau majeure.

## Objectifs

- Exécuter un LLM localement avec l’accélération Metal.
- Ajouter une interface web locale sans exposer l’API sur Internet.
- Choisir un modèle adapté à 16 Go de mémoire.
- Stocker les modèles sur un SSD externe.
- Diagnostiquer, sauvegarder et mettre à jour l’environnement.
- Préparer une évolution vers le RAG et les agents locaux.

## Architecture

```mermaid
flowchart LR
    U[Utilisateur] --> W[Open WebUI]
    W -->|API locale| O[Ollama natif]
    O --> M[Modèle Qwen]
    O --> S[SSD externe]
```

Ollama reste installé **nativement** sur macOS afin de profiter de Metal. Open WebUI peut être utilisé comme application Desktop ou dans Docker. L’API Ollama doit rester sur `localhost` sauf besoin explicite et maîtrisé.

## Démarrage rapide

### 1. Installer et tester Ollama

Installer Ollama depuis le site officiel, déplacer l’application dans `Applications`, puis l’ouvrir une première fois.

```bash
ollama --version
ollama pull qwen3:8b
ollama run qwen3:8b
```

Dans une autre fenêtre Terminal :

```bash
ollama ps
curl http://localhost:11434/api/tags
```

Question de test :

> Explique-moi en français ce qu’est un agent IA et donne-moi un exemple concret d’utilisation dans une équipe DevOps.

### 2. Ajouter Open WebUI

Pour un usage personnel, Open WebUI Desktop est la voie la plus simple. Pour un environnement reproductible avec Docker :

```bash
cp .env.example .env
docker compose up -d
```

Ouvrir ensuite [http://localhost:3000](http://localhost:3000).

La publication Docker est limitée à `127.0.0.1` : l’interface n’est accessible que depuis le Mac.

## Choisir un modèle pour 16 Go

| Besoin | Point de départ | Taille indicative | Conseil |
|---|---|---:|---|
| Modèle déjà installé sur la machine de référence | `qwen3:8b` | ≈ 5,2 Go | Bon équilibre pour le français et les tâches DevOps. |
| Assistant général plus léger | `qwen3.5:4b` | ≈ 3,4 Go | Rapide et adapté à un usage quotidien. |
| Qualité renforcée | `qwen3.5:9b` | ≈ 6,6 Go | Commencer avec un contexte de 4K à 8K. |
| Texte et images | `gemma3:4b` | ≈ 3,3 Go | Pour une analyse d’images légère. |
| Embeddings multilingues | `nomic-embed-text-v2-moe` | ≈ 958 Mo | Pour préparer un RAG documentaire. |

Sur une machine de 16 Go, éviter les modèles supérieurs à 14B pour un usage interactif confortable. Une fenêtre de contexte maximale annoncée par un modèle n’est pas une recommandation matérielle.

## Utilisation quotidienne

```bash
ollama list              # modèles installés
ollama ps                # modèles actuellement chargés
ollama run qwen3:8b      # démarrer une session
ollama stop qwen3:8b     # décharger le modèle
ollama pull qwen3:8b     # télécharger ou actualiser
```

`Ctrl+C` arrête uniquement le processus actif dans le Terminal. Si Ollama tourne comme application macOS, utiliser son icône dans la barre des menus, puis **Quitter Ollama**.

Réglages conseillés :

- Contexte initial : 4K, puis 8K uniquement si nécessaire.
- Un seul modèle actif et une seule génération à la fois.
- Surveiller **Moniteur d’activité → Mémoire** pendant les charges importantes.
- Décharger le modèle après usage si Photos/iCloud ou d’autres tâches sollicitent déjà la mémoire.

## Stocker les modèles sur le SSD externe

Le chemin retenu pour cette configuration est :

```text
/Volumes/data/AI/models/ollama
```

Le script fourni copie les modèles sans supprimer la bibliothèque d’origine :

```bash
./scripts/setup-model-storage.sh
```

Relancer Ollama, vérifier avec `ollama list`, puis tester plusieurs redémarrages avant toute suppression manuelle de l’ancien dossier. Ne jamais placer les modèles dans iCloud Drive.

## Sécurité et confidentialité

- Ne pas publier le port Ollama `11434` sur le routeur ou Internet.
- Conserver l’authentification d’Open WebUI.
- Vérifier chaque outil, connecteur ou fonction web avant de lui transmettre des données sensibles.
- Pour un mode strictement local :

```bash
launchctl setenv OLLAMA_NO_CLOUD 1
```

Puis quitter et relancer Ollama.

## Diagnostic et sauvegarde

Diagnostic rapide :

```bash
./scripts/diagnostic.sh
```

Sauvegarde du volume Open WebUI :

```bash
./scripts/backup-open-webui.sh
```

Consulter aussi le [guide de dépannage](docs/troubleshooting.md).

## Structure du dépôt

```text
.
├── README.md
├── docker-compose.yml
├── .env.example
├── docs/
│   ├── operations.md
│   └── troubleshooting.md
└── scripts/
    ├── backup-open-webui.sh
    ├── diagnostic.sh
    └── setup-model-storage.sh
```

## Feuille de route

1. Stabiliser Ollama et Open WebUI.
2. Appeler l’API depuis un petit script.
3. Ajouter un modèle d’embeddings et un RAG sur des documents non sensibles.
4. Évaluer les réponses sur dix cas réels.
5. Connecter des outils ou créer un agent avec des droits en lecture seule au départ.

## Références officielles

- [Ollama Documentation](https://docs.ollama.com/)
- [Open WebUI – Quick Start](https://docs.openwebui.com/getting-started/quick-start/)
- [Docker Desktop sur Mac](https://docs.docker.com/desktop/setup/install/mac-install/)
- [Apple – Afficher l’utilisation de la mémoire](https://support.apple.com/fr-fr/guide/activity-monitor/actmntr1004/mac)

## Licence

Ce projet est distribué sous licence MIT. Voir [LICENSE](LICENSE).
