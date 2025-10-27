#!/bin/bash
# ==============================================================
# 🧰 Script automático de otimização + configuração Wi-Fi USB (Realtek 8812BU)
# Compatível com Ubuntu / Linux Mint / Zorin OS
# Autor: Joel Lucas
# ==============================================================

green="\e[32m"; yellow="\e[33m"; nc="\e[0m"

echo -e "${green}=== 🚀 Iniciando otimização e configuração do Wi-Fi USB ===${nc}"
sleep 2

# Função de verificação de root
if [ "$EUID" -ne 0 ]; then
  echo -e "${yellow}⚠️ Execute este script como root (use: sudo ./otimizar_e_wifi.sh)${nc}"
  exit 1
fi

# ==============================================================
# 🧩 1. Atualizar sistema e pacotes básicos
# ==============================================================
echo -e "${yellow}→ Atualizando pacotes...${nc}"
apt update && apt full-upgrade -y
apt autoremove --purge -y
apt autoclean -y

# ==============================================================
# ⚙️ 2. Drivers, ferramentas e otimizações do sistema
# ==============================================================
echo -e "${yellow}→ Instalando drivers proprietários e pacotes essenciais...${nc}"
ubuntu-drivers autoinstall || true

apt install -y curl wget htop net-tools tlp tlp-rdw zram-tools gparted \
gnome-tweaks gnome-shell-extensions cpufrequtils preload ufw bleachbit snapd \
dkms git build-essential rfkill network-manager

# Ativar serviços úteis
echo -e "${yellow}→ Ativando TLP, Preload e TRIM...${nc}"
systemctl enable --now tlp preload fstrim.timer

# Otimizar swap/memória
echo 'vm.swappiness=10' | tee /etc/sysctl.d/99-swappiness.conf >/dev/null
sysctl -p

# CPU em modo performance
echo -e "${yellow}→ Ajustando CPU para modo performance...${nc}"
cpufreq-set -r -g performance || true

# Desativar serviços lentos no boot
echo -e "${yellow}→ Desativando serviços lentos...${nc}"
systemctl disable plymouth-quit-wait.service NetworkManager-wait-online.service gpu-manager.service 2>/dev/null || true
systemctl mask plymouth-quit-wait.service 2>/dev/null || true

# Garantir Snap Store funcional
echo -e "${yellow}→ Garantindo Snap Store funcional...${nc}"
snap install snap-store --classic || true
snap connect snap-store:gtk-3-themes gtk-common-themes || true
snap connect snap-store:gnome-3-38-2004 gnome-3-38-2004 || true
snap refresh snap-store || true

# Flatpak + Flathub
echo -e "${yellow}→ Instalando Flatpak e habilitando Flathub...${nc}"
apt install -y flatpak gnome-software-plugin-flatpak
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

# Firewall
echo -e "${yellow}→ Ativando firewall UFW...${nc}"
ufw --force enable

# ==============================================================
# 📡 3. Instalar e configurar adaptador Wi-Fi Realtek 8812BU
# ==============================================================
echo -e "${yellow}→ Configurando adaptador Wi-Fi USB (Realtek 8812BU)...${nc}"

cd /usr/src || exit
rm -rf 88x2bu-20210702
git clone https://github.com/morrownr/88x2bu-20210702.git
cd 88x2bu-20210702
./install-driver.sh

# Ativar módulo e bloquear conflitos
modprobe 88x2bu
echo "blacklist rtl8xxxu" > /etc/modprobe.d/blacklist-rtl8xxxu.conf
grep -q "88x2bu" /etc/modules || echo "88x2bu" >> /etc/modules
rfkill unblock all
systemctl restart NetworkManager

# Mostrar status Wi-Fi
echo -e "${green}\n=== Status do adaptador Wi-Fi ===${nc}"
iwconfig | grep -A 5 wlan || iwconfig | grep -A 5 wlx

# ==============================================================
# 🧹 4. Limpeza final e reinicialização
# ==============================================================
echo -e "${yellow}→ Limpando pacotes e cache...${nc}"
apt autoremove --purge -y
apt autoclean -y

echo -e "${green}\n✅ Tudo pronto! Sistema otimizado e Wi-Fi configurado com sucesso.${nc}"
systemd-analyze
echo -e "${yellow}\nO sistema será reiniciado em 10 segundos...${nc}"
sleep 10
reboot
