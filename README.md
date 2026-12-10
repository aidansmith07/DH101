# DH101 // Cyber Archive

> **Course:** Digital Humanities 101, Denison University  
> **Author:** Aidan Smith ([@aidansmith07](https://github.com/aidansmith07))  
> **Live site:** <https://aidansmith07.github.io/DH101/>

My portfolio for DH 101: weekly makes, weekly reflections on AI, and pages on how I use AI, sustainability, and accessibility.

---

## Weekly Makes

| Week | Make | Page |
| :--- | :--- | :--- |
| 01 | Reverse Engineering (Photogrammar) | [week01](https://aidansmith07.github.io/DH101/makes/week01.html) |
| 03 | Selfie & Identity | [week03](https://aidansmith07.github.io/DH101/makes/week03.html) |
| 04 | Comic & Storytelling | [week04](https://aidansmith07.github.io/DH101/makes/week04.html) |
| 05 | GIF & Remix Culture | [week05](https://aidansmith07.github.io/DH101/makes/week05.html) |
| 06 | Text & Distant Reading | [week06](https://aidansmith07.github.io/DH101/makes/week06.html) |
| 07 | Mapping AI Worlds | [week07](https://aidansmith07.github.io/DH101/makes/week07.html) |
| 08 | Networks of Knowledge & Power | [week08](https://aidansmith07.github.io/DH101/makes/week08.html) |
| 09 | Bots & Generators | [week09](https://aidansmith07.github.io/DH101/makes/week09.html) |
| 10 | Games & Play (Twine) | [week10](https://aidansmith07.github.io/DH101/makes/week10.html) |
| 11 | AI & Labor | [week11](https://aidansmith07.github.io/DH101/makes/week11.html) |
| 12 | AI & Ecology | [week12](https://aidansmith07.github.io/DH101/makes/week12.html) |
| 13 | Futures of AI & Humanity | [week13](https://aidansmith07.github.io/DH101/makes/week13.html) |

## Weekly Reflections

| Week | Reflection | Page |
| :--- | :--- | :--- |
| 01 | What Counts as Making? | [week01](https://aidansmith07.github.io/DH101/reflections/week01.html) |
| 02 | Can AI Define Us? | [week02](https://aidansmith07.github.io/DH101/reflections/week02.html) |
| 03 | Authenticity & AI | [week03](https://aidansmith07.github.io/DH101/reflections/week03.html) |
| 04 | Collaborator, Tool, or Plagiarist? | [week04](https://aidansmith07.github.io/DH101/reflections/week04.html) |
| 05 | Who Owns AI-Made Art? | [week05](https://aidansmith07.github.io/DH101/reflections/week05.html) |
| 06 | When Machines Read for Us | [week06](https://aidansmith07.github.io/DH101/reflections/week06.html) |
| 07 | AI's Global Geographies | [week07](https://aidansmith07.github.io/DH101/reflections/week07.html) |
| 08 | Visibility in AI Networks | [week08](https://aidansmith07.github.io/DH101/reflections/week08.html) |
| 09 | Creativity & Generative AI | [week09](https://aidansmith07.github.io/DH101/reflections/week09.html) |
| 10 | AI, Play & Narrative | [week10](https://aidansmith07.github.io/DH101/reflections/week10.html) |
| 11 | The Invisible Work of AI | [week11](https://aidansmith07.github.io/DH101/reflections/week11.html) |
| 12 | Is AI Sustainable? | [week12](https://aidansmith07.github.io/DH101/reflections/week12.html) |
| 13 | Imagining AI Futures | [week13](https://aidansmith07.github.io/DH101/reflections/week13.html) |
| 14 | Final Reflection: Staying Human | [week14](https://aidansmith07.github.io/DH101/reflections/week14.html) |

## Pages

- [About Me](https://aidansmith07.github.io/DH101/pages/about.html)
- [How I Use AI](https://aidansmith07.github.io/DH101/pages/how-i-use-ai.html)
- [AI Use Log](https://aidansmith07.github.io/DH101/ai-log/ai-use-log.html)
- [Sustainability & Ethics](https://aidansmith07.github.io/DH101/pages/sustainability.html)
- [Accessibility Statement](https://aidansmith07.github.io/DH101/pages/accessibility.html)

---

## Repository Structure

```
index.html            Homepage (portal)
404.html              Not-found page; redirects old .md links to their .html pages
makes/                Weekly makes: weekNN.md (source) + weekNN.html (built page)
reflections/          Weekly reflections: weekNN.md + weekNN.html
pages/                About, How I Use AI, Sustainability, Accessibility
ai-log/               AI Use Log
assets/css/           cyberpunk.css (site theme, dark and light)
assets/js/            cyber-theme.js (theme toggle and mobile menu)
assets/makes/weekNN/  Images and files for each make
scripts/              build-pages.ps1 (builds the .html pages from the .md sources)
```

## Editing and Building

The `.md` files in `makes/`, `reflections/`, `pages/` and `ai-log/` are the sources. After editing one, rebuild the styled `.html` pages from the repository root:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\build-pages.ps1
```

Commit both the `.md` and the regenerated `.html` files. Don't edit the `.html` pages by hand: the next build overwrites them. GitHub Pages serves the `main` branch root; the Markdown sources themselves are not published.

## License

[MIT](LICENSE) © 2026 Aidan Smith
