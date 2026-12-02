Table data;

void setup() {
  size(600, 800);
  background(225);
  
  data = loadTable("myData.csv", "header");  //loading the table into the csv file 
  
  colourFill();
  
}

void draw() {
}


void drawShape(int row) {
  int col = (row - 1) % 10;
  int r = (row - 1) / 10;
  
  strokeWeight(4);
  circle(20 + col * 40, 30 + r * 50, 35);
}

void colourFill() {
  for (int row = 1; row < data.getRowCount(); row += 1) {

    String drink = data.getString(row, "Drinks ");

    if (drink.equalsIgnoreCase("matcha")) {
      fill(132, 170, 110);
    } else if (drink.equalsIgnoreCase("iced_tea")) {
      fill(230, 191, 151);
    } else if (drink.equalsIgnoreCase("coffee")) {
      fill(186, 128, 88);
    } else {
      fill(74, 44, 40);
    }

    drawShape(row);
  }
}

void colourOutline() {  //this is the method that changes the outline colour
}

//there should be a method that draws the keys when the space button is pressed
//then, when the button is let go it should remove tha keys
//try to use key pressed method for this section then

void key_square() {  //this is the method creating the key, and how it appears 
  
}
