# Claude Code for Termux 📱

Run **Claude Code** on Android with **any AI provider** - Gemini, OpenAI, DeepSeek, OpenRouter, Ollama, and more!

## ⚡ Quick Install

```bash
curl -fsSL https://raw.githubusercontent.com/rudushi4/claude-code-termux/main/install.sh | bash
```

## 🎯 Supported Providers

| Provider | Models | Free Tier |
|----------|--------|----------|
| **Google Gemini** | gemini-2.5-pro, gemini-2.0-flash | ✅ Yes |
| **OpenAI** | gpt-4o, gpt-4o-mini | ❌ No |
| **DeepSeek** | deepseek-chat, deepseek-reasoner | ✅ Yes |
| **OpenRouter** | 100+ models | ✅ Limited |
| **Ollama** | Local models | ✅ Free |
| **Custom** | Any OpenAI-compatible API | - |

## 📋 What It Does

| Step | Action |
|------|--------|
| 1 | Updates Termux packages |
| 2 | Installs Node.js |
| 3 | Installs Claude Code |
| 4 | Installs Claude Code Router |
| 5 | Configures your chosen API |
| 6 | Creates shortcuts |

## 🚀 Installation Options

### Interactive (choose provider)
```bash
curl -fsSL https://raw.githubusercontent.com/rudushi4/claude-code-termux/main/install.sh | bash
```

### Quick Install with Provider
```bash
# Gemini
curl -fsSL https://raw.githubusercontent.com/rudushi4/claude-code-termux/main/quick-install.sh | bash -s -- gemini YOUR_API_KEY

# OpenAI
curl -fsSL https://raw.githubusercontent.com/rudushi4/claude-code-termux/main/quick-install.sh | bash -s -- openai YOUR_API_KEY

# DeepSeek
curl -fsSL https://raw.githubusercontent.com/rudushi4/claude-code-termux/main/quick-install.sh | bash -s -- deepseek YOUR_API_KEY
```

## 📖 Usage

```bash
ccr code      # Start Claude Code
ccg           # Shortcut
```

### Switch Models
```
/model gemini,gemini-2.5-pro
/model openai,gpt-4o
/model deepseek,deepseek-chat
```

## 🔑 Get API Keys

| Provider | URL |
|----------|-----|
| Gemini | https://aistudio.google.com/app/apikey |
| OpenAI | https://platform.openai.com/api-keys |
| DeepSeek | https://platform.deepseek.com/api_keys |
| OpenRouter | https://openrouter.ai/keys |

## ⚙️ Configuration

```bash
nano ~/.claude-code-router/config.json
```

## 🔧 Troubleshooting

```bash
ccr restart   # Restart router
pkg upgrade   # Update packages
```

## 📄 License

MIT
