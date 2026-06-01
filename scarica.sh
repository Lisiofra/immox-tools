#!/bin/bash

BASE="$(cd "$(dirname "$0")" && pwd)"

for dir in "$BASE"/*/; do
  name=$(basename "$dir")
  if [ ! -d "$dir/.git" ]; then continue; fi

  echo "📥 $name..."
  git -C "$dir" pull
done

echo "✅ Tutto aggiornato!"
