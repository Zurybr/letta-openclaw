---
description: "Notas sobre herramientas, Letta, y configuración local"
last-updated: "2026-02-22"
---

# Herramientas Locales

## Contexto del Entorno
- **Runtime:** OpenClaw
- **Workspace:** /data/workspace
- **Modelo default:** kimi-coding/k2p5

## Estructura de Archivos

```
/data/workspace/
├── context-repo/          ← Context Repository (git-backed, estilo Letta)
├── memory/                ← Logs diarios (YYYY-MM-DD.md)
├── .skills/               ← Skills compatibles con AgentSkills
├── IDENTITY.md            ← Copia de system/01-identity.md
├── USER.md                ← Copia de system/02-user.md
└── TOOLS.md               ← Notas específicas de herramientas
```

## Herramientas Disponibles

### Core
- `read` - Leer archivos
- `write` - Crear/sobrescribir archivos
- `edit` - Ediciones precisas
- `exec` - Comandos shell

### Memoria
- `memory_search` - Búsqueda semántica en MEMORY.md
- `memory_get` - Leer fragmentos específicos

### Agentes (Subagents tipo Letta)
- `sessions_spawn` - Crear sub-agentes (similar a subagents de Letta)
- `sessions_list` - Listar sesiones
- `sessions_send` - Enviar mensajes a otras sesiones

### Web
- `web_fetch` - Extraer contenido de URLs
- `web_search` - Requiere API key de Brave

### Browser
- `browser` - Control de navegador

### Mensajería
- `message` - Enviar mensajes a canales

## Referencia: Letta

**Repositorios:**
- Core: https://github.com/letta-ai/letta
- CLI: https://github.com/letta-ai/letta-code
- Docs: https://docs.letta.com

**Conceptos clave aplicables:**
- **Memory Blocks** → Nuestros archivos en `context-repo/system/`
- **Context Repositories** → Nuestro `context-repo/` git-backed
- **Skills** → Crear en `.skills/` con `SKILL.md`
- **Subagents** → Usar `sessions_spawn`
- **Skill Learning** → Reflexión + creación manual de skills

## Configuración Pendiente
- [ ] API key para web_search (Brave)
- [ ] Explorar crear skills en `.skills/`