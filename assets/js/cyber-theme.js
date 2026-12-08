/**
 * CYBERPUNK PORTAL // THEME & MOBILE INTERACTION SYSTEM
 * Supports:
 * - High-contrast Light Mode ("Clean Sci-Fi Cyberdeck") & Dark Mode ("Cyberpunk Neon")
 * - LocalStorage preference persistence with OS prefers-color-scheme fallback
 * - Mobile responsive navigation menu toggle & auto-close behavior
 * - HUD live clock
 */

(function () {
  'use strict';

  // --- 1. THEME CONTROLLER ---
  const THEME_KEY = 'cyber-theme';

  function getSavedTheme() {
    const saved = localStorage.getItem(THEME_KEY);
    if (saved === 'light' || saved === 'dark') {
      return saved;
    }
    // Default to dark cyberpunk theme, unless user's OS explicitly prefers light
    if (window.matchMedia && window.matchMedia('(prefers-color-scheme: light)').matches) {
      return 'light';
    }
    return 'dark';
  }

  function updateThemeButtons(theme) {
    const toggles = document.querySelectorAll('.cyber-theme-toggle');
    toggles.forEach(btn => {
      const isLight = theme === 'light';
      btn.setAttribute('aria-label', isLight ? 'Switch to Dark Mode' : 'Switch to Light Mode');
      btn.setAttribute('title', isLight ? 'Activate Cyberpunk Neon Mode' : 'Activate Clean Cyberdeck Mode');
      
      const iconSpan = btn.querySelector('.theme-toggle-icon');
      const textSpan = btn.querySelector('.theme-toggle-text');
      
      if (iconSpan) {
        iconSpan.textContent = isLight ? '🌙' : '☀️';
      }
      if (textSpan) {
        textSpan.textContent = isLight ? 'LIGHT' : 'DARK';
      }
    });
  }

  function applyTheme(theme) {
    document.documentElement.setAttribute('data-theme', theme);
    try {
      localStorage.setItem(THEME_KEY, theme);
    } catch (e) {
      // localStorage may be unavailable in private browsing
    }
    updateThemeButtons(theme);
  }

  function toggleTheme() {
    const currentTheme = document.documentElement.getAttribute('data-theme') || getSavedTheme();
    const newTheme = currentTheme === 'light' ? 'dark' : 'light';
    applyTheme(newTheme);
  }

  // --- 2. MOBILE NAVIGATION CONTROLLER ---
  function setupMobileNav() {
    const hudBar = document.querySelector('.cyber-hud-bar');
    const menuToggle = document.querySelector('.hud-menu-toggle');
    const navLinks = document.querySelectorAll('.hud-nav a');

    if (!hudBar || !menuToggle) return;

    function setMenuState(isOpen) {
      if (isOpen) {
        hudBar.classList.add('mobile-open');
        menuToggle.setAttribute('aria-expanded', 'true');
        menuToggle.classList.add('is-active');
      } else {
        hudBar.classList.remove('mobile-open');
        menuToggle.setAttribute('aria-expanded', 'false');
        menuToggle.classList.remove('is-active');
      }
    }

    menuToggle.addEventListener('click', function (e) {
      e.stopPropagation();
      const isOpen = hudBar.classList.contains('mobile-open');
      setMenuState(!isOpen);
    });

    // Close menu when tapping any navigation link
    navLinks.forEach(link => {
      link.addEventListener('click', function () {
        setMenuState(false);
      });
    });

    // Close menu when tapping outside the HUD bar
    document.addEventListener('click', function (e) {
      if (hudBar.classList.contains('mobile-open') && !hudBar.contains(e.target)) {
        setMenuState(false);
      }
    });

    // Close on Escape key
    document.addEventListener('keydown', function (e) {
      if (e.key === 'Escape' && hudBar.classList.contains('mobile-open')) {
        setMenuState(false);
      }
    });
  }

  // --- 3. LIVE CYBER HUD CLOCK ---
  function setupClock() {
    const clockElement = document.getElementById('cyber-clock');
    if (!clockElement) return;

    function updateClock() {
      const now = new Date();
      const hours = String(now.getHours()).padStart(2, '0');
      const minutes = String(now.getMinutes()).padStart(2, '0');
      const seconds = String(now.getSeconds()).padStart(2, '0');
      clockElement.textContent = `${hours}:${minutes}:${seconds} EST`;
    }

    setInterval(updateClock, 1000);
    updateClock();
  }

  // --- 4. INITIALIZATION ---
  function init() {
    // Initial theme update for buttons
    const currentTheme = document.documentElement.getAttribute('data-theme') || getSavedTheme();
    updateThemeButtons(currentTheme);

    // Bind theme toggle buttons
    const themeButtons = document.querySelectorAll('.cyber-theme-toggle');
    themeButtons.forEach(btn => {
      btn.addEventListener('click', toggleTheme);
    });

    // Listen to OS color scheme changes if user hasn't set an explicit preference
    if (window.matchMedia) {
      window.matchMedia('(prefers-color-scheme: dark)').addEventListener('change', e => {
        if (!localStorage.getItem(THEME_KEY)) {
          applyTheme(e.matches ? 'dark' : 'light');
        }
      });
    }

    setupMobileNav();
    setupClock();
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
  } else {
    init();
  }
})();

