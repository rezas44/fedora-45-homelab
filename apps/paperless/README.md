# 🗃️ Paperless-ngx

🏠 [README](../../README.md)

A searchable archive for transcripts, certificates, IELTS results and admission letters. It reads scans, so you can search the text inside them.

| | |
| --- | --- |
| Address | `https://papers.home.arpa` |
| Runs on | 🗄️ fedorabms |
| Memory limit | 2 GB + 128 MB |
| Containers | [`paperless-broker.container`](quadlet/paperless-broker.container) · [`paperless.container`](quadlet/paperless.container) |
| Web address file | [`papers.caddy`](papers.caddy) |

> **[📖 docs-verified]** Written from the project's own documentation; Podman accepts the files. Not yet run on this setup.

## 🔧 Steps

**1. Install,** on the machine named above: `homelab install paperless` ([what that does](../../docs/15-adding-an-app.md))

**2. First login**

The website asks you to create the administrator on the first visit.

## 💡 Using it

- Drag files onto the page. Create the document types *Transcript*, *Certificate*, *Test score* and *Letter*, and one tag per application.
- Reading a scan keeps the processor busy for a minute or two. That's normal.
- Bangla scans need another language package. Upstream documents this under `PAPERLESS_OCR_LANGUAGES`.
- **The originals still belong in a drawer.** A scan is not a certified copy.

## 📚 Sources

- https://docs.paperless-ngx.com/

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
