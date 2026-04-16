<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Career Assessment - AI Career Counselor</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700;900&family=Roboto:wght@300;400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --cyber-blue: #00f5ff;
            --neon-purple: #bf00ff;
            --tech-green: #39ff14;
            --neon-pink: #ff1744;
            --dark-bg: #0f0f0f;
            --card-bg: #1a1a1a;
            --input-bg: #252525;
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
            color-scheme: dark;
        }

        /* Subtle background pattern */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background:
                radial-gradient(circle at 25% 25%, rgba(0, 245, 255, 0.03) 0%, transparent 50%),
                radial-gradient(circle at 75% 75%, rgba(57, 255, 20, 0.03) 0%, transparent 50%);
            z-index: -1;
        }

        .container {
            position: relative;
            z-index: 2;
            padding: 2rem 0;
        }

        .assessment-container {
            max-width: 800px;
            margin: 0 auto;
        }

        .assessment-header {
            text-align: center;
            margin-bottom: 3rem;
            animation: slideInDown 0.8s ease-out;
        }

        .assessment-title {
            font-family: 'Orbitron', monospace;
            font-size: 2.5rem;
            font-weight: 900;
            margin-bottom: 1rem;
            color: var(--cyber-blue);
            text-shadow: 0 0 20px rgba(0, 245, 255, 0.3);
        }

        .assessment-subtitle {
            font-size: 1.1rem;
            color: #b0b0b0;
            margin-bottom: 2rem;
        }

        /* Form Sections */
        .form-section {
            background: var(--card-bg);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            padding: 2rem;
            margin-bottom: 2rem;
            animation: slideInUp 0.6s ease-out;
        }

        .education-questions {
            display: none;
        }

        .education-questions.active {
            display: block;
        }

        .section-title {
            font-family: 'Orbitron', monospace;
            font-size: 1.3rem;
            font-weight: 700;
            color: var(--tech-green);
            margin-bottom: 1.5rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            border-bottom: 2px solid rgba(57, 255, 20, 0.3);
            padding-bottom: 0.5rem;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 2rem;
            margin-bottom: 1.5rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-label {
            display: block;
            color: #e0e0e0;
            font-weight: 500;
            margin-bottom: 0.7rem;
            font-size: 1rem;
        }

        /* Form Controls */
        .form-control, .form-select, .form-textarea {
            width: 100%;
            background: var(--input-bg);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 10px;
            padding: 12px 15px;
            color: #ffffff !important;
            font-size: 1rem;
            transition: all 0.3s ease;
            appearance: none;
            -webkit-appearance: none;
        }
        /* FIX: Makes dropdown options visible */
		.form-select option {
    		color: #000000;
    		background-color: #ffffff;
		}

        .form-control::placeholder,
        .form-textarea::placeholder {
            color: rgba(255, 255, 255, 0.5);
        }

        /* Number input spinners removed */
        input::-webkit-outer-spin-button,
        input::-webkit-inner-spin-button {
            -webkit-appearance: none;
            margin: 0;
        }
        input[type=number] {
            -moz-appearance: textfield;
        }

        .form-control:focus, .form-select:focus {
            outline: none;
            border-color: var(--cyber-blue);
            background: rgba(255, 255, 255, 0.05);
            box-shadow: 0 0 10px rgba(0, 245, 255, 0.2);
        }

        /* Checkbox and Radio Styles */
        .checkbox-group, .radio-group {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1rem;
            margin-bottom: 1rem;
        }

        .checkbox-item, .radio-item {
            display: flex;
            align-items: center;
            background: rgba(255, 255, 255, 0.05);
            padding: 12px 15px;
            border-radius: 10px;
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .checkbox-item:hover, .radio-item:hover {
            background: rgba(255, 255, 255, 0.08);
            border-color: var(--cyber-blue);
        }

        .checkbox-item input, .radio-item input {
            margin-right: 12px;
            transform: scale(1.2);
            accent-color: var(--cyber-blue);
        }

        .checkbox-item label, .radio-item label {
            margin: 0;
            cursor: pointer;
            color: #e0e0e0;
        }

        /* Skill Sliders */
        .skill-group {
            margin-bottom: 2rem;
        }

        .skill-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 0.8rem;
        }

        .skill-label {
            font-weight: 500;
            color: #e0e0e0;
        }

        .skill-value {
            background: var(--cyber-blue);
            color: #000;
            padding: 4px 10px;
            border-radius: 15px;
            font-weight: 600;
            font-size: 0.9rem;
            min-width: 35px;
            text-align: center;
        }

        .slider-container {
            position: relative;
            width: 100%;
            margin-top: 0.5rem;
        }

        .slider-track {
            width: 100%;
            height: 6px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 10px;
            position: relative;
        }

        .slider-fill {
            height: 100%;
            background: var(--cyber-blue);
            border-radius: 10px;
            width: 0%;
            transition: width 0.3s ease;
        }

        .range-input {
            position: absolute;
            top: -8px;
            left: 0;
            width: 100%;
            height: 20px;
            background: transparent;
            -webkit-appearance: none;
            appearance: none;
            cursor: pointer;
            z-index: 2;
        }

        .range-input::-webkit-slider-thumb {
            -webkit-appearance: none;
            width: 18px;
            height: 18px;
            border-radius: 50%;
            background: var(--cyber-blue);
            cursor: pointer;
            border: 2px solid #000;
            box-shadow: 0 0 10px rgba(0, 245, 255, 0.5);
        }

        .range-input::-moz-range-thumb {
            width: 18px;
            height: 18px;
            border-radius: 50%;
            background: var(--cyber-blue);
            cursor: pointer;
            border: 2px solid #000;
            box-shadow: 0 0 10px rgba(0, 245, 255, 0.5);
        }

        /* Textarea */
        .form-textarea {
            resize: vertical;
            min-height: 120px;
            font-family: 'Roboto', sans-serif;
            line-height: 1.6;
        }

        /* Submit Button */
        .submit-section {
            text-align: center;
            margin-top: 3rem;
        }

        .btn-submit {
            background: transparent;
            border: 2px solid var(--tech-green);
            color: var(--tech-green);
            font-family: 'Orbitron', monospace;
            font-size: 1.2rem;
            font-weight: 700;
            padding: 15px 40px;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.4s ease;
            position: relative;
            overflow: hidden;
        }

        .btn-submit::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: rgba(57, 255, 20, 0.1);
            transition: left 0.5s ease;
            z-index: -1;
        }

        .btn-submit:hover::before {
            left: 0;
        }

        .btn-submit:hover {
            color: #ffffff;
            box-shadow: 0 0 25px rgba(57, 255, 20, 0.5);
            transform: translateY(-2px);
        }

        .btn-submit:disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }

        /* Loading State */
        .loading-spinner {
            display: inline-block;
            width: 16px;
            height: 16px;
            border: 2px solid rgba(255, 255, 255, 0.3);
            border-radius: 50%;
            border-top-color: var(--tech-green);
            animation: spin 1s ease-in-out infinite;
            margin-right: 8px;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        /* Skill Level Indicators */
        .skill-levels {
            display: flex;
            justify-content: space-between;
            margin-top: 0.5rem;
            font-size: 0.8rem;
            color: #888;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .assessment-title {
                font-size: 2rem;
            }
            .form-row {
                grid-template-columns: 1fr;
                gap: 1rem;
            }
            .form-section {
                padding: 1.5rem;
            }
            .btn-submit {
                width: 100%;
                max-width: 350px;
            }
            .checkbox-group, .radio-group {
                grid-template-columns: 1fr;
            }
        }

        /* Animations */
        @keyframes slideInDown {
            from { opacity: 0; transform: translateY(-30px); }
            to { opacity: 1; transform: translateY(0); }
        }
        @keyframes slideInUp {
            from { opacity: 0; transform: translateY(30px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Hide/Show animation */
        .fade-in {
            animation: fadeIn 0.5s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="assessment-container">
            <div class="assessment-header">
                <h1 class="assessment-title">📊 Career Assessment</h1>
                <p class="assessment-subtitle">
                    Help us understand your skills and interests to provide personalized career recommendations.
                </p>
            </div>

            <form action="AssessmentServlet" method="post" id="assessmentForm">
                <div class="form-section">
                    <h3 class="section-title">🔍 Personal Information</h3>
                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">Age</label>
                            <input type="number" name="age" class="form-control"
                                   placeholder="Enter your age" min="16" max="100" required>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Education Level</label>
                            <select name="educationLevel" id="educationLevel" class="form-control form-select" required onchange="showEducationQuestions()">
                                <option value="" disabled selected>Select your education level</option>
                                <option value="8th-10th">School (8th-10th Grade)</option>
                                <option value="11th-12th">High School (11th-12th Grade)</option>
                                <option value="Undergraduate">Undergraduate</option>
                                <option value="Postgraduate">Postgraduate</option>
                            </select>
                        </div>
                    </div>
                </div>

                <div id="school-questions" class="education-questions">
                    <div class="form-section">
                        <h3 class="section-title">📚 School Level Questions</h3>
                        
                        <div class="form-group">
                            <label class="form-label">Favorite Subjects (Select multiple)</label>
                            <div class="checkbox-group">
                                <div class="checkbox-item">
                                    <input type="checkbox" name="favoriteSubjects" value="Mathematics" id="fav-math">
                                    <label for="fav-math">Mathematics</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="favoriteSubjects" value="Science" id="fav-science">
                                    <label for="fav-science">Science (Physics, Chemistry, Biology)</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="favoriteSubjects" value="Social Studies" id="fav-social">
                                    <label for="fav-social">Social Studies (History, Civics, Geography)</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="favoriteSubjects" value="English" id="fav-english">
                                    <label for="fav-english">English / Literature</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="favoriteSubjects" value="Computer Science" id="fav-cs">
                                    <label for="fav-cs">Computer Science</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="favoriteSubjects" value="Art & Drawing" id="fav-art">
                                    <label for="fav-art">Art & Drawing</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="favoriteSubjects" value="Music / Dance" id="fav-music">
                                    <label for="fav-music">Music / Dance</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="favoriteSubjects" value="Sports" id="fav-sports">
                                    <label for="fav-sports">Sports / Physical Education</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Subjects You Find Challenging (Select multiple)</label>
                            <div class="checkbox-group">
                                <div class="checkbox-item">
                                    <input type="checkbox" name="challengingSubjects" value="Mathematics" id="chal-math">
                                    <label for="chal-math">Mathematics</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="challengingSubjects" value="Science" id="chal-science">
                                    <label for="chal-science">Science (Physics, Chemistry, Biology)</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="challengingSubjects" value="Social Studies" id="chal-social">
                                    <label for="chal-social">Social Studies (History, Civics, Geography)</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="challengingSubjects" value="English" id="chal-english">
                                    <label for="chal-english">English / Literature</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="challengingSubjects" value="Computer Science" id="chal-cs">
                                    <label for="chal-cs">Computer Science</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="challengingSubjects" value="Art & Drawing" id="chal-art">
                                    <label for="chal-art">Art & Drawing</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="challengingSubjects" value="Music / Dance" id="chal-music">
                                    <label for="chal-music">Music / Dance</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="challengingSubjects" value="Sports" id="chal-sports">
                                    <label for="chal-sports">Sports / Physical Education</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Learning Preferences</label>
                            <div class="radio-group">
                                <div class="radio-item">
                                    <input type="radio" name="learningPreferences" value="Theoretical" id="learn-theoretical">
                                    <label for="learn-theoretical">Theoretical study (reading, memorizing concepts)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="learningPreferences" value="Practical" id="learn-practical">
                                    <label for="learn-practical">Practical learning (experiments, projects)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="learningPreferences" value="Visual" id="learn-visual">
                                    <label for="learn-visual">Visual learning (diagrams, charts, videos)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="learningPreferences" value="Group" id="learn-group">
                                    <label for="learn-group">Group discussions and teamwork</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Future Stream Interests</label>
                            <div class="radio-group">
                                <div class="radio-item">
                                    <input type="radio" name="futureStream" value="Science" id="stream-science">
                                    <label for="stream-science">Science (Engineering/Medical/Research)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="futureStream" value="Commerce" id="stream-commerce">
                                    <label for="stream-commerce">Commerce (Business, Accounting, Finance)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="futureStream" value="Arts" id="stream-arts">
                                    <label for="stream-arts">Arts/Humanities (Literature, Law, Social Sciences)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="futureStream" value="Vocational" id="stream-vocational">
                                    <label for="stream-vocational">Vocational/Skill-based (IT, Design, Fashion, Hospitality)</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Career Aspirations (Select multiple)</label>
                            <div class="checkbox-group">
                                <div class="checkbox-item">
                                    <input type="checkbox" name="careerAspirations" value="Doctor" id="career-doctor">
                                    <label for="career-doctor">Doctor</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="careerAspirations" value="Engineer" id="career-engineer">
                                    <label for="career-engineer">Engineer</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="careerAspirations" value="Teacher" id="career-teacher">
                                    <label for="career-teacher">Teacher</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="careerAspirations" value="Artist" id="career-artist">
                                    <label for="career-artist">Artist</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="careerAspirations" value="Businessperson" id="career-business">
                                    <label for="career-business">Businessperson</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="careerAspirations" value="Scientist" id="career-scientist">
                                    <label for="career-scientist">Scientist</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="careerAspirations" value="Lawyer" id="career-lawyer">
                                    <label for="career-lawyer">Lawyer</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="careerAspirations" value="Sportsperson" id="career-sports">
                                    <label for="career-sports">Sportsperson</label>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div id="highschool-questions" class="education-questions">
                    <div class="form-section">
                        <h3 class="section-title">🎓 High School Questions</h3>
                        
                        <div class="form-group">
                            <label class="form-label">Current Stream</label>
                            <div class="radio-group">
                                <div class="radio-item">
                                    <input type="radio" name="currentStream" value="Science PCM" id="stream-pcm">
                                    <label for="stream-pcm">Science (Physics, Chemistry, Math)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentStream" value="Science PCB" id="stream-pcb">
                                    <label for="stream-pcb">Science (Biology with/without Math)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentStream" value="Commerce with Math" id="stream-comm-math">
                                    <label for="stream-comm-math">Commerce (with Math)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentStream" value="Commerce without Math" id="stream-comm-no-math">
                                    <label for="stream-comm-no-math">Commerce (without Math)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentStream" value="Arts/Humanities" id="stream-arts-hs">
                                    <label for="stream-arts-hs">Arts/Humanities</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentStream" value="Vocational" id="stream-vocational-hs">
                                    <label for="stream-vocational-hs">Vocational/Polytechnic</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Why did you choose this stream? (Select multiple)</label>
                            <div class="checkbox-group">
                                <div class="checkbox-item">
                                    <input type="checkbox" name="streamChoice" value="Personal Interest" id="choice-interest">
                                    <label for="choice-interest">Personal Interest</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="streamChoice" value="Parents Guidance" id="choice-parents">
                                    <label for="choice-parents">Parents' Guidance</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="streamChoice" value="Friends Influence" id="choice-friends">
                                    <label for="choice-friends">Friends/Peer Influence</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="streamChoice" value="Career Opportunities" id="choice-career">
                                    <label for="choice-career">Career Opportunities</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="streamChoice" value="Random Choice" id="choice-random">
                                    <label for="choice-random">Couldn't decide, random choice</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Career Entrance Exams You Are Considering (Select multiple)</label>
                            <div class="checkbox-group">
                                <div class="checkbox-item">
                                    <input type="checkbox" name="entranceExams" value="JEE" id="exam-jee">
                                    <label for="exam-jee">JEE (Engineering)</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="entranceExams" value="NEET" id="exam-neet">
                                    <label for="exam-neet">NEET (Medical)</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="entranceExams" value="CLAT" id="exam-clat">
                                    <label for="exam-clat">CLAT (Law)</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="entranceExams" value="NIFT" id="exam-nift">
                                    <label for="exam-nift">NIFT (Fashion & Design)</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="entranceExams" value="NID" id="exam-nid">
                                    <label for="exam-nid">NID (Design)</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="entranceExams" value="UPSC" id="exam-upsc">
                                    <label for="exam-upsc">UPSC / Civil Services (later)</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="entranceExams" value="NDA" id="exam-nda">
                                    <label for="exam-nda">NDA / Defense Exams</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="entranceExams" value="International" id="exam-international">
                                    <label for="exam-international">SAT/IELTS/TOEFL (Abroad studies)</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="entranceExams" value="Not decided" id="exam-undecided">
                                    <label for="exam-undecided">Not decided yet</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Preferred Future Path</label>
                            <div class="radio-group">
                                <div class="radio-item">
                                    <input type="radio" name="preferredPath" value="Engineering" id="path-engineering">
                                    <label for="path-engineering">Engineering / Technology</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="preferredPath" value="Medicine" id="path-medicine">
                                    <label for="path-medicine">Medicine & Healthcare</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="preferredPath" value="Law" id="path-law">
                                    <label for="path-law">Law & Public Policy</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="preferredPath" value="Business" id="path-business">
                                    <label for="path-business">Business & Management</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="preferredPath" value="Design" id="path-design">
                                    <label for="path-design">Design / Fashion / Arts</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="preferredPath" value="Social Sciences" id="path-social">
                                    <label for="path-social">Social Sciences / Education</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="preferredPath" value="Government" id="path-government">
                                    <label for="path-government">Government / Civil Services</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">10th Board Percentage</label>
                            <div class="radio-group">
                                <div class="radio-item">
                                    <input type="radio" name="tenthPercentage" value="Below 60%" id="tenth-below60">
                                    <label for="tenth-below60">Below 60%</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="tenthPercentage" value="60-70%" id="tenth-60-70">
                                    <label for="tenth-60-70">60–70%</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="tenthPercentage" value="70-80%" id="tenth-70-80">
                                    <label for="tenth-70-80">70–80%</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="tenthPercentage" value="80-90%" id="tenth-80-90">
                                    <label for="tenth-80-90">80–90%</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="tenthPercentage" value="Above 90%" id="tenth-above90">
                                    <label for="tenth-above90">Above 90%</label>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div id="undergraduate-questions" class="education-questions">
                    <div class="form-section">
                        <h3 class="section-title">🎓 Undergraduate Questions</h3>
                        
                        <div class="form-group">
                            <label class="form-label">Current Degree</label>
                            <div class="radio-group">
                                <div class="radio-item">
                                    <input type="radio" name="currentDegree" value="B.Tech/B.E" id="degree-btech">
                                    <label for="degree-btech">B.Tech / B.E (Engineering)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentDegree" value="Medical" id="degree-medical">
                                    <label for="degree-medical">MBBS / BDS / B.Pharm (Medical)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentDegree" value="B.Sc" id="degree-bsc">
                                    <label for="degree-bsc">B.Sc (Science)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentDegree" value="B.Com/BBA" id="degree-bcom">
                                    <label for="degree-bcom">B.Com / BBA (Commerce/Business)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentDegree" value="BA" id="degree-ba">
                                    <label for="degree-ba">BA (Arts/Humanities)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentDegree" value="Law" id="degree-law">
                                    <label for="degree-law">Law (LLB / Integrated)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentDegree" value="Design" id="degree-design">
                                    <label for="degree-design">Design / Fine Arts</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentDegree" value="Other" id="degree-other">
                                    <label for="degree-other">Other (Polytechnic, Diploma, etc.)</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Specialization (Select multiple)</label>
                            <div class="checkbox-group">
                                <div class="checkbox-item">
                                    <input type="checkbox" name="specialization" value="Computer Science/IT" id="spec-cs">
                                    <label for="spec-cs">Computer Science / IT</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="specialization" value="Mechanical Engineering" id="spec-mechanical">
                                    <label for="spec-mechanical">Mechanical Engineering</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="specialization" value="Electrical/Electronics" id="spec-electrical">
                                    <label for="spec-electrical">Electrical / Electronics</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="specialization" value="Civil Engineering" id="spec-civil">
                                    <label for="spec-civil">Civil Engineering</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="specialization" value="Biotechnology" id="spec-biotech">
                                    <label for="spec-biotech">Biotechnology / Life Sciences</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="specialization" value="Science" id="spec-science">
                                    <label for="spec-science">Chemistry / Physics / Mathematics</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="specialization" value="Finance" id="spec-finance">
                                    <label for="spec-finance">Finance / Accounting</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="specialization" value="Marketing" id="spec-marketing">
                                    <label for="spec-marketing">Marketing / HR / Management</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="specialization" value="Literature" id="spec-literature">
                                    <label for="spec-literature">Literature / Linguistics</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="specialization" value="Psychology" id="spec-psychology">
                                    <label for="spec-psychology">Psychology / Sociology</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="specialization" value="Political Science" id="spec-political">
                                    <label for="spec-political">Political Science / Law</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="specialization" value="Visual Arts" id="spec-arts">
                                    <label for="spec-arts">Visual Arts / Performing Arts</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Current CGPA/Percentage</label>
                            <div class="radio-group">
                                <div class="radio-item">
                                    <input type="radio" name="currentCGPA" value="90% and above" id="cgpa-a1">
                                    <label for="cgpa-a1">90% and above (A1)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentCGPA" value="80-89%" id="cgpa-a2">
                                    <label for="cgpa-a2">80% – 89% (A2)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentCGPA" value="70-79%" id="cgpa-b1">
                                    <label for="cgpa-b1">70% – 79% (B1)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentCGPA" value="60-69%" id="cgpa-b2">
                                    <label for="cgpa-b2">60% – 69% (B2)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentCGPA" value="50-59%" id="cgpa-c1">
                                    <label for="cgpa-c1">50% – 59% (C1)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentCGPA" value="Below 50%" id="cgpa-c2">
                                    <label for="cgpa-c2">Below 50% (C2 and below)</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Skills You Have (Select multiple)</label>
                            <div class="checkbox-group">
                                <div class="checkbox-item">
                                    <input type="checkbox" name="skillsYouHave" value="Programming" id="skill-programming">
                                    <label for="skill-programming">Programming (C, Java, Python, etc.)</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="skillsYouHave" value="Data Analysis" id="skill-data">
                                    <label for="skill-data">Data Analysis / Statistics</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="skillsYouHave" value="Design" id="skill-design">
                                    <label for="skill-design">Design (UI/UX, Graphics, CAD)</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="skillsYouHave" value="Public Speaking" id="skill-speaking">
                                    <label for="skill-speaking">Public Speaking</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="skillsYouHave" value="Writing" id="skill-writing">
                                    <label for="skill-writing">Writing / Blogging</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="skillsYouHave" value="Leadership" id="skill-leadership">
                                    <label for="skill-leadership">Leadership & Team Management</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="skillsYouHave" value="Research" id="skill-research">
                                    <label for="skill-research">Research & Report Writing</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="skillsYouHave" value="Creative Arts" id="skill-creative">
                                    <label for="skill-creative">Creative Arts (music, dance, painting)</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="skillsYouHave" value="Sports" id="skill-sports">
                                    <label for="skill-sports">Sports / Athletics</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Career Path You Prefer</label>
                            <div class="radio-group">
                                <div class="radio-item">
                                    <input type="radio" name="careerPathPreference" value="Corporate Job" id="career-corporate">
                                    <label for="career-corporate">Corporate Job (MNCs, Startups)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="careerPathPreference" value="Government Services" id="career-govt">
                                    <label for="career-govt">Government Services</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="careerPathPreference" value="Higher Studies" id="career-higher">
                                    <label for="career-higher">Higher Studies (MBA, MS, PhD)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="careerPathPreference" value="Research" id="career-research">
                                    <label for="career-research">Research & Development</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="careerPathPreference" value="Entrepreneurship" id="career-startup">
                                    <label for="career-startup">Entrepreneurship / Startups</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="careerPathPreference" value="Creative Industry" id="career-creative">
                                    <label for="career-creative">Creative Industry (Arts, Media, Design)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="careerPathPreference" value="Social Sector" id="career-social">
                                    <label for="career-social">Social Sector / NGOs</label>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div id="postgraduate-questions" class="education-questions">
                    <div class="form-section">
                        <h3 class="section-title">🎓 Postgraduate Questions</h3>
                        
                        <div class="form-group">
                            <label class="form-label">Current Program</label>
                            <div class="radio-group">
                                <div class="radio-item">
                                    <input type="radio" name="currentProgram" value="Masters" id="program-masters">
                                    <label for="program-masters">Masters (M.Tech, MBA, M.Sc, MA, etc.)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentProgram" value="PhD" id="program-phd">
                                    <label for="program-phd">PhD / Doctoral Studies</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="currentProgram" value="Professional Diploma" id="program-diploma">
                                    <label for="program-diploma">Professional Diploma (Law, Medicine, Management, Design)</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Specialization Area (Select multiple)</label>
                            <div class="checkbox-group">
                                <div class="checkbox-item">
                                    <input type="checkbox" name="pgSpecialization" value="Computer Science/AI" id="pg-spec-cs">
                                    <label for="pg-spec-cs">Computer Science / AI / Data Science</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="pgSpecialization" value="Engineering" id="pg-spec-engineering">
                                    <label for="pg-spec-engineering">Mechanical / Electrical / Civil Engineering</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="pgSpecialization" value="Business" id="pg-spec-business">
                                    <label for="pg-spec-business">Business (Finance, HR, Marketing, Strategy)</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="pgSpecialization" value="Medicine" id="pg-spec-medicine">
                                    <label for="pg-spec-medicine">Medicine / Pharmacy / Biotechnology</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="pgSpecialization" value="Literature" id="pg-spec-literature">
                                    <label for="pg-spec-literature">Literature / Philosophy</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="pgSpecialization" value="Law" id="pg-spec-law">
                                    <label for="pg-spec-law">Law / Public Policy</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="pgSpecialization" value="Economics" id="pg-spec-economics">
                                    <label for="pg-spec-economics">Economics / Political Science</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="pgSpecialization" value="Arts" id="pg-spec-arts">
                                    <label for="pg-spec-arts">Arts / Design / Fine Arts</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="pgSpecialization" value="Psychology" id="pg-spec-psychology">
                                    <label for="pg-spec-psychology">Psychology / Education / Social Work</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Research / Career Orientation</label>
                            <div class="radio-group">
                                <div class="radio-item">
                                    <input type="radio" name="researchOrientation" value="Academia" id="orientation-academia">
                                    <label for="orientation-academia">Academia (Teaching, Research, Professorship)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="researchOrientation" value="Corporate" id="orientation-corporate">
                                    <label for="orientation-corporate">Corporate Jobs (Industry, Consulting, MNCs)</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="researchOrientation" value="Government" id="orientation-govt">
                                    <label for="orientation-govt">Government / Policy Making</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="researchOrientation" value="Entrepreneurship" id="orientation-startup">
                                    <label for="orientation-startup">Entrepreneurship / Startups</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="researchOrientation" value="Creative" id="orientation-creative">
                                    <label for="orientation-creative">Creative / Freelance Career</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Future Goals (Select multiple)</label>
                            <div class="checkbox-group">
                                <div class="checkbox-item">
                                    <input type="checkbox" name="futureGoals" value="Publish Research" id="goal-research">
                                    <label for="goal-research">Publish Research Papers</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="futureGoals" value="Work Abroad" id="goal-abroad">
                                    <label for="goal-abroad">Work Abroad</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="futureGoals" value="Civil Services" id="goal-civil">
                                    <label for="goal-civil">Get into Civil Services</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="futureGoals" value="Professor" id="goal-professor">
                                    <label for="goal-professor">Become a Professor</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="futureGoals" value="Start Business" id="goal-business">
                                    <label for="goal-business">Start a Business</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="futureGoals" value="High Salary" id="goal-salary">
                                    <label for="goal-salary">Earn a High Salary Job</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="futureGoals" value="Social Contribution" id="goal-social">
                                    <label for="goal-social">Contribute to Society through NGOs / Policy</label>
                                </div>
                                <div class="checkbox-item">
                                    <input type="checkbox" name="futureGoals" value="Global Organizations" id="goal-global">
                                    <label for="goal-global">Work in Global Organizations (UN, WHO, etc.)</label>
                                </div>
                            </div>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Would you like to pursue a PhD after this?</label>
                            <div class="radio-group">
                                <div class="radio-item">
                                    <input type="radio" name="phdInterest" value="Yes definitely" id="phd-yes">
                                    <label for="phd-yes">Yes, definitely</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="phdInterest" value="Maybe" id="phd-maybe">
                                    <label for="phd-maybe">Maybe, depending on opportunities</label>
                                </div>
                                <div class="radio-item">
                                    <input type="radio" name="phdInterest" value="Not interested" id="phd-no">
                                    <label for="phd-no">Not interested in PhD</label>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="form-section">
                    <h3 class="section-title">⚡ Skills Assessment</h3>
                    <p style="color: #b0b0b0; margin-bottom: 2rem; font-size: 0.9rem;">
                        Rate your skills from 1 (Beginner) to 10 (Expert)
                    </p>

                    <div class="skill-group">
                        <div class="skill-header">
                            <label class="skill-label">Programming Skills</label>
                            <span class="skill-value" id="programmingValue">1</span>
                        </div>
                        <div class="slider-container">
                            <div class="slider-track">
                                <div class="slider-fill" id="programmingFill"></div>
                            </div>
                            <input type="range" name="programmingSkills" class="range-input"
                                   min="1" max="10" value="1"
                                   oninput="updateSkillValue('programming', this.value)" required>
                        </div>
                        <div class="skill-levels">
                            <span>Beginner</span>
                            <span>Intermediate</span>
                            <span>Expert</span>
                        </div>
                    </div>

                    <div class="skill-group">
                        <div class="skill-header">
                            <label class="skill-label">Analytical Skills</label>
                            <span class="skill-value" id="analyticalValue">1</span>
                        </div>
                        <div class="slider-container">
                            <div class="slider-track">
                                <div class="slider-fill" id="analyticalFill"></div>
                            </div>
                            <input type="range" name="analyticalSkills" class="range-input"
                                   min="1" max="10" value="1"
                                   oninput="updateSkillValue('analytical', this.value)" required>
                        </div>
                        <div class="skill-levels">
                            <span>Beginner</span>
                            <span>Intermediate</span>
                            <span>Expert</span>
                        </div>
                    </div>

                    <div class="skill-group">
                        <div class="skill-header">
                            <label class="skill-label">Communication Skills</label>
                            <span class="skill-value" id="communicationValue">1</span>
                        </div>
                        <div class="slider-container">
                            <div class="slider-track">
                                <div class="slider-fill" id="communicationFill"></div>
                            </div>
                            <input type="range" name="communicationSkills" class="range-input"
                                   min="1" max="10" value="1"
                                   oninput="updateSkillValue('communication', this.value)" required>
                        </div>
                        <div class="skill-levels">
                            <span>Beginner</span>
                            <span>Intermediate</span>
                            <span>Expert</span>
                        </div>
                    </div>

                    <div class="skill-group">
                        <div class="skill-header">
                            <label class="skill-label">Creativity Skills</label>
                            <span class="skill-value" id="creativityValue">1</span>
                        </div>
                        <div class="slider-container">
                            <div class="slider-track">
                                <div class="slider-fill" id="creativityFill"></div>
                            </div>
                            <input type="range" name="creativitySkills" class="range-input"
                                   min="1" max="10" value="1"
                                   oninput="updateSkillValue('creativity', this.value)" required>
                        </div>
                        <div class="skill-levels">
                            <span>Beginner</span>
                            <span>Intermediate</span>
                            <span>Expert</span>
                        </div>
                    </div>

                    <div class="skill-group">
                        <div class="skill-header">
                            <label class="skill-label">Leadership Skills</label>
                            <span class="skill-value" id="leadershipValue">1</span>
                        </div>
                        <div class="slider-container">
                            <div class="slider-track">
                                <div class="slider-fill" id="leadershipFill"></div>
                            </div>
                            <input type="range" name="leadershipSkills" class="range-input"
                                   min="1" max="10" value="1"
                                   oninput="updateSkillValue('leadership', this.value)" required>
                        </div>
                        <div class="skill-levels">
                            <span>Beginner</span>
                            <span>Intermediate</span>
                            <span>Expert</span>
                        </div>
                    </div>
                </div>

                <div class="form-section">
                    <h3 class="section-title">🎯 Interests & Passions</h3>
                    <div class="form-group">
                        <label class="form-label">Tell us about your interests</label>
                        <textarea name="interests" class="form-control form-textarea"
                                  placeholder="Describe your interests, hobbies, and what motivates you. For example: technology, problem-solving, helping others, creative projects, etc."
                                  required></textarea>
                    </div>
                </div>

                <div class="submit-section">
                    <button type="submit" class="btn-submit" id="submitBtn">
                        <span id="submitText">🚀 Analyze My Career Path</span>
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Show education-specific questions based on selected education level
        function showEducationQuestions() {
            const educationLevel = document.getElementById('educationLevel').value;
            
            // Hide all education question sections
            const allEducationSections = document.querySelectorAll('.education-questions');
            allEducationSections.forEach(section => {
                section.classList.remove('active', 'fade-in');
            });

            // Show relevant section based on selection
            let targetSectionId = '';
            switch(educationLevel) {
                case '8th-10th':
                    targetSectionId = 'school-questions';
                    break;
                case '11th-12th':
                    targetSectionId = 'highschool-questions';
                    break;
                case 'Undergraduate':
                    targetSectionId = 'undergraduate-questions';
                    break;
                case 'Postgraduate':
                    targetSectionId = 'postgraduate-questions';
                    break;
            }

            if (targetSectionId) {
                const section = document.getElementById(targetSectionId);
                if(section) {
                    section.classList.add('active');
                    // Add fade-in class after a tiny delay to ensure the animation runs
                    setTimeout(() => section.classList.add('fade-in'), 10);
                }
            }
        }

        // Update skill values and slider fill
        function updateSkillValue(skillType, value) {
            const valueElement = document.getElementById(skillType + 'Value');
            const fillElement = document.getElementById(skillType + 'Fill');
            if(valueElement && fillElement) {
                valueElement.textContent = value;
                fillElement.style.width = ((value - 1) / 9 * 100) + '%';
            }
        }

        // Run scripts after the DOM is fully loaded
        document.addEventListener('DOMContentLoaded', function() {
            // Handle form submission loading state
            document.getElementById('assessmentForm').addEventListener('submit', function(e) {
                const submitBtn = document.getElementById('submitBtn');
                const submitText = document.getElementById('submitText');
                submitText.innerHTML = '<span class="loading-spinner"></span>Analyzing...';
                submitBtn.disabled = true;
            });

            // Initialize all sliders to their default value on page load
            const skillInputs = document.querySelectorAll('input[type="range"]');
            skillInputs.forEach(input => {
                const skillType = input.name.replace('Skills', '');
                updateSkillValue(skillType, input.value);
            });
        });
    </script>
</body>
</html>