---
description: "Referencia completa de Letta - plataforma de agentes stateful"
last-updated: "2026-02-22"
confidence: 0.95
---

# 🧠 Letta - Deep Reference

> **Fuentes:**
> - https://github.com/letta-ai/letta (Core)
> - https://github.com/letta-ai/letta-code (CLI Agent)
> - https://docs.letta.com

---

## ¿Qué es Letta?

**Letta** (antes MemGPT) es una plataforma para construir **agentes stateful**: IA con memoria avanzada que puede aprender y auto-mejorar con el tiempo.

**Letta Code** es el agente de código "memory-first" que corre localmente en la terminal.

---

## Componentes Principales

### 1. Letta Core (github.com/letta-ai/letta)
- **API de agentes stateful**
- **SDKs:** Python (`letta-client`) y TypeScript (`@letta-ai/letta-client`)
- **Memory Blocks:** Sistema de memoria estructurada con labels
- **Tools:** Web search, fetch_webpage, etc.

```python
# Ejemplo Python SDK
from letta_client import Letta
client = Letta(api_key="...")

agent = client.agents.create(
    model="openai/gpt-5.2",
    memory_blocks=[
        {"label": "human", "value": "Name: Brandom..."},
        {"label": "persona", "value": "I am a helpful assistant..."}
    ],
    tools=["web_search", "fetch_webpage"]
)
```

### 2. Letta Code (github.com/letta-ai/letta-code)
- **CLI Tool:** `npm install -g @letta-ai/letta-code`
- **Agente persistente** que recuerda entre sesiones
- **Skills:** Módulos reutilizables (estándar AgentSkills)
- **Subagents:** Agentes especializados que se spawn para tareas

---

## Arquitectura de Memoria

### Memory Blocks
La memoria se organiza en bloques con labels:
- `human` → Info sobre el usuario
- `persona` → Personalidad del agente
- `project:x` → Contexto de proyecto
- Custom blocks...

### Actualización de Memoria
A diferencia de agentes tradicionales, Letta **actualiza su memoria** usando tools:
- `memory()` tool (estilo MemGPT original)
- Context Repositories (nuevo: git-based)

---

## Skills (AgentSkills)

**Estándar:** https://agentskills.io

### ¿Qué son?
Directorios con `SKILL.md` que contienen instrucciones especializadas.

### Scope de Skills
| Ubicación | Scope |
|-----------|-------|
| `.skills/` | Project-specific |
| `~/.letta/agents/{id}/skills/` | Agent-specific |
| `~/.letta/skills/` | Global (todos los agentes) |
| Bundled | Built-in (siempre disponible) |

### Skill Learning
- Agente puede **aprender skills de sus trayectorias pasadas**
- `/skill [instrucciones]` → Crea skill desde experiencia reciente
- Dos etapas: **Reflection** → evalúa trayectoria, **Creation** → genera skill

---

## Subagents

### Subagentes Built-in
| Subagent | Propósito | Modelo Default | Acceso |
|----------|-----------|----------------|--------|
| `explore` | Búsqueda rápida en codebase | Haiku | Read-only |
| `general-purpose` | Implementación completa | Sonnet | Read/write |
| `history-analyzer` | Migrar historial a memoria | Sonnet | Read/write |
| `memory` | Limpiar y reorganizar memoria | Opus | Read/write |
| `plan` | Descomponer tareas complejas | Opus | Read-only |
| `recall` | Buscar en historial de conversaciones | Opus | Read-only |
| `reflection` | Consolidación "sleep-time" | Sonnet 4.5 | Read/write |

### Background Subagents
- Se lanzan con flag de background
- Tool retorna inmediatamente
- Main agent recibe notificación cuando completa

### Custom Subagents
Crear archivos `.md` en `.letta/agents/`:
```yaml
---
name: security-reviewer
description: Reviews code for security issues
tools: Glob, Grep, Read
model: sonnet-4.5
memoryBlocks: human, persona
---

You are a security expert...
```

---

## Context Repositories

**Blog:** https://www.letta.com/blog/context-repositories

### Conceptos
1. **Git-backed memory** → Cada cambio es un commit
2. **Local filesystem** → Agente manipula con bash/scripts
3. **Progressive disclosure** → Estructura de carpetas guía navegación
4. **Concurrent work** → Worktrees para sub-agentes paralelos

### Estructura Típica
```
memory/
├── system/           # Siempre cargado
├── active/           # Sesión actual
├── archive/          # Histórico
└── .git/
```

### Memory Skills Built-in
- **Initialization:** Explora codebase y crea memoria inicial
- **Reflection:** Sleep-time consolidation
- **Defragmentation:** Reorganiza y limpia memoria

---

## Comandos Letta Code

| Comando | Descripción |
|---------|-------------|
| `/init` | Inicializa sistema de memoria |
| `/remember [instrucciones]` | Guía memoria activamente |
| `/skill [instrucciones]` | Aprende skill de trayectoria |
| `/connect` | Configura API keys propias |
| `/model` | Cambia modelo |
| `/clear` | Nueva conversación (memoria persiste) |
| `/memfs` | Activa Context Repositories |

---

## Modelos Soportados

- **Anthropic:** Claude Sonnet/Opus 4.5
- **OpenAI:** GPT-5.2, Codex
- **Google:** Gemini 3 Pro
- **Otros:** GLM-4.7, etc.

**Leaderboard:** https://leaderboard.letta.com/

---

## Integración con OpenClaw

### Qué podemos adaptar

| Feature Letta | Equivalente OpenClaw |
|---------------|---------------------|
| Memory Blocks | `context-repo/system/`, `memory/` |
| Context Repositories | `context-repo/` (git-backed) |
| Skills | `.skills/` + SKILL.md |
| Subagents | `sessions_spawn` |
| Background tasks | Cron jobs |
| Skill Learning | Reflexión manual + creación de skills |
| `/remember` | Editar archivos + git commit |

### Diferencias Clave
- Letta tiene **estado persistente en servidor**
- OpenClaw es **stateless por sesión** (salvo nuestro git repo)
- Letta tiene **memory tools** integrados
- Nosotros implementamos **programmatic access** directo

---

## Referencias

- **Docs:** https://docs.letta.com
- **Discord:** https://discord.gg/letta
- **Blog:** https://www.letta.com/blog
- **AgentSkills:** https://agentskills.io
