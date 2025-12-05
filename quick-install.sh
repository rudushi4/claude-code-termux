#!/data/data/com.termux/files/usr/bin/bash
# Quick Install - Claude Code + Any Provider
# Usage: curl ... | bash -s -- PROVIDER API_KEY
# Example: curl ... | bash -s -- gemini AIzaSyXXX

set -e

PROVIDER="${1:-gemini}"
API_KEY="${2:-YOUR_API_KEY}"

echo "🚀 Quick Install: Claude Code + $PROVIDER"

# Install
pkg update -y && pkg install -y nodejs-lts git curl
npm install -g @anthropic-ai/claude-code @musistudio/claude-code-router

# Configure based on provider
mkdir -p ~/.claude-code-router

case $PROVIDER in
    gemini)
        cat > ~/.claude-code-router/config.json << EOF
{"LOG":true,"API_TIMEOUT_MS":600000,"Providers":[{"name":"gemini","api_base_url":"https://generativelanguage.googleapis.com/v1beta/models/","api_key":"$API_KEY","models":["gemini-2.5-flash","gemini-2.5-pro","gemini-2.0-flash"],"transformer":{"use":["gemini"]}}],"Router":{"default":"gemini,gemini-2.0-flash","think":"gemini,gemini-2.5-pro"}}
EOF
        ;;
    openai)
        cat > ~/.claude-code-router/config.json << EOF
{"LOG":true,"API_TIMEOUT_MS":600000,"Providers":[{"name":"openai","api_base_url":"https://api.openai.com/v1/chat/completions","api_key":"$API_KEY","models":["gpt-4o","gpt-4o-mini"]}],"Router":{"default":"openai,gpt-4o-mini","think":"openai,gpt-4o"}}
EOF
        ;;
    deepseek)
        cat > ~/.claude-code-router/config.json << EOF
{"LOG":true,"API_TIMEOUT_MS":600000,"Providers":[{"name":"deepseek","api_base_url":"https://api.deepseek.com/chat/completions","api_key":"$API_KEY","models":["deepseek-chat","deepseek-reasoner"],"transformer":{"use":["deepseek"]}}],"Router":{"default":"deepseek,deepseek-chat","think":"deepseek,deepseek-reasoner"}}
EOF
        ;;
    openrouter)
        cat > ~/.claude-code-router/config.json << EOF
{"LOG":true,"API_TIMEOUT_MS":600000,"Providers":[{"name":"openrouter","api_base_url":"https://openrouter.ai/api/v1/chat/completions","api_key":"$API_KEY","models":["anthropic/claude-sonnet-4","google/gemini-2.5-pro-preview"],"transformer":{"use":["openrouter"]}}],"Router":{"default":"openrouter,anthropic/claude-sonnet-4","think":"openrouter,google/gemini-2.5-pro-preview"}}
EOF
        ;;
    *)
        echo "Unknown provider: $PROVIDER"
        echo "Supported: gemini, openai, deepseek, openrouter"
        exit 1
        ;;
esac

echo 'alias ccg="ccr code"' >> ~/.bashrc

echo ""
echo "✅ Done! Run: ccr code"
