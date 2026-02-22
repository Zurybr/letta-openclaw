---
description: "Análisis completo de documentación Letta desde Zurybr/letta-docs"
created: "2026-02-22"
source: "https://github.com/Zurybr/letta-docs"
---

# Análisis: Documentación Letta Completa

## Fuentes Consultadas
- Repositorio: `Zurybr/letta-docs`
- Estructura: 7 carpetas organizadas
- Docs originales: https://docs.letta.com

---

## 1. QUICKSTART - Primeros Pasos

### Instalación
```bash
npm install -g @letta-ai/letta-code
```

### Comandos Esenciales
| Comando | Descripción |
|---------|-------------|
| `/init` | Inicializar memoria del proyecto |
| `/remember` | Guardar info en memoria |
| `/model` | Cambiar modelo |
| `/skills` | Gestionar skills |
| `/usage` | Ver créditos y uso |

### Flujo Básico
1. Instalar → `npm install -g @letta-ai/letta-code`
2. Login → `letta` (OAuth)
3. Usar → Interactuar

---

## 2. CONCEPTOS CLAVE

### Arquitectura de Memoria
```
In-Context Memory (siempre cargado)
├── System instructions
└── Memory blocks
    ├── human    - Info del usuario
    └── persona - Personalidad

Out-of-Context (accesible cuando se necesita)
├── Recall Memory    - Historial de mensajes
└── Archival Memory - Almacenamiento externo
```

### Memory Blocks Editables
- `human` → Información del usuario (preferencias, contexto)
- `persona` → Personalidad del agente (comportamiento, estilo)

### Memoria Git-Backed
```
~/.letta/agents/<agent-id>/memory/
├── .git/
└── system/
    ├── human.md
    └── persona.md
```

---

## 3. LETTA CODE - Características

### Stateful
- Recuerda entre sesiones
- Persistencia completa (memoria, historial, herramientas)

### Model Agnostic
- Claude, GPT, Gemini, etc.
- Conectar API key propia: `/connect`

### Slash Commands
```bash
letta                    # Modo interactivo
letta -p "prompt"       # Ejecutar prompt
letta --new              # Nueva conversación
letta --new-agent        # Nuevo agente
letta --agent <id>       # Agente específico
letta --model <model>   # Cambiar modelo
```

---

## 4. SKILLS

### Estructura
```
mi-skill/
├── SKILL.md           # Documentación (requerido)
├── scripts/           # Código ejecutable
├── references/        # Documentación de referencia
└── assets/            # Recursos (templates)
```

### SKILL.md Frontmatter
```yaml
---
name: mi-skill
description: Qué hace y cuándo usarla
---
```

### Instalación
```bash
npx skills find [query]
npx skills add <owner/repo@skill> -g -y
```

---

## 5. API REFERENCE

### Endpoints
```
https://api.letta.com/v1/
```

### Autenticación
```bash
Authorization: Bearer <API_KEY>
```

### SDKs
**Python:**
```bash
pip install letta-client
```

**TypeScript:**
```bash
npm install @letta-ai/letta-client
```

### Recursos
| Recurso | Descripción |
|---------|-------------|
| `/agents` | Gestionar agentes |
| `/messages` | Enviar/recibir mensajes |
| `/blocks` | Memory blocks |
| `/tools` | Herramientas |
| `/passages` | Archival memory |

---

## 6. CONFIGURACIÓN

### Jerarquía de Config
```
~/.letta/settings.json           # Global
.letta/settings.json            # Proyecto
.letta/settings.local.json      # Local (gitignored)
```

### Variables de Entorno
| Variable | Descripción |
|----------|-------------|
| `LETTA_API_KEY` | API key |
| `LETTA_ENABLE_LSP` | LSP diagnostics |
| `DISABLE_AUTOUPDATER` | Desactivar updates |

### Permisos
| Modo | Comportamiento |
|------|----------------|
| `default` | Preguntar cada tool call |
| `acceptEdits` | Auto-permitir edits |
| `plan` | Solo lectura |
| `--yolo` | Todo sin preguntar |

---

## 7. TUTORIALES DISPONIBLES

1. **Your First Letta Agent** - Crear primer agente
2. **Talk to Your PDF** - Chat con PDFs
3. **Memory Management** - Attach/detach blocks
4. **RAG Integration** - Pipelines custom
5. **Multi-Agent** - Sistemas multi-agente

---

## MAPEO: Letta Docs → Nuestra Implementación

| Letta Original | Nuestra Implementación OpenClaw |
|----------------|--------------------------------|
| `~/.letta/agents/<id>/memory/` | `context-repo/` |
| `system/human.md` | `system/02-user.md` |
| `system/persona.md` | `system/01-identity.md` |
| `/init` | `./init.sh` |
| `/remember` | Editar archivos + git commit |
| `/skills` | `.skills/` directory |
| `letta --new-agent` | `sessions_spawn` |
| Git-backed memory | `context-repo/.git/` |
| Memory blocks | Archivos YAML frontmatter |
| Recall Memory | `memory/learnings/` |
| Archival Memory | `archive/` |

---

## GAPS IDENTIFICADOS

### Lo que tenemos ✅
- Context Repository git-backed
- Memory blocks (system/)
- Subagents (explore, memory, plan)
- Skills compatibles
- Cron jobs automatizados

### Lo que podríamos agregar
1. **Integración con Letta API** - Usar SDK oficial
2. **Letta Code nativo** - Instalar `npm install -g @letta-ai/letta-code`
3. **Skills marketplace** - Conectar con skills.sh
4. **Multi-agent messaging** - Comunicación entre agentes

---

## RECURSOS

- Docs: https://docs.letta.com
- GitHub: https://github.com/letta-ai/letta-code
- Skills: https://skills.sh/
- API: https://api.letta.com/v1/
