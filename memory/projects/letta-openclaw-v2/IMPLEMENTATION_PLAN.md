---
description: "Plan de implementación completo basado en documentación oficial de Letta"
created: "2026-02-22"
---

# Plan de Implementación: Letta-OpenClaw V2

Basado en análisis de `Zurybr/letta-docs` y documentación oficial.

---

## FASE 1: Core Letta Code (Instalación Nativa)

### 1.1 Instalar Letta Code CLI
```bash
npm install -g @letta-ai/letta-code
```

**Verificación:**
```bash
letta --version
```

### 1.2 Configurar Letta Code
```bash
letta
# OAuth login automático
# ó
export LETTA_API_KEY=tu-api-key
```

### 1.3 Conectar API Keys Propias
```bash
letta
/connect
# Configurar OpenAI, Anthropic, etc.
```

**Estado:** ⏳ Pendiente (requiere Node.js y npm)

---

## FASE 2: Integración API Letta

### 2.1 Instalar SDK Python
```bash
pip install letta-client
```

### 2.2 Crear Script de Integración
```python
# scripts/letta-api-client.py
from letta_client import Letta
import os

client = Letta(api_key=os.getenv("LETTA_API_KEY"))

# Crear agente con nuestra memoria
agent = client.agents.create(
    model="openai/gpt-4",
    memory_blocks=[
        {
            "label": "human",
            "value": open("context-repo/system/02-user.md").read()
        },
        {
            "label": "persona", 
            "value": open("context-repo/system/01-identity.md").read()
        }
    ]
)

print(f"Agente creado: {agent.id}")
```

### 2.3 Sincronización Memoria
- Subir `context-repo/` a Letta API
- Sync bidireccional
- Backup automático

**Estado:** ⏳ Pendiente

---

## FASE 3: Skills Marketplace

### 3.1 Conectar con skills.sh
```bash
npx skills find memory
npx skills add letta-ai/skills/memory -g -y
```

### 3.2 Publicar Nuestras Skills
```bash
# Crear repo Zurybr/openclaw-letta-skills
# Subir skills:
# - memory-management
# - cron-automation
# - context-repository
```

### 3.3 Instalación Automática
```bash
# init.sh mejorado
npx skills add Zurybr/openclaw-letta-skills/context-repo -g -y
```

**Estado:** ⏳ Pendiente

---

## FASE 4: Multi-Agent System

### 4.1 Agente Especializado: Explorer
```python
# Agente dedicado a explorar código
explorer = client.agents.create(
    name="explorer",
    model="anthropic/claude-haiku",
    tools=["read", "glob", "grep"]
)
```

### 4.2 Agente Especializado: Memory Keeper
```python
# Agente dedicado a gestionar memoria
memory_keeper = client.agents.create(
    name="memory-keeper",
    model="anthropic/claude-sonnet",
    system="Eres un experto en organización de memoria..."
)
```

### 4.3 Comunicación entre Agentes
```python
# Mensaje entre agentes
client.agents.messages.create(
    agent_id=explorer.id,
    input="Explora el codebase y reporta a memory-keeper"
)
```

**Estado:** ⏳ Pendiente

---

## FASE 5: RAG Integration

### 5.1 Configurar Vector Store
```python
# Integrar con Qdrant/Pinecone
from letta_client import Letta

client = Letta(api_key="...")

# Crear tool de retrieval
retrieval_tool = client.tools.create(
    name="search_context_repo",
    source="""
import os

def search_context_repo(query: str):
    # Buscar en context-repo/ usando embeddings
    pass
"""
)
```

### 5.2 Indexar Context Repo
```bash
# Indexar todos los archivos markdown
python scripts/index-memory.py --dir context-repo/
```

### 5.3 Query Semántica
```python
# Buscar en memoria vectorial
results = client.passages.query(
    query="qué proyectos tengo activos",
    agent_id=agent.id
)
```

**Estado:** ⏳ Pendiente

---

## FASE 6: Advanced Memory Management

### 6.1 Memory Blocks Dinámicos
```python
# Crear blocks adicionales
client.blocks.create(
    label="projects",
    value="Proyectos activos: ...",
    agent_id=agent.id
)

client.blocks.create(
    label="learnings",
    value="Aprendizajes recientes: ...",
    agent_id=agent.id
)
```

### 6.2 Auto-Edición de Memoria
```python
# Agente puede editar su propia memoria
# vía function calling
```

### 6.3 Sleep-Time Compute
```python
# Procesamiento en background
client.agents.run_async(
    agent_id=agent.id,
    input="Consolida aprendizajes recientes"
)
```

**Estado:** ⏳ Pendiente

---

## IMPLEMENTACIÓN ACTUAL vs OBJETIVO

| Feature | Actual V1 | Objetivo V2 | Prioridad |
|---------|-----------|-------------|-----------|
| Context Repository | ✅ Git-backed | ✅ + API sync | Alta |
| Subagents | ✅ Scripts | ✅ Letta native | Alta |
| Memory Blocks | ✅ Files | ✅ API blocks | Media |
| Skills | ✅ Local | ✅ Marketplace | Media |
| Multi-Agent | ❌ | ✅ Messaging | Baja |
| RAG | ❌ | ✅ Vector store | Baja |
| Letta Code CLI | ❌ | ✅ Installed | Alta |
| SDK Integration | ❌ | ✅ Python/TS | Alta |

---

## PRÓXIMOS PASOS INMEDIATOS

1. **Instalar Letta Code CLI**
   ```bash
   npm install -g @letta-ai/letta-code
   ```

2. **Configurar API Key**
   ```bash
   export LETTA_API_KEY=...
   ```

3. **Instalar SDK Python**
   ```bash
   pip install letta-client
   ```

4. **Crear script de sync**
   ```python
   # scripts/sync-to-letta.py
   # Sube context-repo a Letta API
   ```

---

*Plan creado basado en documentación oficial de Letta*
*Fuente: Zurybr/letta-docs + docs.letta.com*
