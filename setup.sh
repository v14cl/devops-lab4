#!/bin/bash
set -e

# Базові пакети для додавання репозиторіїв
sudo apt-get update
sudo apt-get install -y gnupg software-properties-common curl wget ca-certificates

# Репозиторій Microsoft потрібен для dotnet-sdk-10.0 / aspnetcore-runtime-10.0
. /etc/os-release
wget -O /tmp/packages-microsoft-prod.deb "https://packages.microsoft.com/config/ubuntu/${VERSION_ID}/packages-microsoft-prod.deb"
sudo dpkg -i /tmp/packages-microsoft-prod.deb
rm -f /tmp/packages-microsoft-prod.deb

# Встановлення пакетів для KVM/libvirt та локальної збірки .NET застосунку
sudo apt-get update
sudo apt-get install -y qemu-system-x86 libvirt-daemon-system libvirt-clients bridge-utils genisoimage dotnet-sdk-10.0 util-linux-extra

# Встановлення Terraform
wget -O- https://apt.releases.hashicorp.com/gpg | gpg --dearmor | sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt-get update && sudo apt-get install -y terraform

# Встановлення Ansible
sudo add-apt-repository --yes --update ppa:ansible/ansible
sudo apt-get install -y ansible

# Надавання прав користувачу на використання libvirt
sudo usermod -aG libvirt,kvm $USER

# Створення та запуск default pool/network для libvirt
if ! sg libvirt -c "virsh pool-info default" >/dev/null 2>&1; then
  sg libvirt -c "virsh pool-define-as --name default --type dir --target /var/lib/libvirt/images"
fi
sg libvirt -c "virsh pool-start default" >/dev/null 2>&1 || true
sg libvirt -c "virsh pool-autostart default"
sg libvirt -c "virsh net-start default" >/dev/null 2>&1 || true
sg libvirt -c "virsh net-autostart default"

echo "Setup completed successfully!"
echo "You can now run Terraform and Ansible"
echo "Consult README.md for further instructions on that"
echo "If this is your first run, restart the terminal session or run: newgrp libvirt"
