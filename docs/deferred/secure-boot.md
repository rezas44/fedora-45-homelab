# 🛡️ Secure Boot on the desktop (not enabled)

🏠 [README](../../README.md)

> [!NOTE]
> Left off on purpose. It mattered mainly for games with strict anti-cheat software.

## To switch it on later

🖥️ **homeserver.** The NVIDIA module must be signed with a key your PC trusts. **[📖 docs-verified]**

```bash
sudo dnf install mokutil openssl
sudo ls /etc/pki/akmods/certs/
```

If the folder is empty, make a key with `sudo kmodgenca -a`. Then:

```bash
sudo mokutil --import /etc/pki/akmods/certs/public_key.der
sudo mokutil --list-new
sudo systemctl reboot
```

Choose a simple one-time password when asked. At the blue screen, **press a key within about 10 seconds**: Enroll MOK → Continue → Yes → the password → Reboot. After that, switch Secure Boot on in the BIOS.

## Verify

```bash
mokutil --sb-state
modinfo -F signer nvidia
nvidia-smi
```

If `nvidia-smi` fails with "Key was rejected by service", the key isn't enrolled. Switch Secure Boot off again and repeat the import.

## Sources

- RPM Fusion, Secure Boot: https://rpmfusion.org/Howto/Secure%20Boot

---

*Part of [Fedora 45 Homelab](../../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../../docs/LICENSE).*
