---
description: "Herramientas disponibles incluyendo Letta Memory System"
last-updated: "2026-02-22"
---

# Herramientas Locales

## Contexto del Entorno
- **Runtime:** OpenClaw
- **Workspace:** /data/workspace
- **Modelo default:** kimi-coding/k2p5

## GitHub CLI
**Estado:** ✅ Instalado y autenticado
**Usuario:** Zurybr
**Token scopes:** admin:enterprise, repo, workflow, copilot, etc.

### Comandos útiles
```bash
gh repo list                    # Listar repositorios
gh repo clone owner/repo        # Clonar repositorio
gh issue list                   # Listar issues
gh pr list                      # Listar PRs
gh auth status                  # Ver estado de autenticación
```

## Letta Memory System (Nuevo)

Skill nativo para memoria persistente tipo Letta.

### Subagents
```bash
./context-repo/subagents/explore.sh "Explora..."   # Investigación
./context-repo/subagents/memory.sh                  # Limpieza
./context-repo/subagents/plan.sh "Implementa..."    # Planificación
```

### Scripts
```bash
./context-repo/scripts/skill-learn.sh "Aprendizaje" nombre  # Crear skill
./context-repo/scripts/reflect.sh                           # Reflection
./context-repo/scripts/defrag.sh                            # Defragmentation
```

### Inicialización
```bash
./context-repo/init.sh
```

## Estructura de Archivos

```
/data/workspace/
├── context-repo/          ← Context Repository (git-backed)
├── .skills/               ← Skills AgentSkills
├── memory/                ← Logs diarios
└── ...
```

## Herramientas Nativas OpenClaw

### Core
- `read`, `write`, `edit`, `exec`

### Memoria
- `memory_search`, `memory_get`

### Agentes
- `sessions_spawn` ← Equivalente a subagents de Letta

### Web
- `web_fetch`, `web_search`

### Mensajería
- `message`

## Referencias
- Letta: https://letta.com
- OpenClaw Docs: /opt/openclaw/app/docs
- [ ] Explorar crear skills en `.skills/`