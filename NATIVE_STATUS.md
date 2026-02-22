---
description: "Estado de implementación nativa de Letta en OpenClaw"
last-updated: "2026-02-22"
---

# Letta-OpenClaw Native Implementation

## Estado: ✅ COMPLETO

### Componentes Nativos

#### 1. Skill Nativo OpenClaw
**Ubicación:** `/opt/openclaw/app/skills/letta-memory/` (después de instalar)

**Archivos:**
- `SKILL.md` - Definición del skill con triggers automáticos
- `scripts/init.sh` - Inicialización
- `scripts/explore.sh` - Subagent explore
- `scripts/memory.sh` - Subagent memory
- `scripts/plan.sh` - Subagent plan
- `scripts/skill-learn.sh` - Skill learning

#### 2. Context Repository Git-Backed
**Ubicación:** `/data/workspace/context-repo/`

**Estructura:**
```
context-repo/
├── system/              ← Siempre cargado
├── active/              ← Sesión actual
├── memory/              ← Proyectos, learnings, people
├── archive/             ← Histórico
├── temp/                ← Scratchpad
├── subagents/           ← Subagents del usuario
├── scripts/             ← Scripts de gestión
└── .git/                ← Versionado
```

#### 3. Cron Jobs Configurados
**Reflection:** Cada 6 horas (ID: 4b74cb01-a039-41c9-a073-d148fa2aa694)  
**Defrag:** Domingos 2am (ID: ffbeb2ca-1599-4168-a4da-da507963a977)

#### 4. Skills del Usuario
**Ubicación:** `/data/workspace/.skills/`

---

## Instalación

### Método 1: Instalación Nativa (Recomendado)
```bash
cd /data/workspace
sudo ./install-native.sh
```

Esto instala el skill en `/opt/openclaw/app/skills/letta-memory/`

### Método 2: Uso Directo
El skill ya funciona desde el workspace:
```bash
./context-repo/init.sh
```

---

## Uso

### Inicializar
```bash
./context-repo/init.sh
```

### Subagents
```bash
./context-repo/subagents/explore.sh "Explora el codebase"
./context-repo/subagents/memory.sh
./context-repo/subagents/plan.sh "Implementar feature X"
```

### Skill Learning
```bash
./context-repo/scripts/skill-learn.sh "Aprendizaje" nombre-skill
```

---

## Integración con OpenClaw

| Feature Letta | Implementación OpenClaw |
|---------------|-------------------------|
| Memory Blocks | `context-repo/system/*.md` |
| Context Repositories | `context-repo/` git-backed |
| Skills | `.skills/` + skill nativo |
| Subagents | `sessions_spawn` + scripts nativos |
| Reflection | Cron job automático |
| Defragmentation | Cron job semanal |

---

## Triggers Automáticos (Skill Nativo)

El skill `letta-memory` se activa cuando detectas:
- "memoria", "contexto", "recordar"
- "persistir", "aprendizaje"
- "Letta", "subagent"
- "explorar codebase"

---

## Commits Recientes
```
native: skill letta-memory listo para instalación nativa
status: sistema Letta-OpenClaw completamente funcional
feat: implementación completa de Letta
memory: integración completa de Letta
```

---

*Sistema nativo implementado: 2026-02-22*
