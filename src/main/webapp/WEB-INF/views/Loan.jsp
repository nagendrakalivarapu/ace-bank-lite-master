
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Loans | AceBank</title>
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
            --navy-mid: #0f2044;
            --navy-card: rgba(15, 32, 68, 0.85);
            --gold: #f5c518;
            --gold-dk: #d4a800;
            --white: #ffffff;
            --muted: #94a3b8;
            --border: rgba(255, 255, 255, 0.08);
            --green: #4ade80;
            --red: #f87171;
            --blue: #3b82f6;
            --purple: #a78bfa;
            --orange: #fb923c;
            --sidebar-w: 260px;
            --radius: 16px;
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
            overflow-x: hidden;
        }

        body::before {
            content: '';
            position: fixed;
            inset: 0;
            background:
                    radial-gradient(ellipse 60% 50% at 80% 0%, rgba(99, 102, 241, 0.05) 0%, transparent 70%),
                    radial-gradient(ellipse 50% 40% at 10% 90%, rgba(245, 197, 24, 0.05) 0%, transparent 70%);
            pointer-events: none;
            z-index: 0;
        }

        /* ── SIDEBAR ── */
        .sidebar {
            position: fixed;
            top: 0;
            left: 0;
            width: var(--sidebar-w);
            height: 100vh;
            background: rgba(10, 22, 40, 0.95);
            backdrop-filter: blur(20px);
            border-right: 1px solid var(--border);
            display: flex;
            flex-direction: column;
            padding: 32px 20px;
            z-index: 100;
            transition: transform var(--tr);
        }

        .sidebar-logo {
            font-size: 1.6rem;
            font-weight: 800;
            text-decoration: none;
            color: var(--white);
            margin-bottom: 48px;
            padding: 0 8px;
            display: block;
        }

        .sidebar-logo span {
            color: var(--gold);
        }

        .s-label {
            font-size: 0.65rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: rgba(148, 163, 184, .5);
            padding: 0 8px;
            margin-bottom: 8px;
        }

        .s-nav {
            list-style: none;
            margin-bottom: 32px;
        }

        .s-nav li a {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 11px 12px;
            border-radius: 10px;
            color: var(--muted);
            text-decoration: none;
            font-size: .88rem;
            font-weight: 500;
            transition: background var(--tr), color var(--tr);
            margin-bottom: 2px;
        }

        .s-nav li a:hover {
            background: rgba(255, 255, 255, .06);
            color: var(--white);
        }

        .s-nav li a.active {
            background: rgba(245, 197, 24, .12);
            color: var(--gold);
            font-weight: 600;
        }

        .ni {
            font-size: 1rem;
            width: 20px;
            text-align: center;
        }

        .s-bottom {
            margin-top: auto;
        }

        .s-user {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 14px 12px;
            border-radius: 12px;
            background: rgba(255, 255, 255, .04);
            border: 1px solid var(--border);
            margin-bottom: 12px;
        }

        .u-avatar {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--gold), #ff9f43);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: .9rem;
            font-weight: 800;
            color: var(--navy);
            flex-shrink: 0;
        }

        .u-name {
            font-size: .85rem;
            font-weight: 600;
            color: var(--white);
        }

        .u-acc {
            font-size: .72rem;
            color: var(--muted);
        }

        .logout-btn {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            width: 100%;
            padding: 11px;
            border-radius: 10px;
            background: rgba(248, 113, 113, .08);
            border: 1px solid rgba(248, 113, 113, .18);
            color: var(--red);
            font-family: 'Inter', sans-serif;
            font-size: .86rem;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
            transition: background var(--tr);
        }

        .logout-btn:hover {
            background: rgba(248, 113, 113, .15);
        }

        /* ── MAIN ── */
        .main {
            margin-left: var(--sidebar-w);
            flex: 1;
            padding: 36px 36px 60px;
            position: relative;
            z-index: 1;
            min-width: 0;
        }

        .topbar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 36px;
            flex-wrap: wrap;
            gap: 16px;
        }

        .topbar h1 {
            font-size: 1.7rem;
            font-weight: 800;
            letter-spacing: -.5px;
        }

        .topbar p {
            color: var(--muted);
            font-size: .88rem;
            margin-top: 4px;
        }

        .back-btn {
            display: flex;
            align-items: center;
            gap: 6px;
            padding: 9px 18px;
            border-radius: 10px;
            background: rgba(255, 255, 255, .05);
            border: 1px solid var(--border);
            color: var(--muted);
            font-family: 'Inter', sans-serif;
            font-size: .83rem;
            font-weight: 500;
            text-decoration: none;
            transition: background var(--tr), color var(--tr);
        }

        .back-btn:hover {
            background: rgba(255, 255, 255, .09);
            color: var(--white);
        }

        /* Amount range info bar */
        .range-info-bar {
            display: flex;
            align-items: center;
            gap: 12px;
            background: rgba(245, 197, 24, .06);
            border: 1px solid rgba(245, 197, 24, .18);
            border-radius: 12px;
            padding: 14px 22px;
            margin-bottom: 28px;
            flex-wrap: wrap;
        }

        .range-info-bar .rib-label {
            font-size: .8rem;
            color: var(--muted);
            font-weight: 500;
        }

        .range-info-bar .rib-val {
            font-size: .88rem;
            font-weight: 700;
            color: var(--gold);
        }

        .rib-divider {
            width: 1px;
            height: 18px;
            background: var(--border);
        }

        /* Section title */
        .sec-title {
            font-size: 1rem;
            font-weight: 700;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .sec-title::after {
            content: '';
            flex: 1;
            height: 1px;
            background: var(--border);
        }

        /* ── LOAN TYPE CARDS ── */
        .loan-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
            margin-bottom: 32px;
        }

        .loan-card {
            background: var(--navy-card);
            backdrop-filter: blur(12px);
            border: 2px solid var(--border);
            border-radius: var(--radius);
            padding: 24px 20px;
            cursor: pointer;
            transition: transform var(--tr), border-color var(--tr), box-shadow var(--tr);
            position: relative;
            overflow: hidden;
            user-select: none;
        }

        .loan-card:nth-child(2) {
            animation-delay: .07s;
        }

        .loan-card:nth-child(3) {
            animation-delay: .14s;
        }

        .loan-card:nth-child(4) {
            animation-delay: .21s;
        }

        .loan-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 50px rgba(0, 0, 0, .4);
        }

        .loan-card.selected {
            border-color: var(--gold);
            box-shadow: 0 0 0 3px rgba(245, 197, 24, .14), 0 20px 50px rgba(0, 0, 0, .35);
        }

        /* Top-right badge ("Popular" / "New") */
        .lc-badge {
            position: absolute;
            top: 12px;
            right: 12px;
            font-size: .63rem;
            font-weight: 700;
            text-transform: uppercase;
            padding: 3px 9px;
            border-radius: 50px;
            letter-spacing: .5px;
        }

        .b-popular {
            background: rgba(245, 197, 24, .15);
            color: var(--gold);
        }

        .b-new {
            background: rgba(74, 222, 128, .15);
            color: var(--green);
        }

        .lc-icon {
            width: 52px;
            height: 52px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            margin-bottom: 14px;
        }

        .ic-blue {
            background: rgba(59, 130, 246, .12);
        }

        .ic-purple {
            background: rgba(167, 139, 250, .12);
        }

        .ic-green {
            background: rgba(74, 222, 128, .12);
        }

        .ic-orange {
            background: rgba(251, 146, 60, .12);
        }

        .loan-card h3 {
            font-size: .95rem;
            font-weight: 700;
            margin-bottom: 5px;
        }

        .loan-card .lc-desc {
            font-size: .77rem;
            color: var(--muted);
            line-height: 1.55;
            margin-bottom: 16px;
        }

        /* ── INTEREST RATE PILL (prominent) ── */
        .rate-pill {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: rgba(245, 197, 24, .1);
            border: 1px solid rgba(245, 197, 24, .25);
            border-radius: 50px;
            padding: 5px 14px;
            margin-bottom: 14px;
        }

        .rate-pill .rp-label {
            font-size: .7rem;
            color: var(--muted);
            font-weight: 500;
        }

        .rate-pill .rp-value {
            font-size: 1rem;
            font-weight: 800;
            color: var(--gold);
            letter-spacing: -.3px;
        }

        /* Loan meta grid */
        .lc-meta {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .lc-meta-row {
            display: flex;
            justify-content: space-between;
            font-size: .75rem;
        }

        .lc-meta-row .ml {
            color: var(--muted);
        }

        .lc-meta-row .mv {
            font-weight: 600;
            color: var(--white);
        }

        /* ── CALC + APPLY grid ── */
        .calc-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
            margin-bottom: 32px;
        }

        .panel {
            background: var(--navy-card);
            backdrop-filter: blur(12px);
            border: 1px solid var(--border);
            border-radius: var(--radius);
            padding: 28px;
            animation: fadeUp .5s .1s ease both;
        }

        .panel-title {
            font-size: 1rem;
            font-weight: 700;
            margin-bottom: 5px;
        }

        .panel-sub {
            font-size: .8rem;
            color: var(--muted);
            margin-bottom: 24px;
        }

        /* Fields */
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
            margin-bottom: 7px;
        }

        .iw {
            position: relative;
        }

        .iw input,
        .iw select {
            width: 100%;
            padding: 12px 14px;
            background: rgba(255, 255, 255, .05);
            border: 1px solid var(--border);
            border-radius: 10px;
            color: var(--white);
            font-size: .9rem;
            font-family: 'Inter', sans-serif;
            outline: none;
            appearance: none;
            transition: border-color var(--tr), background var(--tr), box-shadow var(--tr);
        }

        .iw input::placeholder {
            color: rgba(148, 163, 184, .4);
        }

        .iw input:focus,
        .iw select:focus {
            border-color: rgba(245, 197, 24, .5);
            background: rgba(255, 255, 255, .08);
            box-shadow: 0 0 0 3px rgba(245, 197, 24, .09);
        }

        .iw select option {
            background: #0f2044;
        }

        .ipfx {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--muted);
            font-size: .9rem;
            pointer-events: none;
        }

        .iw input.pfx {
            padding-left: 28px;
        }

        .ipsfx {
            position: absolute;
            right: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--muted);
            font-size: .78rem;
            pointer-events: none;
            font-weight: 500;
        }

        .iw input.sfx {
            padding-right: 42px;
        }

        /* Range slider */
        .rng-wrap {
            margin-top: 8px;
        }

        input[type="range"] {
            width: 100%;
            height: 4px;
            border-radius: 2px;
            appearance: none;
            background: linear-gradient(to right, var(--gold) 0%, var(--gold) var(--pct, 30%), rgba(255, 255, 255, .1) var(--pct, 30%));
            outline: none;
            cursor: pointer;
            border: none;
            padding: 0;
        }

        input[type="range"]::-webkit-slider-thumb {
            appearance: none;
            width: 18px;
            height: 18px;
            border-radius: 50%;
            background: var(--gold);
            box-shadow: 0 2px 8px rgba(245, 197, 24, .4);
            cursor: pointer;
        }

        .rng-labels {
            display: flex;
            justify-content: space-between;
            margin-top: 6px;
            font-size: .72rem;
            color: var(--muted);
        }

        /* EMI result box */
        .emi-box {
            background: linear-gradient(135deg, rgba(245, 197, 24, .07), rgba(59, 130, 246, .04));
            border: 1px solid rgba(245, 197, 24, .15);
            border-radius: 14px;
            padding: 22px;
            margin-top: 10px;
        }

        .emi-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 9px 0;
            border-bottom: 1px solid rgba(255, 255, 255, .05);
        }

        .emi-row:last-child {
            border-bottom: none;
        }

        .er-label {
            font-size: .8rem;
            color: var(--muted);
        }

        .er-value {
            font-size: .92rem;
            font-weight: 700;
            color: var(--white);
        }

        .er-value.big {
            font-size: 1.35rem;
            color: var(--gold);
            letter-spacing: -.5px;
        }

        /* Donut */
        .donut-wrap {
            display: flex;
            align-items: center;
            gap: 24px;
            margin-top: 18px;
        }

        .donut-legend {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .lg-item {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: .78rem;
        }

        .lg-dot {
            width: 10px;
            height: 10px;
            border-radius: 50%;
            flex-shrink: 0;
        }

        /* Step bar */
        .step-bar {
            display: flex;
            gap: 0;
            margin-bottom: 24px;
        }

        .sp-item {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: .78rem;
            font-weight: 600;
            color: var(--muted);
        }

        .sp-item.active {
            color: var(--gold);
        }

        .sp-item.done {
            color: var(--green);
        }

        .sp-dot {
            width: 26px;
            height: 26px;
            border-radius: 50%;
            border: 2px solid var(--border);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: .7rem;
            font-weight: 700;
            transition: all .3s;
        }

        .sp-item.active .sp-dot {
            border-color: var(--gold);
            color: var(--gold);
            background: rgba(245, 197, 24, .1);
        }

        .sp-item.done .sp-dot {
            border-color: var(--green);
            color: var(--navy);
            background: var(--green);
        }

        .sp-line {
            flex: 1;
            height: 1px;
            background: var(--border);
            margin: 0 8px;
        }

        .sp-line.done {
            background: var(--green);
        }

        .sel-chip {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 5px 14px;
            border-radius: 50px;
            background: rgba(245, 197, 24, .1);
            border: 1px solid rgba(245, 197, 24, .25);
            color: var(--gold);
            font-size: .8rem;
            font-weight: 600;
            margin-bottom: 18px;
        }

        /* Submit button */
        .btn-submit {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 12px;
            background: linear-gradient(135deg, var(--gold), #ffaa00);
            color: var(--navy);
            font-family: 'Inter', sans-serif;
            font-size: .95rem;
            font-weight: 700;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            box-shadow: 0 4px 20px rgba(245, 197, 24, .3);
            transition: transform var(--tr), box-shadow var(--tr);
            margin-top: 8px;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 32px rgba(245, 197, 24, .45);
        }

        .btn-submit:active {
            transform: scale(.98);
        }

        .btn-submit.loading {
            opacity: .7;
            pointer-events: none;
        }

        .spinner {
            width: 18px;
            height: 18px;
            border: 2px solid rgba(10, 22, 40, .3);
            border-top-color: var(--navy);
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

        /* ── MY LOANS TABLE ── */
        .loans-table-section {
            background: var(--navy-card);
            border: 1px solid var(--border);
            border-radius: var(--radius);
            overflow: hidden;
            animation: fadeUp .5s .2s ease both;
        }

        .s-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 22px 28px;
            border-bottom: 1px solid var(--border);
            flex-wrap: wrap;
            gap: 12px;
        }

        .s-header h3 {
            font-size: 1rem;
            font-weight: 700;
        }

        .s-header p {
            font-size: .78rem;
            color: var(--muted);
            margin-top: 2px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead th {
            padding: 13px 24px;
            text-align: left;
            font-size: .7rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: var(--muted);
            background: rgba(255, 255, 255, .02);
            border-bottom: 1px solid var(--border);
            white-space: nowrap;
        }

        tbody tr {
            border-bottom: 1px solid rgba(255, 255, 255, .04);
            transition: background var(--tr);
        }

        tbody tr:last-child {
            border-bottom: none;
        }

        tbody tr:hover {
            background: rgba(255, 255, 255, .03);
        }

        tbody td {
            padding: 15px 24px;
            font-size: .87rem;
            vertical-align: middle;
        }

        .s-badge {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            padding: 4px 11px;
            border-radius: 50px;
            font-size: .7rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: .4px;
        }

        .s-active {
            background: rgba(74, 222, 128, .12);
            color: var(--green);
        }

        .s-pending {
            background: rgba(245, 197, 24, .12);
            color: var(--gold);
        }

        .s-rejected {
            background: rgba(248, 113, 113, .12);
            color: var(--red);
        }

        .s-closed {
            background: rgba(148, 163, 184, .12);
            color: var(--muted);
        }

        .prog-wrap {
            width: 110px;
        }

        .prog-bar {
            height: 5px;
            background: rgba(255, 255, 255, .08);
            border-radius: 3px;
            overflow: hidden;
            margin-bottom: 4px;
        }

        .prog-fill {
            height: 100%;
            border-radius: 3px;
            background: linear-gradient(90deg, var(--gold), #ff9f43);
            transition: width 1s ease;
        }

        .prog-lbl {
            font-size: .7rem;
            color: var(--muted);
        }

        .empty-state {
            padding: 56px 28px;
            text-align: center;
            color: var(--muted);
        }

        .empty-icon {
            font-size: 3rem;
            margin-bottom: 12px;
            opacity: .4;
        }

        /* Toast */
        .toast {
            position: fixed;
            bottom: 28px;
            right: 28px;
            background: #1e3a5f;
            border: 1px solid rgba(245, 197, 24, .3);
            color: var(--white);
            padding: 14px 22px;
            border-radius: 12px;
            font-size: .87rem;
            font-weight: 500;
            z-index: 999;
            transform: translateY(80px);
            opacity: 0;
            transition: transform .35s ease, opacity .35s ease;
            max-width: 300px;
        }

        .toast.show {
            transform: translateY(0);
            opacity: 1;
        }

        .menu-toggle {
            display: none;
            position: fixed;
            top: 20px;
            left: 20px;
            z-index: 200;
            background: rgba(10, 22, 40, .9);
            border: 1px solid var(--border);
            border-radius: 10px;
            padding: 10px 12px;
            color: var(--white);
            font-size: 1.2rem;
            cursor: pointer;
            backdrop-filter: blur(12px);
        }

        @keyframes fadeUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media (max-width:1200px) {
            .loan-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width:900px) {
            .calc-grid {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width:860px) {
            .sidebar {
                transform: translateX(-100%);
            }

            .sidebar.open {
                transform: translateX(0);
            }

            .main {
                margin-left: 0;
                padding: 24px 20px 60px;
            }

            .menu-toggle {
                display: block;
            }

            .topbar {
                margin-top: 60px;
            }

            .loan-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width:480px) {
            .loan-grid {
                grid-template-columns: 1fr;
            }

            thead th,
            tbody td {
                padding: 11px 16px;
            }
        }

        ::-webkit-scrollbar {
            width: 5px;
            height: 5px;
        }

        ::-webkit-scrollbar-track {
            background: transparent;
        }

        ::-webkit-scrollbar-thumb {
            background: rgba(255, 255, 255, .1);
            border-radius: 3px;
        }
    </style>
</head>

<body>

<button class="menu-toggle" id="menuToggle">☰</button>

<!-- SIDEBAR -->
<aside class="sidebar" id="sidebar">
    <a href="${pageContext.request.contextPath}/home" class="sidebar-logo">Ace<span>Bank</span></a>

    <div class="s-label">Main Menu</div>
    <ul class="s-nav">
        <li><a href="${pageContext.request.contextPath}/home"><span class="ni">🏠</span> Dashboard</a></li>
        <li><a href="#" class="active"><span class="ni">🏦</span> Loans</a></li>
        <li><a href="ChangePassword.jsp"><span class="ni">🔑</span> Reset Password</a></li>
    </ul>

    <div class="s-label">Account</div>
    <ul class="s-nav">
        <li><a href="#"><span class="ni">⚙️</span> Settings</a></li>
        <li><a href="#"><span class="ni">🛡️</span> Security</a></li>
    </ul>

    <div class="s-bottom">
        <div class="s-user">
            <div class="u-avatar" id="userInitial">A</div>
            <div>
                <div class="u-name">${sessionScope.firstName}</div>
                <div class="u-acc">#${sessionScope.accountNumber}</div>
            </div>
        </div>
        <a href="Logout" class="logout-btn"><span>⎋</span> Sign Out</a>
    </div>
</aside>

<!-- MAIN -->
<main class="main">

    <!-- Topbar -->
    <div class="topbar">
        <div>
            <h1>Loan Center 🏦</h1>
            <p>Choose a loan, calculate your EMI, and apply instantly.</p>
        </div>
        <a href="${pageContext.request.contextPath}/home" class="back-btn">← Back to Dashboard</a>
    </div>

    <!-- Amount range info bar -->
    <div class="range-info-bar">
        <span class="rib-label">💰 Loan Amount Range</span>
        <span class="rib-val">₹50,000</span>
        <span style="color:var(--muted);font-size:.82rem;">to</span>
        <span class="rib-val">₹50,00,000</span>
        <div class="rib-divider"></div>
        <span class="rib-label">📅 Tenure</span>
        <span class="rib-val">6 months – 20 years</span>
        <div class="rib-divider"></div>
        <span class="rib-label">✅ Instant approval for eligible applicants</span>
    </div>

    <!-- STEP 1: Choose Loan Type -->
    <div class="sec-title">Step 1 — Choose Your Loan Type</div>
    <div class="loan-grid" id="loanGrid">

        <!-- HOME LOAN -->
        <div class="loan-card" data-loan="Home Loan" data-rate="8.50" data-min="50000" data-max="5000000"
             data-min-tenure="60" data-max-tenure="240" onclick="selectLoan(this)">
            <span class="lc-badge b-popular">Popular</span>
            <div class="lc-icon ic-blue">🏠</div>
            <h3>Home Loan</h3>
            <p class="lc-desc">Buy or build your dream home with competitive rates and repayment up to 20
                years.</p>
            <div class="rate-pill">
                <span class="rp-label">Interest Rate</span>
                <span class="rp-value">8.50% p.a.</span>
            </div>
            <div class="lc-meta">
                <div class="lc-meta-row"><span class="ml">Min Amount</span><span class="mv">₹50,000</span>
                </div>
                <div class="lc-meta-row"><span class="ml">Max Amount</span><span
                        class="mv">₹50,00,000</span></div>
                <div class="lc-meta-row"><span class="ml">Tenure</span><span class="mv">5 – 20 years</span>
                </div>
            </div>
        </div>

        <!-- EDUCATION LOAN -->
        <div class="loan-card" data-loan="Education Loan" data-rate="9.00" data-min="50000"
             data-max="5000000" data-min-tenure="12" data-max-tenure="84" onclick="selectLoan(this)">
            <span class="lc-badge b-new">New</span>
            <div class="lc-icon ic-purple">🎓</div>
            <h3>Education Loan</h3>
            <p class="lc-desc">Fund higher education in India or abroad with moratorium period support.</p>
            <div class="rate-pill">
                <span class="rp-label">Interest Rate</span>
                <span class="rp-value">9.00% p.a.</span>
            </div>
            <div class="lc-meta">
                <div class="lc-meta-row"><span class="ml">Min Amount</span><span class="mv">₹50,000</span>
                </div>
                <div class="lc-meta-row"><span class="ml">Max Amount</span><span
                        class="mv">₹50,00,000</span></div>
                <div class="lc-meta-row"><span class="ml">Tenure</span><span class="mv">1 – 7 years</span>
                </div>
            </div>
        </div>

        <!-- PERSONAL LOAN -->
        <div class="loan-card" data-loan="Personal Loan" data-rate="12.00" data-min="50000"
             data-max="5000000" data-min-tenure="12" data-max-tenure="60" onclick="selectLoan(this)">
            <div class="lc-icon ic-green">💼</div>
            <h3>Personal Loan</h3>
            <p class="lc-desc">Cover medical, travel, or wedding expenses — zero collateral, quick approval.
            </p>
            <div class="rate-pill">
                <span class="rp-label">Interest Rate</span>
                <span class="rp-value">12.00% p.a.</span>
            </div>
            <div class="lc-meta">
                <div class="lc-meta-row"><span class="ml">Min Amount</span><span class="mv">₹50,000</span>
                </div>
                <div class="lc-meta-row"><span class="ml">Max Amount</span><span
                        class="mv">₹50,00,000</span></div>
                <div class="lc-meta-row"><span class="ml">Tenure</span><span class="mv">1 – 5 years</span>
                </div>
            </div>
        </div>

        <!-- VEHICLE LOAN -->
        <div class="loan-card" data-loan="Vehicle Loan" data-rate="10.50" data-min="50000"
             data-max="5000000" data-min-tenure="12" data-max-tenure="84" onclick="selectLoan(this)">
            <div class="lc-icon ic-orange">🚗</div>
            <h3>Vehicle Loan</h3>
            <p class="lc-desc">Drive home your new vehicle with easy EMIs and up to 90% on-road financing.
            </p>
            <div class="rate-pill">
                <span class="rp-label">Interest Rate</span>
                <span class="rp-value">10.50% p.a.</span>
            </div>
            <div class="lc-meta">
                <div class="lc-meta-row"><span class="ml">Min Amount</span><span class="mv">₹50,000</span>
                </div>
                <div class="lc-meta-row"><span class="ml">Max Amount</span><span
                        class="mv">₹50,00,000</span></div>
                <div class="lc-meta-row"><span class="ml">Tenure</span><span class="mv">1 – 7 years</span>
                </div>
            </div>
        </div>

    </div>

    <!-- STEP 2: EMI Calculator + Application Form -->
    <div class="sec-title">Step 2 — Calculate EMI &amp; Apply</div>
    <div class="calc-grid">

        <!-- EMI CALCULATOR -->
        <div class="panel">
            <div class="panel-title">📊 EMI Calculator</div>
            <div class="panel-sub">Adjust sliders to see your estimated monthly payment in real-time.</div>

            <div class="field">
                <label>Loan Amount (₹50K – ₹50L)</label>
                <div class="iw">
                    <span class="ipfx">₹</span>
                    <input type="number" id="calcAmt" class="pfx" value="500000" min="50000" max="5000000"
                           oninput="syncRange('calcAmt','rAmt'); calcEMI()">
                </div>
                <div class="rng-wrap">
                    <input type="range" id="rAmt" min="50000" max="5000000" step="10000" value="500000"
                           oninput="syncInput('rAmt','calcAmt'); calcEMI(); updateRng(this)">
                    <div class="rng-labels"><span>₹50K</span><span>₹50L</span></div>
                </div>
            </div>

            <div class="field">
                <label>Interest Rate (% p.a.)</label>
                <div class="iw">
                    <input type="number" id="calcRate" class="sfx" value="8.50" step="0.25" min="5" max="24"
                           oninput="syncRange('calcRate','rRate'); calcEMI()">
                    <span class="ipsfx">%</span>
                </div>
                <div class="rng-wrap">
                    <input type="range" id="rRate" min="5" max="24" step="0.25" value="8.50"
                           oninput="syncInput('rRate','calcRate'); calcEMI(); updateRng(this)">
                    <div class="rng-labels"><span>5%</span><span>24%</span></div>
                </div>
            </div>

            <div class="field">
                <label>Tenure (Months)</label>
                <div class="iw">
                    <input type="number" id="calcTen" class="sfx" value="60" min="6" max="240"
                           oninput="syncRange('calcTen','rTen'); calcEMI()">
                    <span class="ipsfx">mo</span>
                </div>
                <div class="rng-wrap">
                    <input type="range" id="rTen" min="6" max="240" step="6" value="60"
                           oninput="syncInput('rTen','calcTen'); calcEMI(); updateRng(this)">
                    <div class="rng-labels"><span>6 mo</span><span>240 mo</span></div>
                </div>
            </div>

            <!-- EMI result box -->
            <div class="emi-box">
                <div class="emi-row">
                    <span class="er-label">Monthly EMI</span>
                    <span class="er-value big" id="resEMI">₹—</span>
                </div>
                <div class="emi-row">
                    <span class="er-label">Principal</span>
                    <span class="er-value" id="resPrincipal">—</span>
                </div>
                <div class="emi-row">
                    <span class="er-label">Total Interest</span>
                    <span class="er-value" id="resInterest" style="color:var(--red);">—</span>
                </div>
                <div class="emi-row">
                    <span class="er-label">Total Payable</span>
                    <span class="er-value" id="resTotal">—</span>
                </div>
            </div>

            <!-- Donut chart -->
            <div class="donut-wrap">
                <svg width="84" height="84" viewBox="0 0 84 84" style="flex-shrink:0;">
                    <circle cx="42" cy="42" r="32" fill="none" stroke="rgba(255,255,255,0.06)"
                            stroke-width="13" />
                    <circle id="donutP" cx="42" cy="42" r="32" fill="none" stroke="var(--gold)"
                            stroke-width="13" stroke-dasharray="201 201" stroke-dashoffset="0"
                            stroke-linecap="round" transform="rotate(-90 42 42)" />
                    <circle id="donutI" cx="42" cy="42" r="32" fill="none" stroke="var(--red)"
                            stroke-width="13" stroke-dasharray="0 201" stroke-dashoffset="0"
                            stroke-linecap="round" transform="rotate(-90 42 42)" />
                </svg>
                <div class="donut-legend">
                    <div class="lg-item">
                        <div class="lg-dot" style="background:var(--gold)"></div><span
                            style="color:var(--muted)">Principal <strong id="pctP"
                                                                         style="color:var(--white)">—</strong></span>
                    </div>
                    <div class="lg-item">
                        <div class="lg-dot" style="background:var(--red)"></div><span
                            style="color:var(--muted)">Interest <strong id="pctI"
                                                                        style="color:var(--white)">—</strong></span>
                    </div>
                </div>
            </div>
        </div>

        <!-- APPLICATION FORM -->
        <div class="panel">
            <div class="panel-title">📝 Apply for a Loan</div>
            <div class="panel-sub">Fill in the form to submit your application.</div>

            <div class="step-bar">
                <div class="sp-item active" id="step1">
                    <div class="sp-dot">1</div><span>Details</span>
                </div>
                <div class="sp-line" id="sl1"></div>
                <div class="sp-item" id="step2">
                    <div class="sp-dot">2</div><span>Review</span>
                </div>
                <div class="sp-line" id="sl2"></div>
                <div class="sp-item" id="step3">
                    <div class="sp-dot">3</div><span>Submit</span>
                </div>
            </div>

            <div class="sel-chip" id="selChip" style="display:none;">
                <span>🏦</span><span id="selChipText">—</span>
            </div>

            <form action="${pageContext.request.contextPath}/loans" method="POST" id="loanForm" novalidate>
                <input type="hidden" name="loanType" id="hiddenType">

                <div class="field">
                    <label>Loan Type</label>
                    <div class="iw">
                        <select id="loanTypeSel" name="loanTypeSel" required onchange="onSelChange(this)">
                            <option value="" disabled selected>— Select loan type —</option>
                            <option value="Home Loan">🏠 Home Loan — 8.50% p.a.</option>
                            <option value="Education Loan">🎓 Education Loan — 9.00% p.a.</option>
                            <option value="Personal Loan">💼 Personal Loan — 12.00% p.a.</option>
                            <option value="Vehicle Loan">🚗 Vehicle Loan — 10.50% p.a.</option>
                        </select>
                    </div>
                </div>

                <div class="field">
                    <label>Requested Amount (₹50,000 – ₹50,00,000)</label>
                    <div class="iw">
                        <span class="ipfx">₹</span>
                        <input type="number" id="applyAmt" name="amount" class="pfx"
                               placeholder="e.g. 5,00,000" min="50000" max="5000000" required>
                    </div>
                </div>

                <div class="field">
                    <label>Tenure (Months)</label>
                    <div class="iw">
                        <input type="number" id="applyTen" name="tenureMonths" class="sfx"
                               placeholder="e.g. 60" min="6" max="240" required>
                        <span class="ipsfx">mo</span>
                    </div>
                </div>

                <div class="field">
                    <label>Monthly Income (₹)</label>
                    <div class="iw">
                        <span class="ipfx">₹</span>
                        <input type="number" id="applyIncome" name="monthlyIncome" class="pfx"
                               placeholder="e.g. 80,000" min="1" required>
                    </div>
                </div>

                <div class="field">
                    <label>Purpose / Remarks</label>
                    <div class="iw">
                        <input type="text" name="purpose" placeholder="Brief description of loan purpose">
                    </div>
                </div>

                <button type="submit" class="btn-submit" id="applyBtn">
                    <div class="spinner" id="applySpinner"></div>
                    <span id="applyBtnTxt">Submit Application →</span>
                </button>
            </form>
        </div>
    </div>

    <!-- MY LOANS TABLE -->
    <div class="loans-table-section">
        <div class="s-header">
            <div>
                <h3>My Loans</h3>
                <p>Your active &amp; previous loan applications</p>
            </div>
        </div>
        <c:choose>
            <c:when test="${empty sessionScope.loanList}">
                <div class="empty-state">
                    <div class="empty-icon">🏦</div>
                    <p>No loan applications yet. Apply above to get started.</p>
                </div>
            </c:when>
            <c:otherwise>
                <div style="overflow-x:auto;">
                    <table>
                        <thead>
                        <tr>
                            <th>Loan Type</th>
                            <th>Amount</th>
                            <th>Rate</th>
                            <th>Tenure</th>
                            <th>EMI / month</th>
                            <th>Repaid</th>
                            <th>Status</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="loan" items="${sessionScope.loanList}">
                            <tr>
                                <td style="font-weight:600;">${loan.loanType()}</td>
                                <td>₹${loan.amount()}</td>
                                <td style="color:var(--gold);font-weight:700;">${loan.interestRate()}%
                                </td>
                                <td>${loan.tenureMonths()} mo</td>
                                <td style="font-weight:700;">₹${loan.emi()}</td>
                                <td>
                                    <div class="prog-wrap">
                                        <div class="prog-bar">
                                            <div class="prog-fill" style="width:${loan.repaidPct()}%">
                                            </div>
                                        </div>
                                        <div class="prog-lbl">${loan.repaidPct()}% paid</div>
                                    </div>
                                </td>
                                <td>
                                                    <span
                                                            class="s-badge s-${loan.status().toLowerCase()}">${loan.status()}</span>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

</main>

<div class="toast" id="toast"></div>

<script>
    // Mobile sidebar
    document.getElementById('menuToggle').addEventListener('click', () =>
        document.getElementById('sidebar').classList.toggle('open'));
    document.addEventListener('click', e => {
        const sb = document.getElementById('sidebar');
        const mt = document.getElementById('menuToggle');
        if (!sb.contains(e.target) && !mt.contains(e.target)) sb.classList.remove('open');
    });

    // User initial
    const fn = '${sessionScope.firstName}';
    const ui = document.getElementById('userInitial');
    if (fn && ui) ui.textContent = fn.charAt(0).toUpperCase();

    // Toast
    function showToast(msg, type) {
        const t = document.getElementById('toast');
        t.textContent = msg;
        t.style.borderColor = type === 'success' ? 'rgba(74,222,128,.4)'
            : type === 'error' ? 'rgba(248,113,113,.35)'
                : 'rgba(245,197,24,.3)';
        t.classList.add('show');
        setTimeout(() => t.classList.remove('show'), 3200);
    }

    // Format INR
    function fmt(n) { return '₹' + Math.round(n).toLocaleString('en-IN'); }

    // Sync range <-> text input
    function syncRange(inputId, rangeId) {
        document.getElementById(rangeId).value = document.getElementById(inputId).value;
        updateRng(document.getElementById(rangeId));
    }
    function syncInput(rangeId, inputId) {
        document.getElementById(inputId).value = document.getElementById(rangeId).value;
    }

    // Range gradient
    function updateRng(el) {
        const mn = parseFloat(el.min), mx = parseFloat(el.max), v = parseFloat(el.value);
        const pct = ((v - mn) / (mx - mn)) * 100;
        el.style.setProperty('--pct', pct + '%');
    }

    // Init range styles
    ['rAmt', 'rRate', 'rTen'].forEach(id => {
        const el = document.getElementById(id);
        if (el) updateRng(el);
    });

    // EMI calc
    function calcEMI() {
        const P = parseFloat(document.getElementById('calcAmt').value) || 0;
        const r = (parseFloat(document.getElementById('calcRate').value) || 0) / 12 / 100;
        const n = parseInt(document.getElementById('calcTen').value) || 0;
        let emi = 0, total = 0, interest = 0;
        if (P > 0 && r > 0 && n > 0) {
            emi = P * r * Math.pow(1 + r, n) / (Math.pow(1 + r, n) - 1);
            total = emi * n;
            interest = total - P;
        }
        document.getElementById('resEMI').textContent = fmt(emi);
        document.getElementById('resPrincipal').textContent = fmt(P);
        document.getElementById('resInterest').textContent = fmt(interest);
        document.getElementById('resTotal').textContent = fmt(total);

        // Donut
        const CIRC = 2 * Math.PI * 32; // ≈ 201
        const pp = total > 0 ? P / total : 1;
        const ip = 1 - pp;
        const pDash = pp * CIRC, iDash = ip * CIRC;
        document.getElementById('donutP').setAttribute('stroke-dasharray', `${pDash} ${CIRC}`);
        document.getElementById('donutI').setAttribute('stroke-dasharray', `${iDash} ${CIRC}`);
        document.getElementById('donutI').setAttribute('stroke-dashoffset', `${-pDash}`);
        document.getElementById('pctP').textContent = Math.round(pp * 100) + '%';
        document.getElementById('pctI').textContent = Math.round(ip * 100) + '%';

        // Sync apply form amount
        document.getElementById('applyAmt').value = Math.round(P);
        document.getElementById('applyTen').value = n;
    }

    calcEMI();

    // Select loan type card
    let activeLoan = null;
    function selectLoan(card) {
        document.querySelectorAll('.loan-card').forEach(c => c.classList.remove('selected'));
        card.classList.add('selected');
        activeLoan = {
            name: card.dataset.loan,
            rate: parseFloat(card.dataset.rate),
            min: parseInt(card.dataset.min),
            max: parseInt(card.dataset.max),
            minT: parseInt(card.dataset.minTenure),
            maxT: parseInt(card.dataset.maxTenure)
        };

        // Chip
        const chip = document.getElementById('selChip');
        chip.style.display = 'inline-flex';
        document.getElementById('selChipText').textContent = activeLoan.name + ' @ ' + activeLoan.rate.toFixed(2) + '% p.a.';

        // Sync dropdown
        document.getElementById('loanTypeSel').value = activeLoan.name;
        document.getElementById('hiddenType').value = activeLoan.name;

        // Sync calculator
        document.getElementById('calcRate').value = activeLoan.rate;
        document.getElementById('rRate').value = activeLoan.rate;
        updateRng(document.getElementById('rRate'));

        document.getElementById('rAmt').min = activeLoan.min;
        document.getElementById('rAmt').max = activeLoan.max;
        const curAmt = Math.min(Math.max(parseInt(document.getElementById('calcAmt').value) || activeLoan.min, activeLoan.min), activeLoan.max);
        document.getElementById('calcAmt').value = curAmt;
        document.getElementById('rAmt').value = curAmt;
        updateRng(document.getElementById('rAmt'));

        document.getElementById('rTen').min = activeLoan.minT;
        document.getElementById('rTen').max = activeLoan.maxT;
        document.getElementById('calcTen').value = activeLoan.minT;
        document.getElementById('rTen').value = activeLoan.minT;
        updateRng(document.getElementById('rTen'));

        calcEMI();
        document.querySelector('.calc-grid').scrollIntoView({ behavior: 'smooth', block: 'start' });
        showToast('📋 ' + activeLoan.name + ' selected — ' + activeLoan.rate.toFixed(2) + '% p.a.');
    }

    function onSelChange(sel) {
        document.getElementById('hiddenType').value = sel.value;
        const chip = document.getElementById('selChip');
        chip.style.display = 'inline-flex';
        document.getElementById('selChipText').textContent = sel.value;
        document.querySelectorAll('.loan-card').forEach(c =>
            c.classList.toggle('selected', c.dataset.loan === sel.value));
    }

    // Form validation
    document.getElementById('loanForm').addEventListener('submit', function (e) {
        const type = document.getElementById('hiddenType').value || document.getElementById('loanTypeSel').value;
        const amount = parseFloat(document.getElementById('applyAmt').value);
        const tenure = parseInt(document.getElementById('applyTen').value);
        const income = parseFloat(document.getElementById('applyIncome').value);

        if (!type) {
            e.preventDefault(); showToast('⚠ Select a loan type first.', 'error'); return;
        }
        if (!amount || amount < 50000) {
            e.preventDefault(); showToast('⚠ Minimum loan amount is ₹50,000.', 'error'); return;
        }
        if (amount > 5000000) {
            e.preventDefault(); showToast('⚠ Maximum loan amount is ₹50,00,000.', 'error'); return;
        }
        if (!tenure || tenure < 6) {
            e.preventDefault(); showToast('⚠ Minimum tenure is 6 months.', 'error'); return;
        }
        if (!income || income <= 0) {
            e.preventDefault(); showToast('⚠ Please enter your monthly income.', 'error'); return;
        }
        document.getElementById('hiddenType').value = type;

        // Loading state + step animation
        const btn = document.getElementById('applyBtn');
        btn.classList.add('loading');
        document.getElementById('applyBtnTxt').textContent = 'Submitting…';
        setTimeout(() => {
            document.getElementById('step1').classList.replace('active', 'done');
            document.getElementById('sl1').classList.add('done');
            document.getElementById('step2').classList.add('active');
        }, 400);
        setTimeout(() => {
            document.getElementById('step2').classList.replace('active', 'done');
            document.getElementById('sl2').classList.add('done');
            document.getElementById('step3').classList.add('active');
        }, 900);
    });

    // Animate progress bars on load + read URL params for toast
    window.addEventListener('load', () => {
        // Animate repayment progress bars
        document.querySelectorAll('.prog-fill').forEach(bar => {
            const t = bar.style.width;
            bar.style.width = '0%';
            setTimeout(() => { bar.style.width = t; }, 300);
        });

        // Show server-side success/error messages from redirect params
        const params = new URLSearchParams(window.location.search);
        if (params.get('success')) {
            showToast('✅ ' + decodeURIComponent(params.get('success').replace(/\+/g, ' ')), 'success');
        } else if (params.get('error')) {
            showToast('⚠ ' + decodeURIComponent(params.get('error').replace(/\+/g, ' ')), 'error');
        }

        // Show email-specific warning (email failed but loan was accepted)
        if (params.get('emailerror')) {
            setTimeout(() => {
                showToast('📧 ' + decodeURIComponent(params.get('emailerror').replace(/\+/g, ' ')), 'warn');
            }, 1500);
        }

        // Clean the URL so refresh doesn't re-show the toast
        if (params.has('success') || params.has('error') || params.has('emailerror')) {
            const cleanUrl = window.location.pathname;
            window.history.replaceState({}, document.title, cleanUrl);
        }
    });
</script>

</body>

</html>