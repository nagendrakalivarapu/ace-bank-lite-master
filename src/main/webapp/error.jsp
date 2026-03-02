<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${errorTitle} | AceBank</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/remixicon/3.5.0/remixicon.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/shared.css">
    <style>
        body { display: flex; flex-direction: column; min-height: 100vh; }
        main { flex: 1; display: flex; align-items: center; justify-content: center; padding: 3rem 1.25rem; position: relative; z-index: 1; }

        .error-box {
            width: 100%;
            max-width: 520px;
            text-align: center;
        }

        .error-code-display {
            font-family: var(--font-display);
            font-size: clamp(8rem, 20vw, 14rem);
            line-height: 1;
            color: var(--surface-3);
            position: relative;
            user-select: none;
            margin-bottom: -1rem;
        }

        .error-code-display::after {
            content: attr(data-code);
            position: absolute;
            inset: 0;
            background: linear-gradient(135deg, var(--crimson-dark), var(--crimson), var(--crimson-light));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            opacity: 0;
            animation: revealCode 1s ease 0.3s forwards;
        }

        @keyframes revealCode {
            to { opacity: 1; }
        }

        .error-icon-ring {
            width: 80px; height: 80px;
            border-radius: 50%;
            background: var(--crimson-subtle);
            border: 2px solid rgba(200,16,46,0.3);
            display: flex; align-items: center; justify-content: center;
            margin: 1.5rem auto;
            font-size: 2rem;
            color: var(--crimson-light);
            animation: pulse-ring 2s ease infinite;
        }

        @keyframes pulse-ring {
            0%,100% { box-shadow: 0 0 0 0 rgba(200,16,46,0.3); }
            50% { box-shadow: 0 0 0 12px rgba(200,16,46,0); }
        }

        .error-title {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 0.6rem;
        }

        .error-message {
            color: var(--text-secondary);
            font-size: 0.95rem;
            line-height: 1.6;
            max-width: 380px;
            margin: 0 auto 2rem;
        }

        .error-actions {
            display: flex;
            gap: 1rem;
            justify-content: center;
            flex-wrap: wrap;
        }

        /* Animated background glitch lines */
        .glitch-lines {
            position: fixed;
            inset: 0;
            pointer-events: none;
            z-index: 0;
            overflow: hidden;
        }
        .glitch-line {
            position: absolute;
            left: 0; right: 0;
            height: 1px;
            background: linear-gradient(90deg, transparent, rgba(200,16,46,0.2), transparent);
            animation: glitch-scan linear infinite;
            opacity: 0;
        }
        .glitch-line:nth-child(1) { animation-duration: 8s; animation-delay: 0s; }
        .glitch-line:nth-child(2) { animation-duration: 12s; animation-delay: -4s; }
        .glitch-line:nth-child(3) { animation-duration: 6s; animation-delay: -2s; }

        @keyframes glitch-scan {
            0% { top: -5%; opacity: 0; }
            5% { opacity: 1; }
            95% { opacity: 1; }
            100% { top: 105%; opacity: 0; }
        }

        /* Suggestions */
        .error-suggestions {
            margin-top: 3rem;
            padding-top: 2rem;
            border-top: 1px solid var(--border);
        }
        .error-suggestions p {
            font-size: 0.82rem;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 0.8px;
            font-weight: 600;
            margin-bottom: 1rem;
        }
        .suggestion-links {
            display: flex;
            gap: 0.75rem;
            justify-content: center;
            flex-wrap: wrap;
        }
        .suggestion-link {
            display: flex;
            align-items: center;
            gap: 0.4rem;
            padding: 0.5rem 1rem;
            background: var(--surface-2);
            border: 1px solid var(--border);
            border-radius: 100px;
            font-size: 0.85rem;
            color: var(--text-secondary);
            transition: all var(--transition);
        }
        .suggestion-link:hover {
            border-color: rgba(200,16,46,0.3);
            color: var(--text-primary);
            background: var(--surface-3);
        }
    </style>
</head>
<body>

<div class="glitch-lines">
    <div class="glitch-line"></div>
    <div class="glitch-line"></div>
    <div class="glitch-line"></div>
</div>

<header class="site-header">
    <a href="index.jsp" class="logo-text">Ace<span>Bank</span></a>
    <nav>
        <ul>
            <li><a href="Home.jsp">Dashboard</a></li>
            <li><a href="login.jsp" class="btn-secondary">Login</a></li>
        </ul>
    </nav>
</header>

<main>
    <div class="error-box">
        <div class="error-code-display" data-code="${errorCode}">${errorCode}</div>

        <div class="error-icon-ring">
            <i class="ri-error-warning-line"></i>
        </div>

        <h1 class="error-title animate-fade-up">${not empty errorTitle ? errorTitle : 'Something Went Wrong'}</h1>
        <p class="error-message animate-fade-up delay-1">
            ${not empty errorMessage ? errorMessage : 'An unexpected error occurred. Please try again or contact support if the issue persists.'}
        </p>

        <div class="error-actions animate-fade-up delay-2">
            <a href="Home.jsp" class="btn-primary">
                <i class="ri-home-line"></i> Go to Dashboard
            </a>
            <button class="btn-secondary" onclick="history.back()">
                <i class="ri-arrow-left-line"></i> Go Back
            </button>
        </div>

        <div class="error-suggestions animate-fade-up delay-3">
            <p>Quick Links</p>
            <div class="suggestion-links">
                <a href="Home.jsp" class="suggestion-link"><i class="ri-dashboard-line"></i> Dashboard</a>
                <a href="login.jsp" class="suggestion-link"><i class="ri-login-circle-line"></i> Login</a>
                <a href="sign-up.jsp" class="suggestion-link"><i class="ri-user-add-line"></i> Sign Up</a>
                <a href="index.jsp" class="suggestion-link"><i class="ri-home-2-line"></i> Home</a>
            </div>
        </div>
    </div>
</main>

<script src="${pageContext.request.contextPath}/assets/js/shared.js"></script>
</body>
</html>
