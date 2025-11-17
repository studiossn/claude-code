#!/bin/bash
# Local LLM Code Assistant
# A simple command-line tool to get coding help from your local LLM

set -e

# Configuration
MODEL="${OLLAMA_MODEL:-qwen2.5-coder:7b}"
OLLAMA_API="http://localhost:11434/api/generate"

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if Ollama is running
check_ollama() {
    if ! curl -s "$OLLAMA_API" > /dev/null 2>&1; then
        echo -e "${RED}Error: Ollama is not running!${NC}"
        echo "Please start it with: ollama serve"
        exit 1
    fi
}

# Function to query the LLM
query_llm() {
    local prompt="$1"
    local system_prompt="You are an expert software engineer. Provide clear, concise, and practical coding advice."

    local full_prompt="${system_prompt}\n\nUser: ${prompt}\n\nAssistant:"

    response=$(curl -s "$OLLAMA_API" -d '{
        "model": "'"$MODEL"'",
        "prompt": "'"$full_prompt"'",
        "stream": false
    }' | jq -r '.response')

    echo "$response"
}

# Display usage
usage() {
    echo "Local LLM Code Assistant"
    echo ""
    echo "Usage:"
    echo "  $0 explain <file>           - Explain a code file"
    echo "  $0 review <file>            - Review code for issues"
    echo "  $0 document <file>          - Generate documentation"
    echo "  $0 fix <file> <issue>       - Suggest fix for an issue"
    echo "  $0 ask <question>           - Ask a coding question"
    echo "  $0 implement <description>  - Get implementation guidance"
    echo ""
    echo "Environment Variables:"
    echo "  OLLAMA_MODEL - Model to use (default: qwen2.5-coder:7b)"
    echo ""
    echo "Examples:"
    echo "  $0 explain main.py"
    echo "  $0 ask 'How do I read a CSV file in Python?'"
    echo "  $0 implement 'REST API with authentication'"
}

# Explain code
explain_code() {
    local file="$1"

    if [ ! -f "$file" ]; then
        echo -e "${RED}Error: File '$file' not found${NC}"
        exit 1
    fi

    echo -e "${BLUE}🔍 Analyzing $file...${NC}"
    echo ""

    local code=$(cat "$file")
    local prompt="Explain what this code does:\n\n\`\`\`\n${code}\n\`\`\`"

    query_llm "$prompt"
}

# Review code
review_code() {
    local file="$1"

    if [ ! -f "$file" ]; then
        echo -e "${RED}Error: File '$file' not found${NC}"
        exit 1
    fi

    echo -e "${BLUE}🔍 Reviewing $file...${NC}"
    echo ""

    local code=$(cat "$file")
    local prompt="Review this code for bugs, security issues, and improvements:\n\n\`\`\`\n${code}\n\`\`\`"

    query_llm "$prompt"
}

# Document code
document_code() {
    local file="$1"

    if [ ! -f "$file" ]; then
        echo -e "${RED}Error: File '$file' not found${NC}"
        exit 1
    fi

    echo -e "${BLUE}📝 Generating documentation for $file...${NC}"
    echo ""

    local code=$(cat "$file")
    local prompt="Generate comprehensive documentation for this code:\n\n\`\`\`\n${code}\n\`\`\`"

    query_llm "$prompt"
}

# Fix code issue
fix_code() {
    local file="$1"
    local issue="$2"

    if [ ! -f "$file" ]; then
        echo -e "${RED}Error: File '$file' not found${NC}"
        exit 1
    fi

    if [ -z "$issue" ]; then
        echo -e "${RED}Error: Please describe the issue${NC}"
        exit 1
    fi

    echo -e "${BLUE}🔧 Finding fix for: $issue${NC}"
    echo ""

    local code=$(cat "$file")
    local prompt="This code has the following issue: ${issue}\n\nCode:\n\`\`\`\n${code}\n\`\`\`\n\nProvide a fix:"

    query_llm "$prompt"
}

# Ask a question
ask_question() {
    local question="$*"

    if [ -z "$question" ]; then
        echo -e "${RED}Error: Please provide a question${NC}"
        exit 1
    fi

    echo -e "${BLUE}💡 Asking: $question${NC}"
    echo ""

    query_llm "$question"
}

# Get implementation guidance
implement() {
    local description="$*"

    if [ -z "$description" ]; then
        echo -e "${RED}Error: Please provide a description${NC}"
        exit 1
    fi

    echo -e "${BLUE}🚀 Getting implementation guidance for: $description${NC}"
    echo ""

    local prompt="Provide step-by-step implementation guidance for: ${description}"

    query_llm "$prompt"
}

# Main
main() {
    check_ollama

    if [ $# -eq 0 ]; then
        usage
        exit 0
    fi

    local command="$1"
    shift

    case "$command" in
        explain)
            explain_code "$@"
            ;;
        review)
            review_code "$@"
            ;;
        document)
            document_code "$@"
            ;;
        fix)
            fix_code "$@"
            ;;
        ask)
            ask_question "$@"
            ;;
        implement)
            implement "$@"
            ;;
        *)
            echo -e "${RED}Unknown command: $command${NC}"
            echo ""
            usage
            exit 1
            ;;
    esac
}

main "$@"
