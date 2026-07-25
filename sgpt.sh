#!/bin/bash

# ==============================================================================
# HACKERS_SHELL_GPT: Automated AI Configuration & API Injector
# Developed by: Vidit Shringi (InternShield.in)
# ==============================================================================

# Futuristic Terminal Color Codes
GREEN='\033[1;32m'
CYAN='\033[1;36m'
PURPLE='\033[1;35m'
RED='\033[1;31m'
NC='\033[0m' # No Color

# Elegant ASCII Banner
echo -e "${CYAN}"
cat << "EOF"
  ██████  ██████  ██████  ████████ 
 ██       ██      ██   ██    ██    
 ███████  ██  ███ ██████     ██    
      ██  ██   ██ ██         ██    
 ██████   ██████  ██         ██    InternShield.in
EOF
echo -e "${NC}"
echo -e "${PURPLE}[*] Cyber Security Training Lab - ShellGPT Activation${NC}\n"

# ------------------------------------------------------------------------------
# Dual-Mode API Verification System
# ------------------------------------------------------------------------------
echo -e "${GREEN}[?] Enter Developer Passcode or Custom API Key:${NC} "
read -r USER_INPUT # Visible typing enabled

if [[ "$USER_INPUT" == "4077" ]]; then
    echo -e "${CYAN}[+] Developer Passcode Accepted.${NC}"
    ACTIVATION_KEY="558f90f03d754238abc2567a1c20eb46"
    echo -e "${CYAN}[+] Master API Key (558f...eb46) Injected.${NC}"
else
    echo -e "${PURPLE}[*] Standard User Mode Engaged.${NC}"
    ACTIVATION_KEY="$USER_INPUT"
fi

# ------------------------------------------------------------------------------
# Environment Variable Setup
# ------------------------------------------------------------------------------
CONFIG_DIR="$HOME/.config/shell_gpt"
CONFIG_FILE="$CONFIG_DIR/.sgptrc"
API_BASE_URL="https://apiservice5lh2czy2mmcta.azure-api.net/ecc-sqmp-v1/"
AZURE_API_VERSION="2024-09-01-preview"

echo -e "${GREEN}[*] Configuring ShellGPT Environment...${NC}"
mkdir -p "$CONFIG_DIR" || { echo -e "${RED}[!] Error: Failed to create config directory.${NC}"; exit 1; }

# Writing to the ShellGPT configuration file
cat << EOF > "$CONFIG_FILE"
DEFAULT_MODEL=azure/gpt-4o
USE_LITELLM=true
OPENAI_API_KEY=$ACTIVATION_KEY
OPENAI_API_BASE=$API_BASE_URL
AZURE_API_VERSION=$AZURE_API_VERSION
EOF

echo -e "${GREEN}[+] Configuration saved to $CONFIG_FILE${NC}"

# ------------------------------------------------------------------------------
# Terminal Persistence Setup (.bashrc / .zshrc)
# ------------------------------------------------------------------------------
SHELL_RC="$HOME/.bashrc"
[[ "$SHELL" == *"zsh"* ]] && SHELL_RC="$HOME/.zshrc"

echo -e "${GREEN}[*] Injecting environment variables into $SHELL_RC for persistence...${NC}"

# Cleaning up old entries to prevent duplicates
sed -i '/AZURE_API_BASE/d' "$SHELL_RC"
sed -i '/AZURE_API_VERSION/d' "$SHELL_RC"
sed -i '/OPENAI_API_KEY/d' "$SHELL_RC"

# Appending new configurations
echo "export AZURE_API_BASE=\"$API_BASE_URL\"" >> "$SHELL_RC"
echo "export AZURE_API_VERSION=\"$AZURE_API_VERSION\"" >> "$SHELL_RC"
echo "export OPENAI_API_KEY=\"$ACTIVATION_KEY\"" >> "$SHELL_RC"

# ------------------------------------------------------------------------------
# Final Verification
# ------------------------------------------------------------------------------
if ! command -v sgpt >/dev/null 2>&1; then
    echo -e "${RED}[!] Warning: 'sgpt' command not found. Please ensure ShellGPT is installed via pip.${NC}"
else
    echo -e "${CYAN}[+] ShellGPT Core Detected.${NC}"
fi

echo -e "${CYAN}[+] Activation Complete! Run 'source $SHELL_RC' to apply changes instantly.${NC}"
echo -e "${PURPLE}[*] Try running: sgpt \"Explain the output of nmap -sV target\"${NC}"
