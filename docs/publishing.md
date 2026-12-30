# ⬆️ Put this repository on GitHub

🏠 [README](../README.md)

From the laptop, with `git` and `gh`. All commands: 💻 **X1C** (fish).

## 1. Is Git ready?

```fish
gh auth status
git config --global user.name
git config --global user.email
ssh -T git@github.com
```

- `gh auth status` must say you are logged in as `rezas44`. If not: `gh auth login`.
- The last line answers "Hi rezas44! You've successfully authenticated" if GitHub knows your SSH key. If it says `Permission denied (publickey)`, use HTTPS, which needs no key:

```fish
gh config set -h github.com git_protocol https
gh auth setup-git
```

With a working SSH key:

```fish
gh config set -h github.com git_protocol ssh
```

> [!TIP]
> Your e-mail address is stored in every commit, for everyone to see. GitHub gives you a private one that ends in `users.noreply.github.com`: Settings → Emails → "Keep my email addresses private". Set it with `git config --global user.email "..."`.

## 2. Unpack and check

```fish
mkdir -p ~/Projects
unzip ~/Downloads/fedora-45-homelab.zip -d ~/Projects
cd ~/Projects/fedora-45-homelab
bash tools/check-all.sh
```

Every line must start with `OK`. The check for container files is skipped if Podman isn't installed.

## 3. First commit

```fish
git init -b main
git config core.hooksPath tools/hooks
git add .
git status --short
git commit -m "Fedora 45 homelab: first version"
```

The second line switches on a guard: from now on, Git refuses a commit that contains something like a key or a password.

## 4. Upload, private first

```fish
gh repo create fedora-45-homelab --private --source=. --remote=origin --push --description "Fedora 45 homelab: local AI, self-hosted research apps and semiconductor simulation"
gh repo view --web
```

Look through it in the browser.

## 5. Make it public, if you want to

```fish
gh repo edit --visibility public --accept-visibility-change-consequences
gh repo edit --add-topic fedora --add-topic homelab --add-topic podman --add-topic quadlet --add-topic llama-cpp --add-topic semiconductor --add-topic self-hosted
```

It shows your home network's internal addresses (`192.168.0.x`). They can't be reached from the internet, and nearly every home uses the same ones.

## Later changes

```fish
cd ~/Projects/fedora-45-homelab
bash tools/check-all.sh
git add .
git commit -m "Describe the change"
git push
```

## If a secret ever gets out

Deleting the file is not enough: the old version stays in the history. **Replace the secret first**, at the service that issued it. Then clean up the history.

## If something goes wrong

| Message | Fix |
| --- | --- |
| `Name already exists on this account` | the repository is already there: `git remote add origin git@github.com:rezas44/fedora-45-homelab.git`, then `git push -u origin main` |
| `Author identity unknown` | `git config --global user.name "..."` and `user.email "..."` |
| GitHub shows a commit as "Unverified" | add your public SSH key on GitHub a second time, as type **Signing Key**. Then `git config gpg.format ssh`, `git config user.signingkey ~/.ssh/<YOUR KEY>.pub`, `git config commit.gpgsign true` |
| `Permission denied (publickey)` | step 1, the HTTPS part, then `git remote set-url origin https://github.com/rezas44/fedora-45-homelab.git` and `git push -u origin main` |
| The commit stops with "API key or token" | the guard found something; it names the file and line |

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
