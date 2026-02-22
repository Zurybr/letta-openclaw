#!/bin/bash
# Memory Defragmentation - Reorganización periódica de memoria
# Equivalente al skill de defragmentation de Letta
# Meta: Mantener 15-25 archivos enfocados en memory/

set -e

CONTEXT_REPO="/data/workspace/context-repo"
BACKUP_DIR="$CONTEXT_REPO/archive/defrag-backups/$(date +%Y%m%d_%H%M%S)"
REPORT_FILE="$CONTEXT_REPO/temp/defrag_report_$(date +%s).md"

echo "🧹 Memory Defragmentation iniciado: $(date)"

# Crear backup
mkdir -p "$BACKUP_DIR"
cp -r "$CONTEXT_REPO/memory" "$BACKUP_DIR/" 2>/dev/null || true
echo "💾 Backup creado en: $BACKUP_DIR"

# Crear reporte
cat > "$REPORT_FILE" << EOF
---
description: "Reporte de defragmentación de memoria"
created: "$(date -Iseconds)"
type: defragmentation
---

# Memory Defragmentation Report

**Fecha:** $(date)  
**Backup:** $BACKUP_DIR

## Estado Inicial

EOF

cd "$CONTEXT_REPO"

# Análisis inicial
TOTAL_FILES=$(find memory/ -name "*.md" -type f 2>/dev/null | wc -l)
TOTAL_SIZE=$(find memory/ -name "*.md" -type f -exec cat {} \; 2>/dev/null | wc -l)

echo "Archivos: $TOTAL_FILES, Líneas totales: $TOTAL_SIZE" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# Identificar archivos pequeños (candidatos a merge)
echo "## Archivos Pequeños (< 20 líneas)" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"
find memory/ -name "*.md" -type f -exec wc -l {} + 2>/dev/null | awk '$1 < 20 && $2 != "total" {print "- " $2 " (" $1 " líneas)"}' >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# Identificar archivos grandes (candidatos a split)
echo "## Archivos Grandes (> 200 líneas)" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"
find memory/ -name "*.md" -type f -exec wc -l {} + 2>/dev/null | awk '$1 > 200 && $2 != "total" {print "- " $2 " (" $1 " líneas) - CONSIDERAR DIVIDIR"}' >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# Verificar archivos sin actualizar (>30 días)
echo "## Archivos Antiguos (>30 días sin modificar)" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"
find memory/ -name "*.md" -type f -mtime +30 -exec ls -lh {} \; 2>/dev/null | awk '{print "- " $9 " (última mod: " $6 " " $7 ")"}' >> "$REPORT_FILE" || echo "- Ninguno" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# Recomendaciones
echo "## Recomendaciones de Defragmentación" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

if [ "$TOTAL_FILES" -gt 30 ]; then
    echo "⚠️ **Alerta:** $TOTAL_FILES archivos excede la meta de 15-25" >> "$REPORT_FILE"
    echo "" >> "$REPORT_FILE"
    echo "**Acciones sugeridas:**" >> "$REPORT_FILE"
    echo "1. Consolidar archivos pequeños relacionados" >> "$REPORT_FILE"
    echo "2. Mover archivos antiguos a archive/" >> "$REPORT_FILE"
    echo "3. Eliminar duplicados" >> "$REPORT_FILE"
    echo "" >> "$REPORT_FILE"
elif [ "$TOTAL_FILES" -lt 10 ]; then
    echo "ℹ️ **Info:** $TOTAL_FILES archivos (meta: 15-25)" >> "$REPORT_FILE"
    echo "" >> "$REPORT_FILE"
    echo "**Sugerencias:**" >> "$REPORT_FILE"
    echo "- Considerar dividir archivos grandes en temas específicos" >> "$REPORT_FILE"
    echo "" >> "$REPORT_FILE"
else
    echo "✅ **Estado óptimo:** $TOTAL_FILES archivos (meta: 15-25)" >> "$REPORT_FILE"
    echo "" >> "$REPORT_FILE"
fi

# Listado completo
echo "## Listado Completo de Archivos" >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"
find memory/ -name "*.md" -type f | sort >> "$REPORT_FILE"
echo "" >> "$REPORT_FILE"

# Commit del reporte
git add -A 2>/dev/null || true
if ! git diff --cached --quiet 2>/dev/null; then
    git commit -m "defrag: análisis de memoria $(date +%Y-%m-%d)" 2>/dev/null || true
fi

echo "✅ Defragmentation completado"
echo "📄 Reporte: $REPORT_FILE"
echo "💾 Backup: $BACKUP_DIR"
echo ""
echo "Resumen:"
echo "  Archivos: $TOTAL_FILES"
echo "  Líneas totales: $TOTAL_SIZE"
echo "  Meta: 15-25 archivos"
