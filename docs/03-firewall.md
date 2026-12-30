# 🔥 03 Firewall

🏠 [README](../README.md) · ⬅️ [🔑 02 SSH](02-ssh.md) · [🔄 04 Updates](04-updates.md) ➡️

## 🎯 What

Close everything, then open each service for named devices only.

## 💡 Why

- Fedora KDE starts in the zone `FedoraWorkstation`, which lets the whole network reach every port from 1025 to 65535. That includes the AI server's port.
- A **rich rule** names who (source), where (destination) and what (service or port). Any other device gets no answer.

> [!WARNING]
> Add the rules **before** you change the zone. The other order locks you out of SSH.

## 🔧 Steps

### 1. homeserver

🖥️ **homeserver** **[✅ ran here]**

```bash
sudo firewall-cmd --permanent --zone=FedoraServer --add-rich-rule='rule family="ipv4" source address="192.168.0.201" destination address="192.168.0.200" service name="ssh" accept'
sudo firewall-cmd --permanent --zone=FedoraServer --add-rich-rule='rule family="ipv4" source address="192.168.0.202" destination address="192.168.0.200" service name="ssh" accept'
sudo firewall-cmd --permanent --zone=FedoraServer --add-rich-rule='rule family="ipv4" source address="192.168.0.203" destination address="192.168.0.200" service name="ssh" accept'
sudo firewall-cmd --permanent --zone=FedoraServer --add-rich-rule='rule family="ipv4" source address="192.168.0.203" destination address="192.168.0.200" port port="8080" protocol="tcp" accept'
sudo firewall-cmd --permanent --zone=FedoraServer --remove-service=ssh --remove-service=cockpit --remove-service=dhcpv6-client
sudo firewall-cmd --reload
sudo firewall-cmd --set-default-zone=FedoraServer
```

The fourth rule is for the model server ([chapter 09](09-llama-server.md)): only fedorabms may use it.

### 2. fedorabms

🗄️ **fedorabms** already uses the zone `FedoraServer`. **[✅ ran here]**

```bash
for ip in 192.168.0.200 192.168.0.201 192.168.0.202; do
    for service in ssh https cockpit; do
        sudo firewall-cmd --permanent --zone=FedoraServer --add-rich-rule="rule family=\"ipv4\" source address=\"$ip\" destination address=\"192.168.0.203\" service name=\"$service\" accept"
    done
done
sudo firewall-cmd --permanent --zone=FedoraServer --remove-service=ssh --remove-service=cockpit --remove-service=dhcpv6-client
sudo firewall-cmd --reload
```

`cockpit` is the web console on port 9090. Leave it out if you don't use it.

## ✅ Verify

On each server: the zone is `FedoraServer`, `services:` and `ports:` are empty, and only your rules are listed.

```bash
sudo firewall-cmd --get-active-zones
sudo firewall-cmd --list-all
```

If the network card still sits in another zone, NetworkManager has pinned it:

```bash
nmcli -g NAME,DEVICE connection show --active
sudo nmcli connection modify "Wired connection 1" connection.zone FedoraServer
```

Use the name from the first command.

💻 **X1C**: open a **new** SSH window before you close the old one. Later, when the model server runs, this must fail:

```fish
curl --max-time 5 http://192.168.0.200:8080/health
```

## ⚖️ What you give up

KDE Connect, LocalSend, Steam Remote Play and similar tools on the desktop stop finding other devices. Open each one on purpose if you miss it.

## ⏪ Undo

```bash
sudo firewall-cmd --set-default-zone=FedoraWorkstation
```

Remove one rule by running its command again with `--remove-rich-rule` in place of `--add-rich-rule`, then `--reload`.

## 📚 Sources

- Rich rules: https://firewalld.org/documentation/man-pages/firewalld.richlanguage.html
- Zones: https://firewalld.org/documentation/zone/

🏠 [README](../README.md) · ⬅️ [🔑 02 SSH](02-ssh.md) · [🔄 04 Updates](04-updates.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
