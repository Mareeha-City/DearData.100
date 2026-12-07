ArrayList<DrinkCircle> drinks = new ArrayList<DrinkCircle>();

Table data;

void setup() {
  size(700, 700);

  data = loadTable("myData.csv", "header");  //loading the table into the csv file
  
  if(data == null) {
    println("CSV file not found");
    return;
  }
  
  print("CSV file loaded");
  println("number of rows: " + data.getRowCount());
  

  textFont(createFont("Dialog", 10));  //changing the text font of the deafauklt one processing has

  for (int row = 0; row < data.getRowCount(); row++) {  //for loop to go through each row in the csv file

    String drink = data.getString(row, "Drinks ").trim();
    String flavour = data.getString(row, "Flavour ").trim();
    String size = data.getString(row, "Size").trim();

    int col = row % 10;
    int r = row / 10;
    float x = 30 + col * 70;
    float y = 30 + r * 70;

    drinks.add(new DrinkCircle(drink, flavour, size, x, y));
  }
}

void draw() {
  background(223,206,227); //background is in draw to constantly refresh it

  //drawss the circles, calling the class
  for (DrinkCircle d : drinks) {
    d.changeSize();
    d.drawCircle();
  }

  for (DrinkCircle d : drinks) {
    if (d.isMouseOver()) {
      d.displayInfo();
    }
  }
}


class DrinkCircle {

  //setting up fields
  String drink;
  String flavour;
  String size;

  float x;
  float y;
  float diameter = 40;

  //creating the constructor
  DrinkCircle(String drink, String flavour, String size, float x, float y) {

    this.drink = drink;
    this.flavour = flavour;
    this.size = size;

    this.x = x;
    this.y = y;
  }
  
  void changeSize() {
    float targetDiameter = 40;  //this is the original and default size of the circles
    
    if (size.equalsIgnoreCase("small")) {
      targetDiameter = 25;
    } else if (size.equalsIgnoreCase("medium")) {
      targetDiameter = 40;
    } else if (size.equalsIgnoreCase("large")) {
      targetDiameter = 55;
    }
    
    float amount = map(mouseX, 0, width, 0, 1);
    amount = constrain(amount, 0, 1);
    
    diameter = lerp(40, targetDiameter, amount);
  }

  void drawCircle() {

    //first, the method goes through each row of the 'drinks' column and fills in the circles
    if (drink.equalsIgnoreCase("matcha")) {
      fill(132, 170, 110);
    } else if (drink.equalsIgnoreCase("iced_tea")) {
      fill(227, 136, 76);
    } else if (drink.equalsIgnoreCase("coffee")) {
      fill(157, 98, 60);
    } else {
      fill(74, 44, 40);
    }

    //rthe method then goes through each row of the 'flavour' column and colours the outline
    
    if (flavour.equalsIgnoreCase("blueberry")) {  //flavours for matcha
      stroke(58, 71, 211);
    } else if (flavour.equalsIgnoreCase("strawberry")) {
      stroke(246, 144, 157);
    } else if (flavour.equalsIgnoreCase("white_choc")) {
      stroke(229, 210, 136);
    } else if (flavour.equalsIgnoreCase("brown_sugar")) {  //flavours for coffee
      stroke(210, 171, 128);
    } else if (flavour.equalsIgnoreCase("mocha")) {
      stroke(113, 74, 54);
    } else if (flavour.equalsIgnoreCase("hot_choc")) {
      stroke(93, 53, 26);
    } else if (flavour.equalsIgnoreCase("peach")) {  //flavours for iced tea
      stroke(218, 167, 85);
    } else if (flavour.equalsIgnoreCase("tropical")) {
      stroke(101, 90, 124);
    } else if (flavour.equalsIgnoreCase("cherry_cola")) {  //flavours for canned_drink
      stroke(155, 26, 43);
    } else if (flavour.equalsIgnoreCase("lemonade")) {
      stroke(240, 192, 29);
    } else if (flavour.equalsIgnoreCase("straw_lemonade")) {
      stroke(253, 128, 150);
    } else if (flavour.equalsIgnoreCase("lychee")) {
      stroke(249, 154, 171);
    }

    //now, create the actual circles
    strokeWeight(5);

    circle(x, y, diameter);
  }

  //method to check whether the mouse is hovering over a circle

  boolean isMouseOver() {
    float distance = dist(mouseX, mouseY, x, y);

    if (distance < diameter/2) {
      return true;
    } else {
      return false;
    }
  }

  void displayInfo() {

    float boxX = mouseX + 15;
    float boxY = mouseY + 15;

    if (boxX + 170 > width) {
      boxX = mouseX - 185;
    }

    if (boxY + 90 > height) {
      boxY = mouseY - 105;
    }

    fill(239, 225, 242);
    stroke(50);
    strokeWeight(1);

    rect(boxX, boxY, 170, 90, 8);

    fill(25);
    textSize(12);
    textAlign(LEFT);

    text("drink: " + drink, boxX + 10, boxY + 20);
    text("flavour: " + flavour, boxX + 10, boxY + 42);
    text("size: " + size, boxX + 10, boxY + 64);
  }
}
