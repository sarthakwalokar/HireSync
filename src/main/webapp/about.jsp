<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About Us — HireSync</title>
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

    --shadow-sm: 0 1px 3px rgba(15,23,42,0.06);
    --shadow-md: 0 4px 16px rgba(37,99,235,0.10), 0 1px 4px rgba(15,23,42,0.06);
    --shadow-glow: 0 0 0 3px rgba(37,99,235,0.18);

    --transition: 0.22s cubic-bezier(0.4, 0, 0.2, 1);
}

*, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }
html { scroll-behavior: smooth; }

body {
    font-family: 'Inter', 'Segoe UI', Arial, sans-serif;
    background: var(--surface);
    color: var(--text-primary);
    line-height: 1.6;
    overflow-x: hidden;
}

/* ===== KEYFRAMES ===== */
@keyframes navSlide {
    from { opacity: 0; transform: translateY(-100%); }
    to   { opacity: 1; transform: translateY(0); }
}
@keyframes fadeUp {
    from { opacity: 0; transform: translateY(28px); }
    to   { opacity: 1; transform: translateY(0); }
}
@keyframes floatOrb {
    0%, 100% { transform: translateY(0) translateX(0); }
    33%       { transform: translateY(-20px) translateX(14px); }
    66%       { transform: translateY(10px) translateX(-8px); }
}
@keyframes drawLine {
    from { transform: scaleX(0); }
    to   { transform: scaleX(1); }
}
@keyframes pulse {
    0%, 100% { box-shadow: 0 0 0 0 rgba(37,99,235,0.25); }
    50%       { box-shadow: 0 0 0 8px rgba(37,99,235,0); }
}

/* ===== NAVBAR ===== */
.navbar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 2.5rem;
    height: 72px;
    background: rgba(255,255,255,0.92);
    backdrop-filter: blur(14px);
    -webkit-backdrop-filter: blur(14px);
    border-bottom: 1px solid var(--border);
    position: sticky;
    top: 0;
    z-index: 1000;
    animation: navSlide 0.5s ease both;
}

.logo { width: auto; height: 56px; flex-shrink: 0; }
.logo svg { height: 56px; width: auto; display: block; }

.nav-links {
    display: flex;
    align-items: center;
    gap: 6px;
}

.nav-link-item {
    font-size: 13.5px;
    font-weight: 500;
    color: var(--text-secondary);
    text-decoration: none;
    padding: 6px 12px;
    border-radius: var(--radius-sm);
    transition: all var(--transition);
}
.nav-link-item:hover,
.nav-link-item.active {
    color: var(--blue-600);
    background: var(--blue-50);
}

.nav-actions { display: flex; align-items: center; gap: 10px; }

.btn-outline-primary {
    padding: 8px 20px;
    border: 1.5px solid var(--blue-600);
    border-radius: var(--radius-sm);
    color: var(--blue-600);
    font-size: 13.5px;
    font-weight: 500;
    background: transparent;
    text-decoration: none;
    transition: all var(--transition);
}
.btn-outline-primary:hover {
    background: var(--blue-50);
    box-shadow: var(--shadow-glow);
    transform: translateY(-1px);
}

.btn-primary-nav {
    padding: 8px 20px;
    border: 1.5px solid var(--blue-600);
    border-radius: var(--radius-sm);
    color: var(--white);
    font-size: 13.5px;
    font-weight: 600;
    background: var(--blue-600);
    text-decoration: none;
    transition: all var(--transition);
    box-shadow: 0 2px 8px rgba(37,99,235,0.3);
}
.btn-primary-nav:hover {
    background: var(--blue-700);
    transform: translateY(-1px);
    box-shadow: 0 4px 16px rgba(37,99,235,0.4);
}

/* ===== PAGE HERO ===== */
.page-hero {
    position: relative;
    padding: 96px 2rem 80px;
    text-align: center;
    background: linear-gradient(160deg, #E8F0FE 0%, #EFF6FF 45%, var(--surface) 100%);
    overflow: hidden;
}

.page-hero::before {
    content: '';
    position: absolute;
    width: 500px; height: 500px;
    border-radius: 50%;
    background: radial-gradient(circle, rgba(37,99,235,0.11) 0%, transparent 70%);
    top: -100px; right: -100px;
    animation: floatOrb 10s ease-in-out infinite;
    pointer-events: none;
}

.page-hero::after {
    content: '';
    position: absolute;
    width: 360px; height: 360px;
    border-radius: 50%;
    background: radial-gradient(circle, rgba(59,130,246,0.08) 0%, transparent 70%);
    bottom: -60px; left: -60px;
    animation: floatOrb 14s ease-in-out infinite reverse;
    pointer-events: none;
}

.page-hero-inner {
    position: relative;
    z-index: 1;
    max-width: 680px;
    margin: 0 auto;
}

.eyebrow {
    display: inline-block;
    font-size: 11.5px;
    font-weight: 700;
    letter-spacing: 0.1em;
    text-transform: uppercase;
    color: var(--blue-600);
    background: rgba(37,99,235,0.08);
    border: 1px solid rgba(37,99,235,0.18);
    border-radius: 100px;
    padding: 5px 14px;
    margin-bottom: 20px;
    animation: fadeUp 0.6s ease 0.1s both;
}

.page-hero h1 {
    font-size: clamp(2rem, 4.5vw, 3.2rem);
    font-weight: 800;
    color: var(--blue-900);
    letter-spacing: -0.03em;
    line-height: 1.18;
    margin-bottom: 18px;
    animation: fadeUp 0.6s ease 0.2s both;
}

.page-hero h1 .highlight {
    background: linear-gradient(135deg, var(--blue-600), var(--blue-400));
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
}

.page-hero p {
    font-size: 1.05rem;
    color: var(--text-secondary);
    line-height: 1.75;
    animation: fadeUp 0.6s ease 0.32s both;
}

/* ===== SECTION UTILITY ===== */
.section { padding: 88px 2rem; }
.section-inner { max-width: 1100px; margin: 0 auto; }

.section-label {
    font-size: 11.5px;
    font-weight: 700;
    letter-spacing: 0.1em;
    text-transform: uppercase;
    color: var(--blue-600);
    display: block;
    margin-bottom: 10px;
}

.section-title {
    font-size: clamp(1.45rem, 2.8vw, 1.9rem);
    font-weight: 800;
    color: var(--blue-900);
    letter-spacing: -0.025em;
    margin-bottom: 14px;
    line-height: 1.25;
}

.section-body {
    font-size: 15px;
    color: var(--text-secondary);
    line-height: 1.75;
    max-width: 520px;
}

/* ===== MISSION SECTION ===== */
.mission-section {
    background: var(--white);
    border-top: 1px solid var(--border);
    border-bottom: 1px solid var(--border);
}

.mission-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 72px;
    align-items: center;
}

.mission-visual {
    position: relative;
    display: flex;
    align-items: center;
    justify-content: center;
}


.mission-diagram {
    width: 100%;
    max-width: 380px;
    aspect-ratio: 1;
    position: relative;
    display: flex;
    align-items: center;
    justify-content: center;
}

.diag-center {
    width: 88px; height: 88px;
    background: var(--blue-600);
    border-radius: 50%;
    display: flex; align-items: center; justify-content: center;
    box-shadow: 0 0 0 16px rgba(37,99,235,0.1), 0 0 0 32px rgba(37,99,235,0.05);
    z-index: 2;
    position: relative;
    animation: pulse 2.5s ease-in-out infinite;
}

.diag-center svg { width: 40px; height: 40px; }

.diag-node {
    position: absolute;
    width: 64px; height: 64px;
    background: var(--white);
    border: 2px solid var(--blue-100);
    border-radius: 50%;
    display: flex; align-items: center; justify-content: center;
    font-size: 24px;
    box-shadow: var(--shadow-md);
    transition: transform var(--transition);
}
.diag-node:hover { transform: scale(1.1); }

.diag-node.candidate { top: 10%; left: 50%; transform: translateX(-50%); }
.diag-node.recruiter { bottom: 10%; left: 50%; transform: translateX(-50%); }
.diag-node.jobs      { top: 50%; left: 5%;  transform: translateY(-50%); }
.diag-node.match     { top: 50%; right: 5%; transform: translateY(-50%); }

.diag-node .node-label {
    position: absolute;
    bottom: -22px;
    left: 50%;
    transform: translateX(-50%);
    font-size: 10px;
    font-weight: 600;
    color: var(--text-muted);
    white-space: nowrap;
    letter-spacing: 0.04em;
    text-transform: uppercase;
}

/* Connecting lines via SVG overlay */
.diag-lines {
    position: absolute;
    inset: 0;
    pointer-events: none;
}

/* ===== STATS ROW ===== */
.stats-row {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 1px;
    background: var(--border);
    border: 1px solid var(--border);
    border-radius: var(--radius-lg);
    overflow: hidden;
    margin-top: 32px;
}

.stat-cell {
    background: var(--white);
    padding: 28px 20px;
    text-align: center;
}

.stat-cell .num {
    display: block;
    font-size: 2rem;
    font-weight: 800;
    color: var(--blue-600);
    letter-spacing: -0.04em;
    line-height: 1;
}

.stat-cell .lbl {
    display: block;
    font-size: 12px;
    color: var(--text-muted);
    font-weight: 500;
    margin-top: 6px;
    text-transform: uppercase;
    letter-spacing: 0.04em;
}

/* ===== VALUES SECTION ===== */
.values-section { background: var(--surface); }

.values-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 20px;
    margin-top: 48px;
}

.value-card {
    background: var(--white);
    border: 1px solid var(--border);
    border-radius: var(--radius-lg);
    padding: 32px 28px;
    transition: all var(--transition);
    position: relative;
    overflow: hidden;
}

.value-card::after {
    content: '';
    position: absolute;
    bottom: 0; left: 0; right: 0;
    height: 3px;
    background: linear-gradient(90deg, var(--blue-600), var(--blue-400));
    transform: scaleX(0);
    transform-origin: left;
    transition: transform var(--transition);
}

.value-card:hover {
    transform: translateY(-4px);
    box-shadow: var(--shadow-md);
    border-color: var(--blue-100);
}
.value-card:hover::after { transform: scaleX(1); }

.value-icon {
    font-size: 28px;
    margin-bottom: 16px;
    display: block;
}

.value-card h4 {
    font-size: 15px;
    font-weight: 700;
    color: var(--blue-900);
    margin-bottom: 10px;
    letter-spacing: -0.01em;
}

.value-card p {
    font-size: 13.5px;
    color: var(--text-secondary);
    line-height: 1.72;
    margin: 0;
}

/* ===== TEAM SECTION ===== */
.team-section {
    background: var(--white);
    border-top: 1px solid var(--border);
    border-bottom: 1px solid var(--border);
}

.team-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 24px;
    margin-top: 48px;
}

.team-card {
    background: var(--surface);
    border: 1px solid var(--border);
    border-radius: var(--radius-lg);
    padding: 32px 24px;
    text-align: center;
    transition: all var(--transition);
}

.team-card:hover {
    transform: translateY(-4px);
    box-shadow: var(--shadow-md);
    background: var(--white);
    border-color: var(--blue-100);
}

.team-avatar {
    width: 72px; height: 72px;
    border-radius: 50%;
    margin: 0 auto 16px;
    display: flex; align-items: center; justify-content: center;
    font-size: 26px;
    font-weight: 800;
    color: var(--white);
    background: linear-gradient(135deg, var(--blue-600), var(--blue-400));
    box-shadow: 0 4px 14px rgba(37,99,235,0.3);
    letter-spacing: -0.02em;
}

.team-card h4 {
    font-size: 15.5px;
    font-weight: 700;
    color: var(--blue-900);
    margin-bottom: 4px;
    letter-spacing: -0.01em;
}

.team-role {
    font-size: 12px;
    font-weight: 600;
    color: var(--blue-600);
    text-transform: uppercase;
    letter-spacing: 0.06em;
    margin-bottom: 14px;
    display: block;
}

.team-card p {
    font-size: 13px;
    color: var(--text-secondary);
    line-height: 1.7;
    margin: 0;
}

/* ===== STORY TIMELINE ===== */
.story-section { background: var(--surface); }

.timeline {
    position: relative;
    margin-top: 52px;
    padding-left: 32px;
}

.timeline::before {
    content: '';
    position: absolute;
    left: 7px; top: 6px; bottom: 0;
    width: 2px;
    background: linear-gradient(to bottom, var(--blue-600), var(--blue-100));
}

.timeline-item {
    position: relative;
    padding-bottom: 40px;
    transition: opacity var(--transition);
}

.timeline-item:last-child { padding-bottom: 0; }

.timeline-dot {
    position: absolute;
    left: -32px; top: 4px;
    width: 16px; height: 16px;
    border-radius: 50%;
    background: var(--white);
    border: 2px solid var(--blue-600);
    box-shadow: 0 0 0 4px var(--blue-50);
    transition: all var(--transition);
}

.timeline-item:hover .timeline-dot {
    background: var(--blue-600);
    box-shadow: 0 0 0 6px rgba(37,99,235,0.15);
}

.timeline-period {
    font-size: 11px;
    font-weight: 700;
    color: var(--blue-600);
    text-transform: uppercase;
    letter-spacing: 0.08em;
    margin-bottom: 6px;
}

.timeline-item h4 {
    font-size: 15px;
    font-weight: 700;
    color: var(--blue-900);
    margin-bottom: 6px;
    letter-spacing: -0.01em;
}

.timeline-item p {
    font-size: 13.5px;
    color: var(--text-secondary);
    line-height: 1.7;
    max-width: 480px;
}

/* ===== CTA SECTION ===== */
.cta-section {
    background: linear-gradient(135deg, var(--blue-900) 0%, var(--blue-800) 100%);
    padding: 88px 2rem;
    text-align: center;
    position: relative;
    overflow: hidden;
}

.cta-section::before {
    content: '';
    position: absolute;
    width: 500px; height: 500px;
    border-radius: 50%;
    background: radial-gradient(circle, rgba(37,99,235,0.25) 0%, transparent 65%);
    top: -150px; right: -100px;
    pointer-events: none;
}

.cta-inner {
    position: relative;
    z-index: 1;
    max-width: 560px;
    margin: 0 auto;
}

.cta-section h2 {
    font-size: clamp(1.6rem, 3.5vw, 2.2rem);
    font-weight: 800;
    color: var(--white);
    letter-spacing: -0.03em;
    margin-bottom: 14px;
}

.cta-section p {
    font-size: 15px;
    color: rgba(255,255,255,0.65);
    line-height: 1.72;
    margin-bottom: 36px;
}

.cta-actions {
    display: flex;
    gap: 14px;
    justify-content: center;
    flex-wrap: wrap;
}

.btn-white {
    padding: 13px 30px;
    background: var(--white);
    color: var(--blue-700);
    border: none;
    border-radius: var(--radius-sm);
    font-size: 15px;
    font-weight: 700;
    text-decoration: none;
    transition: all var(--transition);
    box-shadow: 0 4px 16px rgba(0,0,0,0.15);
}
.btn-white:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 28px rgba(0,0,0,0.2);
}

.btn-ghost {
    padding: 13px 30px;
    background: rgba(255,255,255,0.08);
    color: rgba(255,255,255,0.9);
    border: 1.5px solid rgba(255,255,255,0.2);
    border-radius: var(--radius-sm);
    font-size: 15px;
    font-weight: 500;
    text-decoration: none;
    transition: all var(--transition);
}
.btn-ghost:hover {
    background: rgba(255,255,255,0.14);
    border-color: rgba(255,255,255,0.35);
    transform: translateY(-2px);
}

/* ===== FOOTER ===== */
footer {
    background: var(--blue-900);
    color: #94A3B8;
    padding: 36px 2rem;
    text-align: center;
    position: relative;
}
footer::before {
    content: '';
    position: absolute;
    top: 0; left: 50%;
    transform: translateX(-50%);
    width: 300px; height: 1px;
    background: linear-gradient(90deg, transparent, rgba(37,99,235,0.5), transparent);
}
footer h5 { color: var(--white); font-size: 16px; font-weight: 700; margin-bottom: 4px; }
footer p  { font-size: 12.5px; color: #64748B; margin-top: 4px; }

/* ===== SCROLL REVEAL ===== */
.reveal {
    opacity: 0;
    transform: translateY(24px);
    transition: opacity 0.55s ease, transform 0.55s ease;
}
.reveal.visible { opacity: 1; transform: none; }
.reveal-delay-1 { transition-delay: 0.1s; }
.reveal-delay-2 { transition-delay: 0.2s; }
.reveal-delay-3 { transition-delay: 0.3s; }
.reveal-delay-4 { transition-delay: 0.4s; }
.reveal-delay-5 { transition-delay: 0.5s; }

/* ===== RESPONSIVE ===== */
@media (max-width: 900px) {
    .mission-grid { grid-template-columns: 1fr; gap: 40px; }
    .mission-visual { display: none; } /* hide diagram on small screens */
    .values-grid  { grid-template-columns: 1fr 1fr; }
    .team-grid    { grid-template-columns: 1fr 1fr; }
    .stats-row    { grid-template-columns: 1fr 1fr; }
}

@media (max-width: 600px) {
    .navbar { padding: 0 1.2rem; }
    .logo, .logo svg { height: 44px; }
    .nav-links { display: none; }

    .page-hero  { padding: 72px 1.2rem 60px; }
    .section    { padding: 60px 1.2rem; }
    .cta-section { padding: 60px 1.2rem; }

    .values-grid  { grid-template-columns: 1fr; }
    .team-grid    { grid-template-columns: 1fr; }
    .stats-row    { grid-template-columns: 1fr 1fr; }
}

@media (prefers-reduced-motion: reduce) {
    *, *::before, *::after {
        animation-duration: 0.01ms !important;
        transition-duration: 0.01ms !important;
    }
    .reveal { opacity: 1; transform: none; }
}
</style>
</head>
<body>

<!-- ===== NAVBAR ===== -->
<nav class="navbar navbar-expand-lg">
    <div class="logo">
        <a href="index.jsp">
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
        </a>
    </div>

    <div class="nav-links">
        <a href="index.jsp" class="nav-link-item">Home</a>
        <a href="#" class="nav-link-item active">About</a>
        <a href="index.jsp#features" class="nav-link-item">Features</a>
    </div>

    <div class="nav-actions">
        <a href="views/authentication/login.jsp" class="btn-outline-primary">Login</a>
        <a href="views/authentication/signup.jsp" class="btn-primary-nav">Get Started</a>
    </div>
</nav>

<!-- ===== PAGE HERO ===== -->
<section class="page-hero">
    <div class="page-hero-inner">
        <span class="eyebrow">Our Story</span>
        <h1>Built to Fix <span class="highlight">Broken Hiring</span></h1>
        <p>
            We started HireSync because hiring was too slow, too opaque, and
            too frustrating — for everyone involved. So we built the platform
            we always wished existed: one that respects candidates' time and
            gives recruiters the clarity they need to move fast and hire right.
        </p>
    </div>
</section>

<!-- ===== MISSION ===== -->
<section class="mission-section section">
    <div class="section-inner">
        <div class="mission-grid">

            <div class="reveal">
                <span class="section-label">Our Mission</span>
                <h2 class="section-title">Make every hire feel like a perfect match</h2>
                <p class="section-body">
                    Hiring shouldn't feel like luck. We believe every great candidate
                    deserves to be seen, and every team deserves to find the person
                    who'll thrive with them — not just the first person who checks
                    enough boxes.
                </p>
                <p class="section-body" style="margin-top: 16px;">
                    HireSync is built on the idea that structured data, smart
                    workflows, and human judgment together produce better outcomes
                    than any one of them alone. We handle the coordination so you
                    can focus on the conversation.
                </p>

                <div class="stats-row reveal reveal-delay-2" style="margin-top: 36px;">
                    <div class="stat-cell">
                        <span class="num">3x</span>
                        <span class="lbl">Faster Hiring</span>
                    </div>
                    <div class="stat-cell">
                        <span class="num">98%</span>
                        <span class="lbl">Match Rate</span>
                    </div>
                    <div class="stat-cell">
                        <span class="num">10k+</span>
                        <span class="lbl">Candidates</span>
                    </div>
                    <div class="stat-cell">
                        <span class="num">500+</span>
                        <span class="lbl">Companies</span>
                    </div>
                </div>
            </div>

            <!-- Signature: animated connection diagram -->
            <div class="mission-visual reveal reveal-delay-2">
                <div class="mission-diagram">
                    <!-- SVG connecting lines -->
                    <svg class="diag-lines" viewBox="0 0 380 380" xmlns="http://www.w3.org/2000/svg">
                        <!-- center to top (candidate) -->
                        <line x1="190" y1="190" x2="190" y2="64"
                              stroke="#DBEAFE" stroke-width="1.5" stroke-dasharray="4 4"/>
                        <!-- center to bottom (recruiter) -->
                        <line x1="190" y1="190" x2="190" y2="316"
                              stroke="#DBEAFE" stroke-width="1.5" stroke-dasharray="4 4"/>
                        <!-- center to left (jobs) -->
                        <line x1="190" y1="190" x2="51" y2="190"
                              stroke="#DBEAFE" stroke-width="1.5" stroke-dasharray="4 4"/>
                        <!-- center to right (match) -->
                        <line x1="190" y1="190" x2="329" y2="190"
                              stroke="#DBEAFE" stroke-width="1.5" stroke-dasharray="4 4"/>
                    </svg>

                    <div class="diag-center">
                        <svg viewBox="0 0 40 40" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <path d="M10 8V32M22 8V32M10 20H22" stroke="white" stroke-width="3" stroke-linecap="round"/>
                            <path d="M14 25L19 30L30 14" stroke="#22C55E" stroke-width="2.5" fill="none"
                                  stroke-linecap="round" stroke-linejoin="round"/>
                        </svg>
                    </div>

                    <div class="diag-node candidate">
                        <i class="bi bi-person"></i>
                        <span class="node-label">Candidate</span>
                    </div>
                    <div class="diag-node recruiter">
                        <i class="bi bi-building"></i>
                        <span class="node-label">Recruiter</span>
                    </div>
                    <div class="diag-node jobs">
                        <i class="bi bi-briefcase"></i>
                        <span class="node-label">Jobs</span>
                    </div>
                    <div class="diag-node match">
                        <i class="bi bi-check-circle"></i>
                        <span class="node-label">Match</span>
                    </div>
                </div>
            </div>

        </div>
    </div>
</section>


<section class="values-section section">
    <div class="section-inner">
        <div class="reveal">
            <span class="section-label">What We Stand For</span>
            <h2 class="section-title">Principles that shape every decision</h2>
        </div>

        <div class="values-grid">
            <div class="value-card reveal reveal-delay-1">
                <span class="value-icon"><i class="bi bi-bullseye"></i></span>
                <h4>Precision Over Volume</h4>
                <p>We don't believe in spray-and-pray recruiting. Every feature we build is designed to help you find the right person, not just more people.</p>
            </div>
            <div class="value-card reveal reveal-delay-2">
                <span class="value-icon"><i class="bi bi-search"></i></span>
                <h4>Radical Transparency</h4>
                <p>Candidates deserve to know where they stand. Recruiters deserve honest signals. We build tools that surface truth, not noise.</p>
            </div>
            <div class="value-card reveal reveal-delay-3">
                <span class="value-icon"><i class="bi bi-lightning-charge"></i></span>
                <h4>Speed Without Sacrifice</h4>
                <p>Faster hiring shouldn't mean worse hiring. We automate the slow parts — coordination, tracking, scheduling — so you can invest time in decisions that matter.</p>
            </div>
            <div class="value-card reveal reveal-delay-1">
                <span class="value-icon"><i class="bi bi-people"></i></span>
                <h4>Candidate-First Design</h4>
                <p>A platform that's frustrating for candidates will never attract great ones. We design every applicant touchpoint with the same care as the recruiter dashboard.</p>
            </div>
            <div class="value-card reveal reveal-delay-2">
                <span class="value-icon"><i class="bi bi-diagram-3"></i></span>
                <h4>Structure as a Feature</h4>
                <p>Inconsistent processes produce inconsistent hires. HireSync brings structure to every stage — not to slow you down, but to make your decisions defensible and repeatable.</p>
            </div>
            <div class="value-card reveal reveal-delay-3">
                <span class="value-icon"><i class="bi bi-graph-up-arrow"></i></span>
                <h4>Built to Grow With You</h4>
                <p>Whether you're filling your first role or your five-hundredth, HireSync scales with you — no migrations, no re-training, no platform changes mid-growth.</p>
            </div>
        </div>
    </div>
</section>

<!-- ===== TEAM ===== -->
<section class="team-section section">
    <div class="section-inner">
        <div class="reveal" style="text-align: center; margin-bottom: 0;">
            <span class="section-label">The Team</span>
            <h2 class="section-title" style="max-width: 100%; text-align: center;">People behind the platform</h2>
            <p style="font-size: 15px; color: var(--text-secondary); margin: 0 auto; max-width: 460px; text-align: center;">
                A small team with a sharp focus: make hiring work better for everyone involved.
            </p>
        </div>

        <div class="team-grid">
            <div class="team-card reveal reveal-delay-1">
                <div class="team-avatar">S</div>
                <h4>Sarthak</h4>
                <span class="team-role">Founder & Lead Developer</span>
                <p>Built HireSync from the ground up on a Java / JSP / MySQL stack, with a focus on clean architecture and real hiring problems.</p>
            </div>
            <div class="team-card reveal reveal-delay-2">
                <div class="team-avatar" style="background: linear-gradient(135deg, #0F172A, #1D4ED8);">D</div>
                <h4>Design Lead</h4>
                <span class="team-role">UI / UX</span>
                <p>Responsible for every pixel of the candidate and recruiter experience — from first impression to offer letter.</p>
            </div>
            <div class="team-card reveal reveal-delay-3">
                <div class="team-avatar" style="background: linear-gradient(135deg, #1D51C8, #22C55E);">P</div>
                <h4>Product Lead</h4>
                <span class="team-role">Strategy & Research</span>
                <p>Keeps the team grounded in what real recruiters and candidates actually need — not what sounds good in a deck.</p>
            </div>
        </div>
    </div>
</section>

<!-- ===== STORY / TIMELINE ===== -->
<section class="story-section section">
    <div class="section-inner">
        <div class="reveal">
            <span class="section-label">How We Got Here</span>
            <h2 class="section-title">The HireSync timeline</h2>
        </div>

        <div class="timeline">

            <div class="timeline-item reveal reveal-delay-1">
                <div class="timeline-dot"></div>
                <div class="timeline-period">2024 — Semester 3</div>
                <h4>The idea</h4>
                <p>After building a Library Management System and an Internship Placement Tracker, the gaps in how colleges managed placements became obvious. HireSync started as a solution to a real problem we lived every semester.</p>
            </div>

            <div class="timeline-item reveal reveal-delay-2">
                <div class="timeline-dot"></div>
                <div class="timeline-period">Early 2025</div>
                <h4>Database & backend foundation</h4>
                <p>Schema design locked. JDBC connections, Servlet routing, and core CRUD operations built out across candidate and recruiter flows. Backend-first, always.</p>
            </div>

            <div class="timeline-item reveal reveal-delay-3">
                <div class="timeline-dot"></div>
                <div class="timeline-period">Mid 2025</div>
                <h4>Candidate dashboard shipped</h4>
                <p>The first real UI — a structured candidate portal for profile management, resume upload, and job applications — went live for internal testing.</p>
            </div>

            <div class="timeline-item reveal reveal-delay-4">
                <div class="timeline-dot"></div>
                <div class="timeline-period">2026 — Now</div>
                <h4>Public launch & recruiter features</h4>
                <p>Job postings, candidate ranking, interview scheduling, and analytics go live. HireSync is now a full-stack hiring platform ready for real teams.</p>
            </div>

        </div>
    </div>
</section>

<!-- ===== CTA ===== -->
<section class="cta-section">
    <div class="cta-inner reveal">
        <h2>Ready to hire smarter?</h2>
        <p>
            Join the teams and candidates already using HireSync to cut through
            the noise and make hiring feel the way it should.
        </p>
        <div class="cta-actions">
            <a href="views/authentication/signup.jsp" class="btn-white">Create a Free Account</a>
            <a href="index.jsp#features" class="btn-ghost">See All Features</a>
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
    }, { threshold: 0.1 });
    els.forEach(el => io.observe(el));
})();
</script>

</body>
</html>
