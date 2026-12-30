# 🌍 Remote access (not set up yet)

🏠 [README](../../README.md)

> [!NOTE]
> Planned, not built. This page records what has to be decided.

## 🎯 Goal

Reach the apps and servers from anywhere, and from your phone, without opening them to the internet.

## 🧭 The rule

Use a private network (VPN). Never forward ports for SSH, Dossier or Open WebUI on the router.

## 1. Do you have a public address?

Compare the WAN address on your router's status page with this:

```bash
curl -4 https://ifconfig.co
```

- **Same address:** plain WireGuard can work.
- **Different, or the router shows `100.64.x.x` to `100.127.x.x`:** your provider shares one address between customers (CGNAT). Nobody can connect in from outside, so you need a service such as Tailscale that connects from the inside.

## 2. WireGuard or Tailscale

| | WireGuard | Tailscale |
| --- | --- | --- |
| Works behind CGNAT | no | yes |
| Third party involved | none | yes, for logins and connecting devices |
| Open port on the router | one | none |
| Effort | more | less |

## 3. What else changes

- fedorabms is the entry point, because it is always on.
- The firewall rules name home addresses only. The VPN's addresses need their own rules.
- Phones need a DNS server for the `home.arpa` names, and Caddy's certificate installed.
- The desktop must be on, or be woken from fedorabms.

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
