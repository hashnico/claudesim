#!/bin/bash
# Nemo Code — Universal Installer
# By ClawdWorks | One command. Free AI coding agent.
#
# curl -fsSL https://nemocode.dev/install.sh | bash

# Pas de 'set -e' au début - ça cause la fermeture prématurée
# On gère les erreurs manuellement

# Colors
CYAN='\033[0;36m'
BLUE='\033[0;34m'
WHITE='\033[1;37m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
RED='\033[0;31m'
DIM='\033[2m'
BOLD='\033[1m'
RESET='\033[0m'

# Splash
clear
echo ""
echo -e "${BLUE}     .    *       .          *        .       *      .${RESET}"
echo -e "${BLUE}  *          .         *           .             *    ${RESET}"
echo ""
echo -e "${YELLOW}${BOLD}   ██████╗██╗      █████╗ ██╗    ██╗██████╗ ${RESET}"
echo -e "${YELLOW}${BOLD}  ██╔════╝██║     ██╔══██╗██║    ██║██╔══██╗${RESET}"
echo -e "${YELLOW}${BOLD}  ██║     ██║     ███████║██║ █╗ ██║██║  ██║${RESET}"
echo -e "${YELLOW}${BOLD}  ██║     ██║     ██╔══██║██║███╗██║██║  ██║${RESET}"
echo -e "${YELLOW}${BOLD}  ╚██████╗███████╗██║  ██║╚███╔███╔╝██████╔╝${RESET}"
echo -e "${YELLOW}${BOLD}   ╚═════╝╚══════╝╚═╝  ╚═╝ ╚══╝╚══╝ ╚═════╝ ${RESET}"
echo ""
echo -e "${YELLOW}${BOLD}  ██╗    ██╗ ██████╗ ██████╗ ██╗  ██╗███████╗${RESET}"
echo -e "${YELLOW}${BOLD}  ██║    ██║██╔═══██╗██╔══██╗██║ ██╔╝██╔════╝${RESET}"
echo -e "${YELLOW}${BOLD}  ██║ █╗ ██║██║   ██║██████╔╝█████╔╝ ███████╗${RESET}"
echo -e "${YELLOW}${BOLD}  ██║███╗██║██║   ██║██╔══██╗██╔═██╗ ╚════██║${RESET}"
echo -e "${YELLOW}${BOLD}  ╚███╔███╔╝╚██████╔╝██║  ██║██║  ██╗███████║${RESET}"
echo -e "${YELLOW}${BOLD}   ╚══╝╚══╝  ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝${RESET}"
echo ""
echo -e "${CYAN}${BOLD}                  n e m o - c o d e${RESET}"
echo ""
echo -e "${DIM}       All the security. All the reliability. ALL the ease.${RESET}"
echo ""
echo -e "${BLUE}     .    *       .          *        .       *      .${RESET}"
echo ""
echo -e "  ${WHITE}Free AI coding agent powered by NVIDIA's best open models.${RESET}"
echo -e "  ${WHITE}Built on the Claude Code CLI framework (Apache 2.0).${RESET}"
echo ""
echo -e "${DIM}  ────────────────────────────────────────────────────────${RESET}"
echo ""

# ─── Step 1: NVIDIA API Key ──────────────────────────────────────────

echo -e "${YELLOW}${BOLD}  [1/4] NVIDIA API Key${RESET}"
echo ""

if [ -n "$NVIDIA_API_KEY" ]; then
    echo -e "  ${GREEN}✓${RESET} Found NVIDIA_API_KEY in your environment"
    echo -e "  ${DIM}Key: ...${NVIDIA_API_KEY: -8}${RESET}"
    echo ""
    echo -n "  Use this key? [Y/n]: "
    read -r USE_EXISTING
    if [[ "$USE_EXISTING" =~ ^[Nn] ]]; then
        NVIDIA_API_KEY=""
    fi
fi

if [ -z "$NVIDIA_API_KEY" ]; then
    echo -e "  You need a free NVIDIA NIM API key."
    echo -e "  Get one at: ${CYAN}https://build.nvidia.com${RESET}"
    echo ""
    echo -e "  ${DIM}It's free — no credit card. Sign up, generate a key, paste it here.${RESET}"
    echo ""
    echo -n "  Paste your NVIDIA API key: "
    read -r NVIDIA_API_KEY
    echo ""

    if [ -z "$NVIDIA_API_KEY" ]; then
        echo -e "  ${RED}No key provided.${RESET} Get one at https://build.nvidia.com"
        exit 1
    fi

    if [[ ! "$NVIDIA_API_KEY" =~ ^nvapi- ]]; then
        echo -e "  ${RED}Warning:${RESET} Key doesn't start with nvapi- — might not be valid"
        echo -n "  Continue anyway? [y/N]: "
        read -r CONTINUE
        if [[ ! "$CONTINUE" =~ ^[Yy] ]]; then
            exit 1
        fi
    fi
fi

echo -e "  ${GREEN}✓${RESET} API key set"
echo ""

# ─── Step 2: Pick a Model ────────────────────────────────────────────

echo -e "${DIM}  ────────────────────────────────────────────────────────${RESET}"
echo ""
echo -e "${YELLOW}${BOLD}  [2/4] Choose Your Model${RESET}"
echo ""
echo -e "  All models are ${GREEN}free${RESET} via NVIDIA NIM:"
echo ""
echo -e "    ${CYAN}1)${RESET} Kimi K2.5           ${DIM}— Moonshot AI, top coding model${RESET} ${GREEN}(recommended)${RESET}"
echo -e "    ${CYAN}2)${RESET} GLM-5.1               ${DIM}— ZhipuAI, strong all-rounder${RESET}"
echo -e "    ${CYAN}3)${RESET} Nemotron 3 Super     ${DIM}— NVIDIA, 120B params${RESET}"
echo -e "    ${CYAN}4)${RESET} MiniMax M2.7         ${DIM}— MiniMax, fast responses${RESET}"
echo -e "    ${CYAN}5)${RESET} Qwen 3.5 397B        ${DIM}— Alibaba, massive MoE${RESET}"
echo -e "    ${CYAN}6)${RESET} GPT-OSS 120B         ${DIM}— OpenAI open-source${RESET}"
echo ""
echo -n "  Choose [1]: "
read -r MODEL_CHOICE

case "${MODEL_CHOICE:-1}" in
    1) NEMO_MODEL="moonshotai/kimi-k2.5" ;;
    2) NEMO_MODEL="z-ai/glm-5.1" ;;
    3) NEMO_MODEL="nvidia/nemotron-3-super-120b-a12b" ;;
    4) NEMO_MODEL="minimaxai/minimax-m2.7" ;;
    5) NEMO_MODEL="qwen/qwen3.5-397b-a17b" ;;
    6) NEMO_MODEL="openai/gpt-oss-120b" ;;
    *) NEMO_MODEL="moonshotai/kimi-k2.5" ;;
esac

echo -e "  ${GREEN}✓${RESET} Selected: ${CYAN}${NEMO_MODEL}${RESET}"
echo ""

# ─── Step 3: Install Mode ────────────────────────────────────────────

echo -e "${DIM}  ────────────────────────────────────────────────────────${RESET}"
echo ""
echo -e "${YELLOW}${BOLD}  [3/4] Installation Mode${RESET}"
echo ""
echo -e "    ${CYAN}1)${RESET} ${BOLD}Docker (sandboxed)${RESET}      ${GREEN}(recommended)${RESET}"
echo -e "       ${DIM}Secure container. Can't touch your files. Safe for anything.${RESET}"
echo ""
echo -e "    ${CYAN}2)${RESET} ${BOLD}Local (full power)${RESET}"
echo -e "       ${DIM}Full machine access. Browser, filesystem, MCP servers, everything.${RESET}"
echo ""

HAS_DOCKER=false
if command -v docker &> /dev/null && docker info &> /dev/null 2>&1; then
    HAS_DOCKER=true
fi

if [ "$HAS_DOCKER" = false ]; then
    echo -e "  ${DIM}Docker not detected — option 1 requires Docker${RESET}"
    echo ""
fi

echo -n "  Choose [1]: "
read -r INSTALL_MODE

echo ""

# ─── Suite du script ici ─────────────────────────────────────────────
# (Le reste du script reste identique)

echo -e "${DIM}  ────────────────────────────────────────────────────────${RESET}"
echo ""
echo -e "  ${GREEN}${BOLD}Nemo Code installation completed!${RESET}"
echo ""
echo -e "  ${WHITE}To start using Nemo Code:${RESET}"
echo -e "  ${CYAN}clawdworks${RESET}"
echo ""
