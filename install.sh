#!/data/data/com.termux/files/usr/bin/bash
# ============================================
# Claude Code Universal Setup for Termux
# ============================================
# Supports: Gemini, OpenAI, DeepSeek, OpenRouter, Ollama, Custom
#
# Usage: curl -fsSL https://raw.githubusercontent.com/rudushi4/claude-code-termux/main/install.sh | bash

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

clear
echo -e "${CYAN}"
cat << 'EOF'
   _____ _                 _        _____          _      
  / ____| |               | |      / ____|        | |     
 | |    | | __ _ _   _  __| | ___ | |     ___   __| | ___ 
 | |    | |/ _` | | | |/ _` |/ _ \| |    / _ \ / _` |/ _ \
 | |____| | (_| | |_| | (_| |  __/| |___| (_) | (_| |  __/
  \_____|_|\__,_|\__,_|\__,_|\___| \_____\___/ \__,_|\___|
                                                           
  Universal AI Provider Setup for Termux
EOF
echo -e "${NC}"
echo ""

# ============================================
# Step 1: Update packages
# ============================================
echo -e "${GREEN}[1/6]${NC} Updating Termux packages..."
pkg update -y && pkg upgrade -y
echo -e "${GREEN}✓${NC} Done"
echo ""

# ============================================
# Step 2: Install Node.js
# ============================================
echo -e "${GREEN}[2/6]${NC} Installing Node.js..."
pkg install -y nodejs-lts 2>/dev/null || pkg install -y nodejs
echo -e "${GREEN}✓${NC} Node.js $(node -v)"
echo ""

# ============================================
# Step 3: Install Claude Code
# ============================================
echo -e "${GREEN}[3/6]${NC} Installing Claude Code..."
pkg install -y git curl
npm install -g @anthropic-ai/claude-code
echo -e "${GREEN}✓${NC} Claude Code installed"
echo ""

# ============================================
# Step 4: Install Claude Code Router
# ============================================
echo -e "${GREEN}[4/6]${NC} Installing Claude Code Router..."
npm install -g @musistudio/claude-code-router
echo -e "${GREEN}✓${NC} Router installed"
echo ""

# ============================================
# Step 5: Configure API Provider
# ============================================
echo -e "${GREEN}[5/6]${NC} Configuring AI Provider..."
echo ""
echo -e "${YELLOW}Select your AI provider:${NC}"
echo ""
echo "  1) Google Gemini  (Free tier available)"
echo "  2) OpenAI         (GPT-4o, GPT-4o-mini)"
echo "  3) DeepSeek       (Free tier available)"
echo "  4) OpenRouter     (100+ models)"
echo "  5) Ollama         (Local, free)"
echo "  6) Custom API     (Any OpenAI-compatible)"
echo ""
echo -n "  Choice [1-6]: "
read -r PROVIDER_CHOICE

case $PROVIDER_CHOICE in
    1)
        PROVIDER="gemini"
        API_URL="https://generativelanguage.googleapis.com/v1beta/models/"
        MODELS='["gemini-2.5-flash", "gemini-2.5-pro", "gemini-2.0-flash"]'
        DEFAULT_MODEL="gemini,gemini-2.0-flash"
        THINK_MODEL="gemini,gemini-2.5-pro"
        TRANSFORMER=',"transformer": {"use": ["gemini"]}'
        echo ""
        echo -e "  Get API key: ${CYAN}https://aistudio.google.com/app/apikey${NC}"
        ;;
    2)
        PROVIDER="openai"
        API_URL="https://api.openai.com/v1/chat/completions"
        MODELS='["gpt-4o", "gpt-4o-mini", "gpt-4-turbo"]'
        DEFAULT_MODEL="openai,gpt-4o-mini"
        THINK_MODEL="openai,gpt-4o"
        TRANSFORMER=''
        echo ""
        echo -e "  Get API key: ${CYAN}https://platform.openai.com/api-keys${NC}"
        ;;
    3)
        PROVIDER="deepseek"
        API_URL="https://api.deepseek.com/chat/completions"
        MODELS='["deepseek-chat", "deepseek-reasoner"]'
        DEFAULT_MODEL="deepseek,deepseek-chat"
        THINK_MODEL="deepseek,deepseek-reasoner"
        TRANSFORMER=',"transformer": {"use": ["deepseek"]}'
        echo ""
        echo -e "  Get API key: ${CYAN}https://platform.deepseek.com/api_keys${NC}"
        ;;
    4)
        PROVIDER="openrouter"
        API_URL="https://openrouter.ai/api/v1/chat/completions"
        MODELS='["anthropic/claude-sonnet-4", "google/gemini-2.5-pro-preview", "openai/gpt-4o"]'
        DEFAULT_MODEL="openrouter,anthropic/claude-sonnet-4"
        THINK_MODEL="openrouter,google/gemini-2.5-pro-preview"
        TRANSFORMER=',"transformer": {"use": ["openrouter"]}'
        echo ""
        echo -e "  Get API key: ${CYAN}https://openrouter.ai/keys${NC}"
        ;;
    5)
        PROVIDER="ollama"
        API_URL="http://localhost:11434/v1/chat/completions"
        MODELS='["llama3.2", "codellama", "deepseek-coder"]'
        DEFAULT_MODEL="ollama,llama3.2"
        THINK_MODEL="ollama,llama3.2"
        TRANSFORMER=''
        echo ""
        echo -e "  ${YELLOW}Note: Ollama must be running on your network${NC}"
        ;;
    6)
        PROVIDER="custom"
        echo ""
        echo -n "  API Base URL: "
        read -r API_URL
        echo -n "  Model name: "
        read -r CUSTOM_MODEL
        MODELS="[\"$CUSTOM_MODEL\"]"
        DEFAULT_MODEL="custom,$CUSTOM_MODEL"
        THINK_MODEL="custom,$CUSTOM_MODEL"
        TRANSFORMER=''
        ;;
    *)
        PROVIDER="gemini"
        API_URL="https://generativelanguage.googleapis.com/v1beta/models/"
        MODELS='["gemini-2.5-flash", "gemini-2.5-pro", "gemini-2.0-flash"]'
        DEFAULT_MODEL="gemini,gemini-2.0-flash"
        THINK_MODEL="gemini,gemini-2.5-pro"
        TRANSFORMER=',"transformer": {"use": ["gemini"]}'
        ;;
esac

echo ""
echo -n "  API Key: "
read -r API_KEY

if [ -z "$API_KEY" ]; then
    API_KEY="YOUR_API_KEY_HERE"
    echo -e "  ${YELLOW}No key provided - edit config later${NC}"
fi

# Create config
mkdir -p ~/.claude-code-router

cat > ~/.claude-code-router/config.json << EOF
{
  "LOG": true,
  "API_TIMEOUT_MS": 600000,
  "Providers": [
    {
      "name": "$PROVIDER",
      "api_base_url": "$API_URL",
      "api_key": "$API_KEY",
      "models": $MODELS$TRANSFORMER
    }
  ],
  "Router": {
    "default": "$DEFAULT_MODEL",
    "think": "$THINK_MODEL",
    "longContext": "$THINK_MODEL",
    "longContextThreshold": 60000
  }
}
EOF

echo -e "${GREEN}✓${NC} Configuration saved"
echo ""

# ============================================
# Step 6: Create shortcuts
# ============================================
echo -e "${GREEN}[6/6]${NC} Creating shortcuts..."

if ! grep -q 'alias ccg=' ~/.bashrc 2>/dev/null; then
    echo '' >> ~/.bashrc
    echo '# Claude Code aliases' >> ~/.bashrc
    echo 'alias ccg="ccr code"' >> ~/.bashrc
    echo 'alias claude="ccr code"' >> ~/.bashrc
fi

echo -e "${GREEN}✓${NC} Shortcuts created"
echo ""

# ============================================
# Done!
# ============================================
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}  ✅ Installation Complete!${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "  Provider: ${CYAN}$PROVIDER${NC}"
echo -e "  Model:    ${CYAN}$DEFAULT_MODEL${NC}"
echo ""
echo -e "  ${YELLOW}To start:${NC}  ccr code"
echo -e "  ${YELLOW}Shortcut:${NC}  ccg"
echo ""
echo -e "  ${YELLOW}Config:${NC}    ~/.claude-code-router/config.json"
echo ""

source ~/.bashrc 2>/dev/null || true
echo -e "${GREEN}Run 'ccr code' to start!${NC}"
