#!/bin/bash
set -e # Detener si hay errores

echo "🚀 Desplegando KALI-AI AGENT v1.0..."

# 1. Actualizar e instalar dependencias
sudo apt update
sudo apt install -y python3-pip python3-flask python3-requests zram-tools curl htop git zstd psmisc

# 2. Herramientas de Ciberseguridad
sudo apt install -y nmap masscan netcat-traditional gobuster sqlmap

# 3. Configurar ZRAM (Vital para 4GB)
echo -e "ALGO=lz4\nSIZE=2400\nPRIORITY=100" | sudo tee /etc/default/zramswap
sudo systemctl restart zramswap

# 4. Instalar Ollama y Modelos
curl -fsSL https://ollama.com/install.sh | sh
sleep 10 # Esperar a que el servicio levante

echo "📥 Descargando Modelos (Esto puede tardar en un i3)..."
ollama pull qwen2.5-coder:1.5b
ollama pull phi3:mini

# 5. Crear Entorno y Memoria Persistente
mkdir -p /home/vagrant/KALI_AI_AGENT
echo '{"important_facts": [], "commands_learned": []}' > /home/vagrant/KALI_AI_AGENT/knowledge_base.json

# 6. Instalar librería de Ollama para Python
pip3 install ollama --break-system-packages

# 7. GENERACIÓN AUTOMÁTICA DEL SCRIPT DE MEMORIA (brain_with_memory.py)
cat << 'EOF' > /home/vagrant/KALI_AI_AGENT/brain_with_memory.py
import ollama, json, os

MEMORY_FILE = "/home/vagrant/KALI_AI_AGENT/knowledge_base.json"

def process():
    if not os.path.exists(MEMORY_FILE): return {"important_facts": []}
    with open(MEMORY_FILE, 'r') as f: return json.load(f)

def save(data):
    with open(MEMORY_FILE, 'w') as f: json.dump(data, f, indent=4)

def chat():
    print("🧠 KALI-AI v1.0 (Qwen + Phi-3 Memory) activo.")
    while True:
        try:
            query = input("\nKALI > ")
            mem = process()
            
            # Qwen genera la respuesta técnica
            res = ollama.generate(model='qwen2.5-coder:1.5b', 
                                 system=f"Memoria: {mem['important_facts']}", 
                                 prompt=query)['response']
            print(f"\nIA: {res}")
            
            # Phi-3 analiza si hay algo que aprender (Retroalimentación)
            learn = ollama.generate(model='phi3:mini', 
                                   prompt=f"Dato clave de: '{query}'? Responde solo el dato o 'NADA'")['response']
            if "NADA" not in learn.upper():
                mem['important_facts'].append(learn.strip())
                save(mem)
                print(f"✨ Memoria guardada.")
        except KeyboardInterrupt: break

if __name__ == "__main__": chat()
EOF

# 8. Permisos y Alias
chown -R vagrant:vagrant /home/vagrant/KALI_AI_AGENT
echo "alias ia='python3 /home/vagrant/KALI_AI_AGENT/brain_with_memory.py'" >> /home/vagrant/.bashrc

echo "✅ V1.0 LISTA. Usa 'vagrant ssh' y luego 'ia' para empezar."