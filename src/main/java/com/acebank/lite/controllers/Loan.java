package com.acebank.lite.controllers;

import com.acebank.lite.util.MailUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import lombok.extern.java.Log;

import java.io.IOException;
import java.math.BigDecimal;

/**
 * Loan Controller
 * GET  /loans        -> renders WEB-INF/views/Loan.jsp
 * POST /loans        -> processes a loan application, then redirects back to GET
 */
@Log
@WebServlet("/loans")
public class Loan extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // -- GET: Show the Loan Center page --
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Security check - must be logged in
        if (session == null || session.getAttribute("accountNumber") == null) {
            log.warning("Unauthorized access attempt to /loans - redirecting to login.");
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            request.getRequestDispatcher("/WEB-INF/views/Loan.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            log.severe("Error rendering Loan page: " + e.getMessage());
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Loan page could not be loaded.");
        }
    }

    // -- POST: Process a loan application --
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("accountNumber") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int accountNumber = (int) session.getAttribute("accountNumber");

        // Read form parameters
        String loanType  = request.getParameter("loanType");
        String amountStr = request.getParameter("amount");
        String tenureStr = request.getParameter("tenureMonths");
        String incomeStr = request.getParameter("monthlyIncome");
        String purpose   = request.getParameter("purpose");

        String redirectUrl = request.getContextPath() + "/loans";

        try {
            // Basic validation
            if (loanType == null || loanType.isBlank()) {
                log.warning("Loan application missing loan type for account: " + accountNumber);
                response.sendRedirect(redirectUrl + "?error=Please+select+a+loan+type");
                return;
            }

            BigDecimal amount = new BigDecimal(amountStr.trim());
            int        tenure = Integer.parseInt(tenureStr.trim());
            BigDecimal income = new BigDecimal(incomeStr.trim());

            // Enforce Rs.50,000 - Rs.50,00,000 range
            BigDecimal minAmt = new BigDecimal("50000");
            BigDecimal maxAmt = new BigDecimal("5000000");

            if (amount.compareTo(minAmt) < 0 || amount.compareTo(maxAmt) > 0) {
                response.sendRedirect(redirectUrl + "?error=Loan+amount+must+be+between+50000+and+5000000");
                return;
            }

            if (tenure < 6 || tenure > 240) {
                response.sendRedirect(redirectUrl + "?error=Tenure+must+be+between+6+and+240+months");
                return;
            }

            // Determine interest rate by loan type
            double interestRate;
            switch (loanType) {
                case "Home Loan"      -> interestRate = 8.50;
                case "Education Loan" -> interestRate = 9.00;
                case "Vehicle Loan"   -> interestRate = 10.50;
                case "Personal Loan"  -> interestRate = 12.00;
                default               -> interestRate = 10.00;
            }

            // Calculate EMI
            double r   = interestRate / 12.0 / 100.0;
            double P   = amount.doubleValue();
            double emi = P * r * Math.pow(1 + r, tenure) / (Math.pow(1 + r, tenure) - 1);

            log.info(String.format(
                    "Loan Application -- Account: %d | Type: %s | Amount: Rs.%.0f | Rate: %.2f%% | Tenure: %d mo | EMI: Rs.%.2f | Purpose: %s",
                    accountNumber, loanType, P, interestRate, tenure, emi, purpose));

            // TODO: Persist loan application via a LoanService / DAO layer.

            // ── Send confirmation email to the registered user email ──────────
            String userEmail = (String) session.getAttribute("email");
            String firstName = (String) session.getAttribute("firstName");

            log.info("[LoanMail] Session email=" + userEmail + " | firstName=" + firstName
                    + " | account=" + accountNumber);

            if (userEmail != null && !userEmail.isBlank()) {
                String greeting = (firstName != null && !firstName.isBlank()) ? firstName : "Valued Customer";
                String emailSubject = "AceBank - Loan Application Received";
                String emailBody = String.format(
                        "Dear %s,\n\n"
                        + "Thank you for submitting your loan application with AceBank.\n"
                        + "Here is a summary of your request:\n\n"
                        + "  Loan Type        : %s\n"
                        + "  Requested Amount : Rs. %.0f\n"
                        + "  Tenure           : %d months\n"
                        + "  Interest Rate    : %.2f%% per annum\n"
                        + "  Estimated EMI    : Rs. %.2f / month\n"
                        + "  Purpose/Remarks  : %s\n\n"
                        + "Our team is currently reviewing your application.\n"
                        + "You will be notified once a decision has been made.\n\n"
                        + "For any queries, please contact our support team.\n\n"
                        + "Warm regards,\n"
                        + "AceBank Support Team",
                        greeting,
                        loanType,
                        P,
                        tenure,
                        interestRate,
                        emi,
                        (purpose != null && !purpose.isBlank()) ? purpose : "N/A"
                );
                log.info("[LoanMail] Attempting to send confirmation email to: " + userEmail);
                boolean sent = MailUtil.sendMail(userEmail, emailSubject, emailBody);
                if (sent) {
                    log.info("[LoanMail] SUCCESS - Confirmation email sent to: " + userEmail);
                    // Show clear success with email address
                    response.sendRedirect(redirectUrl
                            + "?success=Loan+submitted+successfully%21+Confirmation+sent+to+"
                            + java.net.URLEncoder.encode(userEmail, "UTF-8"));
                } else {
                    log.severe("[LoanMail] FAILED - Could not send email to: " + userEmail);
                    // Email failed — loan is processed but mail couldn't be sent
                    response.sendRedirect(redirectUrl
                            + "?success=Loan+submitted%21"
                            + "&emailerror=Email+could+not+be+delivered+to+"
                            + java.net.URLEncoder.encode(userEmail, "UTF-8")
                            + ".+Check+App+Password+in+properties.");
                }
                return;
            } else {
                log.warning("[LoanMail] No email in session for account: " + accountNumber);
            }

            // Fallback redirect (no email in session)
            response.sendRedirect(redirectUrl + "?success=Loan+application+submitted+successfully");

        } catch (NumberFormatException e) {
            log.warning("Invalid number format in loan form: " + e.getMessage());
            response.sendRedirect(redirectUrl + "?error=Invalid+amount+or+tenure+format");

        } catch (Exception e) {
            log.severe("Unexpected error processing loan application: " + e.getMessage());
            response.sendRedirect(redirectUrl + "?error=Loan+application+failed.+Please+try+again.");
        }
    }
}
