<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width,initial-scale=1.0"/>
  <title>Aria One — Luxury Tech</title>
  <meta name="description" content="Premium cinematic 3D landing page with smooth interactions, parallax depth, and luxury design vibes."/>
  <style>
    :root{
      --bg:#0a0b0d;
      --bg2:#0d0f14;
      --panel: rgba(255,255,255,0.06);
      --border: rgba(255,255,255,0.12);
      --white:#f5f6f7;
      --muted:#a3a7ac;
      --silver:#cfd3da;
      --gold:#e3c66a;
      --gold-strong:#f2d57a;
      --neon:#35ffcc;
    }
    *{box-sizing:border-box}
    html,body{margin:0;padding:0;background:var(--bg);color:var(--white);font-family:Inter,system-ui,-apple-system,Segoe UI,Roboto,Helvetica,Arial,sans-serif;scroll-behavior:smooth}
    a{color:inherit;text-decoration:none}
    .container{width:100%;max-width:1200px;margin:0 auto;padding:0 24px}
    .row{display:flex;align-items:center;justify-content:space-between;gap:16px}

    /* Minimal Navbar */
    .nav{
      position:fixed;top:0;left:0;right:0;z-index:50;backdrop-filter:blur(12px);
      background:linear-gradient(180deg, rgba(255,255,255,0.06), rgba(255,255,255,0.02));
      border-bottom:1px solid var(--border);
    }
    .brand{
      display:flex;align-items:center;gap:10px;font-weight:800;letter-spacing:.06em;text-transform:uppercase
    }
    .brand .mark{
      width:18px;height:18px;border-radius:4px;
      background:linear-gradient(135deg, var(--gold), #bca157);
      box-shadow:0 8px 28px rgba(227,198,106,0.28), inset 0 1px 0 rgba(255,255,255,0.2);
    }
    .nav-links{
      display:flex;align-items:center;gap:20px;color:var(--muted);font-size:14px
    }
    .nav-links a{transition:color .3s ease}
    .nav-links a:hover{color:var(--white)}

    /* Hero */
    header.hero{
      position:relative;height:100vh;overflow:hidden;
      background:
        radial-gradient(1000px 600px at 20% 15%, rgba(242,213,122,0.08), transparent 60%),
        radial-gradient(1200px 700px at 80% 10%, rgba(53,255,204,0.08), transparent 60%),
        linear-gradient(180deg, var(--bg) 0%, var(--bg2) 100%);
    }
    #hero3d{position:absolute;inset:0;width:100%;height:100%;display:block}
    .hero-overlay{
      position:absolute;inset:0;display:flex;flex-direction:column;justify-content:center;align-items:center;
      text-align:center;pointer-events:none;padding:0 24px;
    }
    .hero-badge{
      display:inline-flex;align-items:center;gap:8px;padding:7px 12px;border:1px solid var(--border);border-radius:9999px;background:var(--panel);
      backdrop-filter:blur(10px);color:var(--muted);font-size:12px;letter-spacing:.08em;text-transform:uppercase
    }
    .hero-badge::before{
      content:"";width:6px;height:6px;border-radius:50%;background:radial-gradient(circle at 30% 30%, var(--neon), rgba(53,255,204,0.18));
      box-shadow:0 0 12px rgba(53,255,204,0.6);
    }
    .hero-title{
      margin:18px 0 10px;font-weight:900;line-height:1.02;letter-spacing:.02em;
      font-size: clamp(36px, 8vw, 98px);
    }
    .hero-sub{
      margin:0;color:#cfd2d7;max-width:820px;font-size: clamp(14px, 2.2vw, 18px);line-height:1.7
    }
    .hero-cta{
      pointer-events:auto;margin-top:28px;display:inline-flex;align-items:center;gap:12px;padding:14px 20px;border-radius:14px;border:1px solid rgba(227,198,106,0.45);
      background:linear-gradient(180deg, rgba(227,198,106,0.25), rgba(227,198,106,0.1));
      color:var(--gold-strong);font-weight:800;letter-spacing:.03em;transition:transform .35s ease, box-shadow .35s ease;
      box-shadow:0 14px 40px rgba(227,198,106,0.22), inset 0 1px 0 rgba(255,255,255,0.12);
    }
    .hero-cta:hover{ transform:translateY(-2px); box-shadow:0 22px 52px rgba(227,198,106,0.3), inset 0 1px 0 rgba(255,255,255,0.14) }

    /* Sections */
    section{padding:100px 0;background:linear-gradient(180deg, var(--bg) 0%, var(--bg2) 100%)}
    .head{margin-bottom:28px}
    .head h2{margin:0 0 8px;font-size: clamp(24px, 4vw, 36px);font-weight:800}
    .head p{margin:0;color:var(--muted);max-width:720px}

    /* Product Showcase */
    .showcase{
      display:grid;grid-template-columns:1.15fr .85fr;gap:28px;align-items:center
    }
    @media (max-width: 920px){ .showcase{ grid-template-columns:1fr } }
    .panel{
      border:1px solid var(--border);border-radius:18px;background:var(--panel);backdrop-filter:blur(14px);
      box-shadow:0 12px 36px rgba(0,0,0,0.35);
    }
    .panel.media{min-height:340px;display:flex;align-items:center;justify-content:center;position:relative;overflow:hidden}
    .panel.content{padding:22px}
    .tag{
      display:inline-flex;align-items:center;gap:8px;padding:6px 10px;border-radius:9999px;border:1px solid var(--border);background:rgba(255,255,255,0.04);
      color:#d0d3d8;font-size:12px;letter-spacing:.06em;text-transform:uppercase
    }
    .price{margin-top:12px;color:var(--gold-strong);font-weight:900}
    .specs{margin:16px 0 0;color:var(--muted);line-height:1.9}
    .buy{
      display:inline-flex;align-items:center;gap:12px;margin-top:16px;padding:12px 16px;border-radius:12px;border:1px solid rgba(53,255,204,0.45);
      color:#a6fff0;background:linear-gradient(180deg, rgba(53,255,204,0.2), rgba(53,255,204,0.08));
      box-shadow:0 12px 32px rgba(53,255,204,0.22);
      transition: transform .3s ease, box-shadow .3s ease
    }
    .buy:hover{ transform: translateY(-3px); box-shadow:0 20px 44px rgba(53,255,204,0.3) }

    /* Features */
    .grid{display:grid;grid-template-columns:repeat(3,1fr);gap:22px}
    @media (max-width: 980px){ .grid{grid-template-columns:repeat(2,1fr)} }
    @media (max-width: 680px){ .grid{grid-template-columns:1fr} }
    .feature{
      position:relative;overflow:hidden;border-radius:16px;
      border:1px solid var(--border);background:linear-gradient(180deg, rgba(255,255,255,0.05), rgba(255,255,255,0.03));
      box-shadow:0 10px 30px rgba(0,0,0,0.28); padding:18px; transform:translateY(12px);
      transition: transform .45s ease, box-shadow .45s ease, border-color .45s ease
    }
    .feature:hover{ transform: translateY(-6px); box-shadow:0 22px 64px rgba(0,0,0,0.35), 0 10px 22px rgba(53,255,204,0.15); border-color: rgba(53,255,204,0.3) }
    .feature h3{margin:0 0 6px;font-weight:800}
    .feature p{margin:0;color:#cfd2d7}
    .icon{
      position:absolute;right:16px;bottom:16px;width:48px;height:48px;border-radius:50%;
      border:1px solid rgba(255,255,255,0.12);background:radial-gradient(circle at 30% 30%, rgba(53,255,204,0.22), rgba(53,255,204,0.06));
      box-shadow:0 12px 36px rgba(53,255,204,0.18); transform:translateZ(0);
      animation: floatIcon 6s ease-in-out infinite;
    }
    @keyframes floatIcon{
      0%,100%{ transform: translateY(0) }
      50%{ transform: translateY(-8px) }
    }

    /* CTA */
    .cta{
      display:grid;grid-template-columns:1fr 1fr;gap:26px;align-items:center
    }
    @media (max-width: 920px){ .cta{ grid-template-columns:1fr } }
    .cta-left h3{margin:0 0 8px;font-size:28px}
    .cta-left p{margin:0;color:#cfd2d7}
    .cta-btn{
      display:inline-flex;align-items:center;gap:12px;margin-top:12px;padding:14px 16px;border-radius:12px;border:1px solid rgba(227,198,106,0.45);
      color:var(--gold-strong);background:linear-gradient(180deg, rgba(227,198,106,0.25), rgba(227,198,106,0.1));
      box-shadow:0 16px 40px rgba(227,198,106,0.2); transition: transform .35s ease, box-shadow .35s ease
    }
    .cta-btn:hover{ transform: translateY(-2px); box-shadow:0 22px 60px rgba(227,198,106,0.32) }
    .cta-right{ padding:20px }
    form{ display:grid;grid-template-columns:1fr 1fr;gap:14px }
    @media (max-width: 640px){ form{grid-template-columns:1fr} }
    label{font-size:12px;letter-spacing:.06em;text-transform:uppercase;color:#bfc3c9}
    input{
      padding:12px 14px;border-radius:12px;border:1px solid rgba(255,255,255,0.12);background:rgba(255,255,255,0.05);
      color:var(--white);outline:none;transition:border-color .3s ease, box-shadow .3s ease
    }
    input::placeholder{ color:#9aa0a6 }
    input:focus{ border-color: rgba(53,255,204,0.45); box-shadow:0 0 0 4px rgba(53,255,204,0.14) }
    .submit{
      grid-column:1 / -1; padding:14px; border-radius:12px; border:1px solid rgba(53,255,204,0.45);
      color:#a6fff0; background:linear-gradient(180deg, rgba(53,255,204,0.2), rgba(53,255,204,0.08));
      box-shadow:0 16px 40px rgba(53,255,204,0.22); cursor:pointer; transition: transform .35s ease, box-shadow .35s ease
    }
    .submit:hover{ transform: translateY(-2px); box-shadow:0 20px 56px rgba(53,255,204,0.3) }

    /* Reveal + Parallax utilities */
    .reveal{ opacity:0; transform: translateY(16px); transition: opacity .8s ease, transform .8s ease }
    .reveal.visible{ opacity:1; transform: translateY(0) }
    .parallax{ will-change: transform; transition: transform .25s ease-out }

    /* Kinetic typography lines */
    .kinetic{ display:inline-block; white-space:pre }
    .kinetic span{ display:inline-block; transform:translateY(100%); opacity:0 }

    /* Page intro fade */
    body.ready .nav{ animation: navFade 1.2s ease both }
    body.ready header.hero .hero-overlay{ animation: overlayFade 1.2s ease .3s both }
    @keyframes navFade{ from{ opacity:0; transform:translateY(-8px) } to{ opacity:1; transform:translateY(0) } }
    @keyframes overlayFade{ from{ opacity:0; transform:translateY(12px) } to{ opacity:1; transform:translateY(0) } }

    /* Decorative lines */
    .line{
      height:1px; background:linear-gradient(90deg, transparent, rgba(255,255,255,0.12), transparent);
      margin:22px 0
    }
  </style>
</head>
<body>
  <!-- Minimal Navbar -->
  <nav class="nav">
    <div class="container row" style="height:64px">
      <div class="brand"><span class="mark"></span> Aria One</div>
      <div class="nav-links">
        <a href="#home">Home</a>
        <a href="#showcase">Product</a>
        <a href="#features">Features</a>
        <a href="#cta">Buy</a>
      </div>
    </div>
  </nav>

  <!-- HERO -->
  <header class="hero" id="home" aria-label="Cinematic Hero">
    <canvas id="hero3d"></canvas>
    <div class="hero-overlay">
      <div class="hero-badge parallax" data-depth="0.06">Premium • Cinematic • 3D</div>
      <h1 class="hero-title parallax kinetic" id="kineticTitle" data-depth="0.1">Future in Motion</h1>
      <p class="hero-sub parallax" data-depth="0.12">Ultra-refined technology designed with precision. Floating 3D aesthetics, clean lines, and a cinematic experience inspired by luxury design.</p>
      <a href="#showcase" class="hero-cta parallax" data-depth="0.14" id="heroCTA">Explore the Collection →</a>
    </div>
  </header>

  <!-- PRODUCT SHOWCASE -->
  <section id="showcase">
    <div class="container">
      <div class="head reveal">
        <h2 class="parallax" data-depth="0.04">Aria One Pro</h2>
        <p>Minimal design meets advanced motion. A sculptural centerpiece with precision-engineered surfaces and subtle neon accents.</p>
      </div>

      <div class="showcase">
        <div class="panel media reveal" id="productMedia">
          <!-- Replace with 3D viewer iframe or video as needed -->
          <div class="tag" style="position:absolute;left:16px;top:16px">Interactive 3D</div>
          <canvas id="product3d" style="width:100%;height:100%"></canvas>
        </div>
        <div class="panel content reveal">
          <div class="tag">Edition 01 • Black / Silver / Gold</div>
          <h3 style="margin:10px 0 6px;font-size:22px">Precision Floating Object</h3>
          <p style="margin:0;color:#cfd2d7">Crafted for a premium experience, the Aria One Pro features a floating core with soft light contours and cinematic shadows. Rotate, hover, and explore its geometry.</p>
          <div class="price">Starting at $1,299</div>
          <ul class="specs">
            <li>Machined alloy with nano-glass panels</li>
            <li>Neon accent luminance with adaptive glow</li>
            <li>Ultra-smooth motion control</li>
          </ul>
          <a class="buy" href="#cta">Buy Now</a>
        </div>
      </div>
    </div>
  </section>

  <!-- FEATURES -->
  <section id="features">
    <div class="container">
      <div class="head reveal">
        <h2 class="parallax" data-depth="0.035">Designed to Move</h2>
        <p>Motion-first design with glassmorphism layers, soft shadows, and scroll-driven transitions for a premium cinematic feel.</p>
      </div>
      <div class="grid">
        <div class="feature reveal">
          <h3>Kinetic Typography</h3>
          <p>Words glide and reveal with subtle timing, echoing the product’s smooth physical motion.</p>
          <div class="icon" aria-hidden="true"></div>
        </div>
        <div class="feature reveal">
          <h3>Parallax Depth</h3>
          <p>Layers gently shift with your movement, enhancing immersion across desktop and mobile.</p>
          <div class="icon" aria-hidden="true"></div>
        </div>
        <div class="feature reveal">
          <h3>Cinematic Camera</h3>
          <p>Curated camera paths and eased rotations mimic premium website transitions.</p>
          <div class="icon" aria-hidden="true"></div>
        </div>
      </div>
    </div>
  </section>

  <!-- CTA -->
  <section id="cta">
    <div class="container">
      <div class="cta">
        <div class="panel cta-left reveal">
          <h3>Reserve Your Aria One</h3>
          <p>Limited release. Enter your details to receive a private link and early access.</p>
          <a href="#cta" class="cta-btn">Get Early Access</a>
          <div class="line"></div>
          <p style="font-size:13px;color:#b7bcc2">By submitting, you agree to receive updates about future releases and special previews.</p>
        </div>
        <div class="panel cta-right reveal">
          <form id="ctaForm" novalidate>
            <div>
              <label for="name">Name</label>
              <input id="name" name="name" type="text" placeholder="Your full name" required>
            </div>
            <div>
              <label for="email">Email</label>
              <input id="email" name="email" type="email" placeholder="you@example.com" required>
            </div>
            <div>
              <label for="phone">Phone</label>
              <input id="phone" name="phone" type="tel" placeholder="+1 555 123 4567" required>
            </div>
            <div>
              <label for="color">Color</label>
              <input id="color" name="color" type="text" placeholder="Black / Silver / Gold" required>
            </div>
            <button class="submit" type="submit">Request Invite</button>
          </form>
        </div>
      </div>
    </div>
  </section>

  <!-- 3D + Interactions -->
  <script type="module">
    import * as THREE from 'https://unpkg.com/three@0.160.0/build/three.module.js';
    import { OrbitControls } from 'https://unpkg.com/three@0.160.0/examples/jsm/controls/OrbitControls.js';
    // Optional GLTF loader for external models
    // import { GLTFLoader } from 'https://unpkg.com/three@0.160.0/examples/jsm/loaders/GLTFLoader.js';

    // Page Ready Animation
    window.addEventListener('load', () => {
      document.body.classList.add('ready');
      kineticIn(document.getElementById('kineticTitle'));
    });

    // Kinetic Typography Reveal
    function kineticIn(el){
      if(!el) return;
      const text = el.textContent;
      el.textContent = '';
      const frag = document.createDocumentFragment();
      [...text].forEach((ch, i)=>{
        const span = document.createElement('span');
        span.textContent = ch;
        span.style.transition = 'transform .8s cubic-bezier(.2,.8,.2,1), opacity .8s ease';
        span.style.transitionDelay = `${i * 36}ms`;
        frag.appendChild(span);
      });
      el.appendChild(frag);
      requestAnimationFrame(()=>{
        [...el.children].forEach(s=>{
          s.style.transform = 'translateY(0)';
          s.style.opacity = '1';
        });
      });
    }

    // HERO 3D — cinematic floating object
    const heroCanvas = document.getElementById('hero3d');
    const heroScene = new THREE.Scene();
    heroScene.fog = new THREE.FogExp2(0x0a0b0d, 0.018);

    const heroRenderer = new THREE.WebGLRenderer({ canvas: heroCanvas, antialias:true, alpha:true });
    heroRenderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
    heroRenderer.setSize(window.innerWidth, window.innerHeight);
    heroRenderer.shadowMap.enabled = true;

    const heroCam = new THREE.PerspectiveCamera(60, window.innerWidth/window.innerHeight, 0.1, 1000);
    heroCam.position.set(0, 2.6, 9);

    const heroControls = new OrbitControls(heroCam, heroRenderer.domElement);
    heroControls.enablePan = false; heroControls.enableZoom = false;
    heroControls.minPolarAngle = Math.PI * 0.42; heroControls.maxPolarAngle = Math.PI * 0.52;
    heroControls.autoRotate = true; heroControls.autoRotateSpeed = 0.5;

    const hemi = new THREE.HemisphereLight(0xcfd3da, 0x0a0b0d, 0.7); heroScene.add(hemi);
    const dir = new THREE.DirectionalLight(0xe3c66a, 1.1); dir.position.set(-6, 8, 4); dir.castShadow = true; heroScene.add(dir);

    const baseGroup = new THREE.Group(); heroScene.add(baseGroup);

    const coreMat = new THREE.MeshPhysicalMaterial({
      color: new THREE.Color(0x15171b), metalness: 0.9, roughness: 0.25,
      transmission: 0.35, thickness: 1.2, transparent:true, opacity:0.95,
      emissive: new THREE.Color(0x141414), emissiveIntensity: 0.25
    });
    const goldMat = new THREE.MeshStandardMaterial({
      color: new THREE.Color(0xe3c66a), metalness: 1, roughness: 0.25, emissive: 0x1a1205
    });
    const neonMat = new THREE.MeshStandardMaterial({
      color: new THREE.Color(0x35ffcc), metalness: 0.6, roughness: 0.35, emissive: 0x11332a
    });

    const torus = new THREE.Mesh(new THREE.TorusGeometry(1.2, 0.28, 48, 128), coreMat);
    torus.castShadow = true; torus.receiveShadow = true; baseGroup.add(torus);

    const ring = new THREE.Mesh(new THREE.TorusGeometry(1.6, 0.06, 24, 120), goldMat);
    ring.rotation.x = Math.PI/2; ring.castShadow = true; baseGroup.add(ring);

    const orb = new THREE.Mesh(new THREE.IcosahedronGeometry(0.38, 0), neonMat);
    orb.position.set(0.9, 0.1, 0.1); orb.castShadow = true; baseGroup.add(orb);

    // Parallax pointer influence
    let targetRX = 0, targetRY = 0;
    window.addEventListener('pointermove', (e)=>{
      const x = (e.clientX / window.innerWidth) - 0.5;
      const y = (e.clientY / window.innerHeight) - 0.5;
      targetRY = x * 0.15;
      targetRX = y * 0.08;
    });

    // Scroll camera motion
    const heroScroll = ()=>{
      const t = window.scrollY / window.innerHeight;
      heroCam.position.z = 9 - t * 1.2;
      heroCam.position.y = 2.6 + t * 0.4;
    };
    window.addEventListener('scroll', heroScroll);

    // Animate
    const clock = new THREE.Clock();
    function heroAnimate(){
      const t = clock.getElapsedTime();
      torus.rotation.y += 0.004;
      torus.rotation.x = Math.sin(t * 0.35) * 0.12;
      ring.rotation.z += 0.002;
      orb.position.y = Math.sin(t * 1.2) * 0.12;

      baseGroup.rotation.y += (targetRY - baseGroup.rotation.y) * 0.06;
      baseGroup.rotation.x += (targetRX - baseGroup.rotation.x) * 0.06;

      heroControls.update();
      heroRenderer.render(heroScene, heroCam);
      requestAnimationFrame(heroAnimate);
    }
    heroAnimate();

    // Resize
    const onResize = ()=>{
      heroCam.aspect = window.innerWidth / window.innerHeight; heroCam.updateProjectionMatrix();
      heroRenderer.setSize(window.innerWidth, window.innerHeight);
      productOnResize();
    };
    window.addEventListener('resize', onResize);

    // Parallax text elements
    const parallaxEls = Array.from(document.querySelectorAll('.parallax'));
    window.addEventListener('mousemove', (e)=>{
      const x = (e.clientX / window.innerWidth) - 0.5;
  
