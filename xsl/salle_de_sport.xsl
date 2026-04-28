<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output method="html" encoding="UTF-8" indent="yes"/>

<xsl:template match="/">
<html lang="fr">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>FitManager Pro - Gestion Salle de Sport</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&amp;display=swap" rel="stylesheet"/>
    <style>
        *{margin:0;padding:0;box-sizing:border-box}
        :root{--bg:#0a0a1a;--card:rgba(255,255,255,0.05);--card-border:rgba(255,255,255,0.08);--text:#e2e8f0;--text-dim:#94a3b8;--violet:#8B5CF6;--cyan:#06B6D4;--rose:#EC4899;--green:#10B981;--amber:#F59E0B;--red:#EF4444;--blue:#3B82F6}
        body{font-family:'Inter',sans-serif;background:var(--bg);color:var(--text);min-height:100vh;overflow-x:hidden}
        body::before{content:'';position:fixed;top:-50%;left:-50%;width:200%;height:200%;background:radial-gradient(circle at 30% 20%,rgba(139,92,246,0.08),transparent 50%),radial-gradient(circle at 70% 80%,rgba(6,182,212,0.06),transparent 50%),radial-gradient(circle at 50% 50%,rgba(236,72,153,0.04),transparent 50%);z-index:-1;animation:bgMove 20s ease-in-out infinite}
        @keyframes bgMove{0%,100%{transform:translate(0,0)}50%{transform:translate(-2%,-2%)}}
        @keyframes fadeInUp{from{opacity:0;transform:translateY(30px)}to{opacity:1;transform:translateY(0)}}
        @keyframes slideIn{from{opacity:0;transform:translateX(-20px)}to{opacity:1;transform:translateX(0)}}
        @keyframes pulse{0%,100%{transform:scale(1)}50%{transform:scale(1.05)}}
        @keyframes glow{0%,100%{box-shadow:0 0 20px rgba(139,92,246,0.3)}50%{box-shadow:0 0 40px rgba(139,92,246,0.6)}}
        @keyframes shimmer{0%{background-position:-200% 0}100%{background-position:200% 0}}
        @keyframes float{0%,100%{transform:translateY(0)}50%{transform:translateY(-10px)}}
        @keyframes barGrow{from{width:0}to{width:var(--bar-width)}}

        .container{max-width:1400px;margin:0 auto;padding:0 24px}

        /* === HEADER === */
        .header{padding:30px 0;text-align:center;animation:fadeInUp 0.8s ease}
        .header-badge{display:inline-flex;align-items:center;gap:8px;background:linear-gradient(135deg,rgba(139,92,246,0.2),rgba(6,182,212,0.2));border:1px solid rgba(139,92,246,0.3);border-radius:50px;padding:8px 20px;font-size:13px;color:var(--cyan);margin-bottom:16px;letter-spacing:1px;text-transform:uppercase}
        .header h1{font-size:clamp(2.5rem,6vw,4.5rem);font-weight:900;background:linear-gradient(135deg,#fff,var(--violet),var(--cyan),var(--rose));background-size:300% 300%;-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text;animation:shimmer 4s ease infinite;line-height:1.1;margin-bottom:12px}
        .header p{font-size:18px;color:var(--text-dim);max-width:600px;margin:0 auto}

        /* === NAV === */
        .nav{display:flex;justify-content:center;flex-wrap:wrap;gap:8px;padding:20px 0;margin-bottom:30px;animation:fadeInUp 1s ease}
        .nav a{padding:10px 20px;border-radius:12px;background:var(--card);border:1px solid var(--card-border);color:var(--text-dim);text-decoration:none;font-size:13px;font-weight:500;transition:all 0.3s;backdrop-filter:blur(10px)}
        .nav a:hover{background:rgba(139,92,246,0.15);border-color:var(--violet);color:#fff;transform:translateY(-2px)}

        /* === STATS DASHBOARD === */
        .stats-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(240px,1fr));gap:20px;margin-bottom:50px}
        .stat-card{background:var(--card);backdrop-filter:blur(20px);border:1px solid var(--card-border);border-radius:20px;padding:28px;position:relative;overflow:hidden;animation:fadeInUp 0.8s ease;transition:all 0.4s}
        .stat-card:hover{transform:translateY(-5px);border-color:rgba(139,92,246,0.4);box-shadow:0 20px 40px rgba(0,0,0,0.3)}
        .stat-card::before{content:'';position:absolute;top:0;left:0;right:0;height:3px;border-radius:20px 20px 0 0}
        .stat-card:nth-child(1)::before{background:linear-gradient(90deg,var(--violet),var(--cyan))}
        .stat-card:nth-child(2)::before{background:linear-gradient(90deg,var(--cyan),var(--green))}
        .stat-card:nth-child(3)::before{background:linear-gradient(90deg,var(--rose),var(--amber))}
        .stat-card:nth-child(4)::before{background:linear-gradient(90deg,var(--green),var(--violet))}
        .stat-icon{font-size:36px;margin-bottom:12px;display:block;animation:float 3s ease-in-out infinite}
        .stat-value{font-size:36px;font-weight:800;background:linear-gradient(135deg,#fff,var(--text-dim));-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text}
        .stat-label{font-size:13px;color:var(--text-dim);margin-top:4px;text-transform:uppercase;letter-spacing:1px}

        /* === SECTIONS === */
        .section{margin-bottom:60px;animation:fadeInUp 0.8s ease}
        .section-header{display:flex;align-items:center;gap:14px;margin-bottom:28px;padding-bottom:16px;border-bottom:1px solid var(--card-border)}
        .section-icon{font-size:32px;animation:float 3s ease-in-out infinite}
        .section-title{font-size:28px;font-weight:800;background:linear-gradient(135deg,#fff,var(--text-dim));-webkit-background-clip:text;-webkit-text-fill-color:transparent;background-clip:text}

        /* === CARDS GRID === */
        .cards-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(320px,1fr));gap:20px}
        .card{background:var(--card);backdrop-filter:blur(20px);border:1px solid var(--card-border);border-radius:20px;padding:24px;transition:all 0.4s;position:relative;overflow:hidden}
        .card:hover{transform:translateY(-4px);border-color:rgba(139,92,246,0.3);box-shadow:0 15px 35px rgba(0,0,0,0.3)}
        .card-title{font-size:20px;font-weight:700;margin-bottom:12px;color:#fff}
        .card-info{display:flex;flex-direction:column;gap:8px}
        .card-row{display:flex;justify-content:space-between;align-items:center;font-size:14px}
        .card-row .label{color:var(--text-dim)}
        .card-row .value{color:var(--text);font-weight:500}

        /* === BADGES === */
        .badge{display:inline-flex;align-items:center;gap:4px;padding:4px 12px;border-radius:50px;font-size:12px;font-weight:600;letter-spacing:0.5px}
        .badge-violet{background:rgba(139,92,246,0.15);color:var(--violet);border:1px solid rgba(139,92,246,0.3)}
        .badge-cyan{background:rgba(6,182,212,0.15);color:var(--cyan);border:1px solid rgba(6,182,212,0.3)}
        .badge-rose{background:rgba(236,72,153,0.15);color:var(--rose);border:1px solid rgba(236,72,153,0.3)}
        .badge-green{background:rgba(16,185,129,0.15);color:var(--green);border:1px solid rgba(16,185,129,0.3)}
        .badge-amber{background:rgba(245,158,11,0.15);color:var(--amber);border:1px solid rgba(245,158,11,0.3)}
        .badge-red{background:rgba(239,68,68,0.15);color:var(--red);border:1px solid rgba(239,68,68,0.3)}
        .badge-blue{background:rgba(59,130,246,0.15);color:var(--blue);border:1px solid rgba(59,130,246,0.3)}

        /* === PROGRESS BAR === */
        .progress-wrap{background:rgba(255,255,255,0.05);border-radius:10px;height:8px;overflow:hidden;margin-top:8px}
        .progress-bar{height:100%;border-radius:10px;background:linear-gradient(90deg,var(--violet),var(--cyan));animation:barGrow 1.5s ease forwards}

        /* === STARS === */
        .stars{color:var(--amber);font-size:16px;letter-spacing:2px}

        /* === TABLE === */
        .table-wrap{overflow-x:auto;border-radius:20px;border:1px solid var(--card-border);background:var(--card);backdrop-filter:blur(20px)}
        table{width:100%;border-collapse:collapse}
        th{background:rgba(139,92,246,0.1);padding:16px 20px;text-align:left;font-size:13px;font-weight:600;color:var(--violet);text-transform:uppercase;letter-spacing:1px;border-bottom:1px solid var(--card-border)}
        td{padding:14px 20px;font-size:14px;border-bottom:1px solid rgba(255,255,255,0.03);transition:background 0.3s}
        tr:hover td{background:rgba(139,92,246,0.05)}
        tr:last-child td{border-bottom:none}

        /* === EQUIP TAGS === */
        .equip-tags{display:flex;flex-wrap:wrap;gap:6px;margin-top:10px}
        .equip-tag{background:rgba(6,182,212,0.1);border:1px solid rgba(6,182,212,0.2);color:var(--cyan);padding:4px 10px;border-radius:8px;font-size:11px;font-weight:500}

        /* === REVIEW CARD === */
        .review-card{background:var(--card);backdrop-filter:blur(20px);border:1px solid var(--card-border);border-radius:20px;padding:24px;position:relative}
        .review-card::before{content:'"';position:absolute;top:10px;right:20px;font-size:60px;color:rgba(139,92,246,0.15);font-family:serif;line-height:1}
        .review-text{font-style:italic;color:var(--text-dim);line-height:1.7;margin:12px 0}
        .review-meta{display:flex;justify-content:space-between;align-items:center;font-size:13px;color:var(--text-dim)}

        /* === COACH AVATAR === */
        .coach-avatar{width:60px;height:60px;border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:24px;font-weight:800;color:#fff;margin-bottom:12px}

        /* === PLANNING === */
        .planning-card{background:var(--card);backdrop-filter:blur(20px);border:1px solid var(--card-border);border-radius:16px;padding:20px;display:flex;align-items:center;gap:16px;transition:all 0.3s}
        .planning-card:hover{border-color:rgba(139,92,246,0.3);transform:translateX(4px)}
        .planning-time{background:linear-gradient(135deg,var(--violet),var(--cyan));border-radius:12px;padding:12px 16px;text-align:center;min-width:70px}
        .planning-time .hour{font-size:18px;font-weight:800;color:#fff}
        .planning-time .day{font-size:11px;color:rgba(255,255,255,0.7)}
        .planning-info{flex:1}
        .planning-info h4{font-size:16px;font-weight:700;color:#fff;margin-bottom:4px}
        .planning-info p{font-size:13px;color:var(--text-dim)}
        .planning-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(350px,1fr));gap:14px}

        /* === PRICING === */
        .pricing-badge{position:absolute;top:16px;right:16px;padding:6px 14px;border-radius:50px;font-size:12px;font-weight:700;text-transform:uppercase}

        /* === FOOTER === */
        .footer{text-align:center;padding:40px 0;border-top:1px solid var(--card-border);margin-top:40px;color:var(--text-dim);font-size:13px}

        /* === RESPONSIVE === */
        @media(max-width:768px){
            .stats-grid{grid-template-columns:1fr 1fr}
            .cards-grid{grid-template-columns:1fr}
            .planning-grid{grid-template-columns:1fr}
            .header h1{font-size:2rem}
        }
        @media(max-width:480px){.stats-grid{grid-template-columns:1fr}}
    </style>
</head>
<body>
<div class="container">

    <!-- HEADER -->
    <header class="header">
        <div class="header-badge">🏋️ Système de Gestion Intelligent</div>
        <h1>FitManager Pro</h1>
        <p>Plateforme complète de gestion de salles de sport — Données XML transformées en temps réel</p>
    </header>

    <!-- NAVIGATION -->
    <nav class="nav">
        <a href="#dashboard">📊 Dashboard</a>
        <a href="#salles">🏢 Salles</a>
        <a href="#activites">🏃 Activités</a>
        <a href="#coachs">🏆 Coachs</a>
        <a href="#membres">👥 Membres</a>
        <a href="#planning">📅 Planning</a>
        <a href="#abonnements">💳 Abonnements</a>
        <a href="#paiements">💰 Paiements</a>
        <a href="#avis">⭐ Avis</a>
    </nav>

    <!-- DASHBOARD -->
    <section id="dashboard">
        <div class="stats-grid">
            <div class="stat-card">
                <span class="stat-icon">👥</span>
                <div class="stat-value"><xsl:value-of select="count(//membre)"/></div>
                <div class="stat-label">Membres Inscrits</div>
            </div>
            <div class="stat-card">
                <span class="stat-icon">🏃</span>
                <div class="stat-value"><xsl:value-of select="count(//activite)"/></div>
                <div class="stat-label">Activités Disponibles</div>
            </div>
            <div class="stat-card">
                <span class="stat-icon">🏆</span>
                <div class="stat-value"><xsl:value-of select="count(//coach)"/></div>
                <div class="stat-label">Coachs Certifiés</div>
            </div>
            <div class="stat-card">
                <span class="stat-icon">💰</span>
                <div class="stat-value"><xsl:value-of select="format-number(sum(//paiement/montant),'# ###')"/> DT</div>
                <div class="stat-label">Revenus Totaux</div>
            </div>
        </div>
    </section>

    <!-- SALLES -->
    <section id="salles" class="section">
        <div class="section-header"><span class="section-icon">🏢</span><h2 class="section-title">Nos Salles</h2></div>
        <div class="cards-grid">
            <xsl:for-each select="//salle">
                <div class="card">
                    <div class="card-title"><xsl:value-of select="nom"/></div>
                    <div class="card-info">
                        <div class="card-row"><span class="label">📍 Adresse</span><span class="value"><xsl:value-of select="adresse"/></span></div>
                        <div class="card-row"><span class="label">🏙️ Ville</span><span class="value"><xsl:value-of select="ville"/></span></div>
                        <div class="card-row"><span class="label">📞 Téléphone</span><span class="value"><xsl:value-of select="telephone"/></span></div>
                        <div class="card-row"><span class="label">👥 Capacité</span><span class="value"><xsl:value-of select="capacite"/> personnes</span></div>
                        <div class="card-row"><span class="label">🕐 Horaires</span><span class="value"><xsl:value-of select="horaires/ouverture"/> - <xsl:value-of select="horaires/fermeture"/></span></div>
                    </div>
                    <div class="equip-tags">
                        <xsl:for-each select="equipements/equipement">
                            <span class="equip-tag"><xsl:value-of select="."/></span>
                        </xsl:for-each>
                    </div>
                </div>
            </xsl:for-each>
        </div>
    </section>

    <!-- ACTIVITÉS -->
    <section id="activites" class="section">
        <div class="section-header"><span class="section-icon">🏃</span><h2 class="section-title">Activités</h2></div>
        <div class="cards-grid">
            <xsl:for-each select="//activite">
                <div class="card">
                    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:12px">
                        <div class="card-title" style="margin-bottom:0"><xsl:value-of select="nom"/></div>
                        <xsl:choose>
                            <xsl:when test="type='cardio'"><span class="badge badge-cyan">🫀 Cardio</span></xsl:when>
                            <xsl:when test="type='musculation'"><span class="badge badge-violet">💪 Musculation</span></xsl:when>
                            <xsl:when test="type='combat'"><span class="badge badge-red">🥊 Combat</span></xsl:when>
                            <xsl:when test="type='aquatique'"><span class="badge badge-blue">🏊 Aquatique</span></xsl:when>
                            <xsl:when test="type='yoga'"><span class="badge badge-green">🧘 Yoga</span></xsl:when>
                        </xsl:choose>
                    </div>
                    <p style="color:var(--text-dim);font-size:13px;line-height:1.6;margin-bottom:14px"><xsl:value-of select="description"/></p>
                    <div class="card-info">
                        <div class="card-row"><span class="label">📊 Niveau</span><span class="badge badge-amber"><xsl:value-of select="niveau"/></span></div>
                        <div class="card-row"><span class="label">⏱️ Durée</span><span class="value"><xsl:value-of select="duree"/> min</span></div>
                        <div class="card-row"><span class="label">🔥 Calories</span><span class="value" style="color:var(--rose)"><xsl:value-of select="caloriesBrulees"/> kcal</span></div>
                    </div>
                </div>
            </xsl:for-each>
        </div>
    </section>

    <!-- COACHS -->
    <section id="coachs" class="section">
        <div class="section-header"><span class="section-icon">🏆</span><h2 class="section-title">Nos Coachs</h2></div>
        <div class="cards-grid">
            <xsl:for-each select="//coach">
                <xsl:variable name="coachColors" select="position() mod 5"/>
                <div class="card" style="text-align:center;padding:30px">
                    <div class="coach-avatar" style="margin:0 auto 12px;background:linear-gradient(135deg,var(--violet),var(--cyan))">
                        <xsl:value-of select="substring(nom,1,1)"/>
                    </div>
                    <div class="card-title" style="text-align:center"><xsl:value-of select="nom"/></div>
                    <span class="badge badge-violet" style="margin-bottom:14px"><xsl:value-of select="specialite"/></span>
                    <div class="card-info" style="margin-top:14px">
                        <div class="card-row"><span class="label">📜 Certification</span><span class="value" style="font-size:12px"><xsl:value-of select="certification"/></span></div>
                        <div class="card-row"><span class="label">📅 Expérience</span><span class="value"><xsl:value-of select="experience"/> ans</span></div>
                        <div class="card-row"><span class="label">⭐ Rating</span><span class="stars">
                            <xsl:call-template name="stars"><xsl:with-param name="rating" select="rating"/></xsl:call-template>
                            <xsl:text> </xsl:text><xsl:value-of select="rating"/>/5
                        </span></div>
                    </div>
                </div>
            </xsl:for-each>
        </div>
    </section>

    <!-- MEMBRES -->
    <section id="membres" class="section">
        <div class="section-header"><span class="section-icon">👥</span><h2 class="section-title">Membres</h2></div>
        <div class="table-wrap">
            <table>
                <tr><th>#</th><th>Nom Complet</th><th>Email</th><th>Téléphone</th><th>Inscription</th><th>Objectif</th><th>Statut</th></tr>
                <xsl:for-each select="//membre">
                    <tr>
                        <td style="font-weight:700;color:var(--violet)"><xsl:value-of select="@id"/></td>
                        <td style="font-weight:600"><xsl:value-of select="prenom"/><xsl:text> </xsl:text><xsl:value-of select="nom"/></td>
                        <td><xsl:value-of select="email"/></td>
                        <td><xsl:value-of select="telephone"/></td>
                        <td><xsl:value-of select="dateInscription"/></td>
                        <td><span class="badge badge-cyan"><xsl:value-of select="objectif"/></span></td>
                        <td><xsl:choose>
                            <xsl:when test="statut='actif'"><span class="badge badge-green">● Actif</span></xsl:when>
                            <xsl:when test="statut='inactif'"><span class="badge badge-red">● Inactif</span></xsl:when>
                            <xsl:when test="statut='suspendu'"><span class="badge badge-amber">● Suspendu</span></xsl:when>
                        </xsl:choose></td>
                    </tr>
                </xsl:for-each>
            </table>
        </div>
    </section>

    <!-- PLANNING -->
    <section id="planning" class="section">
        <div class="section-header"><span class="section-icon">📅</span><h2 class="section-title">Planning des Séances</h2></div>
        <div class="planning-grid">
            <xsl:for-each select="//seance">
                <xsl:variable name="actRef" select="activiteRef/@ref"/>
                <xsl:variable name="coRef" select="coachRef/@ref"/>
                <xsl:variable name="salRef" select="salleRef/@ref"/>
                <div class="planning-card">
                    <div class="planning-time">
                        <div class="hour"><xsl:value-of select="heure"/></div>
                        <div class="day"><xsl:value-of select="jour"/></div>
                    </div>
                    <div class="planning-info">
                        <h4><xsl:value-of select="//activite[@id=$actRef]/nom"/></h4>
                        <p>🏆 <xsl:value-of select="//coach[@id=$coRef]/nom"/> — 🏢 <xsl:value-of select="//salle[@id=$salRef]/nom"/></p>
                    </div>
                    <div style="text-align:center">
                        <div style="font-size:18px;font-weight:800;color:var(--cyan)"><xsl:value-of select="inscrits"/>/<xsl:value-of select="capaciteMax"/></div>
                        <div style="font-size:11px;color:var(--text-dim)">inscrits</div>
                        <div class="progress-wrap" style="width:80px;margin-top:6px">
                            <div class="progress-bar" style="width:{floor(inscrits div capaciteMax * 100)}%"></div>
                        </div>
                    </div>
                </div>
            </xsl:for-each>
        </div>
    </section>

    <!-- ABONNEMENTS -->
    <section id="abonnements" class="section">
        <div class="section-header"><span class="section-icon">💳</span><h2 class="section-title">Abonnements</h2></div>
        <div class="table-wrap">
            <table>
                <tr><th>#</th><th>Membre</th><th>Salle</th><th>Type</th><th>Prix</th><th>Début</th><th>Fin</th><th>Statut</th></tr>
                <xsl:for-each select="//abonnement">
                    <xsl:variable name="mRef" select="membreRef/@ref"/>
                    <xsl:variable name="sRef" select="salleRef/@ref"/>
                    <tr>
                        <td style="font-weight:700;color:var(--violet)"><xsl:value-of select="@id"/></td>
                        <td style="font-weight:600"><xsl:value-of select="//membre[@id=$mRef]/prenom"/><xsl:text> </xsl:text><xsl:value-of select="//membre[@id=$mRef]/nom"/></td>
                        <td><xsl:value-of select="//salle[@id=$sRef]/nom"/></td>
                        <td><xsl:choose>
                            <xsl:when test="type='annuel'"><span class="badge badge-violet">👑 Annuel</span></xsl:when>
                            <xsl:when test="type='trimestriel'"><span class="badge badge-cyan">📅 Trimestriel</span></xsl:when>
                            <xsl:when test="type='mensuel'"><span class="badge badge-green">📆 Mensuel</span></xsl:when>
                        </xsl:choose></td>
                        <td style="font-weight:700;color:var(--green)"><xsl:value-of select="prix"/> DT</td>
                        <td><xsl:value-of select="dateDebut"/></td>
                        <td><xsl:value-of select="dateFin"/></td>
                        <td><xsl:choose>
                            <xsl:when test="statut='actif'"><span class="badge badge-green">● Actif</span></xsl:when>
                            <xsl:when test="statut='expiré'"><span class="badge badge-red">● Expiré</span></xsl:when>
                            <xsl:when test="statut='suspendu'"><span class="badge badge-amber">● Suspendu</span></xsl:when>
                        </xsl:choose></td>
                    </tr>
                </xsl:for-each>
            </table>
        </div>
    </section>

    <!-- PAIEMENTS -->
    <section id="paiements" class="section">
        <div class="section-header"><span class="section-icon">💰</span><h2 class="section-title">Paiements</h2></div>
        <div class="table-wrap">
            <table>
                <tr><th>#</th><th>Membre</th><th>Montant</th><th>Date</th><th>Méthode</th><th>Statut</th></tr>
                <xsl:for-each select="//paiement">
                    <xsl:variable name="pmRef" select="membreRef/@ref"/>
                    <tr>
                        <td style="font-weight:700;color:var(--violet)"><xsl:value-of select="@id"/></td>
                        <td style="font-weight:600"><xsl:value-of select="//membre[@id=$pmRef]/prenom"/><xsl:text> </xsl:text><xsl:value-of select="//membre[@id=$pmRef]/nom"/></td>
                        <td style="font-weight:700;color:var(--green)"><xsl:value-of select="montant"/> DT</td>
                        <td><xsl:value-of select="date"/></td>
                        <td><xsl:choose>
                            <xsl:when test="methode='carte bancaire'"><span class="badge badge-blue">💳 Carte</span></xsl:when>
                            <xsl:when test="methode='espèces'"><span class="badge badge-green">💵 Espèces</span></xsl:when>
                            <xsl:when test="methode='virement'"><span class="badge badge-violet">🏦 Virement</span></xsl:when>
                        </xsl:choose></td>
                        <td><xsl:choose>
                            <xsl:when test="statut='payé'"><span class="badge badge-green">✅ Payé</span></xsl:when>
                            <xsl:when test="statut='en attente'"><span class="badge badge-amber">⏳ En attente</span></xsl:when>
                        </xsl:choose></td>
                    </tr>
                </xsl:for-each>
            </table>
        </div>
    </section>

    <!-- AVIS -->
    <section id="avis" class="section">
        <div class="section-header"><span class="section-icon">⭐</span><h2 class="section-title">Avis des Membres</h2></div>
        <div class="cards-grid">
            <xsl:for-each select="//avisCoach">
                <xsl:variable name="avmRef" select="membreRef/@ref"/>
                <xsl:variable name="avcRef" select="coachRef/@ref"/>
                <div class="review-card">
                    <div class="stars">
                        <xsl:call-template name="stars"><xsl:with-param name="rating" select="note"/></xsl:call-template>
                    </div>
                    <p class="review-text"><xsl:value-of select="commentaire"/></p>
                    <div class="review-meta">
                        <span>👤 <xsl:value-of select="//membre[@id=$avmRef]/prenom"/><xsl:text> </xsl:text><xsl:value-of select="//membre[@id=$avmRef]/nom"/></span>
                        <span>→ Coach <xsl:value-of select="//coach[@id=$avcRef]/nom"/></span>
                    </div>
                    <div style="text-align:right;margin-top:8px;font-size:12px;color:var(--text-dim)">📅 <xsl:value-of select="date"/></div>
                </div>
            </xsl:for-each>
        </div>
    </section>

    <!-- FOOTER -->
    <footer class="footer">
        <p>🏋️ FitManager Pro — Projet XML / XSL / XSD / DTD / XPath / XQuery</p>
        <p style="margin-top:6px;font-size:11px">Données transformées dynamiquement depuis salle_de_sport.xml via XSLT</p>
    </footer>

</div>
</body>
</html>
</xsl:template>

<!-- TEMPLATE: Générer des étoiles -->
<xsl:template name="stars">
    <xsl:param name="rating"/>
    <xsl:param name="i" select="1"/>
    <xsl:if test="$i &lt;= 5">
        <xsl:choose>
            <xsl:when test="$i &lt;= $rating">★</xsl:when>
            <xsl:otherwise>☆</xsl:otherwise>
        </xsl:choose>
        <xsl:call-template name="stars">
            <xsl:with-param name="rating" select="$rating"/>
            <xsl:with-param name="i" select="$i + 1"/>
        </xsl:call-template>
    </xsl:if>
</xsl:template>

</xsl:stylesheet>
