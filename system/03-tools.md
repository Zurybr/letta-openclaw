---
description: "Notas sobre herramientas y configuración local"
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
├── context-repo/          ← Este repositorio (git-backed memory)
├── memory/                ← Logs diarios (YYYY-MM-DD.md)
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

### Agentes
- `sessions_spawn` - Crear sub-agentes
- `sessions_list` - Listar sesiones
- `sessions_send` - Enviar mensajes a otras sesiones

### Web
- `web_fetch` - Extraer contenido de URLs
- `web_search` - Requiere API key de Brave

### Browser
- `browser` - Control de navegador

### Mensajería
- `message` - Enviar mensajes a canales

## Configuración Pendiente
- [ ] API key para web_search (Brave)
