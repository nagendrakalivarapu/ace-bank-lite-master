<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    String savedAccount = "";
    Cookie[] cookies = request.getCookies();
    if (cookies != null) {
        for (Cookie c : cookies) {
            if ("rememberedAccount".equals(c.getName())) {
                savedAccount = c.getValue();
                pageContext.setAttribute("savedAccount", savedAccount);
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | AceBank</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/remixicon/3.5.0/remixicon.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/shared.css">
    <style>
        body { display: flex; flex-direction: column; min-height: 100vh; }

        .auth-layout {
            flex: 1;
            display: grid;
            grid-template-columns: 1fr 1fr;
            min-height: calc(100vh - 68px);
        }

        /* Left panel */
        .auth-panel-left {
            background: var(--surface-0);
            border-right: 1px solid var(--border);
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
            bottom: -100px; left: -100px;
            width: 400px; height: 400px;
            border-radius: 50%;
            background: radial-gradient(circle, rgba(200,16,46,0.12) 0%, transparent 70%);
        }

        .auth-panel-left .big-text {
            font-family: var(--font-display);
            font-size: clamp(4rem, 8vw, 7rem);
            line-height: 0.9;
            color: var(--text-primary);
            position: relative;
        }
        .auth-panel-left .big-text span { color: var(--crimson); }

        .auth-panel-left .sub-text {
            color: var(--text-secondary);
            font-size: 1.05rem;
            margin-top: 1.5rem;
            max-width: 340px;
            line-height: 1.6;
        }

        .trust-items {
            display: flex;
            flex-direction: column;
            gap: 1rem;
            margin-top: 3rem;
        }
        .trust-item {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            color: var(--text-secondary);
            font-size: 0.9rem;
        }
        .trust-item i {
            font-size: 1.1rem;
            color: var(--crimson-light);
        }

        /* Right panel / form */
        .auth-panel-right {
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 3rem;
        }

        .auth-form-box {
            width: 100%;
            max-width: 420px;
        }

        .auth-form-box h2 {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 0.4rem;
        }
        .auth-form-box .sub {
            color: var(--text-secondary);
            font-size: 0.93rem;
            margin-bottom: 2.5rem;
        }

        .form-stack {
            display: flex;
            flex-direction: column;
            gap: 1.25rem;
        }

        .form-group { display: flex; flex-direction: column; gap: 0.5rem; }
        .form-group label {
            font-size: 0.78rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            color: var(--text-secondary);
        }

        .input-icon-wrap {
            position: relative;
        }
        .input-icon-wrap i {
            position: absolute;
            left: 0.85rem;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-muted);
            font-size: 1.1rem;
            pointer-events: none;
            transition: color var(--transition);
            z-index: 1;
        }
        .input-icon-wrap input { padding-left: 2.8rem; }
        .input-icon-wrap input:focus + i,
        .input-icon-wrap:has(input:focus) i { color: var(--crimson); }

        .pw-toggle {
            position: absolute;
            right: 0.85rem;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: var(--text-muted);
            cursor: pointer;
            font-size: 1.1rem;
            padding: 0;
            pointer-events: all;
            transition: color var(--transition);
            z-index: 2;
        }
        .pw-toggle:hover { color: var(--text-primary); }

        .form-meta {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .remember-wrap {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            cursor: pointer;
        }
        .remember-wrap input[type="checkbox"] {
            width: 16px;
            height: 16px;
            accent-color: var(--crimson);
            cursor: pointer;
        }
        .remember-wrap span {
            font-size: 0.85rem;
            color: var(--text-secondary);
        }

        .forgot-link {
            font-size: 0.85rem;
            color: var(--text-muted);
        }
        .forgot-link:hover { color: var(--crimson-light); }

        .auth-switch {
            text-align: center;
            margin-top: 1.75rem;
            font-size: 0.9rem;
            color: var(--text-secondary);
        }
        .auth-switch a { color: var(--crimson-light); font-weight: 500; }
        .auth-switch a:hover { color: var(--text-primary); }

        .error-alert {
            background: rgba(200,16,46,0.08);
            border: 1px solid rgba(200,16,46,0.25);
            border-radius: var(--radius-sm);
            padding: 0.85rem 1rem;
            color: var(--crimson-light);
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
            animation: slideDown 0.3s ease;
        }

        @media (max-width: 900px) {
            .auth-layout { grid-template-columns: 1fr; }
            .auth-panel-left { display: none; }
            .auth-panel-right { padding: 2rem 1.25rem; }
        }
    </style>
</head>
<body>

<header class="site-header">
    <a href="index.jsp" class="logo-text">Ace<span>Bank</span></a>
    <nav>
        <ul>
            <li><a href="index.jsp">Home</a></li>
            <li><a href="sign-up.jsp" class="btn-primary">Join Now</a></li>
        </ul>
    </nav>
</header>

<div class="auth-layout">
    <!-- LEFT PANEL -->
    <div class="auth-panel-left">
        <div class="big-text animate-fade-up">
            WELCOME<br><span>BACK.</span>
        </div>
        <p class="sub-text animate-fade-up delay-1">
            Sign in to access your dashboard, transfer funds, and manage your financial life.
        </p>
        <div class="trust-items animate-fade-up delay-2">
            <div class="trust-item">
                <i class="ri-shield-check-line"></i>
                <span>256-bit SSL encrypted connection</span>
            </div>
            <div class="trust-item">
                <i class="ri-eye-off-line"></i>
                <span>Your data is never sold or shared</span>
            </div>
            <div class="trust-item">
                <i class="ri-24-hours-line"></i>
                <span>24/7 fraud monitoring & protection</span>
            </div>
        </div>
    </div>

    <!-- RIGHT PANEL -->
    <div class="auth-panel-right">
        <div class="auth-form-box animate-fade-up">
            <h2>Sign In</h2>
            <p class="sub">Enter your credentials to continue</p>

            <c:if test="${not empty param.error}">
                <div class="error-alert">
                    <i class="ri-error-warning-line"></i>
                        ${param.error}
                </div>
                <div style="height:1.25rem"></div>
            </c:if>

            <form action="Login" method="POST" class="form-stack">
                <div class="form-group">
                    <label for="accNo">Account Number</label>
                    <div class="input-icon-wrap">
                        <input type="text" id="accNo" name="accountNumber"
                               value="${savedAccount}" required
                               placeholder="Enter account number">
                        <i class="ri-bank-card-line"></i>
                    </div>
                </div>

                <div class="form-group">
                    <label for="pass">Password</label>
                    <div class="input-icon-wrap">
                        <input type="password" id="pass" name="password"
                               required placeholder="••••••••••">
                        <i class="ri-lock-line"></i>
                        <button type="button" class="pw-toggle" onclick="togglePw('pass', this)">
                            <i class="ri-eye-line"></i>
                        </button>
                    </div>
                </div>

                <div class="form-meta">
                    <label class="remember-wrap">
                        <input type="checkbox" name="rememberMe" id="remember"
                        ${not empty savedAccount ? 'checked' : ''}>
                        <span>Remember me</span>
                    </label>
                    <a href="forgot-password.jsp" class="forgot-link">Forgot password?</a>
                </div>

                <button type="submit" class="btn-primary full-width" style="margin-top:0.5rem;padding:0.85rem;">
                    <i class="ri-login-circle-line"></i>
                    Sign In to Account
                </button>
            </form>

            <p class="auth-switch">
                New to AceBank? <a href="sign-up.jsp">Create an account</a>
            </p>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/assets/js/shared.js"></script>
<script>
    function togglePw(id, btn) {
        const input = document.getElementById(id);
        const icon = btn.querySelector('i');
        if (input.type === 'password') {
            input.type = 'text';
            icon.className = 'ri-eye-off-line';
        } else {
            input.type = 'password';
            icon.className = 'ri-eye-line';
        }
    }
</script>
</body>
</html>
