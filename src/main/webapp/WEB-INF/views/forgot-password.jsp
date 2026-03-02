
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Forgot Password | AceBank</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap"
          rel="stylesheet">
    <style>
        *,
        *::before,
        *::after {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        :root {
            --navy: #0a1628;
            --gold: #f5c518;
            --white: #ffffff;
            --muted: #94a3b8;
            --border: rgba(255, 255, 255, 0.09);
            --green: #4ade80;
            --red: #f87171;
            --tr: 0.25s ease;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: var(--navy);
            color: var(--white);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px;
            position: relative;
            overflow: hidden;
        }

        /* Ambient background */
        body::before {
            content: '';
            position: fixed;
            inset: 0;
            background:
                    radial-gradient(ellipse 70% 55% at 50% -10%, rgba(245, 197, 24, 0.06) 0%, transparent 65%),
                    radial-gradient(ellipse 55% 45% at 80% 90%, rgba(59, 130, 246, 0.05) 0%, transparent 65%),
                    radial-gradient(ellipse 50% 45% at 5% 60%, rgba(167, 139, 250, 0.04) 0%, transparent 65%);
            pointer-events: none;
            z-index: 0;
        }

        /* Animated grid lines */
        body::after {
            content: '';
            position: fixed;
            inset: 0;
            background-image:
                    linear-gradient(rgba(255, 255, 255, 0.025) 1px, transparent 1px),
                    linear-gradient(90deg, rgba(255, 255, 255, 0.025) 1px, transparent 1px);
            background-size: 48px 48px;
            pointer-events: none;
            z-index: 0;
        }

        /* ── CARD ── */
        .card-wrap {
            position: relative;
            z-index: 1;
            width: 100%;
            max-width: 460px;
        }

        /* Top logo */
        .top-logo {
            text-align: center;
            margin-bottom: 28px;
        }

        .top-logo a {
            font-size: 1.8rem;
            font-weight: 900;
            color: var(--white);
            text-decoration: none;
            letter-spacing: -0.5px;
        }

        .top-logo a span {
            color: var(--gold);
        }

        .top-logo p {
            font-size: .82rem;
            color: var(--muted);
            margin-top: 6px;
        }

        .card {
            background: rgba(15, 32, 68, 0.85);
            backdrop-filter: blur(20px);
            border: 1px solid var(--border);
            border-radius: 22px;
            padding: 40px 36px;
            box-shadow: 0 32px 80px rgba(0, 0, 0, 0.45);
            animation: fadeUp .45s ease both;
        }

        @keyframes fadeUp {
            from {
                opacity: 0;
                transform: translateY(24px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* ── STEP PROGRESS BAR ── */
        .step-bar {
            display: flex;
            align-items: center;
            gap: 0;
            margin-bottom: 32px;
        }

        .sp {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .sp-dot {
            width: 28px;
            height: 28px;
            border-radius: 50%;
            border: 2px solid rgba(255, 255, 255, 0.15);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: .72rem;
            font-weight: 700;
            color: var(--muted);
            transition: all .35s ease;
        }

        .sp-dot.active {
            border-color: var(--gold);
            color: var(--gold);
            background: rgba(245, 197, 24, 0.1);
        }

        .sp-dot.done {
            border-color: var(--green);
            color: var(--navy);
            background: var(--green);
        }

        .sp-lbl {
            font-size: .75rem;
            font-weight: 600;
            color: var(--muted);
            white-space: nowrap;
        }

        .sp-lbl.active {
            color: var(--gold);
        }

        .sp-lbl.done {
            color: var(--green);
        }

        .sp-line {
            flex: 1;
            height: 1px;
            background: rgba(255, 255, 255, 0.08);
            margin: 0 10px;
        }

        .sp-line.done {
            background: var(--green);
        }

        /* ── HEADER ── */
        .card-icon {
            width: 58px;
            height: 58px;
            border-radius: 16px;
            background: rgba(245, 197, 24, 0.1);
            border: 1px solid rgba(245, 197, 24, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.7rem;
            margin-bottom: 20px;
        }

        .card-icon.green {
            background: rgba(74, 222, 128, 0.1);
            border-color: rgba(74, 222, 128, 0.2);
        }

        .card h2 {
            font-size: 1.35rem;
            font-weight: 800;
            margin-bottom: 6px;
            letter-spacing: -.4px;
        }

        .card p.sub {
            font-size: .88rem;
            color: var(--muted);
            line-height: 1.6;
            margin-bottom: 28px;
        }

        .email-hint {
            color: var(--gold);
            font-weight: 600;
        }

        /* ── ALERTS ── */
        .alert {
            padding: 13px 16px;
            border-radius: 11px;
            font-size: .84rem;
            font-weight: 500;
            margin-bottom: 22px;
            display: flex;
            align-items: flex-start;
            gap: 10px;
        }

        .alert-err {
            background: rgba(248, 113, 113, .1);
            border: 1px solid rgba(248, 113, 113, .25);
            color: #fca5a5;
        }

        .alert-info {
            background: rgba(59, 130, 246, .1);
            border: 1px solid rgba(59, 130, 246, .25);
            color: #93c5fd;
        }

        .alert-ok {
            background: rgba(74, 222, 128, .1);
            border: 1px solid rgba(74, 222, 128, .25);
            color: #86efac;
        }

        /* ── FORM FIELDS ── */
        .field {
            margin-bottom: 18px;
        }

        .field label {
            display: block;
            font-size: .72rem;
            font-weight: 600;
            color: var(--muted);
            text-transform: uppercase;
            letter-spacing: .5px;
            margin-bottom: 8px;
        }

        .iw {
            position: relative;
        }

        .iw input {
            width: 100%;
            padding: 13px 14px;
            background: rgba(255, 255, 255, .05);
            border: 1px solid var(--border);
            border-radius: 11px;
            color: var(--white);
            font-size: .92rem;
            font-family: 'Inter', sans-serif;
            outline: none;
            transition: border-color var(--tr), background var(--tr), box-shadow var(--tr);
        }

        .iw input::placeholder {
            color: rgba(148, 163, 184, .35);
        }

        .iw input:focus {
            border-color: rgba(245, 197, 24, .5);
            background: rgba(255, 255, 255, .08);
            box-shadow: 0 0 0 3px rgba(245, 197, 24, .09);
        }

        /* Password toggle */
        .pw-toggle {
            position: absolute;
            right: 14px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            cursor: pointer;
            color: var(--muted);
            font-size: .95rem;
            padding: 4px;
            transition: color var(--tr);
        }

        .pw-toggle:hover {
            color: var(--white);
        }

        /* OTP big input */
        .otp-input {
            letter-spacing: 10px;
            font-size: 1.6rem;
            font-weight: 800;
            text-align: center;
            padding: 16px 14px !important;
        }

        /* Password strength bar */
        .pw-strength {
            margin-top: 8px;
        }

        .pw-strength-bar {
            height: 3px;
            border-radius: 2px;
            background: rgba(255, 255, 255, .08);
            overflow: hidden;
        }

        .pw-strength-fill {
            height: 100%;
            border-radius: 2px;
            width: 0;
            transition: width .4s ease, background .4s ease;
        }

        .pw-strength-lbl {
            font-size: .7rem;
            color: var(--muted);
            margin-top: 5px;
        }

        /* OTP countdown */
        .otp-info {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: .78rem;
            color: var(--muted);
            margin-top: 8px;
        }

        .countdown {
            font-weight: 600;
            color: var(--gold);
        }

        .countdown.expired {
            color: var(--red);
        }

        .resend-btn {
            background: none;
            border: none;
            cursor: pointer;
            color: var(--gold);
            font-size: .78rem;
            font-weight: 600;
            font-family: 'Inter', sans-serif;
            text-decoration: underline;
            padding: 0;
            display: none;
        }

        .resend-btn:hover {
            color: #fff;
        }

        /* ── SUBMIT BUTTON ── */
        .btn-submit {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 12px;
            background: linear-gradient(135deg, var(--gold), #ffaa00);
            color: #0a1628;
            font-family: 'Inter', sans-serif;
            font-size: .95rem;
            font-weight: 800;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            box-shadow: 0 4px 20px rgba(245, 197, 24, 0.28);
            transition: transform var(--tr), box-shadow var(--tr);
            margin-top: 8px;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 32px rgba(245, 197, 24, .42);
        }

        .btn-submit:active {
            transform: scale(.98);
        }

        .btn-submit.loading {
            opacity: .75;
            pointer-events: none;
        }

        .spinner {
            width: 18px;
            height: 18px;
            border: 2px solid rgba(10, 22, 40, .3);
            border-top-color: #0a1628;
            border-radius: 50%;
            animation: spin .7s linear infinite;
            display: none;
        }

        .btn-submit.loading .spinner {
            display: block;
        }

        @keyframes spin {
            to {
                transform: rotate(360deg);
            }
        }

        /* ── SUCCESS STATE ── */
        .success-card {
            text-align: center;
            padding: 12px 0;
        }

        .success-icon {
            font-size: 3.5rem;
            margin-bottom: 20px;
            animation: bounce .6s ease;
        }

        @keyframes bounce {

            0%,
            100% {
                transform: translateY(0);
            }

            40% {
                transform: translateY(-14px);
            }

            70% {
                transform: translateY(-6px);
            }
        }

        .success-card h2 {
            font-size: 1.4rem;
            font-weight: 800;
            margin-bottom: 10px;
        }

        .success-card p {
            color: var(--muted);
            font-size: .88rem;
            line-height: 1.6;
            margin-bottom: 28px;
        }

        /* ── BACK LINK ── */
        .footer-link {
            text-align: center;
            margin-top: 22px;
            font-size: .83rem;
            color: var(--muted);
        }

        .footer-link a {
            color: var(--gold);
            text-decoration: none;
            font-weight: 600;
        }

        .footer-link a:hover {
            text-decoration: underline;
        }

        /* scrollbar */
        ::-webkit-scrollbar {
            width: 4px;
        }

        ::-webkit-scrollbar-thumb {
            background: rgba(255, 255, 255, .1);
            border-radius: 2px;
        }
    </style>
</head>

<body>

<div class="card-wrap">

    <!-- Logo -->
    <div class="top-logo">
        <a href="${pageContext.request.contextPath}/">Ace<span>Bank</span></a>
        <p>Secure Password Recovery</p>
    </div>

    <!-- Card -->
    <div class="card">

        <!-- ─── STEP 1: Enter Email ─── -->
        <c:if test="${step == 'email'}">

            <!-- Step bar: step 1 active -->
            <div class="step-bar">
                <div class="sp">
                    <div class="sp-dot active">1</div>
                    <span class="sp-lbl active">Email</span>
                </div>
                <div class="sp-line"></div>
                <div class="sp">
                    <div class="sp-dot">2</div>
                    <span class="sp-lbl">OTP</span>
                </div>
                <div class="sp-line"></div>
                <div class="sp">
                    <div class="sp-dot">3</div>
                    <span class="sp-lbl">Done</span>
                </div>
            </div>

            <div class="card-icon">📧</div>
            <h2>Forgot Password?</h2>
            <p class="sub">Enter the email linked to your AceBank account. We'll send a 6-digit OTP to
                verify your identity.</p>

            <!-- Alerts -->
            <c:if test="${not empty error}">
                <div class="alert alert-err">⚠ ${error}</div>
            </c:if>
            <c:if test="${not empty info}">
                <div class="alert alert-info">ℹ ${info}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/forgot-password?step=send" method="POST"
                  id="emailForm">
                <div class="field">
                    <label for="emailInput">Registered Email Address</label>
                    <div class="iw">
                        <input type="email" id="emailInput" name="email" placeholder="you@example.com"
                               autocomplete="email" required>
                    </div>
                </div>

                <button type="submit" class="btn-submit" id="emailBtn">
                    <div class="spinner" id="emailSpinner"></div>
                    <span id="emailBtnTxt">Send OTP →</span>
                </button>
            </form>

        </c:if>

        <!-- ─── STEP 2: Enter OTP + New Password ─── -->
        <c:if test="${step == 'verify'}">

            <!-- Step bar: step 2 active -->
            <div class="step-bar">
                <div class="sp">
                    <div class="sp-dot done">✓</div>
                    <span class="sp-lbl done">Email</span>
                </div>
                <div class="sp-line done"></div>
                <div class="sp">
                    <div class="sp-dot active">2</div>
                    <span class="sp-lbl active">OTP</span>
                </div>
                <div class="sp-line"></div>
                <div class="sp">
                    <div class="sp-dot">3</div>
                    <span class="sp-lbl">Done</span>
                </div>
            </div>

            <div class="card-icon">🔐</div>
            <h2>Enter OTP &amp; New Password</h2>
            <p class="sub">
                A 6-digit code was sent to
                <span class="email-hint">${sessionScope.otp_email}</span>.
                Enter it below along with your new password.
            </p>

            <!-- Alerts -->
            <c:if test="${not empty error}">
                <div class="alert alert-err">⚠ ${error}</div>
            </c:if>

            <form action="${pageContext.request.contextPath}/forgot-password?step=verify" method="POST"
                  id="verifyForm">

                <div class="field">
                    <label for="otpInput">6-Digit OTP</label>
                    <div class="iw">
                        <input type="text" id="otpInput" name="otp" class="otp-input" placeholder="000000"
                               maxlength="6" inputmode="numeric" pattern="[0-9]{6}"
                               autocomplete="one-time-code" required>
                    </div>
                    <div class="otp-info">
                        <span>Code expires in: <span class="countdown" id="countdown">05:00</span></span>
                        <button type="button" class="resend-btn" id="resendBtn"
                                onclick="location.href='${pageContext.request.contextPath}/forgot-password'">
                            Resend OTP
                        </button>
                    </div>
                </div>

                <div class="field">
                    <label for="newPw">New Password</label>
                    <div class="iw">
                        <input type="password" id="newPw" name="newPassword"
                               placeholder="Minimum 8 characters" minlength="8" required
                               oninput="checkStrength(this.value)">
                        <button type="button" class="pw-toggle" onclick="togglePw('newPw',this)">👁</button>
                    </div>
                    <div class="pw-strength">
                        <div class="pw-strength-bar">
                            <div class="pw-strength-fill" id="strengthFill"></div>
                        </div>
                        <div class="pw-strength-lbl" id="strengthLbl">Enter a password</div>
                    </div>
                </div>

                <div class="field">
                    <label for="confirmPw">Confirm New Password</label>
                    <div class="iw">
                        <input type="password" id="confirmPw" name="confirmPassword"
                               placeholder="Re-enter your new password" minlength="8" required>
                        <button type="button" class="pw-toggle"
                                onclick="togglePw('confirmPw',this)">👁</button>
                    </div>
                </div>

                <button type="submit" class="btn-submit" id="verifyBtn">
                    <div class="spinner" id="verifySpinner"></div>
                    <span id="verifyBtnTxt">Reset Password →</span>
                </button>
            </form>

        </c:if>

        <!-- ─── STEP 3: Success ─── -->
        <c:if test="${step == 'done'}">

            <!-- Step bar: all done -->
            <div class="step-bar">
                <div class="sp">
                    <div class="sp-dot done">✓</div>
                    <span class="sp-lbl done">Email</span>
                </div>
                <div class="sp-line done"></div>
                <div class="sp">
                    <div class="sp-dot done">✓</div>
                    <span class="sp-lbl done">OTP</span>
                </div>
                <div class="sp-line done"></div>
                <div class="sp">
                    <div class="sp-dot done">✓</div>
                    <span class="sp-lbl done">Done</span>
                </div>
            </div>

            <div class="success-card">
                <div class="success-icon">🎉</div>
                <h2>Password Reset!</h2>
                <p>Your password has been changed successfully.<br>
                    You can now log in with your new password.</p>
                <a href="${pageContext.request.contextPath}/login.jsp" class="btn-submit"
                   style="text-decoration:none;">
                    ← Back to Login
                </a>
            </div>

        </c:if>

    </div><!-- /card -->

    <div class="footer-link">
        <a href="${pageContext.request.contextPath}/login.jsp">← Back to Login</a>
        &nbsp;·&nbsp;
        <a href="${pageContext.request.contextPath}/">Home</a>
    </div>

</div><!-- /card-wrap -->

<script>
    // ── Password visibility toggle ──
    function togglePw(id, btn) {
        const inp = document.getElementById(id);
        if (inp.type === 'password') { inp.type = 'text'; btn.textContent = '🙈'; }
        else { inp.type = 'password'; btn.textContent = '👁'; }
    }

    // ── Password strength meter ──
    function checkStrength(val) {
        const fill = document.getElementById('strengthFill');
        const lbl = document.getElementById('strengthLbl');
        if (!fill) return;
        let score = 0;
        if (val.length >= 8) score++;
        if (/[A-Z]/.test(val)) score++;
        if (/[0-9]/.test(val)) score++;
        if (/[^A-Za-z0-9]/.test(val)) score++;
        const map = [
            { pct: '0%', bg: 'transparent', txt: 'Enter a password' },
            { pct: '25%', bg: '#f87171', txt: 'Weak' },
            { pct: '50%', bg: '#fb923c', txt: 'Fair' },
            { pct: '75%', bg: '#facc15', txt: 'Good' },
            { pct: '100%', bg: '#4ade80', txt: 'Strong 💪' },
        ];
        fill.style.width = map[score].pct;
        fill.style.background = map[score].bg;
        lbl.textContent = map[score].txt;
        lbl.style.color = score < 2 ? 'var(--red)' : score < 4 ? 'var(--gold)' : 'var(--green)';
    }

    // ── OTP loading state ──
    const emailForm = document.getElementById('emailForm');
    if (emailForm) {
        emailForm.addEventListener('submit', function (e) {
            const email = document.getElementById('emailInput').value.trim();
            if (!email || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
                e.preventDefault();
                return;
            }
            const btn = document.getElementById('emailBtn');
            btn.classList.add('loading');
            document.getElementById('emailBtnTxt').textContent = 'Sending OTP…';
        });
    }

    // ── Verify form validation + loading ──
    const verifyForm = document.getElementById('verifyForm');
    if (verifyForm) {
        verifyForm.addEventListener('submit', function (e) {
            const otp = document.getElementById('otpInput').value.trim();
            const pw = document.getElementById('newPw').value;
            const cpw = document.getElementById('confirmPw').value;

            if (!/^\d{6}$/.test(otp)) {
                e.preventDefault();
                alert('Please enter the 6-digit OTP.');
                return;
            }
            if (pw.length < 8) {
                e.preventDefault();
                alert('Password must be at least 8 characters.');
                return;
            }
            if (pw !== cpw) {
                e.preventDefault();
                alert('Passwords do not match.');
                return;
            }
            const btn = document.getElementById('verifyBtn');
            btn.classList.add('loading');
            document.getElementById('verifyBtnTxt').textContent = 'Verifying…';
        });
    }

    // ── OTP field: digits only ──
    const otpInput = document.getElementById('otpInput');
    if (otpInput) {
        otpInput.addEventListener('input', function () {
            this.value = this.value.replace(/\D/g, '').slice(0, 6);
        });
    }

    // ── OTP Countdown timer (5 min = 300 s) ──
    const countdownEl = document.getElementById('countdown');
    const resendBtn = document.getElementById('resendBtn');
    if (countdownEl) {
        let remaining = 300;
        const tick = setInterval(() => {
            remaining--;
            if (remaining <= 0) {
                clearInterval(tick);
                countdownEl.textContent = 'Expired';
                countdownEl.classList.add('expired');
                if (resendBtn) resendBtn.style.display = 'inline';
            } else {
                const m = String(Math.floor(remaining / 60)).padStart(2, '0');
                const s = String(remaining % 60).padStart(2, '0');
                countdownEl.textContent = m + ':' + s;
            }
        }, 1000);
    }
</script>

</body>

</html>