#!/bin/bash
# Letta OpenClaw - Initialization Script
# Bootstrap completo del sistema de memoria tipo Letta

set -e

WORKSPACE="/data/workspace"
CONTEXT_REPO="$WORKSPACE/context-repo"

echo "🚀 Inicializando Sistema Letta-OpenClaw"
echo "======================================="
echo ""

# 1. Verificar estructura
echo "📁 Verificando estructura..."
mkdir -p "$CONTEXT_REPO"/{system,active,memory/{projects,learnings,people},archive,temp,subagents,scripts}
mkdir -p "$WORKSPACE/.skills"
mkdir -p "$WORKSPACE/memory"

# 2. Inicializar git si no existe
if [ ! -d "$CONTEXT_REPO/.git" ]; then
    echo "🔧 Inicializando repositorio git..."
    cd "$CONTEXT_REPO"
    git init
    git config user.email "orion@local"
    git config user.name "Orion"
fi

# 3. Verificar permisos de scripts
echo "🔧 Verificando scripts ejecutables..."
chmod +x "$CONTEXT_REPO/subagents/"*.sh 2>/dev/null || true
chmod +x "$CONTEXT_REPO/scripts/"*.sh 2>/dev/null || true

# 4. Estado actual
echo ""
echo "📊 Estado del Sistema:"
echo "====================="
cd "$CONTEXT_REPO"

echo "Commits: $(git log --oneline 2>/dev/null | wc -l)"
echo "Archivos system/: $(ls system/ 2>/dev/null | wc -l)"
echo "Proyectos: $(ls memory/projects/ 2>/dev/null | wc -l)"
echo "Learnings: $(ls memory/learnings/ 2>/dev/null | wc -l)"
echo "Skills: $(ls ../.skills/ 2>/dev/null | wc -l)"

echo ""
echo "🛠️ Subagents disponibles:"
ls -1 subagents/ 2>/dev/null | sed 's/^/  - /'

echo ""
echo "⚙️ Scripts disponibles:"
ls -1 scripts/ 2>/dev/null | sed 's/^/  - /'

echo ""
echo "✅ Sistema listo"
echo ""
echo "Comandos útiles:"
echo "  ./context-repo/subagents/explore.sh 'Explora...'    # Subagent de exploración"
echo "  ./context-repo/subagents/plan.sh 'Implementa...'    # Subagent de planificación"
echo "  ./context-repo/subagents/memory.sh                  # Subagent de limpieza"
echo "  ./context-repo/scripts/reflect.sh                   # Reflection manual"
echo "  ./context-repo/scripts/defrag.sh                    # Defrag manual"
echo "  ./context-repo/scripts/skill-learn.sh 'Aprendí...'  # Crear skill"
echo ""
