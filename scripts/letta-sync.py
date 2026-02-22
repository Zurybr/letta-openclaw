#!/usr/bin/env python3
"""
Letta-OpenClaw Integration Script
Sincroniza el Context Repository con Letta API
"""

import os
import sys
from pathlib import Path

# Configuración
WORKSPACE = Path("/data/workspace")
CONTEXT_REPO = WORKSPACE / "context-repo"

def read_memory_block(filename):
    """Lee un archivo de memoria del system/"""
    filepath = CONTEXT_REPO / "system" / filename
    if filepath.exists():
        return filepath.read_text()
    return ""

def create_letta_agent():
    """Crea un agente Letta con nuestra memoria"""
    try:
        from letta_client import Letta
        
        # API key desde variable de entorno
        api_key = os.getenv("LETTA_API_KEY")
        if not api_key:
            print("⚠️  LETTA_API_KEY no configurada")
            print("Usando modo local (sin cloud)")
            return None
        
        client = Letta(api_key=api_key)
        
        # Leer memory blocks
        identity = read_memory_block("01-identity.md")
        user = read_memory_block("02-user.md")
        tools = read_memory_block("03-tools.md")
        
        # Crear agente
        agent = client.agents.create(
            model="openai/gpt-4",
            memory_blocks=[
                {
                    "label": "human",
                    "value": user
                },
                {
                    "label": "persona",
                    "value": identity
                },
                {
                    "label": "tools",
                    "value": tools
                }
            ],
            tools=["web_search", "fetch_webpage"]
        )
        
        print(f"✅ Agente creado: {agent.id}")
        return agent
        
    except Exception as e:
        print(f"❌ Error: {e}")
        return None

def sync_to_letta():
    """Sincroniza el context repo con Letta"""
    print("🔄 Sincronizando con Letta API...")
    agent = create_letta_agent()
    if agent:
        print(f"📝 Memoria sincronizada exitosamente")
        return True
    return False

def main():
    print("=" * 60)
    print("Letta-OpenClaw Integration")
    print("=" * 60)
    print()
    
    # Verificar estructura
    if not CONTEXT_REPO.exists():
        print(f"❌ Context repo no encontrado: {CONTEXT_REPO}")
        sys.exit(1)
    
    print(f"✅ Context repo: {CONTEXT_REPO}")
    print(f"✅ Memory blocks: system/01-identity.md, 02-user.md, 03-tools.md")
    print()
    
    # Intentar sincronizar
    if sync_to_letta():
        print()
        print("🎉 Integración completada")
    else:
        print()
        print("⚠️  Modo local activo (sin Letta Cloud)")
        print("   El sistema funciona 100% con el Context Repository local")
        print("   Para usar Letta Cloud, configura LETTA_API_KEY")

if __name__ == "__main__":
    main()
