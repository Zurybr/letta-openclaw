#!/bin/bash
# Subagent: EXPLORE - Búsqueda y exploración read-only
# Equivalente al subagent "explore" de Letta Code
# Uso: ./subagents/explore.sh "<tarea de exploración>"

set -e

TASK="$1"
WORKSPACE="/data/workspace"
RESULTS_FILE="$WORKSPACE/temp/explore_results_$(date +%s).md"

if [ -z "$TASK" ]; then
    echo "❌ Error: Se requiere una tarea de exploración"
    echo "Uso: $0 \"Explora el codebase y encuentra...\""
    exit 1
fi

echo "🔍 EXPLORE Subagent iniciado"
echo "Tarea: $TASK"
echo "Resultados se guardarán en: $RESULTS_FILE"
echo ""

# Crear archivo de resultados
cat > "$RESULTS_FILE" << EOF
---
description: "Resultados de exploración: $TASK"
created: "$(date -Iseconds)"
subagent: explore
---

# Resultados de Exploración

**Tarea:** $TASK  
**Fecha:** $(date)  
**Subagent:** explore

## Hallazgos

EOF

# Función para agregar hallazgos
add_finding() {
    echo "$1" >> "$RESULTS_FILE"
}

# Ejecutar exploración basada en la tarea
if echo "$TASK" | grep -qi "codebase\|código\|archivo\|file"; then
    add_finding "### Estructura del Codebase"
    add_finding ""
    add_finding "\`\`\`"
    find "$WORKSPACE" -maxdepth 3 -type f -name "*.md" -o -name "*.py" -o -name "*.js" -o -name "*.ts" -o -name "*.json" 2>/dev/null | head -50 >> "$RESULTS_FILE"
    add_finding "\`\`\`"
    add_finding ""
    
    add_finding "### Archivos Principales"
    add_finding ""
    for file in README.md package.json Cargo.toml requirements.txt; do
        if [ -f "$WORKSPACE/$file" ]; then
            add_finding "- ✅ $file"
        fi
    done
    add_finding ""
fi

if echo "$TASK" | grep -qi "context\|memoria\|memory"; then
    add_finding "### Estado de Memoria"
    add_finding ""
    if [ -d "$WORKSPACE/context-repo" ]; then
        add_finding "- ✅ Context Repository inicializado"
        add_finding "- Commits: $(cd $WORKSPACE/context-repo && git log --oneline 2>/dev/null | wc -l)"
        add_finding "- Archivos en system/: $(ls $WORKSPACE/context-repo/system/ 2>/dev/null | wc -l)"
    else
        add_finding "- ❌ Context Repository no encontrado"
    fi
    add_finding ""
fi

if echo "$TASK" | grep -qi "skill\|habilidad"; then
    add_finding "### Skills Disponibles"
    add_finding ""
    if [ -d "$WORKSPACE/.skills" ]; then
        for skill in "$WORKSPACE"/.skills/*/; do
            if [ -f "$skill/SKILL.md" ]; then
                skill_name=$(basename "$skill")
                add_finding "- ✅ $skill_name"
            fi
        done
    else
        add_finding "- ❌ Directorio .skills no encontrado"
    fi
    add_finding ""
fi

# Agregar resumen
add_finding "## Resumen"
add_finding ""
add_finding "Exploración completada. Revisar hallazgos arriba."
add_finding ""
add_finding "**Próximos pasos sugeridos:**"
add_finding "1. Revisar hallazgos con el agente principal"
add_finding "2. Crear tareas específicas basadas en exploración"
add_finding "3. Spawn subagent 'plan' para descomponer trabajo"

echo "✅ Exploración completada"
echo "📄 Resultados: $RESULTS_FILE"
echo ""
cat "$RESULTS_FILE"
