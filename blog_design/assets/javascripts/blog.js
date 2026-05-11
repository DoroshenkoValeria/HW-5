document.addEventListener("DOMContentLoaded", () => {
  initializeThemeToggle();
  initializeNewsletterForms();
  initializeHeaderShadow();
});

function initializeThemeToggle() {
  const toggle = document.querySelector(".theme-toggle");
  if (!toggle) return;

  const savedTheme = localStorage.getItem("theme") || "dark";
  applyTheme(savedTheme);

  toggle.addEventListener("click", () => {
    const currentTheme = document.documentElement.getAttribute("data-theme") || "dark";
    const nextTheme = currentTheme === "dark" ? "light" : "dark";
    applyTheme(nextTheme);
    localStorage.setItem("theme", nextTheme);
  });
}

function applyTheme(theme) {
  const toggle = document.querySelector(".theme-toggle");
  document.documentElement.setAttribute("data-theme", theme);

  if (toggle) {
    toggle.textContent = theme === "dark" ? "Світла" : "Темна";
  }
}

function initializeNewsletterForms() {
  document.querySelectorAll(".newsletter-form").forEach((form) => {
    form.addEventListener("submit", (event) => {
      event.preventDefault();
      const input = form.querySelector("input[type='email']");
      const email = input?.value.trim();

      if (email && validateEmail(email)) {
        showNotification("Підписку оформлено.", "success");
        input.value = "";
      } else {
        showNotification("Введіть коректний email.", "error");
      }
    });
  });
}

function initializeHeaderShadow() {
  const header = document.querySelector(".header");
  if (!header) return;

  window.addEventListener("scroll", () => {
    header.classList.toggle("scrolled", window.scrollY > 0);
  }, { passive: true });
}

function validateEmail(email) {
  return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
}

function showNotification(message, type = "info") {
  const notification = document.createElement("div");
  notification.className = `notification notification-${type}`;
  notification.textContent = message;
  document.body.appendChild(notification);

  window.setTimeout(() => {
    notification.classList.add("is-hiding");
    window.setTimeout(() => notification.remove(), 250);
  }, 3000);
}

const style = document.createElement("style");
style.textContent = `
  .header.scrolled {
    box-shadow: 0 4px 18px rgba(0, 0, 0, 0.32);
  }

  .notification {
    position: fixed;
    right: 1.5rem;
    bottom: 1.5rem;
    z-index: 10000;
    max-width: min(360px, calc(100vw - 3rem));
    padding: 1rem 1.25rem;
    border-radius: 8px;
    background: var(--accent-color, #58a6ff);
    color: var(--primary-bg, #0d1117);
    font-weight: 800;
    box-shadow: var(--shadow, 0 8px 24px rgba(0, 0, 0, 0.4));
    transition: opacity 0.25s ease, transform 0.25s ease;
  }

  .notification-error {
    background: var(--danger-color, #f85149);
    color: #fff;
  }

  .notification-success {
    background: var(--success-color, #3fb950);
    color: #fff;
  }

  .notification.is-hiding {
    opacity: 0;
    transform: translateY(12px);
  }
`;
document.head.appendChild(style);
