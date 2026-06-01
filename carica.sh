#!/bin/bash

BASE="$(cd "$(dirname "$0")" && pwd)"

for dir in "$BASE"/*/; do
  name=$(basename "$dir")
  if [ ! -d "$dir/.git" ]; then continue; fi

  echo "📤 $name..."
  cd "$dir"
  git pull --rebase 2>&1 | grep -v "^$"
  git add -A
  if git diff --cached --quiet; then
    echo "   nessuna modifica"
  else
    git commit -m "aggiornamento $(date '+%d/%m/%Y %H:%M')"
    git push
  fi
done

echo "✅ Tutto caricato!"
