// Dark Tech Blog - JavaScript Functionality

document.addEventListener('DOMContentLoaded', function() {
  // Initialize blog functionality
  initializeFilterTabs();
  initializeThemeToggle();
  initializeScrollEffects();
  initializeNewsletterForm();
  initializeInteractiveElements();
});

// ===== Filter Tabs =====
function initializeFilterTabs() {
  const filterBtns = document.querySelectorAll('.filter-btn');
  const postCards = document.querySelectorAll('.post-card');

  filterBtns.forEach(btn => {
    btn.addEventListener('click', function() {
      const filter = this.dataset.filter;

      // Update active button
      filterBtns.forEach(b => b.classList.remove('active'));
      this.classList.add('active');

      // Filter posts (with animation)
      postCards.forEach(card => {
        if (filter === 'all') {
          card.style.animation = 'fadeInCard 0.3s ease forwards';
          card.style.display = 'flex';
        } else {
          const category = card.querySelector('.post-category').textContent.toLowerCase();
          if (category.includes(filter)) {
            card.style.animation = 'fadeInCard 0.3s ease forwards';
            card.style.display = 'flex';
          } else {
            card.style.display = 'none';
          }
        }
      });
    });
  });
}

// ===== Theme Toggle =====
function initializeThemeToggle() {
  const themeToggle = document.querySelector('.theme-toggle');

  if (themeToggle) {
    // Check for saved theme preference
    const savedTheme = localStorage.getItem('theme') || 'dark';
    applyTheme(savedTheme);

    themeToggle.addEventListener('click', function() {
      const currentTheme = document.documentElement.getAttribute('data-theme') || 'dark';
      const newTheme = currentTheme === 'dark' ? 'light' : 'dark';
      applyTheme(newTheme);
      localStorage.setItem('theme', newTheme);
      updateThemeIcon(newTheme);
    });
  }
}

function applyTheme(theme) {
  document.documentElement.setAttribute('data-theme', theme);
  updateThemeIcon(theme);
}

function updateThemeIcon(theme) {
  const themeToggle = document.querySelector('.theme-toggle');
  if (themeToggle) {
    themeToggle.innerHTML = theme === 'dark' 
      ? '☀️' 
      : '🌙';
  }
}

// ===== Scroll Effects =====
function initializeScrollEffects() {
  const header = document.querySelector('.header');
  let lastScrollTop = 0;

  window.addEventListener('scroll', function() {
    const scrollTop = window.pageYOffset || document.documentElement.scrollTop;

    // Add shadow to header on scroll
    if (scrollTop > 0) {
      header?.classList.add('scrolled');
    } else {
      header?.classList.remove('scrolled');
    }

    // Hide/show header on scroll direction
    if (scrollTop > lastScrollTop && scrollTop > 100) {
      header?.style.transform = 'translateY(-100%)';
    } else {
      header?.style.transform = 'translateY(0)';
    }

    lastScrollTop = scrollTop;
  });
}

// ===== Newsletter Form =====
function initializeNewsletterForm() {
  const forms = document.querySelectorAll('.newsletter-form');

  forms.forEach(form => {
    form.addEventListener('submit', function(e) {
      e.preventDefault();

      const input = this.querySelector('.newsletter-input');
      const email = input.value.trim();

      if (validateEmail(email)) {
        showNotification('Successfully subscribed! 🎉', 'success');
        input.value = '';
        // In a real app, you would send this to the server
      } else {
        showNotification('Please enter a valid email', 'error');
      }
    });
  });
}

function validateEmail(email) {
  const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  return re.test(email);
}

// ===== Interactive Elements =====
function initializeInteractiveElements() {
  // Like button functionality
  const likeButtons = document.querySelectorAll('.likes-count');
  likeButtons.forEach(btn => {
    btn.addEventListener('click', function() {
      const currentCount = parseInt(this.textContent) || 0;
      this.textContent = `❤️ ${currentCount + 1}`;
      this.classList.add('liked');
    });
  });

  // Search functionality
  const searchBtn = document.querySelector('.search-btn');
  const searchInput = document.querySelector('.search-input');

  if (searchBtn && searchInput) {
    searchBtn.addEventListener('click', performSearch);
    searchInput.addEventListener('keypress', function(e) {
      if (e.key === 'Enter') performSearch();
    });
  }

  // Load more button
  const loadMoreBtn = document.querySelector('.load-more-btn');
  if (loadMoreBtn) {
    loadMoreBtn.addEventListener('click', loadMorePosts);
  }

  // Category link filtering
  const categoryLinks = document.querySelectorAll('.category-link');
  categoryLinks.forEach(link => {
    link.addEventListener('click', function(e) {
      e.preventDefault();
      categoryLinks.forEach(l => l.classList.remove('active'));
      this.classList.add('active');
    });
  });
}

function performSearch() {
  const searchInput = document.querySelector('.search-input');
  const query = searchInput.value.trim().toLowerCase();

  if (query) {
    console.log('Searching for:', query);
    showNotification(`Search for "${query}" coming soon! 🔍`, 'info');
  }
}

function loadMorePosts() {
  const btn = document.querySelector('.load-more-btn');
  btn.textContent = 'Loading...';
  btn.disabled = true;

  // Simulate API call
  setTimeout(() => {
    showNotification('More posts loaded! ✨', 'success');
    btn.textContent = 'Load More Posts';
    btn.disabled = false;
  }, 1000);
}

// ===== Notification System =====
function showNotification(message, type = 'info') {
  const notification = document.createElement('div');
  notification.className = `notification notification-${type}`;
  notification.textContent = message;

  // Add styles if not already in CSS
  notification.style.cssText = `
    position: fixed;
    bottom: 2rem;
    right: 2rem;
    padding: 1rem 1.5rem;
    border-radius: 8px;
    background-color: ${
      type === 'success' ? 'var(--success-color, #3fb950)' :
      type === 'error' ? 'var(--danger-color, #f85149)' :
      'var(--accent-color, #58a6ff)'
    };
    color: #fff;
    font-weight: 600;
    z-index: 10000;
    animation: slideInUp 0.3s ease;
    box-shadow: var(--shadow, 0 8px 24px rgba(0, 0, 0, 0.4));
  `;

  document.body.appendChild(notification);

  // Auto remove after 4 seconds
  setTimeout(() => {
    notification.style.animation = 'slideOutDown 0.3s ease';
    setTimeout(() => {
      notification.remove();
    }, 300);
  }, 4000);
}

// ===== Add CSS Animations =====
const style = document.createElement('style');
style.textContent = `
  @keyframes fadeInCard {
    from {
      opacity: 0;
      transform: translateY(10px);
    }
    to {
      opacity: 1;
      transform: translateY(0);
    }
  }

  @keyframes slideInUp {
    from {
      transform: translateY(100%);
      opacity: 0;
    }
    to {
      transform: translateY(0);
      opacity: 1;
    }
  }

  @keyframes slideOutDown {
    from {
      transform: translateY(0);
      opacity: 1;
    }
    to {
      transform: translateY(100%);
      opacity: 0;
    }
  }

  .liked {
    color: var(--danger-color, #f85149) !important;
  }

  .header.scrolled {
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
  }

  .notification {
    font-family: inherit;
  }
`;
document.head.appendChild(style);

// ===== Smooth Scroll =====
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
  anchor.addEventListener('click', function(e) {
    e.preventDefault();
    const target = document.querySelector(this.getAttribute('href'));
    if (target) {
      target.scrollIntoView({
        behavior: 'smooth',
        block: 'start'
      });
    }
  });
});

// ===== Performance Monitoring =====
if (window.performance && window.performance.timing) {
  window.addEventListener('load', function() {
    const perfData = window.performance.timing;
    const pageLoadTime = perfData.loadEventEnd - perfData.navigationStart;
    console.log('📊 Page load time:', pageLoadTime + 'ms');
  });
}
