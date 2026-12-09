# Beginner Guide

## 1. Adding Keys
- **One-liner:** `ai-keys add sk-ant-api03-...` (or include a label: `ai-keys add "work claude sk-ant-api03-..."`)
- **Guided menu:** `ai-keys edit interactive` — pick a provider or paste a key directly to auto-detect and verify it.
- **Text editor:** `ai-keys edit` opens `~/api.keys` in `nano` and syncs everything when you save and exit.

## 2. Managing Multiple Keys for One Platform
If you add two Groq keys, `ai-keys` saves both as `GROQ_API_KEY_1` and `GROQ_API_KEY_2`, while setting `GROQ_API_KEY` to your active choice. Run `ai-keys list` to see slot numbers and `ai-keys use groq 2` to switch any single-key app to slot #2 immediately.
