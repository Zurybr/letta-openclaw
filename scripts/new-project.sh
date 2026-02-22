#!/bin/bash
# Script para inicializar un nuevo proyecto en context-repo

PROJECT_NAME=$1

if [ -z "$PROJECT_NAME" ]; then
    echo "Uso: $0 <nombre-del-proyecto>"
    exit 1
fi

PROJECT_DIR="memory/projects/$PROJECT_NAME"
mkdir -p "$PROJECT_DIR"

cat > "$PROJECT_DIR/README.md" << EOF
---
description: "Proyecto: $PROJECT_NAME"
created: "$(date +%Y-%m-%d)"
status: "active"
---

# $PROJECT_NAME

## Objetivo
[Describir el objetivo del proyecto]

## Estado
- [ ] Inicial

## Notas

EOF

echo "✓ Proyecto creado: $PROJECT_DIR/README.md"
