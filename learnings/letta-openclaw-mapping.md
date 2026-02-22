---
description: "Mapeo de conceptos Letta → OpenClaw"
last-updated: "2026-02-22"
confidence: 0.95
---

# Letta → OpenClaw: Mapping Guide

## Propósito
Este documento mapea cada concepto de Letta a su equivalente en nuestro setup de OpenClaw.

---

## Core Concepts

| Concepto Letta | Implementación OpenClaw | Estado |
|----------------|------------------------|--------|
| **Memory Blocks** | Archivos en `context-repo/system/` | ✅ Implementado |
| **Context Repositories** | `context-repo/` git-backed | ✅ Implementado |
| **Skills** | Directorio `.skills/` con `SKILL.md` | ✅ Implementado |
| **Subagents** | `sessions_spawn` | ✅ Nativo |
| **Background Tasks** | Cron jobs con `cron` tool | ✅ Nativo |
| **Agent State** | Git commits en `context-repo/` | ✅ Implementado |

---

## Memory System

### Letta: Memory Blocks
```python
memory_blocks=[
    {"label": "human", "value": "Name: Brandom..."},
    {"label": "persona", "value": "I am Orion..."}
]
```

### OpenClaw: Files in context-repo/system/
```
context-repo/system/
├── 01-identity.md    ← persona
├── 02-user.md        ← human
└── 03-tools.md       ← capabilities
```

**Ventaja:** Más legible, editable por humanos, git-tracked.

---

## Skills

### Letta: AgentSkills
- Ubicaciones: `.skills/`, `~/.letta/skills/`
- Formato: Directorio con `SKILL.md`
- Estándar: https://agentskills.io

### OpenClaw: Compatible
```
.skills/
├── memory-management/
│   └── SKILL.md
└── [future-skills]/
    └── SKILL.md
```

**Nota:** OpenClaw no auto-detecta skills todavía, pero la estructura es compatible.

---

## Subagents

### Letta
```
explore, general-purpose, history-analyzer, 
memory, plan, recall, reflection
```

Lanzados vía tool call. Pueden ser background o blocking.

### OpenClaw
```
sessions_spawn(task="...", agentId="...")
```

**Equivalente directo.** Podemos crear "agentes especializados" simulando los subagents de Letta.

**Ejemplo de subagent "explore":**
```javascript
// Spawn subagent para explorar codebase
sessions_spawn({
  task: "Explora el codebase y encuentra todos los archivos relacionados con autenticación."
})
```

---

## Context Repositories

### Letta
- Git-backed memory filesystem
- Progressive disclosure via estructura de carpetas
- Memory agents trabajan en worktrees paralelos
- Commits automáticos con mensajes descriptivos

### OpenClaw Implementation
```
context-repo/
├── system/         ← Siempre cargado
├── active/         ← Contexto sesión actual
├── memory/         ← Memoria curada
├── archive/        ← Histórico
├── temp/           ← Scratchpad
└── scripts/        ← Utilidades
```

**Scripts implementados:**
- `new-project.sh` → Crear proyecto nuevo
- `memory-commit.sh` → Commit con prefijo `memory:`

---

## Memory Skills (Letta)

| Skill Letta | Equivalente OpenClaw |
|-------------|---------------------|
| **Initialization** | Script de bootstrap al primer uso |
| **Reflection** | Cron job que revisa `memory/` y crea commits |
| **Defragmentation** | Script periódico que reorganiza archivos |

---

## Comandos Letta Code → OpenClaw

| Comando Letta | Equivalente OpenClaw |
|---------------|---------------------|
| `/init` | Crear estructura context-repo inicial |
| `/remember` | Editar archivo + `memory-commit.sh` |
| `/skill` | Crear directorio en `.skills/` |
| `/clear` | Nueva sesión (OpenClaw es stateless) |
| `/memfs` | Ya implementado en estructura |

---

## Diferencias Arquitectónicas

| Aspecto | Letta | OpenClaw |
|---------|-------|----------|
| **Persistencia** | Servidor Letta API | Git repo local |
| **State** | Stateful nativo | Stateless + git |
| **Memory Tools** | `memory()` tool integrado | Acceso directo a archivos |
| **Subagents** | Procesos hijo | Sessions aisladas |
| **Modelos** | Agnóstico (cualquier API) | Kimi default, configurable |

---

## Ventajas de Nuestra Implementación

1. **No dependencia de API externa** → Todo local
2. **Git nativo** → Versionado completo
3. **Editable por humanos** → Archivos markdown puros
4. **Compatible AgentSkills** → Skills portables
5. **OpenClaw tools** → Acceso a browser, messaging, etc.

---

## Próximos Pasos

- [ ] Implementar auto-detection de skills
- [ ] Crear subagent templates (explore, memory, plan)
- [ ] Configurar cron para reflection automática
- [ ] Script de defragmentation
