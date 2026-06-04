# Digital & Data Sovereignty — Advanced Specialization

> Engagement toolkit for Microsoft partners pursuing the **Microsoft Digital & Data Sovereignty (Microsoft Cloud for Sovereignty) Advanced Specialization** audit.

> **Program window:** V1.2, active **January 1 – June 30, 2026**.

---

## 🎯 Purpose

This repository gives consultants a structured, jurisdiction-aware engagement framework to guide partner organisations through the Advanced Specialization audit for **regulated industries and public sector** customers. It includes:

- **GitHub Issues** as the engagement task board — one issue per Module B control with evidence checklists
- **Documentation site** (Astro / Starlight) with detailed evidence guidance for each control
- **Engagement Agent** — an AI assistant that knows every control, regulation, and Sovereign Landing Zone pattern
- **Engagement Playbook** — offering one-pager, qualification questionnaire, discovery workshop, WAF assessment, reference architectures, deliverable templates
- **Automated issue creation** — recreates audit issues each year, 9 months before the next audit

---

## ⚠️ Module A is a prerequisite — not re-audited here

The Digital Sovereignty audit covers **Module B only** (8 hours, conducted by ISSI).
**Module A (Azure Essentials Cloud Foundation) is a prerequisite.** Partners must already
hold an active Module A pass from another A+B audit completed in the **last 2 years**
(or AEMSP 3.A in the last calendar year). Module A is **not re-audited** in the Digital
Sovereignty audit.

Module A content is included in this repo as **reference only** so consultants
understand the prerequisite landscape.

---

## 🚀 Getting Started

This repo is a **GitHub Template**. Click **"Use this template"** (not Fork) to create your own copy.

### 1. Use this template

Click **Use this template → Create a new repository** and choose your GitHub organisation.

### 2. Set your site URL

In `astro.config.mjs`, the site URL is read from the `ASTRO_SITE` environment variable.
Add it as a **repository variable** (not a secret):

- Go to your repo → **Settings → Secrets and variables → Actions → Variables**
- Add variable `ASTRO_SITE` = `https://YOUR_ORG.github.io/YOUR_REPO_NAME`

Optionally also add `ASTRO_GITHUB_URL` = `https://github.com/YOUR_ORG/YOUR_REPO_NAME`.

### 3. Enable GitHub Pages

Go to your repo → **Settings → Pages → Source** → select **GitHub Actions**.

### 4. Create the engagement issues

Go to **Actions → Create Audit Engagement Issues → Run workflow**.

Enter the year of the next audit (e.g. `2027`). The workflow creates one issue per
Module B control plus a Pre-Qualification Gate issue, all attached to an `Audit
<year>` milestone.

### 5. Done

- Issues appear as your engagement task board 📋
- The documentation site deploys automatically on push to `main` 🌐
- Use the Engagement Agent for guided assistance 🤖

---

## 🤖 Engagement Agent

This repo ships with a **GitHub Custom Agent** — a purpose-built Copilot agent that
knows every Module B control, the four official audit categories, the regulatory
overlays (GDPR / NIS2 / DORA / EU Data Boundary / country-specific), and the
Sovereign Landing Zone reference patterns.

### Using the Engagement Agent on GitHub.com

1. Go to **github.com/copilot** (or open Copilot in your repo)
2. Click the agent selector dropdown
3. Choose **Engagement Agent**
4. Ask anything:

> *"What should we work on first?"*
> *"What evidence do we need for B.1.2?"*
> *"Customer is hybrid-only — can we use them?"*
> *"How do we evidence Customer Lockbox for B.3.1?"*
> *"Which SLZ archetype fits a DORA-regulated bank?"*

The agent reads the repository documentation and open GitHub Issues to give you contextual, step-by-step guidance.

The agent profile is defined in [`.github/agents/engagement-agent.agent.md`](.github/agents/engagement-agent.agent.md).

---

## 📅 Annual Audit Cycle

The `Create Audit Engagement Issues` workflow runs on a **schedule** to create a
fresh set of issues for the next audit cycle, 9 months after the previous audit.

A Digital Sovereignty Pass is valid for **two (2) years** as the audit-cycle anchor
(the program guide also references a one-calendar-year program status term — see
[FAQ](./src/content/docs/faq.mdx) for the reconciliation). The default schedule
fires 9 months after a June audit — adjust the cron month in
`.github/workflows/create-issues.yml` to match your audit timing.

---

## 🖥️ Local Development

```bash
npm install
npm run dev
```

---

## 📁 Structure

```
├── .github/
│   ├── agents/engagement-agent.agent.md   # GitHub Custom Agent definition
│   ├── memories/mdx-content.md            # MDX authoring rules
│   ├── ISSUE_TEMPLATE/                    # Innersource issue templates
│   ├── PULL_REQUEST_TEMPLATE.md
│   ├── scripts/create-issues.sh           # Issue creation script
│   └── workflows/
│       ├── deploy.yml                     # Build & deploy to GitHub Pages
│       └── create-issues.yml              # Annual issue creation
├── CONTRIBUTING.md
├── CODEOWNERS
└── src/content/docs/
    ├── index.mdx / overview.mdx / requirements.mdx / audit-process.mdx / ...
    ├── module-a/                          # Reference only — prerequisite, not re-audited
    ├── module-b/                          # In-scope audit (4 categories × controls B.1.1 → B.4.2)
    │   ├── 1-assess/
    │   ├── 2-design-poc-pilot/
    │   ├── 3-delivery/
    │   └── 4-review-release/
    ├── engagement/                        # Offering, questionnaire, workshop, WAF, deliverables
    └── innersource/                       # Contributing, governance, roadmap
```

---

## 📄 License

Content is provided for partner enablement purposes. Refer to your Microsoft
Partner Agreement for usage terms.
