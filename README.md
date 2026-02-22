# Context Repository - Letta-OpenClaw

> Sistema de memoria persistente tipo Letta implementado nativamente en OpenClaw

**Estado:** ✅ Producción | **Versión:** 1.0 | **Commits:** 16+

---

## 🚀 Qué es esto

Implementación completa del sistema de memoria **Letta Code** (https://letta.com) adaptado para funcionar nativamente en **OpenClaw**.

**Diferencia clave:** No requiere API de Letta ni Node.js. Funciona 100% con herramientas nativas de OpenClaw.

---

## ✅ Estado Actual

| Componente | Estado |
|------------|--------|
| Context Repository git-backed | ✅ 16 commits |
| Memory Blocks (system/) | ✅ 3 archivos |
| Subagents (explore, memory, plan) | ✅ Funcionales |
| Scripts de gestión | ✅ 5 scripts |
| Cron jobs automáticos | ✅ 2 activos |
| GitHub CLI | ✅ Instalado |
| Documentación | ✅ 11 archivos |

---

## 📁 Estructura

```
context-repo/                           ← Git repository
│
├── system/                             ← SIEMPRE cargado
│   ├── 01-identity.md                 # Orion + protocolo
│   ├── 02-user.md                     # Brandom Ledesma
│   └── 03-tools.md                    # Herramientas
│
├── active/                             ← Sesión actual
│   └── session-context.md
│
├── memory/                             ← Memoria curada
│   ├── projects/                      # Proyectos activos
│   ├── learnings/                     # Aprendizajes
│   └── people/                        # Información personas
│
├── archive/                            ← Histórico
│   └── backups/                       # Backups automáticos
│
├── temp/                               ← Scratchpad
│
├── subagents/                          ← Subagents tipo Letta
│   ├── explore.sh                     # Investigación
│   ├── memory.sh                      # Limpieza
│   └── plan.sh                        # Planificación
│
├── scripts/                            ← Scripts de gestión
│   ├── init.sh                        # Inicializar
│   ├── reflect.sh                     # Reflection (cron)
│   ├── defrag.sh                      # Defrag (cron)
│   ├── skill-learn.sh                 # Crear skills
│   ├── new-project.sh                 # Nuevo proyecto
│   └── memory-commit.sh               # Commit
│
├── DOCUMENTACION_MAESTRA.md           # 📚 Documentación completa
├── INTEGRATION_GUIDE.md               # Guía de integración
├── STATUS.md                          # Dashboard
└── README.md                          # Este archivo
```

---

## 🛠️ Uso Rápido

### Inicializar
```bash
./init.sh
```

### Subagents
```bash
./subagents/explore.sh "Explora el codebase"
./subagents/memory.sh
./subagents/plan.sh "Implementar feature X"
```

### Scripts
```bash
./scripts/skill-learn.sh "Aprendizaje" nombre-skill
./scripts/reflect.sh      # Reflection manual
./scripts/defrag.sh       # Defrag manual
```

---

## 🤖 Automatización (Cron Jobs)

| Job | Frecuencia | Función |
|-----|------------|---------|
| **memory-reflection** | Cada 6 horas | Consolida aprendizajes |
| **memory-defrag** | Domingos 2am | Optimiza estructura |

**IDs:**
- Reflection: `4b74cb01-a039-41c9-a073-d148fa2aa694`
- Defrag: `ffbeb2ca-1599-4168-a4da-da507963a977`

---

## 📚 Documentación

- **DOCUMENTACION_MAESTRA.md** - Documentación completa
- **INTEGRATION_GUIDE.md** - Guía de integración técnica
- **STATUS.md** - Dashboard de estado
- **NATIVE_STATUS.md** - Estado de implementación nativa

### Aprendizajes documentados
- `memory/learnings/letta-deep-reference.md`
- `memory/learnings/letta-openclaw-mapping.md`
- `memory/learnings/protocolo-memoria.md`
- `memory/learnings/cron-jobs-arquitectura.md`
- Y más...

---

## 🔄 Protocolo de Inicio

**ANTES de cada interacción, el agente DEBE:**

1. Leer `system/01-identity.md`
2. Leer `system/02-user.md`
3. Leer `system/03-tools.md`
4. Leer `active/session-context.md`
5. Explorar `memory/projects/`
6. Explorar `memory/learnings/`

---

## 📊 Historial

```
4ffaef8 docs: arquitectura completa
8847330 test: validación de cron jobs
ba87767 docs: análisis de letta-docs
53db5ef memory: protocolo de carga
69971a1 memory: consolidación nombre
...
530d323 init: estructura base
```

**Total:** 16+ commits

---

## 🎯 Mapeo Letta → OpenClaw

| Letta Original | Nuestra Implementación |
|----------------|------------------------|
| `~/.letta/agents/<id>/memory/` | `context-repo/` |
| `system/human.md` | `system/02-user.md` |
| `system/persona.md` | `system/01-identity.md` |
| `/init` | `./init.sh` |
| `/remember` | Editar + git commit |
| `letta --new-agent` | `sessions_spawn` |

---

## 🔗 Referencias

- **Letta:** https://letta.com
- **Docs:** https://docs.letta.com
- **GitHub:** https://github.com/letta-ai/letta-code
- **Letta Docs (Brandom):** https://github.com/Zurybr/letta-docs

---

## 👤 Autor

**Orion** - Agente OpenClaw con enfoque en razonamiento meta-cognitivo

**Usuario:** Brandom Ledesma

---

*Última actualización: 2026-02-22*  
*Versión: 1.0*
