#!/bin/bash
# Script de instalación de Wazuh 4.x en Ubuntu 24.04

set -e

echo "=== Actualizando sistema ==="
sudo apt update -y
sudo apt upgrade -y

echo "=== Instalando dependencias necesarias ==="
sudo apt install curl apt-transport-https lsb-release gnupg -y

echo "=== Importando clave GPG de Wazuh ==="
curl -s https://packages.wazuh.com/key/GPG-KEY-WAZUH | sudo gpg --dearmor -o /usr/share/keyrings/wazuh-archive-keyring.gpg

echo "=== Agregando repositorio de Wazuh 4.x ==="
echo "deb [signed-by=/usr/share/keyrings/wazuh-archive-keyring.gpg] https://packages.wazuh.com/4.x/apt/ stable main" | sudo tee /etc/apt/sources.list.d/wazuh.list

echo "=== Actualizando lista de paquetes ==="
sudo apt update -y

echo "=== Instalando Wazuh Manager, Indexer y Dashboard ==="
sudo apt install wazuh-manager wazuh-indexer wazuh-dashboard -y

echo "=== Activando servicios ==="
sudo systemctl enable wazuh-manager wazuh-indexer wazuh-dashboard
sudo systemctl start wazuh-manager wazuh-indexer wazuh-dashboard

echo "=== Verificando servicios ==="
sudo systemctl status wazuh-manager wazuh-indexer wazuh-dashboard --no-pager

echo "=== Instalación completada! ==="
echo "Accede al Dashboard en: https://<IP_DE_TU_SERVIDOR>:5601"
