#!/usr/bin/env python3
"""
Simple Local LLM Chat Interface using Ollama
Requires: pip install requests
"""

import requests
import json
import sys
from typing import Optional

class LocalLLM:
    """Simple wrapper for Ollama API"""

    def __init__(self, model: str = "llama3.2:3b", base_url: str = "http://localhost:11434"):
        self.model = model
        self.base_url = base_url
        self.conversation_history = []

    def is_available(self) -> bool:
        """Check if Ollama is running"""
        try:
            response = requests.get(f"{self.base_url}/api/tags", timeout=2)
            return response.status_code == 200
        except requests.exceptions.RequestException:
            return False

    def list_models(self) -> list:
        """List all available models"""
        try:
            response = requests.get(f"{self.base_url}/api/tags")
            if response.status_code == 200:
                data = response.json()
                return [model['name'] for model in data.get('models', [])]
            return []
        except requests.exceptions.RequestException:
            return []

    def generate(self, prompt: str, stream: bool = False) -> str:
        """Generate a response from the model"""
        url = f"{self.base_url}/api/generate"
        data = {
            "model": self.model,
            "prompt": prompt,
            "stream": stream
        }

        try:
            response = requests.post(url, json=data, timeout=120)

            if response.status_code == 200:
                result = response.json()
                return result.get('response', '')
            else:
                return f"Error: {response.status_code} - {response.text}"

        except requests.exceptions.RequestException as e:
            return f"Error connecting to Ollama: {str(e)}"

    def chat(self, message: str, system_prompt: Optional[str] = None) -> str:
        """Chat with the model using conversation history"""
        url = f"{self.base_url}/api/chat"

        messages = []

        if system_prompt:
            messages.append({"role": "system", "content": system_prompt})

        # Add conversation history
        messages.extend(self.conversation_history)

        # Add new user message
        messages.append({"role": "user", "content": message})

        data = {
            "model": self.model,
            "messages": messages,
            "stream": False
        }

        try:
            response = requests.post(url, json=data, timeout=120)

            if response.status_code == 200:
                result = response.json()
                assistant_message = result.get('message', {}).get('content', '')

                # Update conversation history
                self.conversation_history.append({"role": "user", "content": message})
                self.conversation_history.append({"role": "assistant", "content": assistant_message})

                return assistant_message
            else:
                return f"Error: {response.status_code} - {response.text}"

        except requests.exceptions.RequestException as e:
            return f"Error connecting to Ollama: {str(e)}"

    def reset_conversation(self):
        """Clear conversation history"""
        self.conversation_history = []


def main():
    """Interactive chat interface"""
    print("=" * 60)
    print("Local LLM Chat Interface")
    print("=" * 60)
    print()

    # Initialize
    llm = LocalLLM()

    # Check if Ollama is running
    if not llm.is_available():
        print("❌ Error: Ollama is not running!")
        print()
        print("Please start Ollama:")
        print("  1. Run: ollama serve")
        print("  2. Or check service: systemctl status ollama")
        sys.exit(1)

    print("✅ Connected to Ollama")

    # List available models
    models = llm.list_models()
    if models:
        print(f"\n📦 Available models: {', '.join(models)}")
        print(f"🤖 Using model: {llm.model}")
    else:
        print(f"\n⚠️  No models found. Install one with: ollama pull llama3.2:3b")
        sys.exit(1)

    print("\n" + "=" * 60)
    print("Commands:")
    print("  /reset  - Clear conversation history")
    print("  /model  - Change model")
    print("  /quit   - Exit")
    print("=" * 60)
    print()

    # Chat loop
    while True:
        try:
            user_input = input("\n💬 You: ").strip()

            if not user_input:
                continue

            # Handle commands
            if user_input == "/quit":
                print("\n👋 Goodbye!")
                break

            elif user_input == "/reset":
                llm.reset_conversation()
                print("🔄 Conversation reset")
                continue

            elif user_input == "/model":
                print("\nAvailable models:")
                for i, model in enumerate(models, 1):
                    print(f"  {i}. {model}")

                choice = input("\nEnter model number: ").strip()
                try:
                    idx = int(choice) - 1
                    if 0 <= idx < len(models):
                        llm.model = models[idx]
                        llm.reset_conversation()
                        print(f"✅ Switched to {llm.model}")
                    else:
                        print("❌ Invalid choice")
                except ValueError:
                    print("❌ Invalid input")
                continue

            # Get response
            print("\n🤖 Assistant: ", end="", flush=True)
            response = llm.chat(user_input)
            print(response)

        except KeyboardInterrupt:
            print("\n\n👋 Goodbye!")
            break

        except Exception as e:
            print(f"\n❌ Error: {str(e)}")


if __name__ == "__main__":
    main()
