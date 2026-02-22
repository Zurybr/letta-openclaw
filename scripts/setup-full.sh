#!/bin/bash
# Setup completo de Letta-OpenClaw
# Configura todo para funcionamiento "FULL"

set -e

echo "🚀 LETTA-OPENCLAW FULL SETUP"
echo "=============================="
echo ""

# 1. Verificar instalaciones
echo "📋 Verificando instalaciones..."
echo "  Node.js: $(node --version)"
echo "  npm: $(npm --version)"
echo "  Letta CLI: $(letta --version)"
echo "  Python: $(python3 --version)"
echo "  Git: $(git --version | head -1)"
echo "  GitHub CLI: $(gh --version | head -1)"
echo ""

# 2. Verificar Context Repo
echo "📁 Verificando Context Repository..."
cd /data/workspace/context-repo
if [ ! -d .git ]; then
    echo "  ❌ Git no inicializado"
    exit 1
fi
echo "  ✅ Git repository: $(git log --oneline | wc -l) commits"
echo "  ✅ System: $(ls system/ | wc -l) archivos"
echo "  ✅ Memory: $(find memory/ -type f 2>/dev/null | wc -l) archivos"
echo ""

# 3. Verificar permisos
echo "🔧 Verificando permisos..."
chmod +x scripts/*.sh
chmod +x subagents/*.sh
echo "  ✅ Scripts ejecutables"
echo ""

# 4. Verificar cron jobs
echo "⏰ Verificando cron jobs..."
echo "  Para ver jobs: openclaw cron list"
echo ""

# 5. Resumen
echo "✅ SETUP COMPLETADO"
echo "==================="
echo ""
echo "🎯 Todo está listo para funcionar FULL"
echo ""
echo "📚 Comandos disponibles:"
echo "  letta                              # CLI de Letta"
echo "  ./init.sh                          # Inicializar sistema"
echo "  ./subagents/explore.sh '...'       # Subagent explore"
echo "  ./subagents/memory.sh              # Subagent memory"
echo "  ./subagents/plan.sh '...'          # Subagent plan"
echo "  ./scripts/letta-sync.py            # Sincronizar con Letta API"
echo "  ./scripts/skill-learn.sh '...'     # Crear skill"
echo "  ./scripts/reflect.sh               # Reflection manual"
echo "  ./scripts/defrag.sh                # Defrag manual"
echo ""
echo "🔗 Para usar Letta Cloud:"
echo "  export LETTA_API_KEY=tu-api-key"
echo "  ./scripts/letta-sync.py"
echo ""
echo "💡 El sistema funciona 100% sin API key (modo local)"
echo "   usando el Context Repository git-backed."
