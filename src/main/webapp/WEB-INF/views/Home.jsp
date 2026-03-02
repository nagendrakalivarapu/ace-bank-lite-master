<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard | AceBank</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/remixicon/3.5.0/remixicon.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/shared.css">
    <style>
        .container { max-width: 1200px; margin: 0 auto; padding: 0 clamp(1rem, 4vw, 2rem); position: relative; z-index: 1; }

        main { padding: 2.5rem 0; }

        /* Welcome */
        .welcome-row {
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            gap: 1rem;
            margin-bottom: 2rem;
            flex-wrap: wrap;
        }
        .welcome-row h1 {
            font-size: clamp(1.8rem, 4vw, 2.5rem);
            font-weight: 700;
        }
        .welcome-row h1 span { color: var(--crimson); }
        .acc-badge {
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            padding: 0.4rem 0.9rem;
            background: var(--surface-2);
            border: 1px solid var(--border);
            border-radius: 100px;
            font-family: var(--font-mono);
            font-size: 0.83rem;
            color: var(--text-secondary);
        }
        .acc-badge::before {
            content: '';
            width: 7px; height: 7px;
            border-radius: 50%;
            background: var(--crimson);
            animation: pulse-dot 2s infinite;
        }

        /* Grid */
        .dashboard-grid {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            grid-template-rows: auto auto;
            gap: 1.25rem;
            margin-bottom: 1.5rem;
        }

        /* Balance Card — full width top row col1 */
        .balance-card {
            grid-column: 1 / 2;
            grid-row: 1;
            background: linear-gradient(135deg, var(--crimson-dark) 0%, var(--crimson) 60%, var(--crimson-light) 100%);
            border: none;
            position: relative;
            overflow: hidden;
        }
        .balance-card::before {
            content: '';
            position: absolute;
            top: -40px; right: -40px;
            width: 180px; height: 180px;
            border-radius: 50%;
            background: rgba(255,255,255,0.06);
        }
        .balance-card::after {
            content: '';
            position: absolute;
            bottom: -30px; left: -30px;
            width: 130px; height: 130px;
            border-radius: 50%;
            background: rgba(0,0,0,0.12);
        }
        .balance-card:hover { transform: none; }

        .balance-label {
            font-size: 0.78rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: rgba(255,255,255,0.65);
            font-weight: 600;
            margin-bottom: 0.5rem;
        }
        .balance-amount {
            font-size: clamp(2rem, 4vw, 3rem);
            font-weight: 700;
            color: #fff;
            font-family: var(--font-mono);
            position: relative;
            z-index: 1;
        }
        .balance-sub {
            color: rgba(255,255,255,0.6);
            font-size: 0.82rem;
            margin-top: 0.4rem;
            position: relative;
            z-index: 1;
        }
        .balance-icon {
            position: absolute;
            top: 1.5rem; right: 1.5rem;
            font-size: 2rem;
            color: rgba(255,255,255,0.2);
        }

        /* Operation Cards */
        .op-card {
            background: var(--surface-1);
            border: 1px solid var(--border);
            border-radius: var(--radius-lg);
            padding: 1.5rem;
            position: relative;
            overflow: hidden;
            transition: all var(--transition);
        }
        .op-card:hover {
            border-color: rgba(200,16,46,0.25);
            transform: translateY(-3px);
            box-shadow: 0 12px 35px rgba(0,0,0,0.4);
        }

        .op-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 1.25rem;
        }
        .op-title {
            font-size: 0.95rem;
            font-weight: 600;
        }
        .op-icon {
            width: 38px; height: 38px;
            border-radius: var(--radius-sm);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.1rem;
        }
        .op-icon.green { background: rgba(34,197,94,0.1); color: #4ADE80; }
        .op-icon.blue { background: rgba(59,130,246,0.1); color: #60A5FA; }
        .op-icon.amber { background: rgba(245,158,11,0.1); color: #FCD34D; }

        .vertical-form {
            display: flex;
            flex-direction: column;
            gap: 0.75rem;
        }

        .op-submit {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            padding: 0.75rem;
            border: none;
            border-radius: var(--radius-sm);
            font-weight: 600;
            font-size: 0.88rem;
            cursor: pointer;
            transition: all var(--transition);
            width: 100%;
            position: relative;
            overflow: hidden;
        }

        .btn-deposit { background: rgba(34,197,94,0.15); color: #4ADE80; border: 1px solid rgba(34,197,94,0.25); }
        .btn-deposit:hover { background: rgba(34,197,94,0.25); }

        .btn-transfer { background: rgba(59,130,246,0.15); color: #60A5FA; border: 1px solid rgba(59,130,246,0.25); }
        .btn-transfer:hover { background: rgba(59,130,246,0.25); }

        .btn-withdraw { background: rgba(245,158,11,0.1); color: #FCD34D; border: 1px solid rgba(245,158,11,0.2); }
        .btn-withdraw:hover { background: rgba(245,158,11,0.2); }

        /* Transfer card spans 2 rows */
        .transfer-card { grid-row: 1 / 3; grid-column: 3; }

        /* Transactions */
        .transactions-card {
            background: var(--surface-1);
            border: 1px solid var(--border);
            border-radius: var(--radius-lg);
            overflow: hidden;
        }

        .tx-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 1.5rem;
            border-bottom: 1px solid var(--border);
        }
        .tx-header h3 { font-size: 1rem; font-weight: 600; }

        .tx-table {
            width: 100%;
            border-collapse: collapse;
        }
        .tx-table th {
            padding: 0.75rem 1.5rem;
            text-align: left;
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: var(--text-muted);
            background: var(--surface-0);
        }
        .tx-table td {
            padding: 1rem 1.5rem;
            font-size: 0.88rem;
            color: var(--text-secondary);
            border-bottom: 1px solid var(--border);
            transition: background var(--transition);
        }
        .tx-table tbody tr:hover td { background: var(--surface-2); }
        .tx-table tbody tr:last-child td { border-bottom: none; }

        .tx-date { color: var(--text-muted); font-size: 0.82rem; font-family: var(--font-mono); }

        .type-badge {
            display: inline-flex;
            align-items: center;
            gap: 0.3rem;
            padding: 0.25rem 0.65rem;
            border-radius: 100px;
            font-size: 0.72rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .type-badge.deposit { background: rgba(34,197,94,0.1); color: #4ADE80; }
        .type-badge.withdraw { background: rgba(245,158,11,0.1); color: #FCD34D; }
        .type-badge.transfer { background: rgba(59,130,246,0.1); color: #60A5FA; }

        .tx-amount.pos { color: #4ADE80; font-weight: 600; font-family: var(--font-mono); }
        .tx-amount.neg { color: var(--crimson-light); font-weight: 600; font-family: var(--font-mono); }

        .empty-state {
            padding: 4rem;
            text-align: center;
            color: var(--text-muted);
            font-size: 0.9rem;
        }

        @media (max-width: 900px) {
            .dashboard-grid { grid-template-columns: 1fr; }
            .transfer-card { grid-row: auto; grid-column: auto; }
            .balance-card { grid-column: auto; }
        }
    </style>
</head>
<body>

<header class="site-header">
    <a href="Home.jsp" class="logo-text">Ace<span>Bank</span></a>
    <nav>
        <ul>
            <li><a href="Loan.jsp"><i class="ri-bank-line"></i> Loans</a></li>
            <li><a href="ChangePassword.jsp">Security</a></li>
            <li><a href="Logout" class="logout-btn"><i class="ri-logout-box-r-line"></i> Logout</a></li>
        </ul>
    </nav>
</header>

<div class="container">
    <main>
        <!-- ALERTS -->
        <c:if test="${not empty param.msg}">
            <div class="alert success animate-fade-up"><i class="ri-checkbox-circle-line"></i> ${param.msg}</div>
            <div style="height:1rem"></div>
        </c:if>
        <c:if test="${not empty param.error}">
            <div class="alert error animate-fade-up"><i class="ri-error-warning-line"></i> ${param.error}</div>
            <div style="height:1rem"></div>
        </c:if>

        <!-- WELCOME -->
        <div class="welcome-row animate-fade-up">
            <div>
                <h1>Hello, <span>${sessionScope.firstName}</span> 👋</h1>
                <div style="margin-top:0.5rem">
                    <span class="acc-badge"><i class="ri-bank-card-line"></i> ${sessionScope.accountNumber}</span>
                </div>
            </div>
            <div style="color:var(--text-muted);font-size:0.85rem;">
                <i class="ri-time-line"></i> Last login today
            </div>
        </div>

        <!-- GRID -->
        <div class="dashboard-grid">
            <!-- BALANCE CARD -->
            <div class="card balance-card animate-fade-up">
                <i class="ri-wallet-3-line balance-icon"></i>
                <div class="balance-label">Total Balance</div>
                <div class="balance-amount">₹ <span id="balance-counter">0</span></div>
                <div class="balance-sub">Available for withdrawal</div>
            </div>

            <!-- DEPOSIT -->
            <div class="op-card animate-fade-up delay-1">
                <div class="op-header">
                    <span class="op-title">Quick Deposit</span>
                    <span class="op-icon green"><i class="ri-add-circle-line"></i></span>
                </div>
                <form action="home" method="post" class="vertical-form">
                    <input type="text" name="deposit" placeholder="Amount (₹)"
                           pattern="[0-9]*\.?[0-9]+" inputmode="decimal" required>
                    <button type="submit" class="op-submit btn-deposit">
                        <i class="ri-arrow-down-circle-line"></i> Add to Balance
                    </button>
                </form>
            </div>

            <!-- WITHDRAW -->
            <div class="op-card animate-fade-up delay-2">
                <div class="op-header">
                    <span class="op-title">Withdraw</span>
                    <span class="op-icon amber"><i class="ri-bank-card-line"></i></span>
                </div>
                <form action="home" method="post" class="vertical-form">
                    <input type="text" name="withdraw" placeholder="Amount (₹)"
                           pattern="[0-9]*\.?[0-9]+" inputmode="decimal" required>
                    <button type="submit" class="op-submit btn-withdraw">
                        <i class="ri-arrow-up-circle-line"></i> Withdraw Now
                    </button>
                </form>
            </div>

            <!-- TRANSFER (spans 2 rows) -->
            <div class="op-card transfer-card animate-fade-up delay-1">
                <div class="op-header">
                    <span class="op-title">Send Money</span>
                    <span class="op-icon blue"><i class="ri-send-plane-fill"></i></span>
                </div>
                <form action="home" method="post" class="vertical-form">
                    <div>
                        <label style="font-size:.75rem;font-weight:600;text-transform:uppercase;letter-spacing:.5px;color:var(--text-muted);display:block;margin-bottom:.4rem;">Recipient Account</label>
                        <input type="text" name="toAccount" placeholder="Account number" required>
                    </div>
                    <div>
                        <label style="font-size:.75rem;font-weight:600;text-transform:uppercase;letter-spacing:.5px;color:var(--text-muted);display:block;margin-bottom:.4rem;">Amount</label>
                        <input type="text" name="toAmount" placeholder="₹ 0.00"
                               pattern="[0-9]*\.?[0-9]+" inputmode="decimal" required>
                    </div>
                    <div style="padding:.85rem;background:var(--surface-2);border-radius:var(--radius-sm);border:1px solid var(--border);margin-top:.25rem;">
                        <div style="font-size:.78rem;color:var(--text-muted);margin-bottom:.35rem;text-transform:uppercase;letter-spacing:.5px;">Transfer Summary</div>
                        <div style="display:flex;justify-content:space-between;font-size:.85rem;color:var(--text-secondary);">
                            <span>Processing fee</span><span style="color:#4ADE80;">Free</span>
                        </div>
                        <div style="display:flex;justify-content:space-between;font-size:.85rem;color:var(--text-secondary);margin-top:.25rem;">
                            <span>Arrival time</span><span>Instant</span>
                        </div>
                    </div>
                    <button type="submit" class="op-submit btn-transfer" style="margin-top:.5rem;">
                        <i class="ri-send-plane-2-line"></i> Transfer Now
                    </button>
                </form>
            </div>
        </div>

        <!-- TRANSACTIONS TABLE -->
        <div class="transactions-card animate-fade-up delay-3">
            <div class="tx-header">
                <h3><i class="ri-history-line" style="margin-right:.4rem;color:var(--text-muted)"></i>Recent Transactions</h3>
                <button class="btn-secondary" onclick="downloadStatement()" style="padding:.5rem 1rem;font-size:.83rem;">
                    <i class="ri-download-2-line"></i> Export CSV
                </button>
            </div>

            <c:choose>
                <c:when test="${empty sessionScope.transactionDetailsList}">
                    <div class="empty-state">
                        <i class="ri-inbox-line" style="font-size:2.5rem;display:block;margin-bottom:.75rem;"></i>
                        No transactions yet. Make your first deposit!
                    </div>
                </c:when>
                <c:otherwise>
                    <table class="tx-table">
                        <thead>
                        <tr>
                            <th>Date</th>
                            <th>Type</th>
                            <th>Reference</th>
                            <th>Amount</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="tx" items="${sessionScope.transactionDetailsList}">
                            <tr>
                                <td class="tx-date">${tx.createdAt()}</td>
                                <td>
                                    <span class="type-badge ${tx.txType().toLowerCase()}">${tx.txType()}</span>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${tx.txType() == 'TRANSFER'}">
                                            ${tx.senderAccount() == sessionScope.accountNumber ? 'To' : 'From'}
                                            ${tx.senderAccount() == sessionScope.accountNumber ? tx.receiverAccount() : tx.senderAccount()}
                                        </c:when>
                                        <c:otherwise>${tx.remark()}</c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="tx-amount ${tx.senderAccount() == sessionScope.accountNumber ? 'neg' : 'pos'}">
                                        ${tx.senderAccount() == sessionScope.accountNumber ? '−' : '+'} ₹${tx.amount()}
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </main>
</div>

<script src="${pageContext.request.contextPath}/assets/js/shared.js"></script>
<script>
    window.addEventListener('load', () => {
        const balance = parseFloat("${sessionScope.balance}" || 0);
        const el = document.getElementById('balance-counter');
        if (el && balance) AceCounter(el, 0, balance, 2200);
    });

    function downloadStatement() {
        const btn = event.currentTarget;
        btn.innerHTML = '<i class="ri-loader-4-line" style="animation:rotate .7s linear infinite"></i> Preparing...';
        setTimeout(() => {
            btn.innerHTML = '<i class="ri-download-2-line"></i> Export CSV';
            alert('Statement download feature coming soon!');
        }, 1500);
    }
</script>
</body>
</html>
