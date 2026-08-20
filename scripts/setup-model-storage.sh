#!/usr/bin/env bash
set -euo pipefail

source_dir="$HOME/.ollama/models"
target_dir="/Volumes/data/AI/models/ollama"

if pgrep -x Ollama >/dev/null 2>&1 || pgrep -x ollama >/dev/null 2>&1; then
  echo "Quitte complètement Ollama avant de continuer." >&2
  exit 1
fi

if [[ ! -d /Volumes/data ]]; then
  echo "Le volume /Volumes/data n’est pas monté." >&2
  exit 1
fi

if [[ ! -d "$source_dir" ]]; then
  echo "Dossier source introuvable : $source_dir" >&2
  exit 1
fi

mkdir -p "$target_dir"
rsync -a --info=progress2 "$source_dir/" "$target_dir/"
launchctl setenv OLLAMA_MODELS "$target_dir"

echo "Copie terminée. Relance Ollama puis vérifie avec : ollama list"
echo "L’ancien dossier n’a pas été supprimé."
