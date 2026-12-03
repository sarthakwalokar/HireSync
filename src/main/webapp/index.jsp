<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>HireSync - Smart Hiring Platform</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

<style>

:root {
    --blue-900: #0F172A;
    --blue-800: #1E3A5F;
    --blue-700: #1D4ED8;
    --blue-600: #2563EB;
    --blue-500: #3B82F6;
    --blue-400: #60A5FA;
    --blue-100: #DBEAFE;
    --blue-50:  #EFF6FF;
    --surface:  #F8FAFF;
    --white:    #FFFFFF;
    --text-primary:   #0F172A;
    --text-secondary: #475569;
    --text-muted:     #94A3B8;
    --border:         #E2E8F0;
    --green-accent:   #22C55E;

    --radius-sm: 8px;
    --radius-md: 12px;
    --radius-lg: 16px;

    --shadow-sm: 0 1px 3px rgba(15,23,42,0.06), 0 1px 2px rgba(15,23,42,0.04);
    --shadow-md: 0 4px 16px rgba(37,99,235,0.10), 0 1px 4px rgba(15,23,42,0.06);
    --shadow-glow: 0 0 0 3px rgba(37,99,235,0.18);

    --transition: 0.22s cubic-bezier(0.4, 0, 0.2, 1);
}

*, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }
html { scroll-behavior: smooth; }

body {
    font-family: 'Inter', 'Segoe UI', Arial, sans-serif;
    background-color: var(--surface);
    color: var(--text-primary);
    line-height: 1.6;
    overflow-x: hidden;
}

/* ===== KEYFRAMES ===== */
@keyframes fadeUp {
    from { opacity: 0; transform: translateY(28px); }
    to   { opacity: 1; transform: translateY(0); }
}
@keyframes fadeIn {
    from { opacity: 0; }
    to   { opacity: 1; }
}
@keyframes pulseBlue {
    0%, 100% { opacity: 0.35; transform: scale(1); }
    50%       { opacity: 0.55; transform: scale(1.08); }
}
@keyframes floatOrb {
    0%, 100% { transform: translateY(0px) translateX(0px); }
    33%       { transform: translateY(-22px) translateX(12px); }
    66%       { transform: translateY(10px) translateX(-8px); }
}
@keyframes navSlide {
    from { opacity: 0; transform: translateY(-100%); }
    to   { opacity: 1; transform: translateY(0); }
}

/* ===== NAVBAR ===== */
.navbar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 2.5rem;
    height: 90px;
    background: rgba(255, 255, 255, 0.92);
    backdrop-filter: blur(14px);
    -webkit-backdrop-filter: blur(14px);
    border-bottom: 1px solid var(--border);
    position: sticky;
    top: 0;
    z-index: 1000;
    animation: navSlide 0.5s ease both;
}

.logo { width: auto; height: 80px; flex-shrink: 0; }
.logo svg { height: 80px; width: auto; display: block; }

/* ===== NAV LINKS (new) ===== */
.nav-links {
    display: flex;
    align-items: center;
    gap: 4px;
}

.nav-link-item {
    font-size: 13.5px;
    font-weight: 500;
    color: var(--text-secondary);
    text-decoration: none;
    padding: 6px 14px;
    border-radius: var(--radius-sm);
    transition: all var(--transition);
    letter-spacing: 0.01em;
}

.nav-link-item:hover {
    color: var(--blue-600);
    background: var(--blue-50);
}

.nav-link-item.active {
    color: var(--blue-600);
    background: var(--blue-50);
    font-weight: 600;
}

.navbar .nav-actions {
    display: flex;
    align-items: center;
    gap: 10px;
}

.navbar .btn-outline-primary {
    padding: 8px 20px;
    border: 1.5px solid var(--blue-600);
    border-radius: var(--radius-sm);
    color: var(--blue-600);
    font-size: 13.5px;
    font-weight: 500;
    background: transparent;
    text-decoration: none;
    transition: all var(--transition);
    letter-spacing: 0.01em;
}
.navbar .btn-outline-primary:hover {
    background: var(--blue-50);
    box-shadow: var(--shadow-glow);
    transform: translateY(-1px);
}

.navbar .btn-primary {
    padding: 8px 20px;
    border: 1.5px solid var(--blue-600);
    border-radius: var(--radius-sm);
    color: var(--white);
    font-size: 13.5px;
    font-weight: 600;
    background: var(--blue-600);
    text-decoration: none;
    transition: all var(--transition);
    letter-spacing: 0.01em;
    box-shadow: 0 2px 8px rgba(37,99,235,0.3);
}
.navbar .btn-primary:hover {
    background: var(--blue-700);
    border-color: var(--blue-700);
    transform: translateY(-1px);
    box-shadow: 0 4px 16px rgba(37,99,235,0.4);
}

/* ===== HERO ===== */
.hero {
    position: relative;
    min-height: 82vh;
    display: flex;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 100px 2rem 80px;
    overflow: hidden;
    background: linear-gradient(160deg, #E8F0FE 0%, #EFF6FF 40%, var(--surface) 100%);
}

.hero::before, .hero::after {
    content: '';
    position: absolute;
    border-radius: 50%;
    pointer-events: none;
    z-index: 0;
}
.hero::before {
    width: 560px; height: 560px;
    background: radial-gradient(circle, rgba(37,99,235,0.13) 0%, transparent 70%);
    top: -80px; right: -120px;
    animation: floatOrb 9s ease-in-out infinite;
}
.hero::after {
    width: 400px; height: 400px;
    background: radial-gradient(circle, rgba(59,130,246,0.10) 0%, transparent 70%);
    bottom: -60px; left: -80px;
    animation: floatOrb 12s ease-in-out infinite reverse;
}

.hero .container { position: relative; z-index: 1; }

.hero-badge {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    background: rgba(37,99,235,0.08);
    border: 1px solid rgba(37,99,235,0.2);
    border-radius: 100px;
    padding: 5px 14px;
    font-size: 12.5px;
    font-weight: 600;
    color: var(--blue-600);
    letter-spacing: 0.04em;
    text-transform: uppercase;
    margin-bottom: 22px;
    animation: fadeIn 0.7s ease 0.1s both;
}
.hero-badge::before {
    content: '';
    width: 7px; height: 7px;
    border-radius: 50%;
    background: var(--green-accent);
    box-shadow: 0 0 0 3px rgba(34,197,94,0.25);
    animation: pulseBlue 2s ease-in-out infinite;
}

.hero h1 {
    font-size: clamp(2.2rem, 5vw, 3.6rem);
    font-weight: 800;
    color: var(--blue-900);
    line-height: 1.18;
    letter-spacing: -0.03em;
    margin-bottom: 20px;
    animation: fadeUp 0.7s ease 0.2s both;
}
.hero h1 .highlight {
    background: linear-gradient(135deg, var(--blue-600) 0%, var(--blue-400) 100%);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
}

.hero p {
    font-size: 1.08rem;
    color: var(--text-secondary);
    max-width: 560px;
    margin: 0 auto 36px;
    line-height: 1.75;
    font-weight: 400;
    animation: fadeUp 0.7s ease 0.35s both;
}

.hero-actions {
    display: flex;
    gap: 14px;
    justify-content: center;
    flex-wrap: wrap;
    animation: fadeUp 0.7s ease 0.5s both;
}

.hero .btn-primary {
    padding: 13px 30px;
    background: var(--blue-600);
    color: var(--white);
    border: none;
    border-radius: var(--radius-sm);
    font-size: 15px;
    font-weight: 600;
    text-decoration: none;
    transition: all var(--transition);
    box-shadow: 0 4px 16px rgba(37,99,235,0.35);
    letter-spacing: 0.01em;
}
.hero .btn-primary:hover {
    background: var(--blue-700);
    transform: translateY(-2px);
    box-shadow: 0 8px 28px rgba(37,99,235,0.45);
}

.hero .btn-outline-secondary {
    padding: 13px 30px;
    background: var(--white);
    color: var(--text-primary);
    border: 1.5px solid var(--border);
    border-radius: var(--radius-sm);
    font-size: 15px;
    font-weight: 500;
    text-decoration: none;
    transition: all var(--transition);
}
.hero .btn-outline-secondary:hover {
    border-color: var(--blue-600);
    color: var(--blue-600);
    transform: translateY(-2px);
    box-shadow: var(--shadow-md);
}

.hero-stats {
    display: flex;
    justify-content: center;
    gap: 48px;
    margin-top: 60px;
    padding-top: 40px;
    border-top: 1px solid rgba(37,99,235,0.1);
    animation: fadeUp 0.7s ease 0.65s both;
    flex-wrap: wrap;
}
.hero-stat { text-align: center; }
.hero-stat .stat-num {
    display: block;
    font-size: 1.8rem;
    font-weight: 800;
    color: var(--blue-600);
    letter-spacing: -0.03em;
    line-height: 1;
}
.hero-stat .stat-label {
    display: block;
    font-size: 12px;
    color: var(--text-muted);
    font-weight: 500;
    margin-top: 4px;
    letter-spacing: 0.02em;
    text-transform: uppercase;
}

/* ===== SECTION WRAPPER ===== */
.section-block {
    max-width: 1140px;
    margin: 0 auto;
    padding: 90px 2rem;
}

.section-header {
    text-align: center;
    margin-bottom: 56px;
}
.section-eyebrow {
    display: inline-block;
    font-size: 11.5px;
    font-weight: 700;
    letter-spacing: 0.1em;
    text-transform: uppercase;
    color: var(--blue-600);
    margin-bottom: 10px;
}
.section-header h2 {
    font-size: clamp(1.5rem, 3vw, 2rem);
    font-weight: 800;
    color: var(--blue-900);
    letter-spacing: -0.025em;
    margin-bottom: 12px;
}
.section-header p {
    font-size: 15px;
    color: var(--text-secondary);
    max-width: 480px;
    margin: 0 auto;
    line-height: 1.7;
}

/* ===== FEATURES ===== */
#features {
    background: var(--white);
    border-top: 1px solid var(--border);
    border-bottom: 1px solid var(--border);
}
.features-inner {
    max-width: 1140px;
    margin: 0 auto;
    padding: 90px 2rem;
}

.feature-card {
    background: var(--white);
    border: 1px solid var(--border);
    border-radius: var(--radius-lg);
    padding: 32px 28px;
    height: 100%;
    position: relative;
    transition: all var(--transition);
    overflow: hidden;
}
.feature-card::before {
    content: '';
    position: absolute;
    top: 0; left: 0; right: 0;
    height: 3px;
    background: linear-gradient(90deg, var(--blue-600), var(--blue-400));
    transform: scaleX(0);
    transform-origin: left;
    transition: transform var(--transition);
    border-radius: var(--radius-lg) var(--radius-lg) 0 0;
}
.feature-card:hover { transform: translateY(-5px); box-shadow: var(--shadow-md); border-color: var(--blue-100); }
.feature-card:hover::before { transform: scaleX(1); }

.feature-icon {
    width: 44px; height: 44px;
    background: var(--blue-50);
    border-radius: 10px;
    display: flex; align-items: center; justify-content: center;
    margin-bottom: 18px;
    font-size: 20px;
    transition: background var(--transition);
}
.feature-card:hover .feature-icon { background: var(--blue-100); }

.feature-card h4 {
    font-size: 15.5px;
    font-weight: 700;
    color: var(--blue-900);
    margin-bottom: 10px;
    letter-spacing: -0.01em;
}
.feature-card p {
    font-size: 13.5px;
    color: var(--text-secondary);
    line-height: 1.75;
    margin: 0;
}

/* ===== HOW IT WORKS ===== */
.how-it-works { background: var(--surface); }

.hiw-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 24px;
    max-width: 1140px;
    margin: 0 auto;
    padding: 0 2rem 90px;
}

.hiw-card {
    background: var(--white);
    border: 1px solid var(--border);
    border-radius: var(--radius-lg);
    padding: 36px 32px;
    transition: all var(--transition);
}
.hiw-card:hover { box-shadow: var(--shadow-md); border-color: var(--blue-100); }

.hiw-card-badge {
    display: inline-block;
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 0.08em;
    text-transform: uppercase;
    color: var(--blue-600);
    background: var(--blue-50);
    border-radius: 6px;
    padding: 4px 10px;
    margin-bottom: 18px;
}
.hiw-card h3 {
    font-size: 17px;
    font-weight: 700;
    color: var(--blue-900);
    margin-bottom: 20px;
    letter-spacing: -0.01em;
}
.hiw-card ul { list-style: none; padding: 0; margin: 0; }
.hiw-card ul li {
    font-size: 13.5px;
    color: var(--text-secondary);
    padding: 11px 0 11px 26px;
    border-bottom: 1px solid var(--border);
    position: relative;
    transition: color var(--transition);
    line-height: 1.5;
}
.hiw-card ul li:last-child { border-bottom: none; }
.hiw-card ul li::before {
    content: '';
    width: 7px; height: 7px;
    border-radius: 50%;
    background: var(--blue-500);
    position: absolute;
    left: 3px; top: 50%;
    transform: translateY(-50%);
    transition: background var(--transition), box-shadow var(--transition);
}
.hiw-card:hover ul li::before {
    background: var(--blue-600);
    box-shadow: 0 0 0 3px rgba(37,99,235,0.15);
}

/* ===== SCROLL REVEAL ===== */
.reveal {
    opacity: 0;
    transform: translateY(24px);
    transition: opacity 0.6s ease, transform 0.6s ease;
}
.reveal.visible { opacity: 1; transform: none; }
.reveal-delay-1 { transition-delay: 0.1s; }
.reveal-delay-2 { transition-delay: 0.2s; }
.reveal-delay-3 { transition-delay: 0.3s; }
.reveal-delay-4 { transition-delay: 0.4s; }
.reveal-delay-5 { transition-delay: 0.5s; }

/* ===== FOOTER ===== */
footer {
    background: var(--blue-900);
    color: #94A3B8;
    padding: 36px 2rem;
    text-align: center;
    position: relative;
    overflow: hidden;
}
footer::before {
    content: '';
    position: absolute;
    top: 0; left: 50%;
    transform: translateX(-50%);
    width: 300px; height: 1px;
    background: linear-gradient(90deg, transparent, rgba(37,99,235,0.5), transparent);
}
footer h5 { color: var(--white); font-size: 16px; font-weight: 700; margin-bottom: 4px; letter-spacing: -0.01em; }
footer p  { font-size: 12.5px; margin-top: 4px; color: #64748B; }

/* ===== RESPONSIVE ===== */
@media (max-width: 768px) {
    .navbar { padding: 0 1.2rem; height: 64px; }
    .logo, .logo svg { height: 44px; }
    .nav-links { display: none; }
    .hero { padding: 80px 1.2rem 60px; min-height: unset; }
    .hero h1 { font-size: 2rem; }
    .hero-stats { gap: 28px; }
    .section-block, .features-inner { padding: 60px 1.2rem; }
    .hiw-grid { grid-template-columns: 1fr; padding: 0 1.2rem 60px; }
}

@media (prefers-reduced-motion: reduce) {
    *, *::before, *::after { animation-duration: 0.01ms !important; transition-duration: 0.01ms !important; }
    .reveal { opacity: 1; transform: none; }
}
</style>

</head>
<body>

<!-- ===== NAVBAR ===== -->
<nav class="navbar navbar-expand-lg">
    <div class="logo">
        <svg viewBox="0 0 400 120" xmlns="http://www.w3.org/2000/svg">
            <circle cx="60" cy="60" r="40" fill="#2563EB"/>
            <path d="M45 35V85M75 35V85M45 60H75"
                  stroke="white" stroke-width="6" stroke-linecap="round"/>
            <path d="M50 68L60 78L80 48"
                  stroke="#22C55E" stroke-width="5" fill="none"
                  stroke-linecap="round" stroke-linejoin="round"/>
            <text x="120" y="68"
                  font-family="Inter, Segoe UI, Arial, sans-serif"
                  font-size="36" font-weight="800" fill="#111827">
                Hire<tspan fill="#2563EB">Sync</tspan>
            </text>
            <text x="122" y="92"
                  font-family="Inter, Segoe UI, Arial, sans-serif"
                  font-size="12" fill="#6B7280" letter-spacing="2">
                SMART HIRING PLATFORM
            </text>
        </svg>
    </div>

    <!-- Centre nav links -->
    <div class="nav-links">
        <a href="#features" class="nav-link-item">Features</a>
        <a href="#how-it-works" class="nav-link-item">How It Works</a>
        <a href="about.jsp" class="nav-link-item">About Us</a>
    </div>

    <div class="nav-actions">
        <a href="views/authentication/login.jsp" class="btn-outline-primary">Login</a>
        <a href="views/authentication/signup.jsp" class="btn-primary">Get Started</a>
    </div>
</nav>

<!-- ===== HERO ===== -->
<section class="hero">
    <div class="container">

        <div class="hero-badge">Now Live — Built for Modern Teams</div>

        <h1>
            Hire Smarter.<br>
            <span class="highlight">Close Roles Faster.</span>
        </h1>

        <p class="mt-3">
            HireSync connects recruiters with top-tier candidates through
            intelligent matching, structured workflows, and real-time
            collaboration — so you spend less time sourcing and more time
            building great teams.
        </p>

        <div class="hero-actions mt-4">
            <a href="views/authentication/signup.jsp" class="btn-primary btn-lg">Start for Free</a>
            <a href="#features" class="btn-outline-secondary btn-lg">See How It Works</a>
        </div>

        <div class="hero-stats">
            <div class="hero-stat">
                <span class="stat-num">3x</span>
                <span class="stat-label">Faster Hiring</span>
            </div>
            <div class="hero-stat">
                <span class="stat-num">98%</span>
                <span class="stat-label">Match Accuracy</span>
            </div>
            <div class="hero-stat">
                <span class="stat-num">10k+</span>
                <span class="stat-label">Active Candidates</span>
            </div>
            <div class="hero-stat">
                <span class="stat-num">500+</span>
                <span class="stat-label">Companies Hired</span>
            </div>
        </div>

    </div>
</section>

<!-- ===== FEATURES ===== -->
<section id="features">
    <div class="features-inner">

        <div class="section-header reveal">
            <span class="section-eyebrow">Platform Features</span>
            <h2>Everything Your Hiring Team Needs</h2>
            <p>From posting to placement — one unified platform handles the entire recruitment lifecycle.</p>
        </div>

        <div class="row g-4">

            <div class="col-md-4 reveal reveal-delay-1">
                <div class="feature-card">
                    <div class="feature-icon"><i class="bi bi-file-earmark-text"></i></div>
                    <h4>Resume Management</h4>
                    <p>Centralize every resume in one place. Upload, search, and organize applicant profiles with instant filtering by skill, experience, or location.</p>
                </div>
            </div>

            <div class="col-md-4 reveal reveal-delay-2">
                <div class="feature-card">
                    <div class="feature-icon"><i class="bi bi-briefcase"></i></div>
                    <h4>Job Posting</h4>
                    <p>Create detailed job listings in minutes. Set requirements, define workflows, and reach qualified candidates the moment you publish.</p>
                </div>
            </div>

            <div class="col-md-4 reveal reveal-delay-3">
                <div class="feature-card">
                    <div class="feature-icon"><i class="bi bi-award"></i></div>
                    <h4>Candidate Ranking</h4>
                    <p>Automatically score and rank applicants against your job criteria — so your shortlist surfaces the best fits, not just the first to apply.</p>
                </div>
            </div>

            <div class="col-md-4 reveal reveal-delay-1">
                <div class="feature-card">
                    <div class="feature-icon"><i class="bi bi-calendar-event"></i></div>
                    <h4>Interview Scheduling</h4>
                    <p>Eliminate scheduling back-and-forth. Coordinate interviews across time zones with a built-in calendar and automated confirmations.</p>
                </div>
            </div>

            <div class="col-md-4 reveal reveal-delay-2">
                <div class="feature-card">
                    <div class="feature-icon"><i class="bi bi-bell"></i></div>
                    <h4>Smart Notifications</h4>
                    <p>Keep candidates and recruiters in sync with real-time alerts on application status, interview updates, and hiring decisions.</p>
                </div>
            </div>

            <div class="col-md-4 reveal reveal-delay-3">
                <div class="feature-card">
                    <div class="feature-icon"><i class="bi bi-bar-chart-line"></i></div>
                    <h4>Analytics Dashboard</h4>
                    <p>Track time-to-hire, funnel drop-offs, and sourcing performance with clear, actionable metrics that help you refine every cycle.</p>
                </div>
            </div>

        </div>
    </div>
</section>

<!-- ===== HOW IT WORKS ===== -->
<section id="how-it-works" class="how-it-works">
    <div class="section-block section-header reveal">
        <span class="section-eyebrow">How It Works</span>
        <h2>Up and Running in Minutes</h2>
        <p>Whether you're a job seeker or a recruiter, HireSync gets you to your goal without the setup overhead.</p>
    </div>

    <div class="hiw-grid">

        <div class="hiw-card reveal reveal-delay-1">
            <span class="hiw-card-badge">For Candidates</span>
            <h3>Land the right role</h3>
            <ul>
                <li>Build a rich profile that showcases your skills and experience</li>
                <li>Upload your resume and let the system surface you to matching recruiters</li>
                <li>Browse and apply to curated job listings in one click</li>
                <li>Track every application's status in real time, no chasing required</li>
            </ul>
        </div>

        <div class="hiw-card reveal reveal-delay-2">
            <span class="hiw-card-badge">For Recruiters</span>
            <h3>Build your team faster</h3>
            <ul>
                <li>Create a verified company account and configure your hiring workflow</li>
                <li>Post jobs with detailed requirements and reach active talent instantly</li>
                <li>Review ranked candidate lists and collaborate with your team</li>
                <li>Schedule interviews and extend offers — all within HireSync</li>
            </ul>
        </div>

    </div>
</section>

<!-- ===== FOOTER ===== -->
<footer>
    <h5>HireSync</h5>
    <p>Smart Hiring &amp; Interview Platform</p>
    <p>© 2026 All Rights Reserved</p>
</footer>

<script>
(function () {
    const els = document.querySelectorAll('.reveal');
    const io = new IntersectionObserver((entries) => {
        entries.forEach(e => {
            if (e.isIntersecting) {
                e.target.classList.add('visible');
                io.unobserve(e.target);
            }
        });
    }, { threshold: 0.12 });
    els.forEach(el => io.observe(el));
})();
</script>

</body>
</html>
