//pallette
color cream = #FCFBE3;
color lightBrown = #DDCAAA;
color mediumBrown = #BC8542;
color darkBrown = #9F642C;
color darkestBrown = #6E3722;
color white = #FFFFFF;

//variables for color selections
color selectedColor;

//button configuration
int numButtons = 3;
int buttonX = 100;
int buttonDiameter = 100;
int[] buttonY = {100, 300, 500};
color[] buttonColors;

void setup() {
  size(800, 800);
  strokeWeight(5);
  stroke(darkestBrown);
  selectedColor = darkBrown;

  buttonColors = new color[]{lightBrown, mediumBrown, darkBrown};
} //setup end ====================

void draw() {
  background(cream);

  //buttons
  for (int i = 0; i < numButtons; i++) {
    drawButton(buttonX, buttonY[i], buttonDiameter, buttonColors[i]);
  }

  //indicator
  stroke(darkestBrown);
  fill(selectedColor);
  square(300, 100, 400);
} //end of draw =========================

// Draws a circular color button with a hover highlight effect.
void drawButton(int x, int y, int diameter, color btnColor) {
  if (dist(x, y, mouseX, mouseY) < diameter / 2) {
    stroke(white);
  } else {
    stroke(darkestBrown);
  }
  fill(btnColor);
  circle(x, y, diameter);
}

void mouseReleased() {
  for (int i = 0; i < numButtons; i++) {
    if (dist(buttonX, buttonY[i], mouseX, mouseY) < buttonDiameter / 2) {
      selectedColor = buttonColors[i];
    }
  }
} //end mouseReleased ===================
