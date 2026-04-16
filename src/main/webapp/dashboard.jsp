<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.career.model.User" %>
<%
User user = (User) session.getAttribute("user");
if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - AI Career Counselor</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700;900&family=Roboto:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --cyber-blue: #00f5ff;
            --neon-purple: #bf00ff;
            --tech-green: #39ff14;
            --neon-pink: #ff1744;
            --dark-bg: #0a0a0a;
            --card-bg: rgba(15, 15, 15, 0.95);
        }

        body {
            font-family: 'Roboto', sans-serif;
            background: var(--dark-bg);
            color: #ffffff;
            min-height: 100vh;
            position: relative;
            overflow-x: hidden;
        }

        /* Background Glow */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background:
                radial-gradient(circle at 20% 20%, rgba(0, 245, 255, 0.08), transparent 50%),
                radial-gradient(circle at 80% 80%, rgba(191, 0, 255, 0.08), transparent 50%),
                radial-gradient(circle at 50% 50%, rgba(57, 255, 20, 0.05), transparent 70%);
            z-index: -2;
            animation: subtleGlow 10s infinite alternate;
        }

        @keyframes subtleGlow {
            0% { opacity: 0.6; }
            100% { opacity: 1; }
        }

        .dashboard-container {
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
        }

        .dashboard-card {
            background: var(--card-bg);
            border: 2px solid rgba(0, 245, 255, 0.3);
            border-radius: 25px;
            padding: 3rem;
            max-width: 600px;
            width: 100%;
            position: relative;
            backdrop-filter: blur(20px);
            box-shadow: 0 0 40px rgba(0, 245, 255, 0.15);
            text-align: center;
            animation: fadeIn 1.2s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(50px) scale(0.9); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }

        .welcome-title {
            font-family: 'Orbitron', monospace;
            font-size: 2.8rem;
            font-weight: 900;
            color: var(--tech-green);
            text-shadow: 0 0 20px rgba(57, 255, 20, 0.8);
            margin-bottom: 1.5rem;
        }

        .username {
            font-size: 1.6rem;
            font-weight: 600;
            color: var(--cyber-blue);
            margin-bottom: 2rem;
        }

        .divider {
            height: 2px;
            background: linear-gradient(90deg, transparent, var(--cyber-blue), transparent);
            margin: 2rem 0;
        }

        /* Status Indicators */
        .status-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(140px, 1fr));
            gap: 1.2rem;
            margin: 2rem 0;
        }

        .status-item {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(0, 245, 255, 0.2);
            border-radius: 12px;
            padding: 1.2rem;
            text-align: center;
            transition: all 0.3s ease;
        }

        .status-item:hover {
            border-color: var(--tech-green);
            transform: translateY(-3px);
            box-shadow: 0 0 20px rgba(57, 255, 20, 0.3);
        }

        .status-icon {
            font-size: 1.6rem;
            margin-bottom: 0.5rem;
        }

        .status-label {
            font-size: 0.85rem;
            color: #b0b0b0;
            text-transform: uppercase;
        }

        .status-value {
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--tech-green);
        }

        /* Buttons */
        .cyber-btn {
            display: inline-block;
            padding: 15px 35px;
            border: 2px solid var(--neon-purple);
            color: var(--neon-purple);
            font-size: 1.1rem;
            font-weight: 600;
            text-transform: uppercase;
            border-radius: 12px;
            text-decoration: none;
            cursor: pointer;
            margin: 1rem;
            transition: all 0.4s ease;
        }

        .cyber-btn:hover {
            background: var(--neon-purple);
            color: #fff;
            box-shadow: 0 0 25px rgba(191, 0, 255, 0.6);
        }

        .logout-btn {
            border-color: var(--neon-pink);
            color: var(--neon-pink);
        }

        .logout-btn:hover {
            background: var(--neon-pink);
            color: #fff;
            box-shadow: 0 0 25px rgba(255, 23, 68, 0.6);
        }

        @media (max-width: 768px) {
            .dashboard-card { padding: 2rem; margin: 1rem; }
            .welcome-title { font-size: 2rem; }
            .username { font-size: 1.3rem; }
        }
    </style>
</head>
<body>
    <div class="container dashboard-container">
        <div class="dashboard-card">
            <h2 class="welcome-title">👋 Welcome Back</h2>
            <div class="username"><%= user.getName() %></div>

            <div class="divider"></div>

            <div class="status-grid">
                <div class="status-item">
                    <div class="status-icon">🔐</div>
                    <div class="status-label">Security</div>
                    <div class="status-value">Active</div>
                </div>
                <div class="status-item">
                    <div class="status-icon">🤖</div>
                    <div class="status-label">AI Status</div>
                    <div class="status-value">Online</div>
                </div>
                <div class="status-item">
                    <div class="status-icon">⚡</div>
                    <div class="status-label">System</div>
                    <div class="status-value">Ready</div>
                </div>
            </div>

            <a href="assessment.jsp" class="cyber-btn">🚀 Start Career Analysis</a>

            <form action="LogoutServlet" method="post" style="display:inline;">
                <button type="submit" class="cyber-btn logout-btn">🔒 Logout</button>
            </form>
        </div>
    </div>
</body>
</html>
