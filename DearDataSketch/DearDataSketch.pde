Table data;

void setup() {
  size(600, 700);
  background(250);
  
  data = loadTable("myData.csv", "header");  //loading the table into the csv file 
  
}

void draw() {
  
  colourFill();
}


void drawShape(int row) {
  int col = row % 10;
  int r = row / 10;
  
  strokeWeight(4);
  circle(30 + col * 60, 30 + r * 70, 40);
}

void colourFill() {
  for (int row = 0; row < data.getRowCount(); row += 1) {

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

//there should be another interactable section where from left to right, the circles change to the right size 
