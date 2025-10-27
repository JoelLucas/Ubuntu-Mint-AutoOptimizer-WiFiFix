# Ubuntu-Mint-AutoOptimizer-WiFiFix
🧰 Ubuntu-Mint-AutoOptimizer-WiFiFix
===================================

🚀 Script completo de otimização e configuração automática do Wi-Fi USB Realtek (RTL8812BU)
Ideal para Ubuntu, Linux Mint e Zorin OS em máquinas com processadores Intel Xeon ou sistemas que precisam de melhor desempenho e suporte Wi-Fi imediato.

---

🧩 O que este script faz
========================
O `otimizar_e_wifi.sh` combina otimização total do sistema com configuração automática de driver Wi-Fi USB Realtek (chipset RTL8812BU, ID 0bda:c812), tornando o processo 100% automatizado após uma nova instalação.

🔧 Funções principais:
- Atualiza o sistema e limpa pacotes antigos  
- Instala drivers proprietários automaticamente (ubuntu-drivers autoinstall)  
- Ativa TLP, Preload, zRAM e TRIM para máximo desempenho  
- Instala e configura o driver Realtek 8812BU (Wi-Fi USB) com DKMS  
- Bloqueia drivers genéricos conflitantes (rtl8xxxu)  
- Ajusta a CPU para o modo performance  
- Remove serviços lentos no boot (como plymouth-wait, gpu-manager)  
- Ativa o firewall (UFW) e mantém a Snap Store funcional  
- Instala Flatpak + Flathub automaticamente  
- Reinicia o sistema com tudo configurado e pronto para uso  

---

🖥️ Compatibilidade
==================
Ubuntu 22.04 / 23.10 / 24.04 / 25.04  
Linux Mint 21.x / 22.x (XFCE, MATE, Cinnamon)  
Zorin OS 17 / 18  
Kernels 5.x a 6.14 com DKMS ativo  
Adaptador Realtek RTL8812BU (ID 0bda:c812)

---

⚙️ Requisitos
=============
- Conexão à internet (via cabo ou outro Wi-Fi funcional temporário)
- Permissões de administrador (sudo)
- Secure Boot desativado na BIOS

---

📦 Instalação
=============
git clone https://github.com/JoelLucas/Ubuntu-Mint-AutoOptimizer-WiFiFix.git  
cd Ubuntu-Mint-AutoOptimizer-WiFiFix  
chmod +x otimizar_e_wifi.sh  
sudo ./otimizar_e_wifi.sh

---

📜 Saída esperada
=================
📦 Atualizando pacotes...  
⚙️ Instalando driver Wi-Fi USB (Realtek 8812BU)...  
✅ Driver instalado e módulo carregado com sucesso.  
🌐 Reiniciando NetworkManager...  
🎉 Sistema otimizado e Wi-Fi ativo!

---

🔒 Segurança
============
O script utiliza apenas comandos oficiais do Ubuntu/Debian.
Os drivers são compilados via DKMS, garantindo compatibilidade futura.

---

💬 Créditos
===========
- Baseado em contribuições da comunidade Ubuntu/Mint/Zorin  
- Driver Wi-Fi: morrownr/88x2bu-20210702  
- Script e integração: Joel Lucas
---

📜 Licença
==========
Distribuído sob licença MIT — uso livre, com atribuição ao autor.
