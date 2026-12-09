# ai-keyvault (`ai-keys`)

A beginner-friendly local API key manager for developers using multiple AI platforms, CLI agents, and self-hosted web UIs.

## Why Use `ai-keys`?
- **Paste Keys Anywhere in Any Format:** Run `ai-keys add <paste-key>` or append notes to `~/api.keys`. Recognizes 25+ platforms (`Anthropic`, `OpenAI`, `Gemini`, `OpenRouter`, `Groq`, `Nvidia`, `xAI`, `Mistral`, `DeepSeek`, `Perplexity`, `Together`, `Fireworks`, `Hugging Face`, `Cohere`, `Cerebras`, `SambaNova`, `DeepInfra`, `Replicate`, `ElevenLabs`, `Tavily`, etc.).
- **Multiple Keys Per Provider:** Stores `GROQ_API_KEY_1`, `GROQ_API_KEY_2`, etc., and lets you switch which key populates the primary `GROQ_API_KEY` variable with `ai-keys use groq 2`—so tools that only read one env var work automatically without touching their code.
- **Interactive & Nano Editing:** Run `ai-keys edit interactive` for a guided menu with instant key verification, or `ai-keys edit` to edit `~/api.keys` directly in `nano`.
- **Auto-Syncs Across Tools:** Automatically updates `~/.env.keys` (`0600`), `~/.bashrc`, **Claude Code**, **Gemini CLI**, **OpenCode**, **Mistral Vibe**, and **LibreChat**.

## Quick Start
1. Install: `./install.sh`
2. Add a key: `ai-keys add "groq work gsk_..."` or `ai-keys edit interactive`
3. View keys & slots: `ai-keys list`
4. Switch active key slot: `ai-keys use groq 2`
