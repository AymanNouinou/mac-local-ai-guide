#!/usr/bin/env bash
set -euo pipefail

backup_dir="${1:-$PWD/backups}"
timestamp="$(date +%Y%m%d-%H%M%S)"
backup_file="$backup_dir/open-webui-$timestamp.tgz"

mkdir -p "$backup_dir"

if ! docker volume inspect open-webui >/dev/null 2>&1; then
  echo "Le volume Docker open-webui est introuvable." >&2
  exit 1
fi

docker run --rm \
  -v open-webui:/data:ro \
  -v "$backup_dir":/backup \
  alpine \
  sh -c "tar czf /backup/$(basename "$backup_file") -C /data ."

echo "Sauvegarde créée : $backup_file"
