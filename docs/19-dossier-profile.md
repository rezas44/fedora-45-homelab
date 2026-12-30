# 👤 19 Fill in Dossier

🏠 [README](../README.md) · ⬅️ [🎯 18 Setup plan](18-setup-plan.md) · [🎛️ 20 Finish Open WebUI](20-open-webui-setup.md) ➡️

## 🎯 What

A complete Dossier: your profile, how it writes, where it searches, and a daily agent.

## 💡 Why

Dossier only writes what your profile proves. Two hours here improve every application after it. The menu names are those of version 1.16. **[📖 docs-verified]**

## 🔧 Steps

### 1. Decide on two profiles

One profile can't serve a professor and a factory. Dossier keeps several, which share your contact details, languages and "Facts about me":

| Profile | For | Leads with | Leaves out |
| --- | --- | --- | --- |
| **Research** | RA, master's, PhD | thesis, publication, simulation tools | |
| **Industry** | engineering jobs | industrial training, projects, practical tools | the thesis |

Fill in the first one completely. Then copy it (**New profile** in the sidebar, "Copy of") and take out what doesn't belong.

### 2. Import your CV

Profile → **Import from a resume.** Choose the most complete CV you have, as PDF, Word or Markdown, up to 5 MB. A scan doesn't work: the file must contain real text.

The local model needs a minute or two and shows what it found **before** anything is saved. Check every date, number and name. It is a small model and it mixes things up, most often dates and which bullet belongs to which project.

### 3. Go through the sections

| Section | What to write |
| --- | --- |
| **Basics** | name, e-mail, city, country, LinkedIn. Leave the date of birth empty unless a country expects it |
| **Headline and summary** | 6 to 10 words, then two or three sentences: who you are, your strongest proof, what you look for |
| **Experience** | paid work and internships, under their true names. "Industrial Trainee" is a role; a course isn't |
| **Projects** | the thesis goes here in **Research**. What you built, with which tool, what came out, with numbers |
| **Education** | degree, university, dates. CGPA in Notes, so that you decide when it shows |
| **Publications** | the full citation. Write "submitted" or "under review" if that is the truth |
| **Certifications** | course certificates, with the link to check them |
| **Skills** | only what you could explain in an interview. Attach each one to the project where you used it |
| **Languages** | with honest levels |
| **References** | they stay private unless you include them. Ask each person first |
| **Facts about me** | what a CV doesn't say: when you can start, that you need full funding, test scores with their date, why you chose this field |

Each bullet: **verb + what + tool + result.** "Simulated three absorber layers in SCAPS-1D and found the thickness that gave the highest efficiency" beats "Worked on solar cells".

Below the sections, **What this profile is looking for** needs two answers before scoring works:

- **Levels:** Internship to Entry level
- **Where it wants to work:** for Research, switch on moving and name the countries; for Industry, your city and a distance

> [!NOTE]
> The strength meter gives 30 of its 100 points for a paid role. A fresh graduate may stop at 70. That is fine. Never invent a job to fill it.

### 4. How it writes

Settings, group **Writing**:

| Where | Setting | Value |
| --- | --- | --- |
| AI provider | Model | `generalist` |
| | Thinking | Off |
| | Timeout, in seconds | `600`, because loading a model takes time too |
| | Never invent experience | **on** |
| | Creativity | Faithful |
| | Write the daily note with AI | off, it only loads the model for nothing |
| Documents | Write documents in | English |
| | Paper size | A4 |
| | Cover letter tone | Direct (choose Formal for professors, per application) |
| | Include references | on |
| Prompts | the four texts | from [`prompts/dossier.md`](../prompts/dossier.md) |
| Scoring | Score postings with | Your AI model |

Press **Test connection** after changing the provider.

> [!CAUTION]
> The other scoring services, and **Settings → MCP connector**, send your profile to a company outside your home. Leave them off if your CV should stay with you.

### 5. Where it searches

Settings → Job search. Start with these:

| Portal | Key | Good for |
| --- | --- | --- |
| **FreeHire** | none | tech jobs from companies' own pages. Weak for Bangladesh, no scholarships |
| **JSearch** | free plan, a limited number of searches a month | most countries, also Bangladesh |
| **Himalayas**, **Remotive** (under Browse portals) | none | remote work |

Under **Leave out these employers**, add names you never want to see.

**Scholarships, RA and PhD places are rarely on job portals.** Find them with the Researcher, changedetection.io and FreshRSS. Then bring them in: **New application**, paste the whole text of the call. For places you only want to remember: Positions → **Add a position**.

EURAXESS, FindAPhD and Academic Positions block programs that read their pages. Use their own e-mail alerts instead, and don't try to get around the block.

### 6. The daily agent

After a week of searching by hand, when you know which searches are good: Settings → Job agent.

| Setting | Value | Why |
| --- | --- | --- |
| Searches | 1 or 2 | the free plan's limit is small |
| Runs after | an hour when the desktop is **on**, for example 19:00 | it needs the model |
| Keep postings that cover | at least half | |
| Postings scored per run | 10 | about the time of a tea |
| Prepare drafts on its own | **off** | you decide what is worth an application |

### 7. Alerts

Settings → Notifications → Add → ntfy. Server `https://ntfy.sh`, topic: a **second** long random name (`openssl rand -hex 16`), and subscribe to it on your phone. The messages name the job and the company, never your documents. Switch on: *Agent run finished* with "Only when there's something new", *An interview tomorrow*, *A follow-up is due*.

### 8. If you have an export file

Settings → Data and backups → **Import** reads a Dossier export and shows what it holds before it does anything.

> [!CAUTION]
> **An import replaces everything:** profiles, applications, notes and settings. Saved keys stay, and so does the AI connection, which comes from the container file. Dossier saves a backup of the old state first. Import at the start, not after weeks of work.

## ✅ Verify: one real application

1. Take a posting you really want. **New application**, paste it.
2. Compare the list of requirements with the posting. Did it miss one?
3. Read the resume line by line. **Can you prove every line in an interview?** If not, fix the profile, not the document.
4. Change the letter until it sounds like you. Read it aloud.
5. Download the PDF, open it, and check the page breaks.
6. Send it yourself, then set the status. Dossier doesn't send anything on its own.

## 🔁 Keep it alive

Ten minutes on the first of each month: new skills, new results, the paper's status. And whenever you correct the same thing twice in a document, correct it in the profile.

## 📚 Sources

- Dossier wiki: https://github.com/AienTech/dossier/wiki

🏠 [README](../README.md) · ⬅️ [🎯 18 Setup plan](18-setup-plan.md) · [🎛️ 20 Finish Open WebUI](20-open-webui-setup.md) ➡️

---

*Part of [Fedora 45 Homelab](../README.md) by [rezas44](https://github.com/rezas44), written with [Claude](https://claude.com). Licensed under [CC BY-SA 4.0](../docs/LICENSE).*
