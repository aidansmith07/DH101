# Accessibility Statement // DH101 Cyber Archive

> **SYSTEM CLEARANCE:** LEVEL-1 OPERATOR // PUBLIC ACCESS  
> **INSTITUTION:** Denison University — Digital Humanities 101 (Spring 2026)  
> **OPERATOR:** Aidan Smith  
> **STANDARDS BASELINE:** W3C Web Content Accessibility Guidelines (WCAG) 2.1 Level AA  
> **LAST EVALUATED & AUDITED:** December 2026  

---

## 1. Executive Summary & Commitment

At Denison University, **Digital Humanities 101: Critical Making, AI Reflection & Digital Culture** explores how algorithmic systems, digital interfaces, and computational artifacts intersect with human experience. A core tenet of critical digital humanities praxis is that **digital spaces must be universally accessible, equitable, and navigable for everyone**, including individuals with visual, auditory, cognitive, physical, or motor disabilities.

This course website—built with a high-concept cyberpunk terminal design system—proves that immersive visual aesthetics and rigorous digital accessibility are not mutually exclusive. The platform has been engineered to adhere strictly to the **W3C Web Content Accessibility Guidelines (WCAG) 2.1 Level AA** standards across all pages, lab logs, essays, and media artifacts.

---

## 2. Accessibility Principles Implementation (POUR)

Our accessibility architecture is structured around the four foundational W3C POUR principles:

### I. Perceivable
- **Dual-Mode High-Contrast Color System:** The platform offers two distinct themes:
  - **Cyberpunk Neon (Dark Mode - Default):** Uses deep obsidian surfaces (`#07080d`) paired with radiant cyan (`#00f0ff`), yellow (`#ffe600`), and pink (`#ff007f`) accents, generating contrast ratios up to **20.01:1**.
  - **Clean Sci-Fi Lab (Light Mode):** Specifically calibrated for daylight and high-ambient-light environments. Replaces pure neon with deep high-contrast tones (deep cyber teal `#006f84`, amber `#92400e`, and rich slate `#0f172a`), exceeding the 4.5:1 requirement on both light slate backgrounds and white card surfaces.
- **Alternative Text for All Visual Media:** Every image, animated GIF, and diagram across all Weekly Makes includes comprehensive, descriptive alternative text that conveys visual composition, artistic style, and critical humanities context to screen-reader users.
- **Fluid & Scalable Typography:** Headings and body copy leverage CSS `clamp()` and relative units (`rem`), ensuring the layout gracefully reflows up to 200% zoom without horizontal scrolling or text clipping.
- **Subtle Texture Adaptation:** The decorative CRT scanline overlay automatically reduces opacity from 65% in Dark Mode to 12% in Light Mode, preventing visual noise and eye fatigue.

### II. Operable
- **Keyboard-First Navigation:** Every interactive element—including navigation links, theme toggle buttons, weekly cards, and callout links—is fully navigable using standard keyboard inputs (`Tab`, `Shift + Tab`, `Enter`, and `Space`).
- **Skip to Main Content Link:** A dedicated bypass link (`.skip-link`) is embedded as the first focusable element on every page, allowing keyboard and screen-reader users to immediately jump past the HUD system header directly to main content (`#main-content`) in accordance with WCAG 2.4.1.
- **High-Visibility Focus Indicators:** All interactive elements feature prominent, high-contrast `:focus-visible` styling (`3px solid var(--neon-cyan)` with `3px` offset and ambient glow), ensuring active focus states are unmistakably clear (WCAG 2.4.7).
- **Responsive Mobile Navigation Drawer:** On mobile viewports (≤ 768px), the HUD collapses into an accessible slide-down drawer with minimum 44px touch targets (WCAG 2.5.5) that can be dismissed by tapping outside, selecting a link, or pressing the `Escape` key.
- **Reduced Motion Support:** A dedicated `@media (prefers-reduced-motion: reduce)` media query suppresses glitch text animations, status dot pulsations, and transform transitions for users with vestibular sensitivities (WCAG 2.3.3).

### III. Understandable
- **Descriptive Link Text (Zero Ambiguity):** Replaced all generic or ambiguous link phrases (such as "click here", "here", or repetitive "Access Log") with unique, informative link text. Card links incorporate visually hidden context via the `.sr-only` utility and explicit `aria-label` tags (e.g., `Access Week 01 Log : Reverse Engineering`).
- **Semantic Structure & Landmarks:** Pages utilize native HTML5 landmarks (`<header role="banner">`, `<nav>`, `<main role="main">`, `<article>`, and `<footer role="contentinfo">`) to provide screen-reader users with intuitive orientation and landmark jump points.
- **Predictable Theme Persistence:** Theme choices are saved to `localStorage` and executed pre-DOM-render via inline scripts, completely eliminating jarring visual flashes or sudden luminance shifts.

### IV. Robust
- **Assistive Technology Compatibility:** Built with semantic HTML5, CSS custom properties, and standard ARIA attributes (`aria-expanded`, `aria-label`, `aria-controls`, `aria-hidden`) so screen readers can identify navigation, buttons, and their states.
- **Accessible Embeds:** Every third-party embed (Voyant Tools, Google My Maps, Kumu, Twine, and Canva) has a descriptive `title` attribute and a direct link to open it in a new tab.

---

## 3. WebAIM Color Contrast Audit Table

The following color pairings have been mathematically validated using the **WebAIM Color Contrast Checker** algorithm based on the relative luminance formula (`L = 0.2126R + 0.7152G + 0.0722B`):

| Theme Mode | Element / Token | Foreground Hex | Background Hex | Contrast Ratio | WCAG 2.1 AA | WCAG 2.1 AAA |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Dark Theme** | Page Headings (`h1`, `h2`, `h3`) | `#ffffff` | `#07080d` (Deep Obsidian) | **20.01 : 1** | ✅ Pass | ✅ Pass |
| **Dark Theme** | Primary Body Text (`--text-main`) | `#e6edf3` | `#07080d` (Deep Obsidian) | **16.93 : 1** | ✅ Pass | ✅ Pass |
| **Dark Theme** | Primary Body on Panels (`--bg-panel`) | `#e6edf3` | `#0e121c` (Panel Surface) | **15.84 : 1** | ✅ Pass | ✅ Pass |
| **Dark Theme** | Yellow Highlight (`--text-yellow`) | `#ffec43` | `#07080d` (Deep Obsidian) | **16.51 : 1** | ✅ Pass | ✅ Pass |
| **Dark Theme** | Cyan Brand Accent (`--neon-cyan`) | `#00f0ff` | `#07080d` (Deep Obsidian) | **14.20 : 1** | ✅ Pass | ✅ Pass |
| **Dark Theme** | Secondary / Muted Text (`--text-muted`) | `#8b9bb4` | `#07080d` (Deep Obsidian) | **7.09 : 1** | ✅ Pass | ✅ Pass (Large) |
| **Dark Theme** | Pink Accent Text (`--text-pink`) | `#ff4d9e` | `#07080d` (Deep Obsidian) | **6.49 : 1** | ✅ Pass | ✅ Pass (Large) |
| **Dark Theme** | Neon Pink Button Hover Text | `#000000` | `#ff007f` (Neon Pink Fill) | **5.56 : 1** | ✅ Pass | ✅ Pass (Large) |
| **Dark Theme** | Status Dot Indicator (`--neon-green`) | `#00ff66` | `#07080d` (Deep Obsidian) | **14.76 : 1** | ✅ Pass | ✅ Pass |
| **Light Theme** | Primary Body Text on Slate (`--text-main`) | `#0f172a` | `#f1f5f9` (Light Slate) | **16.30 : 1** | ✅ Pass | ✅ Pass |
| **Light Theme** | Primary Body Text on Cards | `#0f172a` | `#ffffff` (White Card) | **17.85 : 1** | ✅ Pass | ✅ Pass |
| **Light Theme** | Secondary / Muted Text (`--text-muted`) | `#475569` | `#f1f5f9` (Light Slate) | **6.92 : 1** | ✅ Pass | ✅ Pass (Large) |
| **Light Theme** | Secondary / Muted Text on Cards | `#475569` | `#ffffff` (White Card) | **7.58 : 1** | ✅ Pass | ✅ Pass |
| **Light Theme** | Deep Cyan Link / Brand (`--neon-cyan`) | `#006f84` | `#f1f5f9` (Light Slate) | **5.31 : 1** | ✅ Pass | ✅ Pass (Large) |
| **Light Theme** | Deep Cyan Link / Brand on Cards | `#006f84` | `#ffffff` (White Card) | **5.82 : 1** | ✅ Pass | ✅ Pass (Large) |
| **Light Theme** | Deep Amber Accent (`--neon-yellow`) | `#92400e` | `#f1f5f9` (Light Slate) | **6.47 : 1** | ✅ Pass | ✅ Pass (Large) |
| **Light Theme** | Deep Amber Accent on Cards | `#92400e` | `#ffffff` (White Card) | **7.09 : 1** | ✅ Pass | ✅ Pass |
| **Light Theme** | Deep Magenta Accent (`--neon-pink`) | `#c2185b` | `#f1f5f9` (Light Slate) | **5.36 : 1** | ✅ Pass | ✅ Pass (Large) |
| **Light Theme** | Deep Magenta Accent on Cards | `#c2185b` | `#ffffff` (White Card) | **5.87 : 1** | ✅ Pass | ✅ Pass (Large) |

> **Audit Outcome:** 100% of text elements exceed the WCAG AA minimum threshold of **4.5 : 1** for standard body copy and **3.0 : 1** for large text and interactive components.

---

## 4. Media & Alternative Text Inventory (All Makes)

In digital humanities scholarship, images are not mere decorations; they are primary visual texts. Every artifact on the site has a text alternative:

| Week | Media | Text alternative |
| :--- | :--- | :--- |
| 01 — Reverse Engineering | Text only (link to Photogrammar) | Descriptive link text |
| 03 — Selfie & Identity | 2 AI-generated portraits | Alt text describing hair, eyes, clothing, framing, and the prompt changes between them |
| 04 — Comic & Storytelling | 6-panel comic | Alt text summarizing the story, plus a full panel-by-panel transcript in an expandable section |
| 05 — GIF & Remix Culture | Animated meme GIF | Alt text describing the motion and the on-screen caption |
| 06 — Text & Distant Reading | 3 Voyant embeds (Cirrus, Trends, Reader) + 2 screenshots | Each embed has a title and a direct link; screenshot alt text includes the actual word counts, the Trends pattern, and Gemini's summary |
| 07 — Mapping AI Worlds | Google My Maps embed + snapshot | Embed title and direct link; snapshot alt text lists the layers, companies, and routes |
| 08 — Networks of Knowledge & Power | Kumu embed + snapshot | Embed title and direct link; snapshot alt text lists every node group and how they connect |
| 09 — Bots & Generators | 11 AI-generated images | Each image has alt text describing what changed from the previous prompt |
| 10 — Games & Play | Playable Twine game | Embed title and a link to play it full-page; the game itself is text-based |
| 11 — AI & Labor | Canva infographic embed | Embed title and direct link |
| 12 — AI & Ecology | Canva infographic embed | Embed title and direct link |
| 13 — Futures of AI & Humanity | AI-generated image | Alt text describing the scene and the banner text, "SUBMISSION THROUGH CONVENIENCE" |

---

## 5. Descriptive Link Policy (Anti-Pattern Eradication)

Ambiguous link text (such as "click here", "read more", or generic "log") severely impairs screen-reader users navigating via links lists (e.g., NVDA `Insert + F7` or VoiceOver rotor). The following conventions are strictly enforced:

```html
<!-- ACCESSIBLE PATTERN IMPLEMENTED ACROSS ALL 26 CARDS -->
<a href="makes/week01.html" class="card-link" aria-label="Access Week 01 Make Log: Reverse Engineering">
  Access Week 01 Log <span class="sr-only">: Reverse Engineering</span> →
</a>
```

- **Visual Clarity:** Sighted users see clean, concise labels (`Access Week 01 Log →`).
- **Screen Reader Context:** Assistive devices announce the complete, unambiguous destination: *"Access Week 01 Make Log: Reverse Engineering, link"*.

---

## 6. Changes I Made and Why

- **Descriptive card links:** the homepage cards originally all said "Access Log →". I gave every card a unique label (for example, "Access Week 03 Log: Selfie and Identity") so screen-reader users browsing a list of links know where each one goes.
- **Card titles that match the content:** the cards first had placeholder titles like "Digital Making 03". I replaced them with each make's and reflection's real title so every user knows what they are opening.
- **Alt text for every image:** I wrote descriptions that include what matters for the argument, such as the word counts in the Voyant screenshot and the banner text in my Week 13 image, not just "screenshot".
- **A transcript for the comic:** the Week 4 comic's speech bubbles are part of the image, so I added a panel-by-panel transcript that screen readers can read.
- **Titles and direct links for embeds:** every iframe has a title and a link to open the tool in a new tab, in case the embed doesn't load or isn't accessible.
- **Heading order:** I fixed the homepage so headings go in order (H1, then H2, then H3) without skipping levels, which screen readers use to navigate.
- **A helpful 404 page:** old links to `.md` files now redirect to the right page instead of a dead end.

---

## 7. How This Site Was Checked

- **Color contrast:** every text color in both themes was checked against its background using the WCAG relative-luminance formula (the results are in the table above). Every text color passes AA. The purple accent (`#9d00ff`, 3.69 : 1 in dark mode) is used only for decoration, never for text.
- **Automated page checks (December 2026):** every page was scanned for images missing alt text, iframes missing titles, skipped heading levels, and broken internal and external links. No issues remained after the fixes above.
- **Code review:** confirmed that the skip link, `:focus-visible` outlines, `prefers-reduced-motion` support, and the mobile menu's Escape key are present on every page.

---

## 8. Known Limitations & Ongoing Roadmap

- **Third-party embeds:** Voyant Tools, Google My Maps, Kumu, and Canva run on other companies' servers. My embeds have titles and direct links, but I can't control how accessible those tools are inside the frame.
- **Infographic text:** the Week 11 and Week 12 Canva infographics are images inside an embed, so their text isn't available to screen readers. Adding a text version of each is my next step.
- **Future audio/video:** any future audio or video will include captions and a transcript.

---

## 9. Feedback & Contact Information

Accessibility is an iterative, ongoing dialogue. If you encounter any barriers, difficulty accessing content, or wish to suggest improvements, please reach out:

- **Course Operator:** Aidan Smith
- **Institution:** Denison University
- **Email:** Aidan Smith — Denison University
- **Code Repository:** [DH101 Project on GitHub](https://github.com/aidansmith07/DH101)
- **Issue Tracking:** [Report an Accessibility Barrier on GitHub](https://github.com/aidansmith07/DH101/issues)

*This Accessibility Statement was last reviewed and updated in **December 2026** for Denison University DH 101.*
