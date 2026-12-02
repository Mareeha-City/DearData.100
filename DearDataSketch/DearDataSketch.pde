Table data;

void setup() {
  size(600, 800);
  background(225);
  
  data = loadTable("myData.csv");  //loading the table into the csv file 
  
  drawShape();  //drawing the shapes - no colour or size change
}

void draw() {
}


void drawShape() {  //this is the original method to create the basic circles
  for (int row = 2; row < data.getRowCount(); row += 1) {
      int col = (row - 2) % 10;
      int r = (row - 2) / 10;

      circle(20 + col * 40, 20 + r * 50, 35);
  }
}

void colourFill() {  //this is the method that changes the fill colour
  for (int row = 2; row < data.getRowCount(); row += 1) {
    int col = (row - 2);
    int r = (row - 2) / 10;
  }
}

void colourOutline() {  //this is the method that changes the outline colour
}

//there should be a method that draws the keys when the space button is pressed
//then, when the button is let go it should remove tha keys
//try to use key pressed method for this section then

void key_square() {  //this is the method creating the key, and how it appears 
  
}
