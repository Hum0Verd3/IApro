Vagrant.configure("2") do |config|
  # Usamos Debian 12, la base más sólida y ligera
  config.vm.box = "debian/bookworm64"

  config.vm.network "forwarded_port", guest: 5000, host: 5000
  config.vm.network "forwarded_port", guest: 11434, host: 11434

  config.vm.provider "virtualbox" do |vb|
    vb.name = "IA-CYBER-CORE"
    vb.memory = "4096" # 4GB para la VM
    vb.cpus = 2        # 2 núcleos del i3
  end

  config.vm.provision "shell", path: "setup.sh"
end
  