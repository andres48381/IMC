// 1. VARIABLES PRINCIPALES
String textoPeso = "";
String textoCm = "";
int campoActivo = 1; // 1 = Peso, 2 = Altura

int peso = 0;
int centimetros = 0;
float imc = 0;
String estado = "";

void setup() {
  fullScreen();
  orientation(PORTRAIT);
  textAlign(CENTER, CENTER);
}

void draw() {
  background(40);
  textSize(24 * displayDensity);
  
  // --- SECCIÓN 1: PESO ---
  fill(campoActivo == 1 ? color(80, 150, 100) : color(70));
  rect(width * 0.1, height * 0.12, width * 0.8, height * 0.09, 15);
  fill(255);
  text("Peso (kg): " + textoPeso, width / 2, height * 0.165);

  // --- SECCIÓN 2: ALTURA ---
  fill(campoActivo == 2 ? color(80, 150, 100) : color(70));
  rect(width * 0.1, height * 0.24, width * 0.8, height * 0.09, 15);
  fill(255);
  text("Altura (cm): " + textoCm, width / 2, height * 0.285);

  // --- RESULTADO ---
  if (imc > 0) {
    fill(100, 220, 255);
    text("IMC: " + nf(imc, 0, 1), width / 2, height * 0.52);
    text(estado, width / 2, height * 0.59);
  } else {
    fill(180);
    text("Toca un cuadro para escribir", width / 2, height * 0.52);
  }

  // --- PIE DE PÁGINA (CRÉDITOS DEL CURSO) ---
  fill(170);
  textSize(15 * displayDensity);
  text("EL MUNDO DE LA PROGRAMACION", width / 2, height * 0.80);
  
  fill(130);
  textSize(12 * displayDensity);
  text("ANDRES BARROSO GARCIA", width / 2, height * 0.835);
}

void mousePressed() {
  if (mouseY < height * 0.22) {
    campoActivo = 1;
    openKeyboard();
  } else {
    campoActivo = 2;
    openKeyboard();
  }
}

void keyPressed() {
  if (key == BACKSPACE /*|| key == 8 || key == 127 || keyCode == 67*/) {
    textoPeso = textoCm = "";
  } 
  else if (key >= '0' && key <= '9') {
    if (campoActivo == 1) textoPeso += key;
    if (campoActivo == 2) textoCm += key;
    calcularIMC();
  }
}

void calcularIMC() {
  peso = int(textoPeso);
  centimetros = int(textoCm);
  
  if (peso > 0 && centimetros > 0) {
    float metros = centimetros / 100.0;
    imc = peso / (metros * metros);
    
    if (imc < 18.5) {
      estado = "Bajo peso";
    } else if (imc < 25) {
      estado = "Peso normal";
    } else if (imc < 30) {
      estado = "Sobrepeso";
    } else {
      estado = "Obesidad";
    }
  } else {
    imc = 0;
  }
}
