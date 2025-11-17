# 🚀 Local LLM Setup for Linux Mint

Run powerful AI models directly on your laptop - completely free, private, and offline!

## ⚡ Quick Start (3 minutes)

```bash
# 1. Make the setup script executable
chmod +x setup-local-llm.sh

# 2. Run the installation script
./setup-local-llm.sh

# 3. Start chatting with AI!
ollama run llama3.2:3b
```

That's it! You now have a fully functional local AI assistant.

## 📦 What's Included

### Installation & Setup
- **`setup-local-llm.sh`** - Automated installation script that:
  - Installs Ollama
  - Detects your system RAM
  - Recommends optimal models
  - Optionally downloads your first model

### Documentation
- **`LOCAL_LLM_GUIDE.md`** - Comprehensive guide covering:
  - Hardware requirements
  - Model selection (20+ models)
  - Basic and advanced usage
  - API integration examples
  - Performance optimization
  - Troubleshooting

### Example Scripts
- **`examples/local-llm-chat.py`** - Interactive Python chat interface
- **`examples/local-llm-code-assistant.sh`** - Command-line code helper

## 🎯 Recommended Models by Use Case

### General Chat (Casual Use)
```bash
ollama pull llama3.2:3b      # 2GB RAM, fast responses
ollama pull mistral:7b       # 4GB RAM, better quality
```

### Coding & Development
```bash
ollama pull qwen2.5-coder:7b     # 4GB RAM, great for code
ollama pull deepseek-coder:6.7b  # 4GB RAM, excellent code generation
```

### Power Users (16GB+ RAM)
```bash
ollama pull llama3.3:70b         # Best general purpose
ollama pull deepseek-coder:33b   # Best for coding
```

### Low-End Laptops (4-8GB RAM)
```bash
ollama pull llama3.2:1b      # Minimal resource usage
ollama pull phi3:mini        # Efficient small model
```

## 💻 System Requirements

| Component | Minimum | Recommended |
|-----------|---------|-------------|
| RAM | 4 GB | 16 GB |
| Storage | 10 GB free | 50 GB free |
| CPU | x86_64 | x86_64 with AVX2 |
| GPU | None (CPU works) | NVIDIA/AMD (auto-detected) |

## 🔥 Quick Examples

### Basic Chat
```bash
ollama run llama3.2:3b
>>> Explain Docker in simple terms
>>> Write a Python function to sort a list
>>> exit
```

### One-Line Commands
```bash
echo "Write a bash script to backup files" | ollama run mistral:7b
```

### Use the Python Chat Interface
```bash
# Install dependencies
pip install requests

# Run interactive chat
python examples/local-llm-chat.py
```

### Use the Code Assistant
```bash
# Make it executable
chmod +x examples/local-llm-code-assistant.sh

# Ask coding questions
./examples/local-llm-code-assistant.sh ask "How do I read JSON in Python?"

# Explain code
./examples/local-llm-code-assistant.sh explain main.py

# Review code
./examples/local-llm-code-assistant.sh review app.js
```

## 🌐 API Access

Ollama provides an API at `http://localhost:11434` that's compatible with OpenAI's format.

### Simple cURL Example
```bash
curl http://localhost:11434/api/generate -d '{
  "model": "llama3.2:3b",
  "prompt": "Explain quantum computing",
  "stream": false
}'
```

### Python Integration
```python
import requests

response = requests.post('http://localhost:11434/api/generate', json={
    'model': 'llama3.2:3b',
    'prompt': 'Write a hello world in Python',
    'stream': False
})

print(response.json()['response'])
```

## ⚙️ Common Commands

```bash
# Model management
ollama list                  # Show installed models
ollama pull <model>          # Download a model
ollama rm <model>            # Remove a model

# Running models
ollama run <model>           # Interactive chat
ollama serve                 # Start API server
ollama ps                    # Show running models

# System
systemctl status ollama      # Check service status
ollama --version             # Show version
```

## 🚨 Troubleshooting

### "Ollama is not running"
```bash
# Check status
systemctl status ollama

# Restart service
sudo systemctl restart ollama

# Or run manually
ollama serve
```

### "Out of memory" errors
Switch to a smaller model:
```bash
ollama pull llama3.2:1b      # Much smaller, still capable
```

### Slow responses
- Close other applications to free RAM
- Use a smaller model
- Check system resources: `htop`

## 📚 Learn More

- **Full Guide**: See `LOCAL_LLM_GUIDE.md` for comprehensive documentation
- **Ollama Docs**: https://ollama.com/docs
- **Model Library**: https://ollama.com/library
- **Community**: https://github.com/ollama/ollama

## 🎓 Next Steps

1. **Try Different Models** - Experiment to find the best fit
   ```bash
   ollama pull llama3.3:8b
   ollama pull mistral:7b
   ollama pull qwen2.5-coder:7b
   ```

2. **Integrate with Your Workflow**
   - Use the Python chat interface for projects
   - Use the code assistant for development help
   - Build your own tools using the API

3. **Optimize Performance**
   - Match model size to your hardware
   - Close unnecessary applications
   - Consider GPU acceleration if available

## ⭐ Why Local LLMs?

✅ **100% Private** - Your conversations never leave your laptop
✅ **Zero Cost** - No API fees or subscriptions
✅ **Always Available** - Works offline, no internet needed
✅ **Fast** - No network latency
✅ **Customizable** - Fine-tune models for your specific needs

## 🤝 Contributing

Found an issue or have suggestions? Feel free to open an issue or submit a PR!

---

**Happy coding with your local AI assistant! 🎉**
