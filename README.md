# ⚡ DH101 // CYBERPUNK PORTAL

> **COURSE:** Digital Humanities 101 — Spring 2026  
> **INSTITUTION:** Denison University  
> **OPERATOR:** Aidan Smith ([@aidansmith07](https://github.com/aidansmith07))  
> **SYSTEM STATUS:** `ONLINE` // THEMES: `CYBERPUNK NEON (DARK) & SCI-FI LAB (LIGHT)` // MOBILE: `OPTIMIZED`  

Welcome to the central datastream and web portal for **DH 101: Introduction to Digital Humanities**. This repository hosts an interactive cyberpunk web interface, weekly making lab logs, critical reflection essays, and a verified operator dossier.

---

## 🌐 Quick Access Links

- **Main Web Portal:** Open [`index.html`](./index.html) in your browser (or view via GitHub Pages)
- **Operator Dossier & Qualifications:** [`pages/about.html`](./pages/about.html) or [`index.html#qualifications`](./index.html#qualifications)
- **Style System:** [`assets/css/cyberpunk.css`](./assets/css/cyberpunk.css)
- **Jekyll Site Config:** [`_config.yml`](./_config.yml) & [`_layouts/default.html`](./_layouts/default.html)

---

## ⚡ Qualifications & Credentials (Open Spot)

A dedicated qualifications section has been configured in two locations:

1. **Interactive Web Portal:** Section `[ 01 // QUALIFICATIONS & CREDENTIALS ]` in [`index.html`](./index.html). Contains customizable cyberpunk HUD cards for:
   - Academic Background (Denison University)
   - Technical & Digital Humanities Competencies
   - Fieldwork, Research & Prototyping Projects
   - Honors, Awards & Leadership
2. **Markdown Dossier:** Section `## Qualifications & Credentials` in [`pages/about.html`](./pages/about.html).

> Look for the `<!-- [EDIT HERE] -->` comments to quickly inject your major, graduation year, specific skills, and accomplishments!

---

## ⚙️ Weekly Makes (Labs & Artifacts)

| Week | Focus Area | Lab Log |
| :--- | :--- | :--- |
| **01** | Reverse Engineering | [makes/week01.html](./makes/week01.html) |
| **03** | Digital Making 03 | [makes/week03.html](./makes/week03.html) |
| **04** | Digital Making 04 | [makes/week04.html](./makes/week04.html) |
| **05** | Digital Making 05 | [makes/week05.html](./makes/week05.html) |
| **06** | Digital Making 06 | [makes/week06.html](./makes/week06.html) |
| **07** | Digital Making 07 | [makes/week07.html](./makes/week07.html) |
| **08** | Digital Making 08 | [makes/week08.html](./makes/week08.html) |
| **09** | Digital Making 09 | [makes/week09.html](./makes/week09.html) |
| **10** | Digital Making 10 | [makes/week10.html](./makes/week10.html) |
| **11** | Digital Making 11 | [makes/week11.html](./makes/week11.html) |
| **12** | Digital Making 12 | [makes/week12.html](./makes/week12.html) |
| **13** | Digital Making 13 | [makes/week13.html](./makes/week13.html) |

---

## ✦ Weekly Reflections (Critical Theory & AI)

| Week | Theoretical Inquiry | Reflection Entry |
| :--- | :--- | :--- |
| **01** | What Counts as “Making” in the Age of AI? | [reflections/week01.html](./reflections/week01.html) |
| **02** | Algorithmic Agency | [reflections/week02.html](./reflections/week02.html) |
| **03** | Digital Materiality | [reflections/week03.html](./reflections/week03.html) |
| **04** | Critical Data Studies | [reflections/week04.html](./reflections/week04.html) |
| **05** | Surveillance & Algorithmic Power | [reflections/week05.html](./reflections/week05.html) |
| **06** | Geospatial Ethics | [reflections/week06.html](./reflections/week06.html) |
| **07** | Midterm Synthesis | [reflections/week07.html](./reflections/week07.html) |
| **08** | Labor in Machine Learning | [reflections/week08.html](./reflections/week08.html) |
| **09** | Curation as Creative Act | [reflections/week09.html](./reflections/week09.html) |
| **10** | Physical vs. Digital Resistance | [reflections/week10.html](./reflections/week10.html) |
| **11** | Algorithmic Accountability | [reflections/week11.html](./reflections/week11.html) |
| **12** | Public Humanities | [reflections/week12.html](./reflections/week12.html) |
| **13** | Future Horizons & Synthesis | [reflections/week13.html](./reflections/week13.html) |

---

## 📁 Course Policies & Dossier Pages

- **About Me & Operator Dossier:** [`pages/about.html`](./pages/about.html)
- **How I Use AI:** [`pages/how-i-use-ai.html`](./pages/how-i-use-ai.html)
- **Sustainability & Ethics:** [`pages/sustainability.html`](./pages/sustainability.html)
- **Accessibility Statement:** [`pages/accessibility.html`](./pages/accessibility.html)
- **Markdown Reference:** [`pages/markdown-guide.html`](./pages/markdown-guide.html)
- **AI Use Log Template:** [`ai-log/template-ai-log.html`](./ai-log/template-ai-log.html)

---

## 🚀 How to View & Preview

1. **Direct Browser View:** Double-click [`index.html`](./index.html) or open it with Live Server in VS Code.
2. **GitHub Pages Deployment:** Once pushed to GitHub, enable GitHub Pages under *Settings > Pages* (deploy from `main` branch root). The site is plain HTML, so no build step runs on GitHub.

## 🛠 Editing Makes, Reflections & Pages

The `.md` files in `makes/`, `reflections/`, `pages/` and `ai-log/` are the sources. Each one has a styled cyberpunk `.html` page next to it (e.g. `makes/week03.md` → `makes/week03.html`), and that `.html` page is what the portal links to.

After editing any `.md` file, rebuild the pages from the repository root:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\build-pages.ps1
```

Commit both the `.md` and the regenerated `.html` files. Don't edit the `.html` pages by hand: the next build overwrites them.

This is a test