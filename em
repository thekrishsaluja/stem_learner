<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Electromagnetism Learning</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      margin: 0;
      padding: 0;
      background: #f5f7fa;
      color: #333;
    }
    header {
      background: #1e3a8a;
      color: white;
      padding: 20px;
      text-align: center;
    }
    nav {
      margin: 10px;
      text-align: center;
    }
    nav a {
      margin: 0 15px;
      text-decoration: none;
      color: #1e3a8a;
      font-weight: bold;
    }
    .content {
      max-width: 900px;
      margin: auto;
      padding: 20px;
    }
    section {
      margin-bottom: 40px;
    }
    h2 {
      color: #1e3a8a;
    }
    .demo {
      background: white;
      border: 1px solid #ddd;
      border-radius: 10px;
      padding: 15px;
      margin-top: 15px;
      text-align: center;
    }
    canvas {
      border: 1px solid #aaa;
      margin-top: 10px;
    }
    button, input[type=range] {
      margin: 10px;
    }
  </style>
</head>
<body>
  <header>
    <h1>Electromagnetism Interactive Learning</h1>
  </header>
  <nav>
    <a href="index.html">Home</a>
    <a href="orgchem.html">Organic Chemistry</a>
    <a href="em.html">Electromagnetism</a>
  </nav>
  <div class="content">
    <section>
      <h2>1. Coulomb’s Law</h2>
      <p>Coulomb’s Law describes the electric force between two charges:</p>
      <p><b>F = k * q<sub>1</sub> * q<sub>2</sub> / r²</b></p>
      <div class="demo">
        <p>Drag charges and see force lines update:</p>
        <canvas id="coulombCanvas" width="400" height="300"></canvas>
      </div>
    </section>

    <section>
      <h2>2. Electric Fields</h2>
      <p>The electric field at a point is the force per unit charge. Field lines show the direction and strength.</p>
      <div class="demo">
        <p>Toggle field visualization:</p>
        <button onclick="drawField()">Show Field Lines</button>
        <canvas id="fieldCanvas" width="400" height="300"></canvas>
      </div>
    </section>

    <section>
      <h2>3. Magnetic Fields</h2>
      <p>Magnetic fields arise from moving charges (currents). Right-hand rule determines direction.</p>
      <div class="demo">
        <p>Adjust current to see field strength around a wire:</p>
        <input type="range" id="currentSlider" min="0" max="10" value="5" oninput="drawMagneticField()">
        <label id="currentLabel">Current: 5A</label>
        <canvas id="magneticCanvas" width="400" height="300"></canvas>
      </div>
    </section>

    <section>
      <h2>4. Faraday’s Law</h2>
      <p>A changing magnetic flux induces an electromotive force (emf). This is the principle behind electric generators.</p>
      <div class="demo">
        <p>Rotate coil through magnetic field:</p>
        <input type="range" id="angleSlider" min="0" max="360" value="0" oninput="drawFaraday()">
        <label id="angleLabel">Angle: 0°</label>
        <canvas id="faradayCanvas" width="400" height="300"></canvas>
      </div>
    </section>

    <section>
      <h2>5. Maxwell’s Equations</h2>
      <p>The four fundamental laws unifying electricity and magnetism:</p>
      <ul>
        <li>Gauss’s Law (Electric Fields)</li>
        <li>Gauss’s Law for Magnetism</li>
        <li>Faraday’s Law</li>
        <li>Ampère-Maxwell Law</li>
      </ul>
      <p>These form the foundation of classical electromagnetism.</p>
    </section>
  </div>

  <script>
    // Coulomb’s Law Demo
    const coulombCanvas = document.getElementById("coulombCanvas");
    const cCtx = coulombCanvas.getContext("2d");
    function drawCoulomb() {
      cCtx.clearRect(0,0,400,300);
      cCtx.beginPath();
      cCtx.arc(120,150,20,0,2*Math.PI);
      cCtx.fillStyle="red";
      cCtx.fill();
      cCtx.beginPath();
      cCtx.arc(280,150,20,0,2*Math.PI);
      cCtx.fillStyle="blue";
      cCtx.fill();
      cCtx.beginPath();
      cCtx.moveTo(140,150);
      cCtx.lineTo(260,150);
      cCtx.strokeStyle="black";
      cCtx.stroke();
    }
    drawCoulomb();

    // Electric Field Demo
    const fieldCanvas = document.getElementById("fieldCanvas");
    const fCtx = fieldCanvas.getContext("2d");
    function drawField(){
      fCtx.clearRect(0,0,400,300);
      for(let x=50;x<400;x+=50){
        for(let y=50;y<300;y+=50){
          fCtx.beginPath();
          fCtx.moveTo(x,y);
          fCtx.lineTo(x+10,y);
          fCtx.strokeStyle="green";
          fCtx.stroke();
        }
      }
    }

    // Magnetic Field Demo
    const magneticCanvas = document.getElementById("magneticCanvas");
    const mCtx = magneticCanvas.getContext("2d");
    const currentSlider = document.getElementById("currentSlider");
    const currentLabel = document.getElementById("currentLabel");
    function drawMagneticField(){
      const current = currentSlider.value;
      currentLabel.innerText = "Current: "+current+"A";
      mCtx.clearRect(0,0,400,300);
      for(let r=30;r<150;r+=30){
        mCtx.beginPath();
        mCtx.arc(200,150,r,0,2*Math.PI);
        mCtx.strokeStyle="blue";
        mCtx.stroke();
      }
    }
    drawMagneticField();

    // Faraday’s Law Demo
    const faradayCanvas = document.getElementById("faradayCanvas");
    const faCtx = faradayCanvas.getContext("2d");
    const angleSlider = document.getElementById("angleSlider");
    const angleLabel = document.getElementById("angleLabel");
    function drawFaraday(){
      const angle = angleSlider.value;
      angleLabel.innerText = "Angle: "+angle+"°";
      faCtx.clearRect(0,0,400,300);
      faCtx.save();
      faCtx.translate(200,150);
      faCtx.rotate(angle*Math.PI/180);
      faCtx.strokeRect(-50,-30,100,60);
      faCtx.restore();
    }
    drawFaraday();
  </script>
</body>
</html>
