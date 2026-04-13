<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String submitted = request.getParameter("submitted");
    String error = request.getParameter("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Saif Textiles | Industrial Weaving</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Barlow:wght@300;400;500;600;700;800;900&family=Barlow+Condensed:wght@300;400;600;700;800;900&family=IBM+Plex+Mono:wght@300;400;500&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/styles.css">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark fixed-top glass-nav">
    <div class="container-fluid px-3 px-md-5">
        <a class="navbar-brand brand-mark" href="#top">
            <span>Saif Textiles</span>
            <small>Industrial Weaving · Bhiwandi</small>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse justify-content-end" id="mainNav">
            <ul class="navbar-nav align-items-lg-center gap-lg-3">
                <li class="nav-item"><a class="nav-link nav-link-lite" href="#services">Services</a></li>
                <li class="nav-item"><a class="nav-link nav-link-lite" href="#policy">Policy</a></li>
                <li class="nav-item"><a class="nav-link nav-link-lite" href="#contact">Contact</a></li>
                <li class="nav-item"><a class="btn btn-outline-light btn-sm ms-lg-2" href="<%= request.getContextPath() %>/admin">Admin</a></li>
            </ul>
        </div>
    </div>
</nav>

<header id="top" class="hero-section">
    <div class="grid-overlay"></div>
    <div class="hero-glow"></div>
    <div class="container-fluid px-3 px-md-5 position-relative">
        <div class="ticker-strip mb-4">
            <div class="ticker-track">
                <span>60+ POWERLOOMS OPERATIONAL</span>
                <span>JOB WORK SPECIALISTS</span>
                <span>200,000+ METRES / MONTH</span>
                <span>POLYESTER · PC · COTTON · PV</span>
                <span>BHIWANDI, MAHARASHTRA</span>
                <span>LONG-TERM CONTRACTS ONLY</span>
                <span>ISO-GRADE QUALITY CONTROL</span>
                <span>WEAVING EXCELLENCE SINCE INCEPTION</span>
                <span>60+ POWERLOOMS OPERATIONAL</span>
                <span>JOB WORK SPECIALISTS</span>
                <span>200,000+ METRES / MONTH</span>
                <span>POLYESTER · PC · COTTON · PV</span>
                <span>BHIWANDI, MAHARASHTRA</span>
                <span>LONG-TERM CONTRACTS ONLY</span>
                <span>ISO-GRADE QUALITY CONTROL</span>
                <span>WEAVING EXCELLENCE SINCE INCEPTION</span>
            </div>
        </div>

        <div class="row align-items-end gy-5">
            <div class="col-12 col-xl-7">
                <div class="eyebrow mb-3">Established · Bhiwandi, Maharashtra</div>
                <h1 class="display-title mb-4">
                    Premier<br>
                    <span>Industrial</span><br>
                    Weaving
                </h1>
                <p class="lead intro-copy mb-4">
                    High-capacity job work weaving facility operating 60+ powerlooms.
                    Specialising in long-term fabric contracts for manufacturers, exporters,
                    and garment industries across India.
                </p>
                <div class="d-flex flex-wrap gap-3">
                    <a href="#contact" class="btn btn-primary btn-lg px-4">Request a Contract</a>
                    <a href="#services" class="btn btn-outline-light btn-lg px-4">View Services</a>
                </div>
                <div class="d-flex flex-wrap gap-2 mt-4">
                    <span class="pill">Polyester</span>
                    <span class="pill">PC Blend</span>
                    <span class="pill">Cotton</span>
                    <span class="pill">PV Blend</span>
                </div>
            </div>

            <div class="col-12 col-xl-5">
                <div class="stats-panel">
                    <div class="stat-box">
                        <div class="stat-value">60+</div>
                        <div class="stat-label">Powerlooms</div>
                    </div>
                    <div class="stat-box">
                        <div class="stat-value">200K+</div>
                        <div class="stat-label">Metres / Month</div>
                    </div>
                    <div class="stat-box">
                        <div class="stat-value">4</div>
                        <div class="stat-label">Fabric Types</div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</header>

<section id="services" class="section-pad section-alt">
    <div class="container-fluid px-3 px-md-5">
        <div class="section-label">Job Work Process</div>
        <div class="row align-items-end mb-4 mb-md-5">
            <div class="col-md-8">
                <h2 class="section-title">How We Operate</h2>
            </div>
            <div class="col-md-4">
                <p class="section-copy text-md-end">
                    A transparent, end-to-end job work model — you supply the yarn, we deliver the fabric.
                </p>
            </div>
        </div>

        <div class="row g-3 mb-4 mb-md-5">
            <div class="col-12">
                <div class="step-flow">
                    <div data-step="STEP 01">Client Supplies Yarn</div>
                    <div data-step="STEP 02">Beam Preparation</div>
                    <div data-step="STEP 03">Loom Weaving</div>
                    <div data-step="STEP 04">QC & Finishing</div>
                    <div data-step="STEP 05">Fabric Delivered</div>
                </div>
            </div>
        </div>

        <div class="row g-3 g-lg-4">
            <div class="col-12 col-lg-6">
                <div class="feature-card h-100">
                    <div class="feature-code">SVC-01</div>
                    <h3>Yarn Intake</h3>
                    <p>Client supplies raw yarn. We handle intake logistics, quality inspection, and beam preparation prior to weaving.</p>
                    <div class="feature-spec">Polyester · PC · Cotton · PV</div>
                </div>
            </div>
            <div class="col-12 col-lg-6">
                <div class="feature-card h-100">
                    <div class="feature-code">SVC-02</div>
                    <h3>Power Loom Weaving</h3>
                    <p>60+ powerlooms operating continuously. Warp and weft precision-controlled for consistent thread count and fabric density.</p>
                    <div class="feature-spec">60+ Looms · Continuous Operation</div>
                </div>
            </div>
            <div class="col-12 col-lg-6">
                <div class="feature-card h-100">
                    <div class="feature-code">SVC-03</div>
                    <h3>Finished Fabric Dispatch</h3>
                    <p>Grey cloth output is checked against specifications, rolled, and dispatched to client facilities with traceability documentation.</p>
                    <div class="feature-spec">Grey Cloth · Quality Certified</div>
                </div>
            </div>
            <div class="col-12 col-lg-6">
                <div class="feature-card h-100">
                    <div class="feature-code">SVC-04</div>
                    <h3>Long-Term Contract Management</h3>
                    <p>Structured for sustained, high-volume partnerships with dedicated production slots, priority scheduling, and monthly reporting.</p>
                    <div class="feature-spec">200,000+ Metres / Month Min.</div>
                </div>
            </div>
        </div>
    </div>
</section>

<section id="policy" class="section-pad">
    <div class="container-fluid px-3 px-md-5 position-relative">
        <div class="ghost-number">200K</div>
        <div class="section-label">Engagement Policy</div>
        <h2 class="section-title mb-4 mb-md-5">We Partner for <span>Scale & Longevity</span></h2>

        <div class="row g-4 mb-4 mb-md-5">
            <div class="col-12 col-lg-6">
                <div class="policy-card accept h-100">
                    <div class="policy-heading">WE ACCEPT</div>
                    <ul class="policy-list">
                        <li>Monthly volume ≥ 200,000 metres</li>
                        <li>Contract duration ≥ 3 months</li>
                        <li>Stable yarn specification</li>
                        <li>Consistent repeat orders</li>
                        <li>Long-term business partnerships</li>
                    </ul>
                </div>
            </div>
            <div class="col-12 col-lg-6">
                <div class="policy-card reject h-100">
                    <div class="policy-heading">NOT AVAILABLE</div>
                    <ul class="policy-list muted">
                        <li>One-time or sample orders</li>
                        <li>Volumes below 200,000 m/month</li>
                        <li>Single-run contracts</li>
                        <li>Short-term spot purchasing</li>
                        <li>Retail or consumer-level quantities</li>
                    </ul>
                </div>
            </div>
        </div>

        <div class="note-box">
            <div class="note-label">POLICY NOTE</div>
            <p>
                Saif Textiles is structured for sustained, high-capacity production. Our facility operates most efficiently
                under long-term scheduling agreements. Clients are evaluated on volume consistency, specification stability,
                and contractual reliability. We prioritise partners who value consistent quality over spot pricing.
            </p>
        </div>
    </div>
</section>

<section id="contact" class="section-pad section-alt">
    <div class="container-fluid px-3 px-md-5">
        <div class="row align-items-end mb-4 mb-md-5">
            <div class="col-md-8">
                <div class="section-label">Inquiry Form</div>
                <h2 class="section-title">Request a Contract</h2>
            </div>
            <div class="col-md-4">
                <p class="section-copy text-md-end">
                    Complete the form below. Fields marked * are mandatory. High-volume inquiries receive priority review.
                </p>
            </div>
        </div>

        <% if ("1".equals(submitted)) { %>
        <div class="alert alert-success rounded-0 border-0 mb-4">
            Inquiry received. We will review it within 1–2 business days.
        </div>
        <% } %>
        <% if ("missing".equals(error)) { %>
        <div class="alert alert-danger rounded-0 border-0 mb-4">
            Please fill all required fields.
        </div>
        <% } else if ("volume".equals(error)) { %>
        <div class="alert alert-danger rounded-0 border-0 mb-4">
            Please enter a valid monthly volume number.
        </div>
        <% } %>

        <div class="form-shell">
            <form action="<%= request.getContextPath() %>/inquiry" method="post" class="row g-3 g-md-4">
                <div class="col-12 col-md-6">
                    <label class="form-label">Client / Contact Name *</label>
                    <input type="text" name="clientName" class="form-control" placeholder="Full name" required>
                </div>
                <div class="col-12 col-md-6">
                    <label class="form-label">Company / Organisation</label>
                    <input type="text" name="company" class="form-control" placeholder="Company name">
                </div>
                <div class="col-12 col-md-6">
                    <label class="form-label">Email Address *</label>
                    <input type="email" name="email" class="form-control" placeholder="business@example.com" required>
                </div>
                <div class="col-12 col-md-6">
                    <label class="form-label">Phone / WhatsApp</label>
                    <input type="tel" name="phone" class="form-control" placeholder="+91 XXXXX XXXXX">
                </div>
                <div class="col-12 col-md-6">
                    <label class="form-label">Yarn Type *</label>
                    <select name="yarnType" class="form-select" required>
                        <option value="">Select yarn type</option>
                        <option>Polyester</option>
                        <option>PC Blend (Polyester-Cotton)</option>
                        <option>Cotton</option>
                        <option>PV Blend (Polyester-Viscose)</option>
                        <option>Mixed / Multiple</option>
                    </select>
                </div>
                <div class="col-12 col-md-6">
                    <label class="form-label">Expected Monthly Volume (metres) *</label>
                    <input type="number" name="monthlyVolume" class="form-control" placeholder="e.g. 250000" required>
                </div>
                <div class="col-12 col-md-6">
                    <label class="form-label">Contract Duration</label>
                    <select name="duration" class="form-select">
                        <option value="">Select duration</option>
                        <option>3 Months</option>
                        <option>6 Months</option>
                        <option>12 Months</option>
                        <option>24 Months</option>
                        <option>Ongoing / Open-ended</option>
                    </select>
                </div>
                <div class="col-12">
                    <label class="form-label">Additional Requirements</label>
                    <textarea name="message" rows="4" class="form-control" placeholder="Fabric construction, thread count, weave type, delivery schedule, etc."></textarea>
                </div>
                <div class="col-12 d-flex flex-column flex-md-row align-items-md-center justify-content-md-between gap-3 mt-2">
                    <p class="small text-muted mb-0">
                        Your information is used solely for evaluating this business inquiry. We do not share data with third parties.
                    </p>
                    <button type="submit" class="btn btn-primary btn-lg px-4">Submit Inquiry →</button>
                </div>
            </form>
        </div>
    </div>
</section>

<footer class="footer-section">
    <div class="container-fluid px-3 px-md-5">
        <div class="row g-4 g-lg-5">
            <div class="col-12 col-lg-5">
                <h3 class="footer-brand">Saif Textiles</h3>
                <div class="footer-sub">Industrial Weaving · Bhiwandi</div>
                <p class="footer-copy">
                    Premier job work weaving facility with 60+ powerlooms. Serving manufacturers, exporters, and garment producers across India through high-volume, long-term contracts.
                </p>
            </div>
            <div class="col-6 col-lg-3">
                <div class="footer-head">FACILITY</div>
                <div class="footer-link">60+ Powerlooms</div>
                <div class="footer-link">Polyester Weaving</div>
                <div class="footer-link">PC Blend Fabric</div>
                <div class="footer-link">Cotton Fabric</div>
                <div class="footer-link">PV Blend Fabric</div>
            </div>
            <div class="col-6 col-lg-4">
                <div class="footer-head">CONTACT</div>
                <div class="footer-link">Bhiwandi, Maharashtra</div>
                <div class="footer-link">India</div>
                <div class="footer-link">inquiries@saiftextiles.in</div>
                <div class="footer-link">+91 98765 43210</div>
            </div>
        </div>
        <div class="footer-bottom">
            <span>© <%= java.time.Year.now().getValue() %> SAIF TEXTILES · ALL RIGHTS RESERVED</span>
            <span>HIGH-CAPACITY JOB WORK · BHIWANDI · MH</span>
        </div>
    </div>
</footer>

<a class="whatsapp-fab" href="https://wa.me/919876543210" target="_blank" rel="noopener noreferrer" aria-label="Chat on WhatsApp">
    <svg viewBox="0 0 24 24" width="22" height="22" aria-hidden="true">
        <path fill="currentColor" d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z"/>
    </svg>
    <span>Chat with Us</span>
</a>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
