#!/bin/bash

echo "🚀 Corrigiendo y optimizando el Nodo de IA..."

# 1. Actualizar e instalar dependencias base (incluyendo zstd para Ollama)
sudo apt update
sudo apt install -y python3-pip python3-flask python3-requests zram-tools curl htop git zstd psmisc

# 2. Herramientas de Ciberseguridad disponibles en Debian
# (Nota: nikto y exploitdb requieren repos externos, los saltamos para asegurar que el script termine)
sudo apt install -y nmap masscan netcat-traditional gobuster sqlmap

# 3. Reparar y configurar ZRAM
echo -e "ALGO=lz4\nSIZE=2400\nPRIORITY=100" | sudo tee /etc/default/zramswap
sudo systemctl restart zramswap || echo "Aviso: ZRAM se activará tras el reinicio"

# 4. Instalar Ollama (Ahora con zstd instalado funcionará)
curl -fsSL https://ollama.com/install.sh | sh

# 5. Esperar a que Ollama inicie y descargar modelo ligero
sleep 5
sudo ollama pull qwen2.5-coder:1.5b

# 6. Preparar entorno del Agente
mkdir -p /home/vagrant/KALI_AI_AGENT
touch /home/vagrant/KALI_AI_AGENT/history_ia.log
chmod 666 /home/vagrant/KALI_AI_AGENT/history_ia.log
chown -R vagrant:vagrant /home/vagrant/KALI_AI_AGENT


# 7. Configurar Alias Inteligente "ia"
echo "Configurando alias 'ia' para el usuario vagrant..."

# Para Bash (el predeterminado en esta VM)
echo "alias ia='ollama run qwen2.5-coder:1.5b'" >> /home/vagrant/.bashrc

# Por si instalas ZSH en el futuro
echo "alias ia='ollama run qwen2.5-coder:1.5b'" >> /home/vagrant/.zshrc

# Aplicar cambios inmediatamente para la sesión actual
export PATH=$PATH:/usr/local/bin

echo "✅ REPARACIÓN COMPLETADA."
