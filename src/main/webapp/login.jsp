<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - AI Career Counselor</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700&family=Roboto:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        :root {
            --cyber-blue: #00f5ff;
            --neon-purple: #bf00ff;
            --tech-green: #39ff14;
            --dark-bg: #0a0a0a;
            --card-bg: rgba(20, 20, 20, 0.95);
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

        /* Circuit Board Background */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: 
                radial-gradient(circle at 25% 25%, rgba(57, 255, 20, 0.1) 0%, transparent 50%),
                radial-gradient(circle at 75% 75%, rgba(191, 0, 255, 0.1) 0%, transparent 50%),
                linear-gradient(0deg, transparent 24%, rgba(0, 245, 255, 0.05) 25%, rgba(0, 245, 255, 0.05) 26%, transparent 27%, transparent 74%, rgba(0, 245, 255, 0.05) 75%, rgba(0, 245, 255, 0.05) 76%, transparent 77%, transparent);
            background-size: 75px 75px;
            animation: circuitMove 15s linear infinite;
            z-index: -1;
        }

        @keyframes circuitMove {
            0% { transform: translate(0, 0) rotate(0deg); }
            100% { transform: translate(-75px, -75px) rotate(360deg); }
        }

        .container {
            position: relative;
            z-index: 2;
        }

        .login-container {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem 0;
        }

        .login-card {
            background: var(--card-bg);
            border: 1px solid rgba(57, 255, 20, 0.3);
            border-radius: 20px;
            padding: 3rem;
            max-width: 450px;
            width: 100%;
            position: relative;
            backdrop-filter: blur(15px);
            box-shadow: 0 0 40px rgba(57, 255, 20, 0.2);
            animation: slideInDown 0.8s ease-out;
        }

        @keyframes slideInDown {
            from {
                opacity: 0;
                transform: translateY(-50px) rotateX(90deg);
            }
            to {
                opacity: 1;
                transform: translateY(0) rotateX(0deg);
            }
        }

        .login-card::before {
            content: '';
            position: absolute;
            top: -2px;
            left: -2px;
            right: -2px;
            bottom: -2px;
            background: var(--tech-green);
            border-radius: 20px;
            z-index: -1;
            opacity: 0.1;
        }

        .login-title {
            font-family: 'Orbitron', monospace;
            font-size: 2.2rem;
            font-weight: 700;
            text-align: center;
            margin-bottom: 2rem;
            background: linear-gradient(45deg, var(--tech-green), var(--cyber-blue));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            position: relative;
            text-shadow: 0 0 30px rgba(57, 255, 20, 0.5);
        }

        .login-title::after {
            content: '';
            position: absolute;
            bottom: -15px;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 3px;
            background: linear-gradient(45deg, var(--tech-green), var(--cyber-blue));
            border-radius: 3px;
            animation: lineGlow 2s ease-in-out infinite alternate;
        }

        @keyframes lineGlow {
            0% { box-shadow: 0 0 5px rgba(57, 255, 20, 0.5); }
            100% { box-shadow: 0 0 20px rgba(57, 255, 20, 0.8), 0 0 30px rgba(0, 245, 255, 0.4); }
        }

        .form-group {
            margin-bottom: 1.8rem;
            position: relative;
        }

        .form-label {
            color: #b0b0b0;
            font-weight: 500;
            margin-bottom: 0.7rem;
            display: block;
            font-size: 0.95rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: color 0.3s ease;
        }

        .form-control {
            background: rgba(255, 255, 255, 0.05);
            border: 2px solid rgba(57, 255, 20, 0.3);
            border-radius: 12px;
            padding: 15px 18px;
            color: #ffffff;
            font-size: 1rem;
            transition: all 0.4s ease;
            position: relative;
        }

        .form-control:focus {
            background: rgba(255, 255, 255, 0.1);
            border-color: var(--tech-green);
            box-shadow: 
                0 0 25px rgba(57, 255, 20, 0.4),
                inset 0 0 10px rgba(57, 255, 20, 0.1);
            color: #ffffff;
            outline: none;
            transform: translateY(-2px);
        }

        .form-control:focus + .form-label {
            color: var(--tech-green);
        }

        .form-control::placeholder {
            color: rgba(255, 255, 255, 0.5);
        }

        .cyber-btn {
            width: 100%;
            padding: 16px;
            background: transparent;
            border: 2px solid var(--tech-green);
            color: var(--tech-green);
            font-size: 1.1rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            border-radius: 12px;
            cursor: pointer;
            position: relative;
            overflow: hidden;
            transition: all 0.4s ease;
            margin-top: 1.5rem;
        }

        .cyber-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(45deg, rgba(57, 255, 20, 0.2), rgba(57, 255, 20, 0.5));
            transition: left 0.6s ease;
            z-index: -1;
        }

        .cyber-btn:hover::before {
            left: 0;
        }

        .cyber-btn:hover {
            color: #ffffff;
            box-shadow: 
                0 0 35px rgba(57, 255, 20, 0.6),
                0 5px 15px rgba(0, 0, 0, 0.3);
            transform: translateY(-3px);
        }

        .cyber-btn:active {
            transform: translateY(-1px);
        }

        .register-link {
            text-align: center;
            margin-top: 2.5rem;
            padding-top: 2rem;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            position: relative;
        }

        .register-link::before {
            content: '';
            position: absolute;
            top: -1px;
            left: 50%;
            transform: translateX(-50%);
            width: 50px;
            height: 2px;
            background: linear-gradient(45deg, var(--tech-green), var(--cyber-blue));
        }

        .register-link a {
            color: var(--cyber-blue);
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
            position: relative;
        }

        .register-link a::before {
            content: '';
            position: absolute;
            bottom: -2px;
            left: 0;
            width: 0;
            height: 2px;
            background: var(--cyber-blue);
            transition: width 0.3s ease;
        }

        .register-link a:hover::before {
            width: 100%;
        }

        .register-link a:hover {
            color: #ffffff;
            text-shadow: 0 0 10px var(--cyber-blue);
        }

        /* Security Badge */
        .security-badge {
            position: absolute;
            top: -15px;
            right: -15px;
            width: 40px;
            height: 40px;
            background: linear-gradient(45deg, var(--tech-green), var(--cyber-blue));
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            animation: rotate 10s linear infinite;
        }

        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }

        /* Input Focus Effects */
        .input-container {
            position: relative;
        }

        .input-container::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            width: 0;
            height: 2px;
            background: var(--tech-green);
            transition: all 0.4s ease;
            transform: translateX(-50%);
        }

        .input-container:focus-within::after {
            width: 100%;
        }

        /* Loading Animation */
        .loading {
            display: inline-block;
            width: 18px;
            height: 18px;
            border: 2px solid rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            border-top-color: var(--tech-green);
            animation: spin 1s ease-in-out infinite;
            margin-right: 8px;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        /* Responsive */
        @media (max-width: 576px) {
            .login-card {
                margin: 1rem;
                padding: 2rem;
            }
            
            .login-title {
                font-size: 1.8rem;
            }
        }

        /* Hover Effects for Form */
        .form-group:hover .form-label {
            color: var(--tech-green);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="login-container">
            <div class="login-card">
                <div class="security-badge">🔐</div>
                <h2 class="login-title">🔑 ACCESS SYSTEM</h2>
                
                <form action="LoginServlet" method="post" id="loginForm">
                    <div class="form-group">
                        <div class="input-container">
                            <label class="form-label">Email Address</label>
                            <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <div class="input-container">
                            <label class="form-label">Secure Password</label>
                            <input type="password" name="password" class="form-control" placeholder="Enter your password" required>
                        </div>
                    </div>
                    
                    <button type="submit" class="cyber-btn">
                        <span class="btn-text">Access Dashboard</span>
                    </button>
                </form>
                
                <div class="register-link">
                    Don't have an account? <a href="register.jsp">Initialize Profile →</a>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Add loading state to form submission
        document.getElementById('loginForm').addEventListener('submit', function() {
            const btn = this.querySelector('.cyber-btn');
            const btnText = btn.querySelector('.btn-text');
            btnText.innerHTML = '<div class="loading"></div>Authenticating...';
            btn.disabled = true;
        });

        // Add typing effect to inputs
        document.querySelectorAll('.form-control').forEach(input => {
            input.addEventListener('input', function() {
                if (this.value) {
                    this.style.borderColor = 'var(--tech-green)';
                    this.style.boxShadow = '0 0 15px rgba(57, 255, 20, 0.3)';
                } else {
                    this.style.borderColor = 'rgba(57, 255, 20, 0.3)';
                    this.style.boxShadow = 'none';
                }
            });
            
            input.addEventListener('focus', function() {
                this.parentElement.parentElement.style.transform = 'translateY(-2px)';
            });
            
            input.addEventListener('blur', function() {
                this.parentElement.parentElement.style.transform = 'translateY(0)';
            });
        });

        // Add random glitch effect
        setInterval(() => {
            const title = document.querySelector('.login-title');
            title.style.textShadow = '0 0 30px rgba(57, 255, 20, ' + (Math.random() * 0.5 + 0.3) + ')';
        }, 2000);
    </script>
</body>
</html>