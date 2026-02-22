#!/bin/bash
# Memory Reflection - Sleep-time consolidation
# Equivalente a "reflection" subagent de Letta (background)
# Revisa conversaciones recientes y persiste aprendizajes

set -e

WORKSPACE="/data/workspace"
CONTEXT_REPO="$WORKSPACE/context-repo"
MEMORY_DIR="$CONTEXT_REPO/memory/learnings"
TEMP_DIR="$CONTEXT_REPO/temp"
LOG_FILE="$TEMP_DIR/reflection_$(date +%Y%m%d_%H%M%S).log"

echo "🌙 Memory Reflection iniciado: $(date)" | tee "$LOG_FILE"
echo "Revisando actividad reciente..." | tee -a "$LOG_FILE"

# Crear directorios si no existen
mkdir -p "$MEMORY_DIR" "$TEMP_DIR"

cd "$CONTEXT_REPO"

# Verificar si hay cambios desde el último reflection
LAST_REFLECTION=$(git log --all --oneline --grep="reflection:" -1 --format=%ct 2>/dev/null || echo "0")
RECENT_COMMITS=$(git log --all --oneline --since="24 hours ago" 2>/dev/null | wc -l)

echo "Commits recientes (24h): $RECENT_COMMITS" | tee -a "$LOG_FILE"

if [ "$RECENT_COMMITS" -eq 0 ]; then
    echo "No hay actividad reciente. Saliendo." | tee -a "$LOG_FILE"
    exit 0
fi

# Generar reporte de aprendizajes
echo "Generando aprendizajes..." | tee -a "$LOG_FILE"

LEARNING_FILE="$MEMORY_DIR/auto-reflection-$(date +%Y-%m-%d).md"

cat > "$LEARNING_FILE" << EOF
---
description: "Aprendizajes auto-generados de sesiones recientes"
created: "$(date -Iseconds)"
source: reflection-cron
---

# Auto-Reflection: $(date +%Y-%m-%d)

**Generado:** $(date)  
**Commits analizados:** $RECENT_COMMITS  
**Última reflexión:** $(date -d @$LAST_REFLECTION 2>/dev/null || echo "N/A")

## Actividad Reciente

### Cambios en Memoria
EOF

# Agregar resumen de commits recientes
git log --all --oneline --since="24 hours ago" --format="- %s" 2>/dev/null | head -20 >> "$LEARNING_FILE"

cat >> "$LEARNING_FILE" << EOF

## Patrones Identificados

*Análisis automático de actividad reciente...*

## Acciones Sugeridas

- [ ] Revisar aprendizajes generados
- [ ] Consolidar información duplicada
- [ ] Actualizar documentación relevante

---

*Generado automáticamente por sistema de reflection*
EOF

echo "✅ Aprendizajes guardados en: $LEARNING_FILE" | tee -a "$LOG_FILE"

# Hacer commit del reflection
cd "$CONTEXT_REPO"
git add -A
if git diff --cached --quiet; then
    echo "No hay cambios para commit" | tee -a "$LOG_FILE"
else
    git commit -m "reflection: auto-consolidación $(date +%Y-%m-%d)" | tee -a "$LOG_FILE"
    echo "✅ Commiteado automáticamente" | tee -a "$LOG_FILE"
fi

echo "🌙 Reflection completado: $(date)" | tee -a "$LOG_FILE"
