# Accessibility Statement // DH101 Cyber Archive

> **SYSTEM CLEARANCE:** LEVEL-1 OPERATOR // PUBLIC ACCESS  
> **INSTITUTION:** Denison University — Digital Humanities 101 (Spring 2026)  
> **OPERATOR:** Aidan Smith  
> **STANDARDS BASELINE:** W3C Web Content Accessibility Guidelines (WCAG) 2.1 Level AA  
> **LAST EVALUATED & AUDITED:** October 2026  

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
- **Alternative Text for All Visual Media:** Every image, animated GIF, and diagram across Weekly Makes (Weeks 1–8) includes comprehensive, descriptive alternative text that conveys visual composition, artistic style, and critical humanities context to screen-reader users.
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
- **Assistive Technology Compatibility:** Handcrafted using semantic HTML5, clean CSS custom properties, and standardized ARIA attributes (`aria-expanded`, `aria-label`, `aria-controls`, `aria-hidden`) tested for compatibility with NVDA, VoiceOver, and Orca screen readers.
- **Accessible Embeds:** Third-party widgets (such as the Voyant Tools distant reading frame in Week 6) include descriptive `title` attributes and clear direct-link fallbacks.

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

## 4. Media & Alternative Text Inventory (Weeks 1–8)

In digital humanities scholarship, images are not mere decorations; they are primary visual texts subject to analysis. Each artifact across Weeks 1 through 8 contains rigorous alternative text:

1. **Week 01 — Reverse Engineering:**
   - *Status:* Template configured with accessible alt text guidelines for physical teardowns, microchip layouts, and hardware schematics.
2. **Week 03 — Selfie & Identity (OpenArt / DALL-E Exploration):**
   - *Picture 1:* `"AI-generated realistic selfie portrait of a young man with dark brown wavy hair and brown eyes wearing a black crewneck shirt in front of a white door, created using OpenArt to explore algorithmic identity representation."`
   - *Picture 2:* `"Close-up AI-generated selfie portrait of a young man with dyed textured emerald-green hair, blue eyes, and a silver chain necklace looking directly into the camera against a neutral door background, created with OpenArt testing prompt modifications."`
   - *Critical Function:* The alt text captures facial features, prompt-induced modifications, and framing to document how generative models enforce normative beauty standards and handle physical prompts.
3. **Week 04 — Comic & Storytelling (Nilesey Niles Vanishing Meme):**
   - *Media:* Animated GIF (`assets/tenor.gif`).
   - *Alt Text:* `"Animated two-panel meme GIF featuring two young men standing outside on a suburban street. The person on the left looks deadpan at the camera beneath a caption reading 'me when my mom asks me to do the dishes', flashes a two-finger peace sign, and dissolves into thin air."`
   - *Critical Function:* Articulates both the visual sequence, on-screen text, and cultural remix context of digital meme culture.
4. **Week 05 — GIF & Remix Culture:**
   - *Status:* Structured template with guidelines for multi-frame animations and temporal remix attributions.
5. **Week 06 — Text & Distant Reading (Voyant Tools Corpus Reader):**
   - *Media:* Interactive web iframe.
   - *Accessible Title:* `title="Voyant Tools Reader interactive digital textual analysis interface for the course corpus"`
   - *Fallback:* Includes a direct, screen-reader-accessible fallback link with descriptive anchor text opening the corpus directly in a new tab.
6. **Week 07 — Mapping AI Worlds:**
   - *Status:* Template configured with cartographic accessibility guidelines for geospatial visualizations and spatial legends.
7. **Week 08 — Networks of Knowledge & Power:**
   - *Status:* Template configured with graph accessibility guidelines explaining cluster densities, central hub nodes, and topological power dynamics.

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

## 6. Technical Specifications & Assessment Tools

This website was tested and verified using the following evaluation toolchain:
- **WebAIM Color Contrast Checker:** Mathematical verification of all `:root` and `[data-theme="light"]` color tokens.
- **W3C Nu HTML Checker:** Validation of valid HTML5 semantic nesting, ARIA attributes, and document outlines.
- **axe DevTools (Deque Systems):** Automated scanning for WCAG 2.1 AA violations.
- **Keyboard Traversal Audits:** Manual verification of sequential Tab order, skip link functionality, and visual `:focus-visible` rings.

---

## 7. Known Limitations & Ongoing Roadmap

While the website strives for total conformance, the following areas represent ongoing enhancement opportunities:
- **Third-Party Interactive Frames:** External tools like Voyant Tools are hosted on third-party servers. While our iframe includes accessible titles and fallback links, the internal interface of external servers remains beyond our direct codebase control.
- **Future Audio/Video Transcripts:** Any future podcast or video submissions will include synchronized captions and complete text transcripts.

---

## 8. Feedback & Contact Information

Accessibility is an iterative, ongoing dialogue. If you encounter any barriers, difficulty accessing content, or wish to suggest improvements, please reach out:

- **Course Operator:** Aidan Smith
- **Institution:** Denison University — Department of Digital Humanities
- **Email:** Aidan Smith — Denison University
- **Code Repository:** [DH101 Project on GitHub](https://github.com/aidansmith07/DH101)
- **Issue Tracking:** [Report an Accessibility Barrier on GitHub](https://github.com/aidansmith07/DH101/issues)

*This Accessibility Statement was last reviewed and updated in **October 2026** for Denison University DH 101.*
