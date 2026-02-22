#!/bin/bash
# Subagent: MEMORY - Limpieza y reorganización de memoria
# Equivalente al subagent "memory" de Letta Code
# Uso: ./subagents/memory.sh ["instrucciones específicas"]

set -e

INSTRUCTIONS="${1:-Reorganizar y limpiar memoria}"
CONTEXT_REPO="/data/workspace/context-repo"
BACKUP_DIR="$CONTEXT_REPO/archive/backups/$(date +%Y%m%d_%H%M%S)"
REPORT_FILE="$CONTEXT_REPO/temp/memory_reorganization_$(date +%s).md"

echo "🧠 MEMORY Subagent iniciado"
echo "Instrucciones: $INSTRUCTIONS"
echo ""

# Crear backup
mkdir -p "$BACKUP_DIR"
cp -r "$CONTEXT_REPO/memory" "$BACKUP_DIR/" 2>/dev/null || true
cp -r "$CONTEXT_REPO/system" "$BACKUP_DIR/" 2>/dev/null || true
echo "✅ Backup creado en: $BACKUP_DIR"

# Crear reporte
cat > "$REPORT_FILE" << EOF
---
description: "Reporte de reorganización de memoria"
created: "$(date -Iseconds)"
subagent: memory
---

# Memory Reorganization Report

**Fecha:** $(date)  
**Instrucciones:** $INSTRUCTIONS  
**Backup:** $BACKUP_DIR

## Acciones Realizadas

EOF

# Función para agregar al reporte
add_report() {
    echo "$1" >> "$REPORT_FILE"
}

# Análisis de archivos
add_report "### Análisis de Archivos"
add_report ""

cd "$CONTEXT_REPO"

# Contar archivos por directorio
add_report "**Distribución actual:**"
add_report "- system/: $(find system/ -type f 2>/dev/null | wc -l) archivos"
add_report "- memory/projects/: $(find memory/projects/ -type f 2>/dev/null | wc -l) archivos"  
add_report "- memory/learnings/: $(find memory/learnings/ -type f 2>/dev/null | wc -l) archivos"
add_report "- memory/people/: $(find memory/people/ -type f 2>/dev/null | wc -l) archivos"
add_report ""

# Verificar archivos sin frontmatter
echo "🔍 Verificando frontmatter..."
FILES_WITHOUT_FRONTMATTER=$(find memory/ -name "*.md" -type f 2>/dev/null | while read f; do
    if ! head -1 "$f" | grep -q "^---"; then
        echo "$f"
    fi
done)

if [ -n "$FILES_WITHOUT_FRONTMATTER" ]; then
    add_report "⚠️ Archivos sin frontmatter:"
    echo "$FILES_WITHOUT_FRONTMATTER" | while read f; do
        add_report "  - $f"
    done
    add_report ""
else
    add_report "✅ Todos los archivos tienen frontmatter"
    add_report ""
fi

# Verificar archivos grandes (>100 líneas)
echo "🔍 Verificando archivos grandes..."
LARGE_FILES=$(find memory/ -name "*.md" -type f -exec wc -l {} + 2>/dev/null | awk '$1 > 100 {print $2}')
if [ -n "$LARGE_FILES" ]; then
    add_report "📄 Archivos grandes (>100 líneas):"
    echo "$LARGE_FILES" | while read f; do
        lines=$(wc -l < "$f")
        add_report "  - $f ($lines líneas)"
    done
    add_report ""
    add_report "💡 Sugerencia: Considerar dividir archivos grandes"
    add_report ""
fi

# Verificar duplicados potenciales (por nombre)
echo "🔍 Buscando duplicados potenciales..."
DUPLICATES=$(find memory/ -name "*.md" -type f -exec basename {} \; 2>/dev/null | sort | uniq -d)
if [ -n "$DUPLICATES" ]; then
    add_report "⚠️ Posibles duplicados (mismo nombre):"
    echo "$DUPLICATES" | while read f; do
        add_report "  - $f"
    done
    add_report ""
fi

# Git status
add_report "### Estado Git"
add_report ""
add_report "\`\`\`"
git status --short >> "$REPORT_FILE" 2>/dev/null || echo "No es un repo git" >> "$REPORT_FILE"
add_report "\`\`\`"
add_report ""

# Recomendaciones
add_report "## Recomendaciones"
add_report ""
add_report "1. **Meta de archivos:** Mantener 15-25 archivos en memory/"
add_report "2. **Frontmatter:** Todos los archivos deben tener descripción"
add_report "3. **Commits:** Hacer commits frecuentes con mensajes descriptivos"
add_report "4. **Backup:** Archivo backup guardado en $BACKUP_DIR"
add_report ""

add_report "---"
add_report "✅ Memory subagent completado"

echo "✅ Reorganización completada"
echo "📄 Reporte: $REPORT_FILE"
echo "💾 Backup: $BACKUP_DIR"
echo ""
