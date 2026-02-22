---
description: "Guía de integración de Context Repositories en OpenClaw"
last-updated: "2026-02-22"
confidence: 0.9
---

# Integración: Context Repositories en OpenClaw

## Resumen Ejecutivo

Implementamos el patrón **Context Repositories** de Letta en nuestro workspace de OpenClaw. Esto transforma la memoria del agente en un sistema git-backed con progressive disclosure.

---

## ¿Qué es Context Repositories?

**Fuente:** https://www.letta.com/blog/context-repositories

Es una arquitectura de memoria donde:
1. La memoria vive en archivos locales (filesystem)
2. Cada cambio es versionado con git
3. La estructura de carpetas guía el "progressive disclosure"
4. Los agentes pueden manipular memoria programáticamente

---

## Nuestra Implementación

### Estructura de Carpetas

```
context-repo/                    ← Repo git
├── README.md                    # Documentación del sistema
│
├── system/                      ← SIEMPRE en system prompt
│   ├── 01-identity.md          # Orion - quién soy
│   ├── 02-user.md              # Brandom - quién es el usuario
│   └── 03-tools.md             # Herramientas disponibles
│
├── active/                      ← Contexto de sesión actual
│   └── session-context.md      # Estado de esta sesión
│
├── memory/                      ← Memoria curada (largo plazo)
│   ├── projects/               # Proyectos activos
│   ├── learnings/              # Lecciones aprendidas
│   └── people/                 # Información sobre personas
│
├── archive/                     ← Memoria histórica
│   └── YYYY-MM/                # Organizado por mes
│
├── temp/                        ← Scratchpad volátil
│   └── scratch.md              # Notas temporales
│
└── scripts/                     # Utilidades
    ├── new-project.sh          # Crear nuevo proyecto
    └── memory-commit.sh        # Commit con prefijo
```

### Convenciones

#### Frontmatter (encabezado YAML)
Cada archivo de memoria debe incluir:

```yaml
---
description: "Breve descripción del contenido"
last-updated: "2026-02-22"
confidence: 0.85              # Opcional: nivel de certeza (0.0-1.0)
---
```

#### Commits de Memoria
Usar prefijos descriptivos:
- `memory: <aprendizaje>` → Nueva información aprendida
- `refactor: <cambio>` → Reorganización de archivos
- `session: <resumen>` → Fin de sesión
- `project: <proyecto>` → Cambios en proyecto específico

---

## Scripts Disponibles

### Crear nuevo proyecto
```bash
./context-repo/scripts/new-project.sh nombre-del-proyecto
```

### Hacer commit de memoria
```bash
./context-repo/scripts/memory-commit.sh "aprendí sobre embeddings"
```

---

## Flujo de Trabajo

### Al iniciar sesión:
1. Leer `system/*.md` → Carga identidad y contexto base
2. Leer `active/session-context.md` → Estado actual
3. Opcional: cargar archivos de `memory/` según el tema

### Durante la sesión:
1. Usar `temp/scratch.md` para notas rápidas
2. Actualizar `active/session-context.md` con progreso
3. Crear archivos en `memory/` para información permanente

### Al finalizar sesión:
1. Actualizar `active/session-context.md` con aprendizajes
2. Hacer commit: `./scripts/memory-commit.sh "resumen de sesión"`
3. Si hay cambios importantes en `memory/`, commit separado

---

## Patrones Avanzados (Futuro)

### 1. Memory Reflection (Sleep-time)
Implementar un cron job que:
- Revise las conversaciones recientes
- Identifique aprendizajes importantes
- Cree commits automáticos en `memory/learnings/`

```bash
# Ejemplo de cron job
0 */6 * * * cd /data/workspace/context-repo && ./scripts/reflect.sh
```

### 2. Defragmentation
Script periódico que:
- Haga backup de `memory/`
- Mergee archivos duplicados
- Reestructure jerarquía (meta: 15-25 archivos enfocados)
- Haga commit con los cambios

### 3. Multi-agent Memory
Usar `sessions_spawn` para:
- Procesar múltiples aspectos de un tema en paralelo
- Cada sub-agente trabaja en su rama git
- Merge final con resolución de conflictos

---

## Comparación con OpenClaw Nativo

| Feature | OpenClaw Nativo | Context Repositories |
|---------|-----------------|---------------------|
| Memoria diaria | `memory/YYYY-MM-DD.md` | `context-repo/memory/` |
| Memoria curada | `MEMORY.md` | `context-repo/memory/` + git |
| Versionado | Manual | Git automático |
| Progressive disclosure | ❌ No | ✅ Estructura de carpetas |
| Manipulación programática | Limitada | Total (bash/scripts) |
| Sub-agentes concurrentes | Sessions | Git worktrees |

---

## Estado Actual

**✅ Completado:**
- Estructura base del repositorio
- Migración de IDENTITY.md y USER.md
- Scripts de utilidad básicos
- Primer commit inicial

**🔄 Próximo:**
- Probar workflow con proyecto real
- Configurar memory reflection automático
- Implementar defragmentation

---

## Referencias

1. [Context Repositories - Letta Blog](https://www.letta.com/blog/context-repositories)
2. [Continual Learning in Token Space - Letta](https://www.letta.com/blog/continual-learning)
3. [Effective Context Engineering - Anthropic](https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents)
