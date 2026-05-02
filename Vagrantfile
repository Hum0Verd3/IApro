Vagrant.configure("2") do |config|
  config.vm.box = "debian/bookworm64"

  # Puertos: Host 11435 mapea a Guest 11434 (Servidor Ollama de la VM)
  config.vm.network "forwarded_port", guest: 5000, host: 5000, auto_correct: true
  config.vm.network "forwarded_port", guest: 11434, host: 11435, auto_correct: true

  config.vm.provider "virtualbox" do |vb|
    vb.name = "KALI-AI-v1.0"
    vb.memory = "4096" 
    vb.cpus = 2
    # Optimización extra para VirtualBox
    vb.customize ["modifyvm", :id, "--vram", "128"]
  end

  config.vm.provision "shell", path: "setup.sh"
end