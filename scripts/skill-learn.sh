#!/bin/bash
# Skill Learning - Aprender de trayectorias pasadas
# Equivalente a "skill learning" de Letta Code
# Uso: ./scripts/skill-learn.sh "<descripción de lo aprendido>" [nombre-skill]

set -e

LEARNING="$1"
SKILL_NAME="${2:-new-skill}"
WORKSPACE="/data/workspace"
SKILLS_DIR="$WORKSPACE/.skills"
SKILL_DIR="$SKILLS_DIR/$SKILL_NAME"

echo "🎓 Skill Learning iniciado"
echo "Aprendizaje: $LEARNING"
echo "Nombre: $SKILL_NAME"
echo ""

if [ -z "$LEARNING" ]; then
    echo "❌ Error: Se requiere descripción del aprendizaje"
    echo "Uso: $0 \"Cómo hacer X sin Y...\" nombre-skill"
    exit 1
fi

# Crear directorio de skill
mkdir -p "$SKILL_DIR"

# Generar SKILL.md
cat > "$SKILL_DIR/SKILL.md" << EOF
---
description: "$LEARNING"
author: "Orion (aprendido de experiencia)"
created: "$(date -Iseconds)"
learned_from: trajectory
---

# Skill: $SKILL_NAME

## Descripción

$LEARNING

## Cuándo Usar

Este skill es útil cuando:
- [ ] Condición 1
- [ ] Condición 2
- [ ] Condición 3

## Procedimiento

### Paso 1: [Nombre del paso]
```bash
# Comando o acción
```

### Paso 2: [Nombre del paso]
Explicación del paso...

### Paso 3: Verificación
Cómo confirmar que funcionó...

## Ejemplo

\`\`\`bash
# Ejemplo completo
\`\`\`

## Common Pitfalls

1. **Error común 1:** Descripción y cómo evitarlo
2. **Error común 2:** Descripción y cómo evitarlo

## Referencias

- Aprendido de: Trayectoria real el $(date +%Y-%m-%d)
- Contexto: [Agregar referencia relevante]

---

*Skill generado automáticamente por sistema de learning*
EOF

echo "✅ Skill creado: $SKILL_DIR/SKILL.md"
echo ""
echo "Para completar el skill, edita el archivo y agrega:"
echo "  1. Condiciones específicas de uso"
echo "  2. Pasos detallados del procedimiento"
echo "  3. Ejemplos concretos"
echo "  4. Errores comunes y soluciones"
echo ""

# Hacer commit del nuevo skill
cd "$WORKSPACE/context-repo" 2>/dev/null || cd "$WORKSPACE"
if [ -d .git ]; then
    git add "$SKILL_DIR" 2>/dev/null || true
    git commit -m "skill: aprendido $SKILL_NAME - $LEARNING" 2>/dev/null || true
    echo "✅ Commiteado a context-repo"
fi

echo ""
echo "📁 Ubicación: $SKILL_DIR/"
