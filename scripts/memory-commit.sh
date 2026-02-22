#!/bin/bash
# Script para hacer commit de memoria con mensaje descriptivo

cd "$(dirname "$0")/.." || exit 1

if [ -z "$1" ]; then
    echo "Uso: $0 \"<mensaje de commit>\""
    echo "Ejemplo: $0 \"memory: aprendí sobre embeddings vectoriales\""
    exit 1
fi

git add -A
git commit -m "memory: $1"
echo "✓ Commit realizado: memory: $1"
