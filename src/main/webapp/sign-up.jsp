<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Get Started | AceBank</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/remixicon/3.5.0/remixicon.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/shared.css">
    <style>
        body { display: flex; flex-direction: column; }

        .auth-layout {
            flex: 1;
            display: grid;
            grid-template-columns: 1fr 1fr;
            min-height: calc(100vh - 68px);
        }

        .auth-panel-left {
            background: linear-gradient(160deg, var(--crimson-dark) 0%, #6B000F 60%, var(--surface-0) 100%);
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 4rem;
            position: relative;
            overflow: hidden;
        }
        .auth-panel-left::before {
            content: '';
            position: absolute;
            top: -80px; right: -80px;
            width: 300px; height: 300px;
            border-radius: 50%;
            background: rgba(255,255,255,0.05);
        }
        .auth-panel-left::after {
            content: '';
            position: absolute;
            bottom: -60px; left: -60px;
            width: 250px; height: 250px;
            border-radius: 50%;
            background: rgba(0,0,0,0.2);
        }

        .panel-content { position: relative; z-index: 1; }

        .panel-tag {
            font-size: 0.75rem;
            font-weight: 600;
            letter-spacing: 2px;
            text-transform: uppercase;
            color: rgba(255,255,255,0.5);
            margin-bottom: 1rem;
        }

        .panel-headline {
            font-family: var(--font-display);
            font-size: clamp(3.5rem, 6vw, 5.5rem);
            line-height: 0.95;
            color: #fff;
            margin-bottom: 1.5rem;
        }

        .panel-desc {
            color: rgba(255,255,255,0.65);
            line-height: 1.7;
            max-width: 320px;
        }

        .steps-list {
            margin-top: 2.5rem;
            display: flex;
            flex-direction: column;
            gap: 1.25rem;
        }
        .step {
            display: flex;
            align-items: flex-start;
            gap: 1rem;
        }
        .step-num {
            width: 28px; height: 28px;
            border-radius: 50%;
            background: rgba(255,255,255,0.15);
            border: 1px solid rgba(255,255,255,0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.75rem;
            font-weight: 700;
            color: #fff;
            flex-shrink: 0;
        }
        .step-text {
            color: rgba(255,255,255,0.7);
            font-size: 0.9rem;
            padding-top: 0.25rem;
        }

        /* Form Panel */
        .auth-panel-right {
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 3rem;
        }

        .auth-form-box {
            width: 100%;
            max-width: 460px;
        }

        .auth-form-box h2 { font-size: 1.9rem; font-weight: 700; margin-bottom: 0.3rem; }
        .auth-form-box .sub { color: var(--text-secondary); font-size: 0.92rem; margin-bottom: 2rem; }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 1rem;
        }

        .form-stack { display: flex; flex-direction: column; gap: 1rem; }
        .form-group { display: flex; flex-direction: column; gap: 0.4rem; }
        .form-group label {
            font-size: 0.77rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            color: var(--text-secondary);
        }

        .input-icon-wrap { position: relative; }
        .input-icon-wrap i.lead {
            position: absolute;
            left: 0.85rem;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-muted);
            font-size: 1.05rem;
            pointer-events: none;
            transition: color var(--transition);
        }
        .input-icon-wrap input { padding-left: 2.75rem; }
        .input-icon-wrap:has(input:focus) i.lead { color: var(--crimson); }

        .field-status {
            position: absolute;
            right: 0.85rem;
            top: 50%;
            transform: translateY(-50%);
            font-size: 1rem;
            pointer-events: none;
        }

        .strength-bar {
            height: 3px;
            background: var(--surface-4);
            border-radius: 2px;
            overflow: hidden;
            margin-top: 0.4rem;
        }
        .strength-fill {
            height: 100%;
            border-radius: 2px;
            width: 0%;
            transition: width 0.4s ease, background 0.4s ease;
        }
        .strength-label {
            font-size: 0.72rem;
            color: var(--text-muted);
            margin-top: 0.2rem;
        }

        .field-error {
            font-size: 0.78rem;
            color: var(--crimson-light);
            display: none;
        }
        .field-error.show { display: block; }

        .terms-wrap {
            display: flex;
            gap: 0.6rem;
            align-items: flex-start;
        }
        .terms-wrap input[type="checkbox"] {
            width: 16px; height: 16px;
            accent-color: var(--crimson);
            margin-top: 2px;
            flex-shrink: 0;
            cursor: pointer;
        }
        .terms-wrap span {
            font-size: 0.84rem;
            color: var(--text-secondary);
            line-height: 1.5;
        }
        .terms-wrap a { color: var(--crimson-light); }

        .auth-switch {
            text-align: center;
            margin-top: 1.5rem;
            font-size: 0.9rem;
            color: var(--text-secondary);
        }
        .auth-switch a { color: var(--crimson-light); font-weight: 500; }

        @media (max-width: 900px) {
            .auth-layout { grid-template-columns: 1fr; }
            .auth-panel-left { display: none; }
            .form-row { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

<header class="site-header">
    <a href="index.jsp" class="logo-text">Ace<span>Bank</span></a>
    <nav>
        <ul>
            <li><a href="login.jsp">Already a member?</a></li>
            <li><a href="login.jsp" class="btn-secondary">Sign In</a></li>
        </ul>
    </nav>
</header>

<div class="auth-layout">
    <!-- LEFT -->
    <div class="auth-panel-left">
        <div class="panel-content animate-fade-up">
            <p class="panel-tag">New Account</p>
            <h2 class="panel-headline">START<br>YOUR<br>JOURNEY</h2>
            <p class="panel-desc">Join millions who've made AceBank their primary banking partner. Setup takes under 2 minutes.</p>

            <div class="steps-list">
                <div class="step">
                    <div class="step-num">1</div>
                    <div class="step-text">Fill in your personal details</div>
                </div>
                <div class="step">
                    <div class="step-num">2</div>
                    <div class="step-text">Verify your Aadhar & email</div>
                </div>
                <div class="step">
                    <div class="step-num">3</div>
                    <div class="step-text">Account ready — start banking!</div>
                </div>
            </div>
        </div>
    </div>

    <!-- RIGHT -->
    <div class="auth-panel-right">
        <div class="auth-form-box animate-fade-up delay-1">
            <h2>Create Account</h2>
            <p class="sub">Join thousands of users managing money smarter</p>

            <form action="${pageContext.request.contextPath}/signup" method="POST" class="form-stack" id="signup-form" data-no-loading="true">
                <div class="form-row">
                    <div class="form-group" id="grp-firstName">
                        <label for="firstName">First Name</label>
                        <div class="input-icon-wrap">
                            <input type="text" id="firstName" name="firstName" placeholder="John">
                            <i class="ri-user-line lead"></i>
                            <span class="field-status"></span>
                        </div>
                        <span class="field-error" id="err-firstName"></span>
                    </div>
                    <div class="form-group" id="grp-lastName">
                        <label for="lastName">Last Name</label>
                        <div class="input-icon-wrap">
                            <input type="text" id="lastName" name="lastName" placeholder="Doe">
                            <i class="ri-user-line lead"></i>
                            <span class="field-status"></span>
                        </div>
                        <span class="field-error" id="err-lastName"></span>
                    </div>
                </div>

                <div class="form-group" id="grp-aadhar">
                    <label for="aadharNumber">Aadhar Number</label>
                    <div class="input-icon-wrap">
                        <input type="text" id="aadharNumber" name="aadharNumber" placeholder="XXXX XXXX XXXX" maxlength="14">
                        <i class="ri-id-card-line lead"></i>
                        <span class="field-status"></span>
                    </div>
                    <span class="field-error" id="err-aadhar"></span>
                </div>

                <div class="form-group" id="grp-email">
                    <label for="email">Email Address</label>
                    <div class="input-icon-wrap">
                        <input type="email" id="email" name="email" placeholder="john@example.com">
                        <i class="ri-mail-line lead"></i>
                        <span class="field-status"></span>
                    </div>
                    <span class="field-error" id="err-email"></span>
                </div>

                <div class="form-group" id="grp-password">
                    <label for="password">Password</label>
                    <div class="input-icon-wrap">
                        <input type="password" id="password" name="password" placeholder="Min. 10 characters">
                        <i class="ri-lock-line lead"></i>
                        <button type="button" style="position:absolute;right:.85rem;top:50%;transform:translateY(-50%);background:none;border:none;color:var(--text-muted);cursor:pointer;font-size:1.05rem;transition:color var(--transition);z-index:2;" onclick="togglePw()">
                            <i class="ri-eye-line" id="pw-eye"></i>
                        </button>
                    </div>
                    <div class="strength-bar"><div class="strength-fill" id="strength-fill"></div></div>
                    <span class="strength-label" id="strength-label">Enter a password</span>
                    <span class="field-error" id="err-password"></span>
                </div>

                <label class="terms-wrap">
                    <input type="checkbox" id="terms" required>
                    <span>I agree to AceBank's <a href="#">Terms of Service</a> and <a href="#">Privacy Policy</a></span>
                </label>

                <button type="submit" id="submit-btn" class="btn-primary full-width" style="padding:0.85rem;margin-top:0.25rem;">
                    <i class="ri-user-add-line"></i>
                    Create My Account
                </button>
            </form>

            <p class="auth-switch">
                Already have an account? <a href="login.jsp">Sign in</a>
            </p>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/assets/js/shared.js"></script>
<script>
    // Aadhar auto-format
    document.getElementById('aadharNumber').addEventListener('input', function () {
        let v = this.value.replace(/\D/g, '').slice(0, 12);
        this.value = v.replace(/(\d{4})(?=\d)/g, '$1 ');
        validateAadhar();
    });

    function setStatus(grpId, errId, valid, msg) {
        const grp = document.getElementById(grpId);
        const err = document.getElementById(errId);
        grp.querySelectorAll('.field-status').forEach(s => s.textContent = valid ? '✓' : (msg ? '✗' : ''));
        if (err) {
            err.textContent = msg || '';
            err.classList.toggle('show', !!msg);
        }
        grp.style.setProperty('--status-color', valid ? '#4ADE80' : (msg ? 'var(--crimson)' : ''));
    }

    function validateName(id) {
        const v = document.getElementById(id).value.trim();
        if (!v) return setStatus('grp-'+id, 'err-'+id, false, 'Required');
        if (v.length < 2) return setStatus('grp-'+id, 'err-'+id, false, 'Too short');
        setStatus('grp-'+id, 'err-'+id, true, '');
    }

    function validateAadhar() {
        const v = document.getElementById('aadharNumber').value.replace(/\s/g,'');
        if (!v) return setStatus('grp-aadhar','err-aadhar', false, 'Required');
        if (!/^\d{12}$/.test(v)) return setStatus('grp-aadhar','err-aadhar', false, 'Must be 12 digits');
        setStatus('grp-aadhar','err-aadhar', true, '');
    }

    function validateEmail() {
        const v = document.getElementById('email').value.trim();
        if (!v) return setStatus('grp-email','err-email', false, 'Required');
        if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v)) return setStatus('grp-email','err-email', false, 'Invalid email');
        setStatus('grp-email','err-email', true, '');
    }

    // Password strength
    document.getElementById('password').addEventListener('input', function () {
        const v = this.value;
        const fill = document.getElementById('strength-fill');
        const label = document.getElementById('strength-label');
        let score = 0;
        if (v.length >= 10) score++;
        if (/[A-Z]/.test(v)) score++;
        if (/[0-9]/.test(v)) score++;
        if (/[^A-Za-z0-9]/.test(v)) score++;

        const pct = [0, 25, 50, 80, 100][score];
        const colors = ['', '#EF4444', '#F59E0B', '#3B82F6', '#22C55E'];
        const labels = ['Enter a password', 'Weak', 'Fair', 'Good', 'Strong'];

        fill.style.width = pct + '%';
        fill.style.background = colors[score];
        label.textContent = labels[score];
        label.style.color = colors[score] || 'var(--text-muted)';

        if (v.length < 10) {
            setStatus('grp-password','err-password', false, 'At least 10 characters required');
        } else {
            setStatus('grp-password','err-password', true, '');
        }
    });

    ['firstName','lastName'].forEach(id => {
        document.getElementById(id).addEventListener('blur', () => validateName(id));
    });
    document.getElementById('aadharNumber').addEventListener('blur', validateAadhar);
    document.getElementById('email').addEventListener('blur', validateEmail);

    document.getElementById('signup-form').addEventListener('submit', function (e) {
        validateName('firstName');
        validateName('lastName');
        validateAadhar();
        validateEmail();
        const pw = document.getElementById('password').value;
        if (pw.length < 10) {
            e.preventDefault();
            return;
        }
        // Check any errors
        const hasErr = this.querySelectorAll('.field-error.show').length > 0;
        if (hasErr) { e.preventDefault(); return; }

        const btn = document.getElementById('submit-btn');
        btn.classList.add('btn-loading');
        btn.disabled = true;
    });

    function togglePw() {
        const input = document.getElementById('password');
        const icon = document.getElementById('pw-eye');
        input.type = input.type === 'password' ? 'text' : 'password';
        icon.className = input.type === 'password' ? 'ri-eye-line' : 'ri-eye-off-line';
    }
</script>
</body>
</html>
