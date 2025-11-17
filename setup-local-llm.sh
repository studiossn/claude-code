#!/bin/bash
# Local LLM Setup Script for Linux Mint
# This script installs Ollama and sets up local LLM models

set -e

echo "=========================================="
echo "Local LLM Setup for Linux Mint"
echo "=========================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

# Check system requirements
print_info "Checking system requirements..."

# Check available RAM
total_ram=$(free -g | awk '/^Mem:/{print $2}')
print_info "Detected RAM: ${total_ram}GB"

# Check if curl is installed
if ! command -v curl &> /dev/null; then
    print_info "Installing curl..."
    sudo apt update
    sudo apt install -y curl
fi

# Install Ollama
print_info "Installing Ollama..."
if command -v ollama &> /dev/null; then
    print_warning "Ollama is already installed"
    ollama --version
else
    curl -fsSL https://ollama.com/install.sh | sh
    print_success "Ollama installed successfully!"
fi

# Verify installation
print_info "Verifying Ollama installation..."
ollama --version

# Recommend models based on RAM
echo ""
echo "=========================================="
echo "Model Recommendations Based on Your System"
echo "=========================================="
echo ""

if [ "$total_ram" -lt 8 ]; then
    print_warning "Low RAM detected (${total_ram}GB). Recommended models:"
    echo "  - llama3.2:1b (smallest, fast)"
    echo "  - qwen2.5:0.5b (ultra-light)"
    echo "  - phi3:mini (efficient)"
    RECOMMENDED_MODEL="llama3.2:1b"
elif [ "$total_ram" -lt 16 ]; then
    print_info "Moderate RAM detected (${total_ram}GB). Recommended models:"
    echo "  - llama3.2:3b (good balance)"
    echo "  - mistral:7b (general purpose)"
    echo "  - qwen2.5-coder:7b (for coding)"
    RECOMMENDED_MODEL="llama3.2:3b"
elif [ "$total_ram" -lt 32 ]; then
    print_info "Good RAM detected (${total_ram}GB). Recommended models:"
    echo "  - llama3.3:8b (latest, general purpose)"
    echo "  - codellama:13b (for coding)"
    echo "  - mistral:7b (fast and capable)"
    RECOMMENDED_MODEL="llama3.3:8b"
else
    print_success "Excellent RAM detected (${total_ram}GB). Recommended models:"
    echo "  - llama3.3:70b (best general purpose)"
    echo "  - deepseek-coder:33b (best for coding)"
    echo "  - codellama:34b (excellent for code)"
    RECOMMENDED_MODEL="deepseek-coder:33b"
fi

echo ""
read -p "Would you like to install the recommended model (${RECOMMENDED_MODEL})? [y/N] " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    print_info "Pulling ${RECOMMENDED_MODEL}... This may take a few minutes."
    ollama pull "$RECOMMENDED_MODEL"
    print_success "Model ${RECOMMENDED_MODEL} installed successfully!"
else
    print_info "Skipping automatic model installation."
    echo "You can manually install models later using: ollama pull <model-name>"
fi

echo ""
echo "=========================================="
echo "Installation Complete!"
echo "=========================================="
echo ""
echo "Quick Start Guide:"
echo ""
echo "1. List available models:"
echo "   ollama list"
echo ""
echo "2. Run a model interactively:"
echo "   ollama run ${RECOMMENDED_MODEL}"
echo ""
echo "3. Pull additional models:"
echo "   ollama pull llama3.3"
echo "   ollama pull mistral"
echo "   ollama pull deepseek-coder"
echo ""
echo "4. Start Ollama API server (runs on http://localhost:11434):"
echo "   ollama serve"
echo ""
echo "5. Check running models:"
echo "   ollama ps"
echo ""
print_success "Setup complete! See LOCAL_LLM_GUIDE.md for detailed usage instructions."
