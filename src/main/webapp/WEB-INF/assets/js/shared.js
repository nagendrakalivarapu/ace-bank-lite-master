/* ============================================
   ACEBANK — SHARED JAVASCRIPT
   ============================================ */

(function () {
    'use strict';

    /* ─── CURSOR GLOW ─── */
    const cursor = document.createElement('div');
    cursor.className = 'cursor-glow';
    cursor.style.cssText = `
    position:fixed; width:300px; height:300px;
    border-radius:50%;
    background: radial-gradient(circle, rgba(200,16,46,0.08) 0%, transparent 70%);
    pointer-events:none; z-index:9998;
    transform:translate(-50%,-50%);
    transition: opacity 0.3s ease;
    top:0; left:0;
  `;
    document.body.appendChild(cursor);

    document.addEventListener('mousemove', (e) => {
        cursor.style.left = e.clientX + 'px';
        cursor.style.top = e.clientY + 'px';
    });

    /* ─── BUTTON RIPPLE ─── */
    document.addEventListener('click', function (e) {
        const btn = e.target.closest('.btn-primary, .btn-secondary');
        if (!btn) return;

        const rect = btn.getBoundingClientRect();
        const ripple = document.createElement('span');
        const size = Math.max(rect.width, rect.height) * 2;
        ripple.style.cssText = `
      position:absolute;
      width:${size}px; height:${size}px;
      border-radius:50%;
      background:rgba(255,255,255,0.15);
      transform:scale(0);
      animation: ripple-expand 0.55s ease-out forwards;
      left:${e.clientX - rect.left - size / 2}px;
      top:${e.clientY - rect.top - size / 2}px;
      pointer-events:none;
    `;

        if (!document.getElementById('ripple-style')) {
            const style = document.createElement('style');
            style.id = 'ripple-style';
            style.textContent = `@keyframes ripple-expand {
        to { transform: scale(1); opacity: 0; }
      }`;
            document.head.appendChild(style);
        }

        btn.style.position = btn.style.position || 'relative';
        btn.style.overflow = 'hidden';
        btn.appendChild(ripple);
        setTimeout(() => ripple.remove(), 600);
    });

    /* ─── FORM LOADING STATE ─── */
    document.querySelectorAll('form').forEach(form => {
        form.addEventListener('submit', function () {
            const btn = this.querySelector('[type="submit"]');
            if (btn && !this.dataset.noLoading) {
                setTimeout(() => {
                    btn.classList.add('btn-loading');
                    btn.disabled = true;
                }, 0);
            }
        });
    });

    /* ─── INTERSECTION OBSERVER ANIMATIONS ─── */
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add('in-view');
                observer.unobserve(entry.target);
            }
        });
    }, { threshold: 0.1 });

    document.querySelectorAll('.animate-on-scroll').forEach(el => observer.observe(el));

    /* ─── NUMBER COUNTER ANIMATION ─── */
    window.AceCounter = function (el, from, to, duration = 2000, prefix = '', suffix = '') {
        const startTime = performance.now();
        const decimals = to.toString().includes('.') ? 2 : 0;

        function step(now) {
            const elapsed = now - startTime;
            const progress = Math.min(elapsed / duration, 1);
            const eased = 1 - Math.pow(1 - progress, 3);
            const value = from + (to - from) * eased;
            el.textContent = prefix + value.toFixed(decimals) + suffix;
            if (progress < 1) requestAnimationFrame(step);
        }
        requestAnimationFrame(step);
    };

    /* ─── ALERTS AUTO-DISMISS ─── */
    document.querySelectorAll('.alert').forEach(alert => {
        setTimeout(() => {
            alert.style.transition = 'opacity 0.4s ease, transform 0.4s ease';
            alert.style.opacity = '0';
            alert.style.transform = 'translateY(-8px)';
            setTimeout(() => alert.remove(), 400);
        }, 5000);
    });

    /* ─── INPUT FOCUS ANIMATION ─── */
    document.querySelectorAll('input, select, textarea').forEach(input => {
        input.addEventListener('focus', function () {
            this.closest('.form-group')?.classList.add('focused');
        });
        input.addEventListener('blur', function () {
            this.closest('.form-group')?.classList.remove('focused');
        });
    });

})();

/* ─── PAGE TRANSITION ─── */
(function pageTransition() {
    const style = document.createElement('style');
    style.textContent = `
    .page-transition {
      position: fixed; inset: 0;
      background: var(--crimson);
      z-index: 99999;
      transform: translateX(-100%);
      pointer-events: none;
    }
    .page-transition.entering {
      animation: slideInRight 0.35s cubic-bezier(0.76, 0, 0.24, 1) forwards;
    }
    .page-transition.leaving {
      animation: slideOutRight 0.35s cubic-bezier(0.76, 0, 0.24, 1) forwards;
    }
    @keyframes slideInRight {
      from { transform: translateX(-100%); }
      to { transform: translateX(0); }
    }
    @keyframes slideOutRight {
      from { transform: translateX(0); }
      to { transform: translateX(100%); }
    }
  `;
    document.head.appendChild(style);

    const overlay = document.createElement('div');
    overlay.className = 'page-transition';
    document.body.appendChild(overlay);

    // Animate out on load
    overlay.classList.add('leaving');

    // Intercept internal link clicks
    document.addEventListener('click', (e) => {
        const link = e.target.closest('a[href]');
        if (!link) return;
        const href = link.getAttribute('href');
        if (!href || href.startsWith('#') || href.startsWith('mailto') || link.target === '_blank') return;
        if (href.startsWith('http') && !href.includes(location.hostname)) return;

        e.preventDefault();
        overlay.classList.remove('leaving');
        overlay.classList.add('entering');
        setTimeout(() => { window.location.href = href; }, 350);
    });
})();
