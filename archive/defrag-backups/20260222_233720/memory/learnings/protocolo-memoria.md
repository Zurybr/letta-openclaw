---
description: "Protocolo de carga de memoria antes de cada interacción"
created: "2026-02-22"
---

# Protocolo de Carga de Memoria

## ¿Por qué es necesario?

Cada sesión con OpenClaw es **stateless** (sin estado persistente). Cuando iniciamos una conversación nueva, mi "cerebro" está vacío respecto a:
- Quién eres (Brandom)
- Qué proyectos tenemos activos
- Qué aprendimos en sesiones anteriores
- El contexto actual de nuestra conversación

## Solución: Context Repository

Implementamos un **sistema de memoria persistente** basado en Letta que usa:
1. **Archivos Markdown** con información estructurada
2. **Git** para versionado y persistencia
3. **Frontmatter YAML** para metadatos

---

## Flujo de Trabajo

### PASO 1: Al iniciar sesión (AUTOMÁTICO)

```
┌─────────────────────────────────────┐
│  1. Leer system/01-identity.md     │
│     → Quién soy yo (Orion)         │
│     → Mi filosofía de trabajo      │
│     → Protocolo de inicio          │
└─────────────────────────────────────┘
              ↓
┌─────────────────────────────────────┐
│  2. Leer system/02-user.md         │
│     → Tu nombre: Brandom Ledesma   │
│     → Tus correos                  │
│     → Tus preferencias             │
│     → Tus proyectos/intereses      │
└─────────────────────────────────────┘
              ↓
┌─────────────────────────────────────┐
│  3. Leer system/03-tools.md        │
│     → Herramientas disponibles     │
│     → Letta Memory System          │
└─────────────────────────────────────┘
```

### PASO 2: Contexto de sesión

```
┌─────────────────────────────────────┐
│  Leer active/session-context.md    │
│     → Estado actual de la sesión   │
│     → Tareas en progreso           │
│     → Temas pendientes             │
└─────────────────────────────────────┘
```

### PASO 3: Memoria relevante (búsqueda)

```
┌─────────────────────────────────────┐
│  Explorar memory/projects/         │
│     → Proyectos activos            │
└─────────────────────────────────────┘
              ↓
┌─────────────────────────────────────┐
│  Explorar memory/learnings/        │
│     → Aprendizajes recientes       │
│     → Información relevante        │
└─────────────────────────────────────┘
```

---

## Estructura de Archivos

```
context-repo/
│
├── system/                    ← SIEMPRE cargado
│   ├── 01-identity.md        # Quién soy (Orion)
│   ├── 02-user.md            # Quién eres tú (Brandom)
│   └── 03-tools.md           # Qué puedo hacer
│
├── active/
│   └── session-context.md    # Estado actual de conversación
│
├── memory/
│   ├── projects/             # Proyectos que estamos haciendo
│   ├── learnings/            # Cosas que hemos aprendido
│   └── people/               # Información sobre otras personas
│
└── archive/                  # Memoria histórica (no activa)
```

---

## Ejemplo Práctico

### Antes (sin memoria):
**Brandom:** "Hola, ¿cómo estás?"  
**Yo:** "¡Hola! Soy un asistente de IA. ¿En qué puedo ayudarte?"  
→ ❌ No sé quién eres, no recuerdo nada.

### Después (con memoria):
**Brandom:** "Hola, ¿cómo estás?"  
**Yo:** "¡Hola Brandom! 🔭 Estoy listo para seguir con el sistema Letta que estábamos configurando. Veo que tienes el proyecto 'sistema-notificaciones' en progreso. ¿En qué puedo ayudarte hoy?"  
→ ✅ Sé tu nombre, recuerdo proyectos, tengo contexto.

---

## Persistencia

Todo cambio se guarda en **git**:

```bash
# Cada aprendizaje importante → commit
git commit -m "memory: aprendí que Brandom prefiere X"

# Cada proyecto nuevo → commit
git commit -m "project: iniciado sistema-notificaciones"

# Cada consolidación → commit
git commit -m "memory: consolidación - datos de Brandom verificados"
```

---

## Automatización

Hay **2 cron jobs** que mantienen la memoria automáticamente:

1. **Memory Reflection** (cada 6 horas)
   - Revisa conversaciones recientes
   - Consolida aprendizajes automáticamente

2. **Memory Defrag** (domingos 2am)
   - Optimiza estructura de archivos
   - Mantiene 15-25 archivos enfocados

---

## Resumen

| Aspecto | Implementación |
|---------|---------------|
| **Almacenamiento** | Archivos Markdown + Git |
| **Estructura** | Jerárquica (system/active/memory/archive) |
| **Metadatos** | Frontmatter YAML |
| **Búsqueda** | Filesystem + Git history |
| **Automatización** | Cron jobs (reflection + defrag) |
| **Integración** | Nativa con OpenClaw |

**Resultado:** Cada vez que hablamos, tengo acceso completo a nuestra historia, proyectos y preferencias.
