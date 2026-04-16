<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Career Prediction Result - AI Career Counselor</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700;900&family=Roboto:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        :root {
            --cyber-blue: #00f5ff;
            --neon-purple: #bf00ff;
            --tech-green: #39ff14;
            --neon-pink: #ff1744;
            --electric-yellow: #ffff00;
            --dark-bg: #0a0a0a;
            --card-bg: rgba(12, 12, 12, 0.95);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Roboto', sans-serif;
            background: var(--dark-bg);
            color: #ffffff;
            min-height: 100vh;
            position: relative;
            overflow-x: hidden;
        }

        /* Animated Background */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: 
                radial-gradient(circle at 20% 20%, rgba(0, 245, 255, 0.1) 0%, transparent 40%),
                radial-gradient(circle at 80% 80%, rgba(191, 0, 255, 0.1) 0%, transparent 40%),
                radial-gradient(circle at 50% 50%, rgba(57, 255, 20, 0.05) 0%, transparent 60%);
            animation: backgroundShift 20s ease-in-out infinite alternate;
            z-index: -1;
        }

        @keyframes backgroundShift {
            0% { transform: rotate(0deg) scale(1); }
            100% { transform: rotate(5deg) scale(1.05); }
        }

        .container {
            position: relative;
            z-index: 2;
            padding: 2rem 0;
        }

        .result-header {
            text-align: center;
            margin-bottom: 3rem;
            animation: slideInDown 1s ease-out;
        }

        .result-title {
            font-family: 'Orbitron', monospace;
            font-size: 3rem;
            font-weight: 900;
            margin-bottom: 1rem;
            background: linear-gradient(45deg, var(--cyber-blue), var(--neon-purple), var(--tech-green));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            text-shadow: 0 0 30px rgba(0, 245, 255, 0.5);
        }

        .result-subtitle {
            font-size: 1.2rem;
            color: #b0b0b0;
            font-style: italic;
        }

        .career-cards-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 2rem;
            margin-bottom: 3rem;
        }

        .career-card {
            background: var(--card-bg);
            border: 2px solid rgba(0, 245, 255, 0.3);
            border-radius: 25px;
            padding: 2.5rem;
            position: relative;
            backdrop-filter: blur(15px);
            box-shadow: 0 0 40px rgba(0, 245, 255, 0.2);
            transition: all 0.4s ease;
            animation: slideInUp 0.8s ease-out;
        }

        .career-card:nth-child(1) {
            border-color: rgba(0, 245, 255, 0.5);
            animation-delay: 0.2s;
        }

        .career-card:nth-child(2) {
            border-color: rgba(57, 255, 20, 0.5);
            animation-delay: 0.4s;
        }

        .career-card:nth-child(3) {
            border-color: rgba(191, 0, 255, 0.5);
            animation-delay: 0.6s;
        }

        .career-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 50px rgba(0, 245, 255, 0.4);
        }

        .career-card::before {
            content: '';
            position: absolute;
            top: -2px;
            left: -2px;
            right: -2px;
            bottom: -2px;
            background: inherit;
            border-radius: 25px;
            z-index: -1;
            filter: blur(10px);
            opacity: 0.3;
        }

        .career-rank {
            position: absolute;
            top: -15px;
            left: 30px;
            background: var(--tech-green);
            color: #000;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 900;
            font-size: 1.2rem;
            font-family: 'Orbitron', monospace;
            box-shadow: 0 0 20px rgba(57, 255, 20, 0.6);
        }

        .career-card:nth-child(1) .career-rank {
            background: var(--cyber-blue);
        }

        .career-card:nth-child(2) .career-rank {
            background: var(--tech-green);
        }

        .career-card:nth-child(3) .career-rank {
            background: var(--neon-purple);
        }

        .career-title {
            font-family: 'Orbitron', monospace;
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--cyber-blue);
            margin-bottom: 1rem;
            margin-top: 1rem;
        }

        .career-card:nth-child(2) .career-title {
            color: var(--tech-green);
        }

        .career-card:nth-child(3) .career-title {
            color: var(--neon-purple);
        }

        .career-content {
            font-size: 1rem;
            line-height: 1.7;
            color: #e0e0e0;
        }

        .career-section {
            margin-bottom: 1.5rem;
        }

        .career-section h4 {
            color: var(--electric-yellow);
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .raw-prediction {
            background: var(--card-bg);
            border: 2px solid rgba(191, 0, 255, 0.3);
            border-radius: 20px;
            padding: 2rem;
            margin-bottom: 3rem;
            max-height: 400px;
            overflow-y: auto;
            font-size: 1rem;
            line-height: 1.6;
            white-space: pre-line;
            animation: fadeIn 1s ease-out;
        }

        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 2rem;
            flex-wrap: wrap;
            margin-top: 3rem;
        }

        .btn-cyber {
            padding: 15px 30px;
            font-size: 1.1rem;
            font-family: 'Orbitron', monospace;
            font-weight: 700;
            border: 2px solid;
            background: transparent;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.4s ease;
            text-decoration: none;
            display: inline-block;
            position: relative;
            overflow: hidden;
        }

        .btn-cyber::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            transition: left 0.5s ease;
            z-index: -1;
        }

        .btn-cyber:hover::before {
            left: 0;
        }

        .btn-primary {
            border-color: var(--tech-green);
            color: var(--tech-green);
        }

        .btn-primary::before {
            background: linear-gradient(45deg, rgba(57, 255, 20, 0.2), rgba(57, 255, 20, 0.5));
        }

        .btn-primary:hover {
            color: #ffffff;
            box-shadow: 0 0 30px rgba(57, 255, 20, 0.6);
            transform: translateY(-3px);
        }

        .btn-secondary {
            border-color: var(--cyber-blue);
            color: var(--cyber-blue);
        }

        .btn-secondary::before {
            background: linear-gradient(45deg, rgba(0, 245, 255, 0.2), rgba(0, 245, 255, 0.5));
        }

        .btn-secondary:hover {
            color: #ffffff;
            box-shadow: 0 0 30px rgba(0, 245, 255, 0.6);
            transform: translateY(-3px);
            text-decoration: none;
        }

        .btn-tertiary {
            border-color: var(--neon-purple);
            color: var(--neon-purple);
        }

        .btn-tertiary::before {
            background: linear-gradient(45deg, rgba(191, 0, 255, 0.2), rgba(191, 0, 255, 0.5));
        }

        .btn-tertiary:hover {
            color: #ffffff;
            box-shadow: 0 0 30px rgba(191, 0, 255, 0.6);
            transform: translateY(-3px);
            text-decoration: none;
        }

        /* Animations */
        @keyframes slideInDown {
            from {
                opacity: 0;
                transform: translateY(-50px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes slideInUp {
            from {
                opacity: 0;
                transform: translateY(50px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .result-title {
                font-size: 2.2rem;
            }
            
            .career-cards-container {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }
            
            .career-card {
                padding: 2rem;
            }
            
            .action-buttons {
                flex-direction: column;
                align-items: center;
                gap: 1rem;
            }
            
            .btn-cyber {
                width: 100%;
                max-width: 300px;
            }
        }

        /* Custom Scrollbar */
        .raw-prediction::-webkit-scrollbar {
            width: 8px;
        }

        .raw-prediction::-webkit-scrollbar-track {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 10px;
        }

        .raw-prediction::-webkit-scrollbar-thumb {
            background: var(--cyber-blue);
            border-radius: 10px;
        }

        .raw-prediction::-webkit-scrollbar-thumb:hover {
            background: var(--tech-green);
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Header Section -->
        <div class="result-header">
            <h1 class="result-title">🎯 AI CAREER ANALYSIS</h1>
            <p class="result-subtitle">Your personalized career roadmap powered by advanced AI</p>
        </div>

        <%
            String prediction = (String) request.getAttribute("prediction");
            if (prediction != null && !prediction.trim().isEmpty()) {
                // Try to parse the prediction into separate career options
                String[] careers = prediction.split("\\*\\*\\d+\\.");
                
                if (careers.length > 1) {
                    // If we found structured data, display as cards
        %>
        
        <!-- Career Cards Section -->
        <div class="career-cards-container">
            <%
                for (int i = 1; i < careers.length && i <= 3; i++) {
                    String career = careers[i].trim();
                    String[] parts = career.split("\\*\\*", 2);
                    String title = parts.length > 0 ? parts[0].trim().replaceAll("\\*+", "") : "Career Option " + i;
                    String content = parts.length > 1 ? parts[1].trim() : career;
            %>
            <div class="career-card">
                <div class="career-rank"><%= i %></div>
                <h3 class="career-title"><%= title %></h3>
                <div class="career-content">
                    <%= content.replaceAll("\\n", "<br>").replaceAll("\\*\\*([^*]+)\\*\\*", "<h4>$1</h4>") %>
                </div>
            </div>
            <% } %>
        </div>
        
        <%
                } else {
                    // If no structured data found, show as raw prediction
        %>
        
        <!-- Raw Prediction Section -->
        <div class="raw-prediction">
            <%= prediction.replaceAll("\\n", "<br>").replaceAll("\\*\\*([^*]+)\\*\\*", "<strong style='color: var(--tech-green);'>$1</strong>") %>
        </div>
        
        <%
                }
            } else {
        %>
        
        <!-- Error Message -->
        <div class="raw-prediction" style="text-align: center; color: var(--neon-pink);">
            <h3>⚠️ No Prediction Available</h3>
            <p>Sorry, we couldn't generate a career prediction at this time. Please try again.</p>
        </div>
        
        <% } %>

        <!-- Action Buttons -->
        <div class="action-buttons">
            <form action="ReportServlet" method="post" style="display: inline;">
                <button type="submit" class="btn-cyber btn-primary">📄 Download Report</button>
            </form>
            
            <a href="assessment.jsp" class="btn-cyber btn-secondary">🔄 Take New Assessment</a>
            
            <a href="dashboard.jsp" class="btn-cyber btn-tertiary">🏠 Back to Dashboard</a>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Add some interactive effects
        document.querySelectorAll('.career-card').forEach((card, index) => {
            card.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-10px) scale(1.02)';
            });
            
            card.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0) scale(1)';
            });
            
            // Staggered animation on load
            card.style.animationDelay = (index * 0.2) + 's';
        });

        // Add typing effect to career titles
        document.querySelectorAll('.career-title').forEach(title => {
            const text = title.textContent;
            title.textContent = '';
            let i = 0;
            
            const typeWriter = () => {
                if (i < text.length) {
                    title.textContent += text.charAt(i);
                    i++;
                    setTimeout(typeWriter, 50);
                }
            };
            
            // Start typing after a delay
            setTimeout(typeWriter, 1000 + Math.random() * 1000);
        });
    </script>
</body>
</html>