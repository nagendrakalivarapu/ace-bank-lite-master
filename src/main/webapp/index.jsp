<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AceBank — Modern Banking</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/remixicon/3.5.0/remixicon.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/shared.css">
    <style>
        /* ── INDEX PAGE STYLES ── */
        .container { max-width: 1200px; margin: 0 auto; padding: 0 clamp(1rem, 4vw, 2.5rem); position: relative; z-index: 1; }

        /* Hero */
        .hero {
            min-height: calc(100vh - 68px);
            display: grid;
            grid-template-columns: 1fr 1fr;
            align-items: center;
            gap: 4rem;
            padding: 5rem 0;
        }

        .hero-eyebrow {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            margin-bottom: 1.5rem;
        }

        .hero-text h1 {
            font-size: clamp(3rem, 6vw, 5.5rem);
            font-weight: 700;
            line-height: 1.05;
            letter-spacing: -0.02em;
            margin-bottom: 1.25rem;
        }

        .highlight {
            color: var(--crimson);
            position: relative;
            display: inline-block;
        }
        .highlight::after {
            content: '';
            position: absolute;
            bottom: 0; left: 0; right: 0;
            height: 3px;
            background: var(--crimson);
            border-radius: 2px;
            animation: expandLine 1s ease 0.8s both;
        }
        @keyframes expandLine {
            from { transform: scaleX(0); transform-origin: left; }
            to { transform: scaleX(1); }
        }

        .hero-desc {
            font-size: 1.1rem;
            color: var(--text-secondary);
            max-width: 480px;
            margin-bottom: 2.5rem;
            line-height: 1.7;
        }

        .hero-cta {
            display: flex;
            gap: 1rem;
            flex-wrap: wrap;
        }

        .hero-stats {
            display: flex;
            gap: 2.5rem;
            margin-top: 3.5rem;
            padding-top: 2rem;
            border-top: 1px solid var(--border);
        }
        .stat-item {}
        .stat-value {
            font-size: 1.75rem;
            font-weight: 700;
            color: var(--text-primary);
            font-family: var(--font-mono);
        }
        .stat-value span { color: var(--crimson); }
        .stat-label {
            font-size: 0.82rem;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* Hero Visual */
        .hero-visual {
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .card-stack {
            position: relative;
            width: 340px;
            height: 420px;
        }

        .bank-card {
            position: absolute;
            width: 300px;
            height: 185px;
            border-radius: 18px;
            padding: 1.5rem;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            font-family: var(--font-mono);
            box-shadow: 0 20px 60px rgba(0,0,0,0.6);
            transition: transform 0.4s ease;
        }

        .bank-card:nth-child(1) {
            background: linear-gradient(135deg, #1a1a20 0%, #2c2c36 100%);
            border: 1px solid rgba(200,16,46,0.3);
            bottom: 0; left: 0;
            transform: rotate(-6deg);
            animation: float1 6s ease-in-out infinite;
        }
        .bank-card:nth-child(2) {
            background: linear-gradient(135deg, var(--crimson-dark) 0%, var(--crimson) 60%, #E8394F 100%);
            bottom: 60px; left: 40px;
            transform: rotate(-1deg);
            animation: float2 6s ease-in-out infinite;
        }
        .bank-card:nth-child(3) {
            background: linear-gradient(135deg, #0D0D10 0%, #1A1A20 100%);
            border: 1px solid var(--border);
            bottom: 120px; left: 80px;
            transform: rotate(4deg);
            animation: float3 6s ease-in-out infinite;
        }

        @keyframes float1 {
            0%,100% { transform: rotate(-6deg) translateY(0); }
            50% { transform: rotate(-6deg) translateY(-8px); }
        }
        @keyframes float2 {
            0%,100% { transform: rotate(-1deg) translateY(0); }
            50% { transform: rotate(-1deg) translateY(-12px); }
        }
        @keyframes float3 {
            0%,100% { transform: rotate(4deg) translateY(0); }
            50% { transform: rotate(4deg) translateY(-6px); }
        }

        .card-chip {
            width: 36px; height: 26px;
            background: linear-gradient(135deg, #d4a843, #f0c45a, #b8942e);
            border-radius: 5px;
        }
        .card-logo {
            font-family: var(--font-display);
            font-size: 1.4rem;
            letter-spacing: 2px;
            color: rgba(255,255,255,0.9);
        }
        .card-number {
            font-size: 0.85rem;
            letter-spacing: 3px;
            color: rgba(255,255,255,0.6);
        }
        .card-holder {
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: rgba(255,255,255,0.5);
        }

        /* Orbiting glow */
        .orbit-glow {
            position: absolute;
            width: 400px; height: 400px;
            border-radius: 50%;
            background: radial-gradient(circle, rgba(200,16,46,0.12) 0%, transparent 70%);
            top: 50%; left: 50%;
            transform: translate(-50%, -50%);
            animation: pulse-glow 4s ease-in-out infinite;
            pointer-events: none;
        }
        @keyframes pulse-glow {
            0%,100% { transform: translate(-50%,-50%) scale(1); opacity: 0.6; }
            50% { transform: translate(-50%,-50%) scale(1.1); opacity: 1; }
        }

        /* Features section */
        #features {
            padding: 6rem 0;
        }

        .section-header {
            text-align: center;
            margin-bottom: 3.5rem;
        }
        .section-header h2 {
            font-size: clamp(2rem, 4vw, 3rem);
            font-weight: 700;
            letter-spacing: -0.02em;
            margin-bottom: 0.75rem;
        }
        .section-header p {
            color: var(--text-secondary);
            max-width: 480px;
            margin: 0 auto;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 1.5rem;
        }

        .feature-card {
            background: var(--surface-1);
            border: 1px solid var(--border);
            border-radius: var(--radius-lg);
            padding: 2rem;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }
        .feature-card::after {
            content: '';
            position: absolute;
            bottom: 0; left: 0; right: 0;
            height: 2px;
            background: var(--crimson);
            transform: scaleX(0);
            transform-origin: left;
            transition: transform 0.35s ease;
        }
        .feature-card:hover {
            border-color: rgba(200,16,46,0.25);
            transform: translateY(-4px);
            box-shadow: 0 12px 40px rgba(0,0,0,0.4);
        }
        .feature-card:hover::after { transform: scaleX(1); }

        .feature-icon {
            width: 52px; height: 52px;
            border-radius: var(--radius-sm);
            background: var(--crimson-subtle);
            border: 1px solid rgba(200,16,46,0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 1.25rem;
            font-size: 1.4rem;
            color: var(--crimson-light);
        }
        .feature-card h3 {
            font-size: 1.05rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
        }
        .feature-card p {
            font-size: 0.9rem;
            color: var(--text-secondary);
            line-height: 1.6;
        }

        /* CTA Band */
        .cta-band {
            margin: 4rem 0;
            border-radius: var(--radius-xl);
            padding: 4rem;
            background: linear-gradient(135deg, var(--surface-2) 0%, rgba(200,16,46,0.08) 100%);
            border: 1px solid rgba(200,16,46,0.2);
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 2rem;
            flex-wrap: wrap;
            position: relative;
            overflow: hidden;
        }
        .cta-band::before {
            content: '';
            position: absolute;
            top: -60px; right: -60px;
            width: 200px; height: 200px;
            border-radius: 50%;
            background: radial-gradient(circle, rgba(200,16,46,0.2) 0%, transparent 70%);
        }
        .cta-band h2 {
            font-size: 2rem;
            font-weight: 700;
        }
        .cta-band p {
            color: var(--text-secondary);
            margin-top: 0.5rem;
        }

        /* Footer */
        .site-footer {
            border-top: 1px solid var(--border);
            padding: 2rem 0;
            text-align: center;
            color: var(--text-muted);
            font-size: 0.85rem;
            position: relative;
            z-index: 1;
        }
        .site-footer span { color: var(--crimson); }

        @media (max-width: 768px) {
            .hero { grid-template-columns: 1fr; gap: 3rem; min-height: auto; padding: 3rem 0; }
            .hero-visual { order: -1; }
            .card-stack { width: 280px; height: 300px; }
            .bank-card { width: 240px; height: 150px; }
            .cta-band { padding: 2.5rem; }
        }
    </style>
</head>
<body>

<!-- HEADER -->
<header class="site-header">
    <a href="index.jsp" class="logo-text">Ace<span>Bank</span></a>
    <nav>
        <ul>
            <li><a href="#features">Features</a></li>
            <li><a href="login.jsp">Login</a></li>
            <li><a href="sign-up.jsp" class="btn-primary">Open Account</a></li>
        </ul>
    </nav>
</header>

<!-- HERO -->
<div class="container">
    <section class="hero">
        <div class="hero-text">
            <div class="hero-eyebrow animate-fade-up">
                <span class="badge">Trusted by 2M+ Users</span>
            </div>
            <h1 class="animate-fade-up delay-1">
                Banking<br>Made <span class="highlight">Simple</span>
            </h1>
            <p class="hero-desc animate-fade-up delay-2">
                Join over 40,000 people who open an Ace Bank account every week. Manage, spend, and save your money with precision and speed.
            </p>
            <div class="hero-cta animate-fade-up delay-3">
                <a href="sign-up.jsp" class="btn-primary">
                    <i class="ri-arrow-right-up-line"></i> Open Free Account
                </a>
                <a href="#features" class="btn-secondary">
                    Explore Features
                </a>
            </div>
            <div class="hero-stats animate-fade-up delay-4">
                <div class="stat-item">
                    <div class="stat-value">₹<span>500</span>Cr+</div>
                    <div class="stat-label">Processed Daily</div>
                </div>
                <div class="stat-item">
                    <div class="stat-value"><span>2</span>M+</div>
                    <div class="stat-label">Active Users</div>
                </div>
                <div class="stat-item">
                    <div class="stat-value"><span>99.9</span>%</div>
                    <div class="stat-label">Uptime SLA</div>
                </div>
            </div>
        </div>

        <div class="hero-visual animate-fade-up delay-2">
            <div class="orbit-glow"></div>
            <div class="card-stack">
                <!-- Card 1 -->
                <div class="bank-card">
                    <div style="display:flex;justify-content:space-between;align-items:center;">
                        <div class="card-chip"></div>
                        <span style="color:rgba(200,16,46,0.6);font-size:0.75rem;letter-spacing:2px;">VISA</span>
                    </div>
                    <div>
                        <div class="card-number">•••• •••• •••• 4821</div>
                        <div class="card-holder">Savings Account</div>
                    </div>
                </div>
                <!-- Card 2 (crimson) -->
                <div class="bank-card">
                    <div style="display:flex;justify-content:space-between;align-items:center;">
                        <div class="card-logo">AceBank</div>
                        <i class="ri-shield-check-line" style="font-size:1.2rem;color:rgba(255,255,255,0.7)"></i>
                    </div>
                    <div>
                        <div class="card-number" style="color:rgba(255,255,255,0.75)">•••• •••• •••• 9012</div>
                        <div class="card-holder" style="color:rgba(255,255,255,0.65)">Premium Black</div>
                    </div>
                </div>
                <!-- Card 3 -->
                <div class="bank-card">
                    <div style="display:flex;justify-content:space-between;align-items:center;">
                        <div class="card-chip"></div>
                        <i class="ri-mastercard-line" style="font-size:1.5rem;color:var(--text-muted)"></i>
                    </div>
                    <div>
                        <div class="card-number">•••• •••• •••• 7355</div>
                        <div class="card-holder">Current Account</div>
                    </div>
                </div>
            </div>
        </div>
    </section>
</div>

<!-- FEATURES -->
<div class="container">
    <section id="features">
        <div class="section-header animate-on-scroll">
            <h2>Everything you need, <span style="color:var(--crimson)">nothing you don't</span></h2>
            <p>Built for speed, security, and simplicity. AceBank redefines what digital banking looks like.</p>
        </div>

        <div class="features-grid">
            <div class="feature-card animate-on-scroll">
                <div class="feature-icon"><i class="ri-send-plane-fill"></i></div>
                <h3>Instant Transfers</h3>
                <p>Send money to any AceBank account in milliseconds. Real-time processing, zero delays.</p>
            </div>
            <div class="feature-card animate-on-scroll">
                <div class="feature-icon"><i class="ri-shield-keyhole-line"></i></div>
                <h3>Bank-Grade Security</h3>
                <p>256-bit encryption and multi-factor authentication keep your funds protected around the clock.</p>
            </div>
            <div class="feature-card animate-on-scroll">
                <div class="feature-icon"><i class="ri-line-chart-line"></i></div>
                <h3>Smart Analytics</h3>
                <p>Track spending patterns, set savings goals, and get insights powered by real-time data.</p>
            </div>
            <div class="feature-card animate-on-scroll">
                <div class="feature-icon"><i class="ri-bank-line"></i></div>
                <h3>Flexible Loans</h3>
                <p>From home loans to education financing — get approved in minutes with competitive rates.</p>
            </div>
            <div class="feature-card animate-on-scroll">
                <div class="feature-icon"><i class="ri-customer-service-2-line"></i></div>
                <h3>24/7 Support</h3>
                <p>Our team never sleeps. Reach us anytime via chat, call, or email for instant resolution.</p>
            </div>
            <div class="feature-card animate-on-scroll">
                <div class="feature-icon"><i class="ri-global-line"></i></div>
                <h3>Zero Fees</h3>
                <p>No hidden charges. No maintenance fees. Just pure banking built for the digital generation.</p>
            </div>
        </div>

        <!-- CTA BAND -->
        <div class="cta-band animate-on-scroll">
            <div>
                <h2>Ready to bank smarter?</h2>
                <p>Join 2 million users who switched to AceBank this year.</p>
            </div>
            <div style="display:flex;gap:1rem;flex-shrink:0;">
                <a href="sign-up.jsp" class="btn-primary"><i class="ri-user-add-line"></i> Create Account</a>
                <a href="login.jsp" class="btn-secondary">Sign In</a>
            </div>
        </div>
    </section>
</div>

<footer class="site-footer">
    <p>© 2026 <span>AceBank</span>. All rights reserved. Built with precision.</p>
</footer>

<script src="${pageContext.request.contextPath}/assets/js/shared.js"></script>
<script>
    // Animate stats on load
    const statEls = document.querySelectorAll('.stat-value span');
    const targets = [500, 2, 99.9];
    statEls.forEach((el, i) => {
        setTimeout(() => {
            AceCounter(el, 0, targets[i], 1800);
        }, 600 + i * 200);
    });

    // Scroll reveal for animate-on-scroll
    const style = document.createElement('style');
    style.textContent = `
    .animate-on-scroll { opacity: 0; transform: translateY(20px); transition: opacity 0.6s ease, transform 0.6s ease; }
    .animate-on-scroll.in-view { opacity: 1; transform: translateY(0); }
  `;
    document.head.appendChild(style);
</script>
</body>
</html>
