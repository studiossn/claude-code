# Local LLM Setup Guide for Linux Mint

This guide will help you set up and run local Large Language Models (LLMs) on your Linux Mint laptop using Ollama.

## Table of Contents

- [Why Run a Local LLM?](#why-run-a-local-llm)
- [Quick Start](#quick-start)
- [Hardware Requirements](#hardware-requirements)
- [Installation](#installation)
- [Model Selection Guide](#model-selection-guide)
- [Basic Usage](#basic-usage)
- [Advanced Usage](#advanced-usage)
- [API Integration](#api-integration)
- [Performance Optimization](#performance-optimization)
- [Troubleshooting](#troubleshooting)

## Why Run a Local LLM?

✅ **Complete Privacy** - Your data never leaves your laptop
✅ **No Internet Required** - Work offline anywhere
✅ **Zero API Costs** - No subscription or usage fees
✅ **Customizable** - Fine-tune models for your needs
✅ **Fast Response** - No network latency

## Quick Start

```bash
# 1. Run the installation script
chmod +x setup-local-llm.sh
./setup-local-llm.sh

# 2. Start using your local LLM
ollama run llama3.2:3b
```

That's it! You're now running a local AI on your laptop.

## Hardware Requirements

### Minimum Requirements
- **RAM**: 4GB (for smallest models)
- **Storage**: 10GB free space
- **CPU**: x86_64 processor

### Recommended RAM by Model Size

| RAM Available | Recommended Models | Use Case |
|---------------|-------------------|----------|
| 4-8 GB | llama3.2:1b, phi3:mini, qwen2.5:0.5b | Basic tasks, lightweight |
| 8-16 GB | llama3.2:3b, mistral:7b, qwen2.5-coder:7b | General purpose, coding |
| 16-32 GB | llama3.3:8b, codellama:13b, mistral:7b | Professional use |
| 32+ GB | llama3.3:70b, deepseek-coder:33b | Best performance |

### GPU Support
- **NVIDIA GPUs**: Automatically detected and used for acceleration
- **AMD GPUs**: Supported via ROCm
- **CPU-only**: Works fine, just slower

## Installation

### Automatic Installation (Recommended)

```bash
./setup-local-llm.sh
```

### Manual Installation

```bash
# Install Ollama
curl -fsSL https://ollama.com/install.sh | sh

# Verify installation
ollama --version

# Pull your first model
ollama pull llama3.2:3b
```

## Model Selection Guide

### Best General Purpose Models (2025)

#### **Llama 3.3 (Meta)** ⭐ Recommended
- **Size**: 8B, 70B
- **Strengths**: Latest from Meta, excellent all-around performance
- **Install**: `ollama pull llama3.3:8b`

#### **Mistral 7B** ⭐ Fast & Efficient
- **Size**: 7B
- **Strengths**: Very fast, good quality, low resource usage
- **Install**: `ollama pull mistral:7b`

#### **Qwen 2.5**
- **Size**: 0.5B - 72B
- **Strengths**: Multilingual, efficient
- **Install**: `ollama pull qwen2.5:7b`

### Best Coding Models

#### **DeepSeek-Coder** ⭐ Best for Code
- **Size**: 1.3B - 33B
- **Strengths**: Exceptional code generation and understanding
- **Install**: `ollama pull deepseek-coder:33b`

#### **CodeLlama**
- **Size**: 7B - 34B
- **Strengths**: Code-specific from Meta, multiple languages
- **Install**: `ollama pull codellama:13b`

#### **Qwen2.5-Coder**
- **Size**: 7B - 32B
- **Strengths**: Excellent code completion
- **Install**: `ollama pull qwen2.5-coder:7b`

### Lightweight Models (for older laptops)

#### **Llama 3.2 Small**
- **Size**: 1B, 3B
- **Install**: `ollama pull llama3.2:1b`

#### **Phi-3 Mini**
- **Size**: 3.8B
- **Install**: `ollama pull phi3:mini`

## Basic Usage

### Interactive Chat

```bash
# Start chatting with a model
ollama run llama3.2:3b

# Example conversation:
>>> Write a Python function to calculate fibonacci numbers
>>> Explain what Docker is
>>> exit  # to quit
```

### One-off Commands

```bash
# Get a single response
echo "Explain quantum computing in simple terms" | ollama run llama3.3:8b
```

### List Installed Models

```bash
ollama list
```

### Remove a Model

```bash
ollama rm llama3.2:1b
```

### Check Running Models

```bash
ollama ps
```

## Advanced Usage

### Using System Prompts

```bash
ollama run llama3.3:8b "You are a helpful Linux expert. User: How do I check disk space?"
```

### Multi-turn Conversations via API

Create a file `chat.sh`:

```bash
#!/bin/bash
curl http://localhost:11434/api/chat -d '{
  "model": "llama3.2:3b",
  "messages": [
    {
      "role": "user",
      "content": "Why is the sky blue?"
    }
  ],
  "stream": false
}'
```

### Model Parameters

Customize model behavior:

```bash
ollama run llama3.3:8b --temperature 0.7 --top-p 0.9
```

## API Integration

Ollama provides an OpenAI-compatible API at `http://localhost:11434`

### Python Example

```python
import requests
import json

def query_local_llm(prompt, model="llama3.2:3b"):
    url = "http://localhost:11434/api/generate"
    data = {
        "model": model,
        "prompt": prompt,
        "stream": False
    }

    response = requests.post(url, json=data)
    return response.json()['response']

# Usage
result = query_local_llm("Write a hello world in Python")
print(result)
```

### JavaScript/Node.js Example

```javascript
async function queryLocalLLM(prompt, model = "llama3.2:3b") {
    const response = await fetch('http://localhost:11434/api/generate', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
            model: model,
            prompt: prompt,
            stream: false
        })
    });

    const data = await response.json();
    return data.response;
}

// Usage
const result = await queryLocalLLM("Explain async/await");
console.log(result);
```

### cURL Example

```bash
curl http://localhost:11434/api/generate -d '{
  "model": "llama3.2:3b",
  "prompt": "Why is the ocean salty?",
  "stream": false
}'
```

## Performance Optimization

### 1. Use Appropriate Model Size

Match the model to your hardware:
- **4-8GB RAM**: Use 1B-3B models
- **8-16GB RAM**: Use 3B-7B models
- **16-32GB RAM**: Use 7B-13B models
- **32GB+ RAM**: Use 13B-70B models

### 2. Enable GPU Acceleration

Ollama automatically uses your GPU if available. Verify with:

```bash
ollama ps
```

### 3. Adjust Context Length

Reduce context for faster responses:

```bash
ollama run llama3.2:3b --num-ctx 2048
```

### 4. Preload Models

Keep frequently used models in memory:

```bash
# Load model into memory
curl http://localhost:11434/api/generate -d '{
  "model": "llama3.2:3b",
  "keep_alive": -1
}'
```

### 5. System Optimization

```bash
# Increase file descriptor limits
ulimit -n 65536

# For better performance, close other applications
# Monitor resource usage
htop
```

## Troubleshooting

### Model Download is Slow

Models are large files (1GB - 40GB). Use a stable internet connection.

```bash
# Check download progress
ollama list
```

### Out of Memory Errors

**Solution**: Use a smaller model

```bash
# If llama3.3:8b fails, try:
ollama pull llama3.2:3b
# or
ollama pull llama3.2:1b
```

### Ollama Service Not Running

```bash
# Check if service is active
systemctl status ollama

# Restart the service
sudo systemctl restart ollama

# Or run manually
ollama serve
```

### Slow Response Times

1. **Check system resources**: `htop`
2. **Use smaller model**: Switch from 7B to 3B
3. **Reduce context length**: `--num-ctx 2048`
4. **Close other applications**: Free up RAM

### Model Not Found

```bash
# List available models
ollama list

# Pull the model if missing
ollama pull llama3.2:3b
```

### Port Already in Use

If port 11434 is occupied:

```bash
# Find process using the port
sudo lsof -i :11434

# Kill the process or use different port
OLLAMA_HOST=0.0.0.0:11435 ollama serve
```

## Useful Commands Reference

```bash
# Installation & Setup
curl -fsSL https://ollama.com/install.sh | sh
ollama --version

# Model Management
ollama pull <model>          # Download a model
ollama list                  # List installed models
ollama rm <model>            # Remove a model
ollama show <model>          # Show model details

# Running Models
ollama run <model>           # Interactive chat
ollama serve                 # Start API server
ollama ps                    # Show running models

# System
systemctl status ollama      # Check service status
sudo systemctl restart ollama # Restart service
journalctl -u ollama -f      # View logs
```

## Recommended Model Combinations

### For General Use (8GB+ RAM)
```bash
ollama pull llama3.2:3b      # Fast general purpose
ollama pull mistral:7b       # Alternative general purpose
```

### For Coding (16GB+ RAM)
```bash
ollama pull qwen2.5-coder:7b # Code completion
ollama pull deepseek-coder:6.7b # Code generation
```

### For Power Users (32GB+ RAM)
```bash
ollama pull llama3.3:70b     # Best general purpose
ollama pull deepseek-coder:33b # Best for coding
ollama pull mistral:7b       # Fast fallback
```

### For Limited Hardware (4-8GB RAM)
```bash
ollama pull llama3.2:1b      # Ultra-lightweight
ollama pull phi3:mini        # Efficient small model
```

## Next Steps

1. **Try different models** to find what works best for your use case
2. **Integrate with your tools** using the API
3. **Experiment with prompts** to get better results
4. **Monitor performance** and adjust model size as needed

## Resources

- **Ollama Documentation**: https://ollama.com/docs
- **Model Library**: https://ollama.com/library
- **Community**: https://github.com/ollama/ollama

---

**Need Help?** Check the troubleshooting section or visit the Ollama GitHub issues page.
