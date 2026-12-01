Table data;

void setup() {
  size(600, 800);
  background(225);
  
  //loading the table into the file 
  data = loadTable("myData.csv");
  
  //the actual method drawing the shapes 
  drawShape();
}

void draw() {
}


//creating the intial array - no colours or varying sizes yet 
void drawShape() {
  for (int row = 2; row < data.getRowCount(); row += 1) {
      int col = (row - 2) % 10;
      int r = (row - 2) / 10;

      circle(20 + col * 40, 20 + r * 50, 35);
  }
}

void colourFill() {
  for (int row = 2; row < data.getRowCount(); row += 1) {
    int col = (row - 2)
  }
}

void colourOutline() {
}

//there should be a method that draws the keys when the space button is pressed
//then, when the button is let go it should remove tha keys
//try to use key pressed method for this section then

void key_square() {
}
