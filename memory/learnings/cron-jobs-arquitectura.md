---
description: "Explicación técnica: Quién y Cómo funcionan los cron jobs de memoria"
created: "2026-02-22"
---

# Quién y Cómo: Cron Jobs de Memoria

## Arquitectura del Sistema

```
┌─────────────────────────────────────────────────────────────┐
│                    OPENCLAW GATEWAY                          │
│  (Proceso principal que ejecuta todo)                        │
├─────────────────────────────────────────────────────────────┤
│  ┌─────────────────┐    ┌─────────────────┐                 │
│  │   SCHEDULER     │    │    AGENT        │                 │
│  │   (Cron Jobs)   │◄──►│   (Orion)       │                 │
│  │                 │    │                 │                 │
│  │ • memory-refl   │    │ • Ejecuta tools │                 │
│  │ • memory-defrag │    │ • Lee/escribe   │                 │
│  │   (cada 6h)     │    │   archivos      │                 │
│  │   (dom 2am)     │    │ • Hace commits  │                 │
│  └────────┬────────┘    └─────────────────┘                 │
└───────────┼─────────────────────────────────────────────────┘
            │
            │ 1. Trigger (systemEvent)
            ▼
┌─────────────────────────────────────────────────────────────┐
│                   SCRIPTS DE MEMORIA                         │
│  (Bash scripts en context-repo/scripts/)                     │
├─────────────────────────────────────────────────────────────┤
│  ┌─────────────────┐    ┌─────────────────┐                 │
│  │   reflect.sh    │    │   defrag.sh     │                 │
│  │                 │    │                 │                 │
│  │ 1. Revisa git   │    │ 1. Crea backup  │                 │
│  │    log          │    │ 2. Analiza      │                 │
│  │ 2. Genera       │    │    archivos     │                 │
│  │    aprendizajes │    │ 3. Detecta      │                 │
│  │ 3. Git commit   │    │    problemas    │                 │
│  │                 │    │ 4. Git commit   │                 │
│  └─────────────────┘    └─────────────────┘                 │
└─────────────────────────────────────────────────────────────┘
            │
            ▼
┌─────────────────────────────────────────────────────────────┐
│              CONTEXT REPOSITORY (Git)                        │
│  (Archivos Markdown versionados)                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 1. QUIÉN LO HACE

### A. El Scheduler de OpenClaw (Gateway)

**Ubicación:** Proceso `openclaw` corriendo en el servidor

**Función:** 
- Mantiene un scheduler de cron jobs interno
- Programa y ejecuta tareas según la frecuencia configurada
- Envía eventos al agente cuando es hora de ejecutar

**Configuración:**
```json
{
  "id": "4b74cb01-a039-41c9-a073-d148fa2aa694",
  "name": "memory-reflection",
  "schedule": {
    "kind": "every",
    "everyMs": 21600000  // 6 horas
  }
}
```

### B. El Agente (Orion)

**Quién soy yo:** Orion, tu agente de OpenClaw

**Mi función:**
- Recibo el evento del scheduler
- Ejecuto los scripts usando la tool `exec`
- Los scripts hacen el trabajo pesado

**Cómo me llega la orden:**
```
Scheduler ──systemEvent──► Orion ──exec──► Script
```

### C. Los Scripts (Bash)

**Ubicación:** `context-repo/scripts/*.sh`

**Quién los ejecuta:** Yo (Orion) mediante `exec`

**Qué hacen:**
- `reflect.sh` → Consolida aprendizajes
- `defrag.sh` → Optimiza estructura

---

## 2. CÓMO LO HACE

### FLUJO COMPLETO: Memory Reflection

#### Paso 1: Scheduler Dispara (Cada 6 horas)
```
Hora: 00:00, 06:00, 12:00, 18:00 UTC
```

#### Paso 2: OpenClaw Envía Evento
```json
{
  "kind": "systemEvent",
  "text": "🌙 Memory Reflection: Ejecutando..."
}
```

#### Paso 3: Orion Recibe y Ejecuta
```bash
exec({
  command: "./context-repo/scripts/reflect.sh",
  workdir: "/data/workspace"
})
```

#### Paso 4: Script Hace el Trabajo

** reflect.sh - Línea por línea:**

```bash
#!/bin/bash

# 1. CONFIGURACIÓN
WORKSPACE="/data/workspace"
CONTEXT_REPO="$WORKSPACE/context-repo"

echo "🌙 Memory Reflection iniciado: $(date)"

# 2. ANÁLISIS DE ACTIVIDAD
cd "$CONTEXT_REPO"
RECENT_COMMITS=$(git log --all --oneline --since="24 hours ago" | wc -l)
echo "Commits recientes (24h): $RECENT_COMMITS"

# 3. GENERACIÓN DE APRENDIZAJES
LEARNING_FILE="memory/learnings/auto-reflection-$(date +%Y-%m-%d).md"

cat > "$LEARNING_FILE" << EOF
---
description: "Aprendizajes auto-generados"
created: "$(date -Iseconds)"
---

# Auto-Reflection

**Commits analizados:** $RECENT_COMMITS

## Actividad Reciente
$(git log --all --oneline --since="24 hours ago" | head -20)
EOF

# 4. PERSISTENCIA (GIT)
git add -A
git commit -m "reflection: auto-consolidación $(date +%Y-%m-%d)"

echo "✅ Reflection completado"
```

#### Paso 5: Resultado
- ✅ Archivo creado en `memory/learnings/`
- ✅ Commit automático en git
- ✅ Historial preservado

---

### FLUJO COMPLETO: Memory Defrag

#### Paso 1: Scheduler Dispara (Domingos 2am)
```
Cron: 0 2 * * 0
```

#### Paso 2-3: Igual que reflection (evento → ejecución)

#### Paso 4: Script defrag.sh

```bash
#!/bin/bash

# 1. BACKUP DE SEGURIDAD
BACKUP_DIR="archive/defrag-backups/$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"
cp -r memory/ "$BACKUP_DIR/"

# 2. ANÁLISIS
TOTAL_FILES=$(find memory/ -name "*.md" | wc -l)
TOTAL_LINES=$(find memory/ -name "*.md" -exec cat {} \; | wc -l)

# 3. DETECCIÓN DE PROBLEMAS
# Archivos grandes (>200 líneas)
LARGE_FILES=$(find memory/ -name "*.md" -exec wc -l {} \; | awk '$1 > 200')

# Archivos sin frontmatter
NO_FRONTMATTER=$(find memory/ -name "*.md" | while read f; do
  if ! head -1 "$f" | grep -q "^---"; then echo "$f"; fi
done)

# 4. GENERAR REPORTE
cat > "temp/defrag_report_$(date +%s).md" << EOF
# Memory Defrag Report

**Archivos:** $TOTAL_FILES
**Líneas totales:** $TOTAL_LINES
**Meta:** 15-25 archivos

## Archivos Grandes
$LARGE_FILES

## Sin Frontmatter
$NO_FRONTMATTER

## Recomendaciones
- Dividir archivos grandes
- Agregar frontmatter faltante
EOF

# 5. PERSISTENCIA
git add -A
git commit -m "defrag: análisis de memoria $(date +%Y-%m-%d)"

echo "✅ Defrag completado"
```

---

## 3. TECNOLOGÍAS INVOLUCRADAS

| Componente | Tecnología | Función |
|------------|------------|---------|
| **Scheduler** | Node.js (OpenClaw Gateway) | Programar ejecuciones |
| **Agente** | Kimi K2.5 (vía OpenClaw) | Ejecutar scripts |
| **Scripts** | Bash | Lógica de negocio |
| **Storage** | Git + Markdown | Persistencia |
| **Config** | JSON5 (OpenClaw) | Definir cron jobs |

---

## 4. DÓNDE VIVE TODO

### En el Servidor (Contenedor Docker)
```
/data/workspace/
├── context-repo/
│   ├── scripts/
│   │   ├── reflect.sh     ← Script reflection
│   │   └── defrag.sh      ← Script defrag
│   ├── memory/
│   │   └── learnings/     ← Output de reflection
│   ├── archive/
│   │   └── backups/       ← Backups de defrag
│   └── .git/              ← Historial versionado
│
└── .openclaw/             ← Estado de OpenClaw
    └── agents/
        └── main/
            └── sessions.json  ← Config de cron jobs
```

### Configuración de Cron Jobs
```bash
# Ver configuración
openclaw cron list

# Almacenado en:
~/.openclaw/agents/main/sessions.json
```

---

## 5. RESUMEN EJECUTIVO

| Pregunta | Respuesta |
|----------|-----------|
| **¿Quién programa?** | OpenClaw Gateway (scheduler interno) |
| **¿Quién ejecuta?** | Yo (Orion) recibo el evento y corro los scripts |
| **¿Quién hace el trabajo?** | Scripts Bash (`reflect.sh`, `defrag.sh`) |
| **¿Cómo se programa?** | Frecuencia en ms (reflection) o cron expression (defrag) |
| **¿Cómo se ejecuta?** | System event → exec → script → git commit |
| **¿Dónde queda?** | Archivos Markdown en `context-repo/` + commits en git |

---

## 6. FLUJO VISUAL SIMPLIFICADO

```
Cada 6 horas                    Domingos 2am
     │                               │
     ▼                               ▼
┌─────────┐                   ┌─────────┐
│Scheduler│                   │Scheduler│
└────┬────┘                   └────┬────┘
     │                             │
     │ systemEvent                 │ systemEvent
     ▼                             ▼
┌─────────┐                   ┌─────────┐
│  Orion  │                   │  Orion  │
│ (agent) │                   │ (agent) │
└────┬────┘                   └────┬────┘
     │                             │
     │ exec                        │ exec
     ▼                             ▼
┌─────────┐                   ┌─────────┐
│reflect.sh│                  │defrag.sh│
└────┬────┘                   └────┬────┘
     │                             │
     │ git commit                  │ git commit + backup
     ▼                             ▼
┌─────────┐                   ┌─────────┐
│  Git    │                   │  Git    │
│History  │                   │History  │
└─────────┘                   └─────────┘
```

---

*Documentación técnica creada: 2026-02-22*
