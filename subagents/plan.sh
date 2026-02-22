#!/bin/bash
# Subagent: PLAN - Descomposición de tareas complejas
# Equivalente al subagent "plan" de Letta Code
# Uso: ./subagents/plan.sh "<tarea compleja>"

set -e

TASK="$1"
PLAN_FILE="/data/workspace/temp/plan_$(date +%s).md"

if [ -z "$TASK" ]; then
    echo "❌ Error: Se requiere una tarea para planificar"
    echo "Uso: $0 \"Implementar sistema de autenticación...\""
    exit 1
fi

echo "📋 PLAN Subagent iniciado"
echo "Tarea: $TASK"
echo ""

# Crear plan estructurado
cat > "$PLAN_FILE" << EOF
---
description: "Plan de implementación: $TASK"
created: "$(date -Iseconds)"
subagent: plan
---

# Plan de Implementación

**Tarea:** $TASK  
**Creado:** $(date)  
**Subagent:** plan

## Overview

Este plan descompone la tarea en pasos manejables con estimaciones y dependencias.

---

## Fases

### Fase 1: Investigación y Preparación
**Estimación:** 10-15 min  
**Dependencias:** Ninguna

- [ ] Analizar requisitos de la tarea
- [ ] Explorar codebase existente (usar subagent explore)
- [ ] Identificar recursos necesarios
- [ ] Definir criterios de éxito

**Output esperado:** Documento de requisitos claro

---

### Fase 2: Diseño
**Estimación:** 15-20 min  
**Dependencias:** Fase 1

- [ ] Diseñar arquitectura/estructura
- [ ] Identificar integraciones necesarias
- [ ] Definir interfaces/APIs
- [ ] Crear diagrama mental de componentes

**Output esperado:** Diseño documentado en memoria

---

### Fase 3: Implementación
**Estimación:** 30-60 min  
**Dependencias:** Fase 2

- [ ] Crear archivos/código base
- [ ] Implementar funcionalidad core
- [ ] Agregar manejo de errores
- [ ] Documentar decisiones

**Output esperado:** Código funcional

---

### Fase 4: Verificación
**Estimación:** 10-15 min  
**Dependencias:** Fase 3

- [ ] Probar funcionalidad
- [ ] Revisar código
- [ ] Verificar integraciones
- [ ] Validar contra criterios de éxito

**Output esperado:** Tarea verificada y funcional

---

### Fase 5: Documentación y Memoria
**Estimación:** 5-10 min  
**Dependencias:** Fase 4

- [ ] Actualizar documentación relevante
- [ ] Guardar aprendizajes en memoria
- [ ] Hacer commit de cambios
- [ ] Archivar plan como referencia

**Output esperado:** Todo documentado y versionado

---

## Notas de Implementación

### Enfoque recomendado
1. **Iterativo:** Completar una fase antes de pasar a la siguiente
2. **Verificación continua:** Validar cada paso antes de continuar
3. **Documentación:** Documentar decisiones importantes
4. **Subagents:** Usar subagents especializados cuando sea útil

### Posibles Riesgos
- [ ] Complejidad subestimada → Mitigar: dividir en sub-tareas
- [ ] Dependencias bloqueantes → Mitigar: identificar temprano
- [ ] Scope creep → Mitigar: adherirse al plan original

### Recursos Disponibles
- Subagent \\"explore\\" → Investigación de codebase
- Subagent \\"memory\\" → Gestión de estado
- Context Repository → Memoria persistente
- Skills → Capacidades especializadas

---

## Próximos Pasos Inmediatos

1. **Revisar este plan** con el agente principal
2. **Ajustar estimaciones** si es necesario
3. **Iniciar Fase 1** cuando esté listo
4. **Spawn subagent explore** si se necesita investigación

---

*Plan generado por subagent plan*  
*Para usar: seguir fases secuencialmente o adaptar según necesidad*
EOF

echo "✅ Plan creado exitosamente"
echo "📄 Plan guardado en: $PLAN_FILE"
echo ""
echo "Resumen de fases:"
echo "  1. Investigación (10-15 min)"
echo "  2. Diseño (15-20 min)"
echo "  3. Implementación (30-60 min)"
echo "  4. Verificación (10-15 min)"
echo "  5. Documentación (5-10 min)"
echo ""
echo "Total estimado: 70-120 minutos"
