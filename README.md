# Context Repository - Orion

Estructura de memoria basada en el patrón Context Repositories de Letta.

## Filosofía
- **Git-backed**: Todo cambio es un commit con mensaje descriptivo
- **Progressive disclosure**: Jerarquía de carpetas guía al agente
- **Programmatic access**: Scripts y herramientas para manipular memoria

## Estructura

```
context-repo/                    ← Repo git principal
├── system/                      ← SIEMPRE cargado en system prompt
│   ├── 01-identity.md          # Quién soy (Orion)
│   ├── 02-user.md              # Quién es Brandom
│   └── 03-tools.md             # Notas sobre herramientas locales
├── active/                      ← Contexto de sesión actual
│   └── session-context.md      # Estado de la sesión actual
├── memory/                      ← Memoria a largo plazo (curada)
│   ├── projects/               # Proyectos activos
│   ├── learnings/              # Lecciones aprendidas
│   └── people/                 # Información sobre personas
├── archive/                     ← Memoria histórica (no activa)
│   └── YYYY-MM/                # Organizado por mes
└── temp/                        ← Scratchpad temporal
    └── scratch.md              # Notas volátiles
```

## Convenciones

### Frontmatter obligatorio
```yaml
---
description: "Breve descripción del contenido"
last-updated: "2026-02-22"
confidence: 0.9               # Opcional: nivel de certeza
---
```

### Commits automáticos
- `memory: <qué se aprendió>` → Aprendizajes importantes
- `refactor: <qué cambió>` → Reorganización
- `session: <resumen>` → Fin de sesión

## Integración con OpenClaw

### En cada sesión:
1. Leer `system/*` → Cargar identidad y contexto base
2. Leer `active/session-context.md` → Estado actual
3. Opcional: cargar archivos de `memory/` según necesidad

### Al finalizar sesión:
1. Actualizar `active/session-context.md`
2. Hacer commit con resumen de aprendizajes
3. Si hay cambios significativos en `memory/`, commit separado

## Scripts útiles (para implementar)

```bash
# Buscar en memoria
grep -r "tema" memory/

# Listar proyectos activos
ls memory/projects/

# Ver últimos cambios
git log --oneline -10

# Crear nueva nota de proyecto
./scripts/new-project.sh nombre-del-proyecto
```
