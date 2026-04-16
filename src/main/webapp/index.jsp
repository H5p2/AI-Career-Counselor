<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AI Career Counselor | Unlock Your Future</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
    
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700;900&family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css"/>

    <style>
        :root {
            --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --dark-bg: #0d0c1d; /* Deep space blue */
            --darker-bg: #0a0a0a;
            --cyber-blue: #00f5ff;
            --neon-purple: #bf00ff;
            --tech-green: #39ff14;
            --light-grey: #c0c0c0;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            font-family: 'Roboto', sans-serif;
            background: var(--darker-bg);
            color: #ffffff;
            overflow-x: hidden;
            position: relative;
        }

        /* --- Animated Background & Particles --- */
        .background-container {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -1;
            overflow: hidden;
        }

        .background-container::before {
            content: '';
            position: absolute;
            width: 100%;
            height: 100%;
            background: 
                radial-gradient(circle at 15% 25%, rgba(0, 245, 255, 0.15) 0%, transparent 40%),
                radial-gradient(circle at 85% 65%, rgba(191, 0, 255, 0.15) 0%, transparent 40%),
                radial-gradient(circle at 50% 90%, rgba(57, 255, 20, 0.1) 0%, transparent 40%);
            animation: backgroundShift 25s ease-in-out infinite alternate;
        }

        @keyframes backgroundShift {
            from { transform: scale(1) translate(0, 0); }
            to { transform: scale(1.1) translate(15px, -10px); }
        }

        .particle {
            position: absolute;
            border-radius: 50%;
            animation: float 15s ease-in-out infinite;
            background: var(--cyber-blue);
            opacity: 0;
        }
        
        /* Generating more varied particles */
        <% for(int i = 0; i < 20; i++) { %>
            .particle:nth-child(<%= i+1 %>) {
                left: <%= (int)(Math.random() * 100) %>%;
                top: <%= (int)(Math.random() * 100) %>vh;
                width: <%= 1 + (int)(Math.random() * 2) %>px;
                height: <%= 1 + (int)(Math.random() * 2) %>px;
                animation-duration: <%= 10 + (int)(Math.random() * 20) %>s;
                animation-delay: -<%= (int)(Math.random() * 15) %>s;
                background: <%= i % 3 == 0 ? "var(--neon-purple)" : (i % 2 == 0 ? "var(--tech-green)" : "var(--cyber-blue)") %>;
            }
        <% } %>

        @keyframes float {
            0% { transform: translateY(50px); opacity: 0; }
            10%, 90% { opacity: 1; }
            100% { transform: translateY(-100vh); opacity: 0; }
        }
        
        /* --- Hero Section --- */
        .hero-section {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            text-align: center;
            padding: 0 15px;
        }

        .hero-content {
            z-index: 2;
            transition: transform 0.1s linear; /* For parallax effect */
        }

        .hero-title {
            font-family: 'Orbitron', monospace;
            font-size: clamp(2.5rem, 8vw, 4.5rem);
            font-weight: 900;
            background: linear-gradient(45deg, var(--cyber-blue), var(--neon-purple), var(--tech-green));
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 1.5rem;
            text-shadow: 0 0 40px rgba(0, 245, 255, 0.5);
            animation: textFlicker 4s infinite;
        }

        @keyframes textFlicker {
            0%, 18%, 22%, 25%, 53%, 57%, 100% {
                text-shadow:
                0 0 10px #0ff,
                0 0 20px #0ff,
                0 0 40px #0ff,
                0 0 80px var(--neon-purple),
                0 0 120px var(--neon-purple);
            }
            20%, 24%, 55% {       
                text-shadow: none;
            }
        }

        .hero-subtitle {
            font-size: clamp(1rem, 3vw, 1.25rem);
            color: var(--light-grey);
            margin-bottom: 3rem;
            max-width: 700px;
            margin-left: auto;
            margin-right: auto;
            line-height: 1.7;
        }

        /* --- Buttons --- */
        .cyber-btn {
            position: relative;
            padding: 14px 35px;
            font-size: 1rem;
            font-family: 'Orbitron', sans-serif;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 2px;
            border: 2px solid;
            background: transparent;
            color: #fff;
            cursor: pointer;
            margin: 10px;
            text-decoration: none;
        }
        .cyber-btn .fa-solid { margin-right: 10px; }

        .btn-register {
            border-color: var(--cyber-blue);
            color: var(--cyber-blue);
            box-shadow: 0 0 10px rgba(0, 245, 255, 0.3), inset 0 0 10px rgba(0, 245, 255, 0.2);
        }

        .btn-login {
            border-color: var(--tech-green);
            color: var(--tech-green);
            box-shadow: 0 0 10px rgba(57, 255, 20, 0.3), inset 0 0 10px rgba(57, 255, 20, 0.2);
        }

        /* Scroll Down Indicator */
        .scroll-down {
            position: absolute;
            bottom: 30px;
            left: 50%;
            transform: translateX(-50%);
            z-index: 5;
            color: var(--light-grey);
            font-size: 1.5rem;
            animation: bounce 2s infinite;
        }

        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% {
                transform: translateX(-50%) translateY(0);
            }
            40% {
                transform: translateX(-50%) translateY(-20px);
            }
            60% {
                transform: translateX(-50%) translateY(-10px);
            }
        }
        
        /* --- Features Section --- */
        .features-section {
            padding: 100px 15px;
            background: var(--darker-bg);
            position: relative;
            z-index: 2;
        }
        .section-title {
            font-family: 'Orbitron', monospace;
            font-size: clamp(2rem, 5vw, 2.8rem);
            font-weight: 700;
            margin-bottom: 60px;
            text-align: center;
            color: var(--cyber-blue);
            text-shadow: 0 0 15px rgba(0, 245, 255, 0.5);
        }
        .feature-card {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            padding: 30px;
            text-align: center;
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            height: 100%;
        }
        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 0 30px rgba(0, 245, 255, 0.2);
        }
        .feature-icon {
            font-size: 3rem;
            margin-bottom: 20px;
            display: inline-block;
            background: linear-gradient(45deg, var(--cyber-blue), var(--neon-purple));
            -webkit-background-clip: text;
            background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .feature-card h3 {
            font-family: 'Orbitron', monospace;
            font-size: 1.5rem;
            margin-bottom: 15px;
            color: #fff;
        }
        .feature-card p {
            color: var(--light-grey);
            line-height: 1.6;
        }
        
        /* --- Footer --- */
        .footer {
            padding: 20px 0;
            text-align: center;
            background: #000;
            color: #666;
            font-size: 0.9rem;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }
    </style>
</head>
<body>

    <div class="background-container">
        <% for(int i = 0; i < 20; i++) { %>
            <div class="particle"></div>
        <% } %>
    </div>

    <header class="hero-section" id="hero">
        <div class="container">
            <div class="hero-content">
                <h1 class="hero-title animate__animated animate__zoomIn">
                    AI Career Counselor
                </h1>
                <p class="hero-subtitle animate__animated animate__fadeInUp animate__delay-1s">
                    Harness the power of hyper-intelligent algorithms to decode your ideal career path. 
                    We analyze your unique psychometric profile, skills, and aspirations to unlock your ultimate potential.
                </p>
                
                <div class="mt-5 animate__animated animate__fadeInUp animate__delay-2s">
                    <a href="register.jsp" class="cyber-btn btn-register">
                        <i class="fa-solid fa-user-plus"></i> Create Profile
                    </a>
                    <a href="login.jsp" class="cyber-btn btn-login">
                        <i class="fa-solid fa-key"></i> Access System
                    </a>
                </div>
            </div>
        </div>
        <a href="#features" class="scroll-down" aria-label="Scroll to features">
            <i class="fa-solid fa-chevron-down"></i>
        </a>
    </header>

    <main>
        <section id="features" class="features-section">
            <div class="container">
                <h2 class="section-title">Core Directives</h2>
                <div class="row g-4 justify-content-center">
                    <div class="col-lg-4 col-md-6">
                        <div class="feature-card animate__animated animate__fadeInUp">
                            <div class="feature-icon">
                                <i class="fa-solid fa-brain"></i>
                            </div>
                            <h3>Personalized Analysis</h3>
                            <p>Our AI goes beyond simple quizzes, performing a deep analysis of your personality, cognitive strengths, and hidden talents to provide unparalleled career clarity.</p>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-6">
                        <div class="feature-card animate__animated animate__fadeInUp animate__delay-1s">
                            <div class="feature-icon">
                                <i class="fa-solid fa-chart-line"></i>
                            </div>
                            <h3>Future-Proof Insights</h3>
                            <p>Stay ahead of the curve with real-time job market data and trend analysis. We identify emerging industries and roles that align with your profile for long-term success.</p>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-6">
                        <div class="feature-card animate__animated animate__fadeInUp animate__delay-2s">
                            <div class="feature-icon">
                                <i class="fa-solid fa-map-signs"></i>
                            </div>
                            <h3>Dynamic Roadmapping</h3>
                            <p>Receive a custom, step-by-step career roadmap. We'll suggest skills to acquire, courses to take, and projects to build, creating a clear path to your dream job.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <footer class="footer">
        <div class="container">
            <p>&copy; 2025 AI Career Counselor. All Rights Reserved. Forging the Future of Work.</p>
        </div>
    </footer>


    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <script>
        document.addEventListener('mousemove', function(e) {
            const heroContent = document.querySelector('.hero-content');
            if (window.innerWidth > 768) { // Only apply on larger screens
                const x = (window.innerWidth / 2 - e.pageX) / 50; // Divide to reduce effect
                const y = (window.innerHeight / 2 - e.pageY) / 50;
                heroContent.style.transform = `translateX(${x}px) translateY(${y}px)`;
            }
        });

        // Use Intersection Observer to trigger animations on scroll
        const observer = new IntersectionObserver((entries) => {
            entries.forEach((entry) => {
                if (entry.isIntersecting) {
                    entry.target.classList.add('animate__animated', 'animate__fadeInUp');
                }
            });
        }, { threshold: 0.2 });

        document.querySelectorAll('.feature-card').forEach((card) => {
            card.classList.remove('animate__animated', 'animate__fadeInUp'); // Remove initial animation classes
            observer.observe(card);
        });
    </script>
</body>
</html>