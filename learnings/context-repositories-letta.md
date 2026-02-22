---
description: "Investigación sobre Context Repositories de Letta"
last-updated: "2026-02-22"
confidence: 0.85
---

# Context Repositories (Letta)

## Fuente
https://www.letta.com/blog/context-repositories

## Resumen
Sistema de memoria rebuild para Letta Code basado en:
- Programmatic context management
- Git-based versioning

## Conceptos Clave

### 1. Virtual Memory as Local Filesystem
- Agentes tienen copia local de su memoria
- Pueden usar bash/scripts para manipular archivos
- Sincronización automática con el servidor

### 2. Progressive Memory Disclosure
- Estructura de carpetas visible en system prompt
- Archivos con frontmatter (descripción)
- Directorio `system/` = siempre cargado
- Agentes pueden mover archivos para controlar qué se carga

### 3. Memory Agents & Swarms
- Múltiples sub-agentes pueden trabajar en paralelo
- Cada uno en su propio git worktree
- Merge de cambios vía git conflict resolution

### 4. Memory Skills Built-in
- **Initialization:** Explora codebase y crea memoria inicial
- **Reflection:** Proceso "sleep-time" que persiste aprendizajes
- **Defragmentation:** Reorganiza archivos, mergea duplicados

## Patrones Aplicables a OpenClaw

| Patrón Letta | Equivalente OpenClaw |
|--------------|---------------------|
| Context Repository | `context-repo/` + git |
| system/ directory | `context-repo/system/` |
| Memory reflection | Cron job con sessions_spawn |
| Defragmentation | Script manual o periódico |
| Worktrees para sub-agentes | Sessions aisladas + git merge |

## Recursos Relacionados
- https://www.letta.com/blog/continual-learning (learning in token space)
- https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents
