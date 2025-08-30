#!/bin/bash

# Instalador de Draco, Skyport e Puffer Panels
# Author: root@apolinario

# Cores para saída
RED='\033[0;31m'      # Erros e avisos/avisos
GREEN='\033[0;32m'    # Mensagens de sucesso e títulos
CYAN='\033[0;36m'     # Opções de menu e mensagens gerais
YELLOW='\033[1;33m'   # Prompts e bordas
BOLD='\033[1m'        # Texto em negrito para ênfase
UNDERLINE='\033[4m'   # Sublinhado para links
NC='\033[0m'          # Sem cor

# Função para exibir mensagens (agora com parâmetro de cor)
function echo_message {
  local color="$1"
  shift
  echo -e "${color}$@${NC}"
}

# Função para simular fade-in nos menus
function fade_in_menu {
  clear
  for line in "$@"; do
    echo -e "$line"
    sleep 0.1
  done
}

# Checar se o script está sendo executado como root
if [ "$EUID" -ne 0 ]; then
  echo_message "$RED" "Por favor, execute este script como root."
  exit 1
fi

# Animação de créditos
credit_text="${YELLOW}${BOLD}Créditos por ${GREEN}${BOLD}Jishnu ${YELLOW}${BOLD}e ${CYAN}${BOLD}Joy !!!${NC}"
clear
echo -n ""
displayed=""
for (( i=0; i<${#credit_text}; i++ )); do
  displayed="${displayed}${credit_text:$i:1}"
  echo -ne "\r${displayed}"
  sleep 0.025
done
echo ""
sleep 0.5
clear

# Menu principal
function main_menu {
  while true; do
    fade_in_menu \
      "" \
      "${YELLOW}============================${NC}" \
      "${GREEN}${BOLD}        Menu Principal       ${NC}" \
      "${YELLOW}============================${NC}" \
      "${CYAN}1) Instalar Painel${NC}" \
      "${CYAN}2) Executar 24/7${NC}" \
      "${CYAN}3) Criar Tunnel${NC}" \
      "${CYAN}4) Sair${NC}" \
      "${YELLOW}============================${NC}" \
      ""
    echo -ne "${YELLOW}Digite sua opção [1-4]: ${NC}"
    read choice
    case $choice in
      1) panel_menu ;;
      2) run_24_7 ;;
      3) tunnel_create ;;
      4) echo_message "$GREEN" "Saindo..."; exit 0 ;;
      *) echo_message "$RED" "Opção inválida. Tente novamente." ;;
    esac
  done
}

# Submenu de escolha de painel
function panel_menu {
  while true; do
    fade_in_menu \
      "" \
      "${YELLOW}==============================${NC}" \
      "${GREEN}${BOLD}     Escolha o Tipo de Painel ${NC}" \
      "${YELLOW}==============================${NC}" \
      "${CYAN}1) Puffer Panel${NC}" \
      "${CYAN}2) Draco${NC}" \
      "${CYAN}3) Skyport${NC}" \
      "${CYAN}4) Voltar${NC}" \
      "${YELLOW}==============================${NC}" \
      ""
    echo -ne "${YELLOW}Digite sua opção [1-4]: ${NC}"
    read sub_choice
    case $sub_choice in
      1) clear; puffer_menu ;;
      2) clear; draco_menu ;;
      3) clear; skyport_menu ;;
      4) clear; return ;;
      *) echo_message "$RED" "Opção inválida. Tente novamente." ;;
    esac
  done
}

# Puffer menu
function puffer_menu {
  while true; do
    fade_in_menu \
      "" \
      "${YELLOW}==================================${NC}" \
      "${GREEN}${BOLD}       Opções do Puffer           ${NC}" \
      "${YELLOW}==================================${NC}" \
      "${CYAN}1) Instalar Puffer Panel${NC}" \
      "${CYAN}2) Voltar${NC}" \
      "${YELLOW}==================================${NC}" \
      ""
    echo -ne "${YELLOW}Digite sua opção [1-2]: ${NC}"
    read puffer_choice
    case $puffer_choice in
      1)
        echo_message "$GREEN" "Instalando Puffer Panel..."
        bash <(curl -s https://raw.githubusercontent.com/JishnuTheGamer/Vps/refs/heads/main/puffer-panel)
        echo_message "$GREEN" "Instalação do Puffer Panel concluída!"
        prompt_daemon "puffer"
        ;;
      2) clear; return ;;
      *) echo_message "$RED" "Opção inválida. Tente novamente." ;;
    esac
  done
}

# Draco menu
function draco_menu {
  while true; do
    fade_in_menu \
      "" \
      "${YELLOW}==================================${NC}" \
      "${GREEN}${BOLD}       Opções do Draco            ${NC}" \
      "${YELLOW}==================================${NC}" \
      "${CYAN}1) Instalar Draco Panel${NC}" \
      "${CYAN}2) Instalar Draco Daemon (wings)${NC}" \
      "${CYAN}3) Iniciar Painel${NC}" \
      "${CYAN}4) Iniciar Daemon${NC}" \
      "${CYAN}5) Voltar${NC}" \
      "${YELLOW}==================================${NC}" \
      ""
    echo -ne "${YELLOW}Digite sua opção [1-5]: ${NC}"
    read draco_choice
    case $draco_choice in
      1)
        echo_message "$GREEN" "Instalando Draco Panel..."
        bash <(curl -s https://raw.githubusercontent.com/JishnuTheGamer/Vps/refs/heads/main/draco)
        echo_message "$GREEN" "Instalação do Draco Panel concluída!"
        prompt_daemon "draco"
        ;;
      2)
        echo_message "$GREEN" "Instalando Draco Daemon (wings)..."
        bash <(curl -s https://raw.githubusercontent.com/JishnuTheGamer/Vps/refs/heads/main/daemon)
        echo_message "$GREEN" "Daemon instalado! Cole os comandos de configuração do node."
        echo -e "${CYAN}1) cd daemon && cd daemon${NC}"
        echo -e "${CYAN}2) Cole sua configuração${NC}"
        ;;
      3)
        echo_message "$GREEN" "Iniciando Painel..."
        cd panel && cd panel && node .
        echo_message "$GREEN" "Painel iniciado!"
        ;;
      4)
        echo_message "$GREEN" "Iniciando Daemon..."
        cd daemon && cd daemon && node .
        echo_message "$GREEN" "Daemon iniciado!"
        ;;
      5) clear; return ;;
      *) echo_message "$RED" "Opção inválida. Tente novamente." ;;
    esac
  done
}

# Skyport menu
function skyport_menu {
  while true; do
    fade_in_menu \
      "" \
      "${YELLOW}==================================${NC}" \
      "${GREEN}${BOLD}      Opções do Skyport           ${NC}" \
      "${YELLOW}==================================${NC}" \
      "${CYAN}1) Instalar Skyport Panel${NC}" \
      "${CYAN}2) Instalar Daemon (wings)${NC}" \
      "${CYAN}3) Iniciar Painel${NC}" \
      "${CYAN}4) Iniciar Daemon${NC}" \
      "${CYAN}5) Voltar${NC}" \
      "${YELLOW}==================================${NC}" \
      ""
    echo -ne "${YELLOW}Digite sua opção [1-5]: ${NC}"
    read skyport_choice
    case $skyport_choice in
      1)
        echo_message "$GREEN" "Instalando Skyport Panel..."
        bash <(curl -s https://raw.githubusercontent.com/JishnuTheGamer/Vps/refs/heads/main/skyport)
        echo_message "$GREEN" "Instalação do Skyport Panel concluída!"
        prompt_daemon "skyport"
        ;;
      2)
        echo_message "$GREEN" "Instalando Daemon (wings)..."
        bash <(curl -s https://raw.githubusercontent.com/JishnuTheGamer/skyport/refs/heads/main/wings)
        echo_message "$GREEN" "Daemon instalado! Cole os comandos de configuração do node."
        echo -e "${CYAN}1) cd skyportd${NC}"
        echo -e "${CYAN}2) Cole sua configuração${NC}"
        ;;
      3)
        echo_message "$GREEN" "Iniciando Painel..."
        cd panel && node .
        echo_message "$GREEN" "Painel iniciado!"
        ;;
      4)
        echo_message "$GREEN" "Iniciando Daemon..."
        cd skyportd && node .
        echo_message "$GREEN" "Daemon iniciado!"
        ;;
      5) clear; return ;;
      *) echo_message "$RED" "Opção inválida. Tente novamente." ;;
    esac
  done
}

# Função para rodar 24/7
function run_24_7 {
  echo_message "$GREEN" "Executando serviço 24/7..."
  python3 <(curl -s https://raw.githubusercontent.com/JishnuTheGamer/24-7/refs/heads/main/24)
}

# Função para criar túnel
function tunnel_create {
  fade_in_menu \
    "" \
    "${YELLOW}========================================${NC}" \
    "${GREEN}${BOLD}          Criar Tunnel                ${NC}" \
    "${YELLOW}========================================${NC}" \
    "" \
    "${RED}${BOLD}      Aviso Importante${NC}" \
    "${RED}${BOLD}Para conectar este servidor, você precisa criar${NC}" \
    "${RED}${BOLD}uma conta em ${UNDERLINE}https://playit.gg/${NC}${RED}${BOLD}.${NC}" \
    ""
  echo -ne "${YELLOW}${BOLD}Deseja continuar? (sim/não): ${NC}"
  read proceed
  if [[ "$proceed" == "sim" || "$proceed" == "s" ]]; then
    echo_message "$GREEN" "Criando Tunnel..."
    wget https://github.com/playit-cloud/playit-agent/releases/download/v0.15.26/playit-linux-amd64
    chmod +x playit-linux-amd64
    ./playit-linux-amd64
  else
    echo_message "$RED" "Criação de túnel cancelada."
  fi
}

# Prompt para daemon
function prompt_daemon {
  local panel_type="$1"
  echo -ne "${YELLOW}${BOLD}Deseja instalar o daemon (wings)? (sim/não): ${NC}"
  read install_daemon
  if [[ "$install_daemon" == "sim" || "$install_daemon" == "s" ]]; then
    echo_message "$GREEN" "Instalando Daemon (wings)..."
    if [[ "$panel_type" == "skyport" ]]; then
      bash <(curl -s https://raw.githubusercontent.com/JishnuTheGamer/skyport/refs/heads/main/wings)
    else
      bash <(curl -s https://raw.githubusercontent.com/JishnuTheGamer/Vps/refs/heads/main/daemon)
    fi
    echo_message "$GREEN" "Daemon instalado! Agora configure o node."
  else
    echo_message "$RED" "Instalação do Daemon (wings) ignorada."
  fi
}

# Iniciar menu principal
main_menu
