#!/usr/bin/env bash
set -u

echo "== Système =="
sw_vers
uname -m

echo
echo "== Ollama =="
if command -v ollama >/dev/null 2>&1; then
  ollama --version
  ollama ps || true
  ollama list || true
else
  echo "Ollama introuvable dans le PATH."
fi

echo
echo "== API locale =="
if curl --silent --fail --max-time 3 http://localhost:11434/api/tags >/dev/null; then
  echo "API Ollama disponible sur localhost:11434."
else
  echo "API Ollama indisponible."
fi

echo
echo "== Stockage des modèles =="
models_path="$(launchctl getenv OLLAMA_MODELS 2>/dev/null || true)"
if [[ -n "$models_path" ]]; then
  echo "OLLAMA_MODELS=$models_path"
  [[ -d "$models_path" ]] && du -sh "$models_path" || echo "Chemin absent ou volume non monté."
else
  echo "OLLAMA_MODELS non défini ; chemin par défaut : $HOME/.ollama/models"
  [[ -d "$HOME/.ollama/models" ]] && du -sh "$HOME/.ollama/models" || true
fi

echo
echo "== Docker / Open WebUI =="
if command -v docker >/dev/null 2>&1; then
  docker ps --filter name=open-webui --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}' || true
else
  echo "Docker introuvable."
fi
