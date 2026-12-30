# 🩺 17 Troubleshooting

🏠 [README](../README.md) · ⬅️ [🧰 16 Maintenance](16-maintenance.md) · [🎯 18 Setup plan](18-setup-plan.md) ➡️

## 🎯 The rule

**Fifteen minutes, then ask for help.** You don't have to become an administrator to fix this. You have to find out *which part* is broken, and describe it well.

## 🧭 Five questions, in this order

**1. What does the check say?**

```bash
homelab
```

Start with the first `FIX` line. Later ones often have the same cause.

**2. What changed last?** An update, a setting, a power cut? Most faults come from the last change. If it was an app update: `homelab rollback <app>`, and the pressure is off.

**3. Which layer?** Go down this list and stop at the first "no":

| Question | Try | If not |
| --- | --- | --- |
| Is the server there? | 💻 `ping 192.168.0.203` | power, cable, router |
| Is the app running? | 🗄️ `homelab list` | `homelab log <app>` |
| Does it answer? | 🗄️ `homelab` | `homelab log <app>` |
| Does the browser find it? | 💻 `getent hosts dossier.home.arpa` | the name is missing in `/etc/hosts` |
| Does the AI answer? | 🗄️ look at the line `AI models` | the desktop is off, or 🖥️ `homelab log llama-server` |

**4. What does the log say?** The **first** error counts, not the last one:

```bash
homelab log dossier 100
```

**5. Does a restart help?** Once is fine. If the fault comes back, a restart is not the solution.

```bash
systemctl --user restart dossier
```

## 🆘 Ask for help well

```bash
homelab report
```

It collects versions, the check, and the logs of broken apps in `~/homelab-report.txt`. It takes out keys, passwords and e-mail addresses. Read it once before you paste it. Then ask an AI assistant or a forum like this:

```text
My homelab: Fedora 45, rootless Podman with Quadlet, Caddy, guide at github.com/rezas44/fedora-45-homelab
What I did last: …
What I expected: …
What happened instead: …
The report: …
Please explain the cause first. Then give one step at a time, with a check after each.
```

> [!WARNING]
> Some answers sound right and do damage. Don't run these without understanding them: `podman system reset`, `podman volume rm`, `prune --volumes`, `rm -rf`, `setenforce 0`, `chmod 777`, and anything that switches the firewall off.

## 📖 Known faults

| What you see | Usual cause | Fix |
| --- | --- | --- |
| Browser: "server not found" | the name is missing in `/etc/hosts` | [chapter 12](12-caddy.md), step 3 |
| Browser: "connection timed out" | firewall, or your laptop has another address | `ip -br address` on the laptop, compare with [chapter 03](03-firewall.md) |
| Browser: "not secure", on every site at home | the server's clock is wrong, or the browser doesn't trust Caddy | `timedatectl` on fedorabms; [chapter 12](12-caddy.md), step 4 |
| `502 Bad Gateway` | the app is down or still starting | `homelab log <app>` |
| AI features fail, the apps work | desktop off or asleep, or the model server stopped | switch it on; `systemctl --user start llama-server` |
| AI is slow for a moment | another app asked for another model | normal: the card holds one at a time |
| AI answers `401` | the two machines have different keys | [chapter 16](16-maintenance.md), last section |
| `Unit dossier.service not found` | an error in a Quadlet file | `/usr/libexec/podman/quadlet -dryrun -user` names the line |
| `permission denied` on a folder | SELinux label | `sudo ausearch -m avc -ts recent`, then `ls -Z` |
| Exit code 126 with `lost+found` | `:z` on a whole disk | [chapter 07](07-model-disk.md), step 4 |
| `no such secret` | a secret was never created | `podman secret ls`; the app's page |
| The first AI answer after a restart takes minutes | the translated GPU code is not kept, or the driver or image is new | [chapter 09](09-llama-server.md), "If it doesn't start" |
| Dossier's connection test fails, later it works | the test gives up after 60 seconds | wait a minute, test again |
| Everything is down after a reboot | linger is off | `sudo loginctl enable-linger "$USER"` |
| `nvidia-smi` fails after an update | no module for the new kernel | choose the older kernel in the boot menu, then `sudo gpu-kernel-check` |
| SearXNG in Open WebUI: `403` | JSON is off | [SearXNG](../apps/searxng/README.md) |
| The Researcher finds nothing | search engines block the server for a while | wait an hour; test the search page itself |
| DEVSIM: `Convergence failure!` on simple examples | Intel MKL 2026 | [simlab](../simulation/simlab/README.md) |

## 🩺 Things that look wrong and aren't

- `podman ps` shows no `(healthy)` for Dossier and Open WebUI. Use `homelab`.
- `podman stats` shows the whole machine's memory as the limit. The real limit is set by systemd: `systemctl --user show open-webui -p MemoryMax`.
- `dnf` prints its times in UTC.
- "Failed to enable unit … transient or generated": Quadlet services start at boot because of their `[Install]` section. Don't use `enable`.

🏠 [README](../README.md) · ⬅️ [🧰 16 Maintenance](16-maintenance.md) · [🎯 18 Setup plan](18-setup-plan.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
