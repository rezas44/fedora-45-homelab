# ☁️ Cloud models (not set up yet)

🏠 [README](../../README.md)

> [!NOTE]
> Planned, not built. Terms change often: read the current ones before you create a key.

## 🎯 Goal

Bigger free models for work that isn't private, next to the four local ones.

## 🧭 The rules

- Your CV and anything from Dossier stay on the local model.
- Only providers that don't train on what you send.
- No paid key and no subscription login goes into any router software.

## What was found in December 2026

| Provider or tool | Finding | Decision |
| --- | --- | --- |
| OpenRouter | has an account setting that avoids providers which train on prompts; several free models depend on it | use, with that setting on |
| Cerebras | its terms claim no right to train on your content | use |
| Groq | sources disagree | check first |
| Mistral, free tier | needs consent to training | no |
| Google AI Studio, free tier | may use prompts to improve products in most countries | no |
| LiteLLM | two supply-chain compromises in 2026 | no |

## Steps, when you do it

Open WebUI needs no extra software: Admin Panel → Settings → Connections → **+**, then the provider's address and key. Dossier stays as it is.

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
