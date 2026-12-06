ArrayList<DrinkCircle> drinks = new ArrayList<DrinkCircle>();

Table data;

void setup() {
  size(600, 700);

  data = loadTable("myData.csv", "header");  //loading the table into the csv file
  
  textFont(createFont("Lexend", 10));  //changing the text font of the deafauklt one processing has
  
  for (int row = 0; row < data.getRowCount(); row++) {  //for loop to go through each row in the csv file
    
    String drink = data.getString(row, "Drinks").trim();
    String flavour = data.getString(row, "Flavour ").trim();
    String size = data.getString(row, "Size").trim();
    
    int col = row % 10;
    int r = row / 10;
    
    drinks.add(new DrinkCircle(drink, flavour, size, x, y));
  }
}

void draw() {
  background(150); //background is in draw to constantly refresh it 
  
  //drawss the circles, calling the class 
  for (DrinkCircle d : drinks) {
    d.drawCircle();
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
    
    //outlines for matcha 
    if (flavour.equalsIgnoreCase("blueberry")) {
      stroke(58, 71, 211);
    } else if (flavour.equalsIgnoreCase("stawberry")) {
      stroke(246, 144, 157);
    } else if (flavour.equalsIgnoreCase("white_choc")) {
      stroke(229, 210, 136);
    }
    
    //outlines for coffee
    if (flavour.equalsIgnoreCase("brown_sugar")) {
      stroke(210, 171, 128);
    } else if (flavour.equalsIgnoreCase("mocha")) {
      stroke(113, 74, 54);
    } else if (flavour.equalsIgnoreCase("hot_choc")) {
      stroke(93, 53, 26);
    }
  
  //outlines for iced tea 
  if (flavour.equalsIgnoreCase("peach")) {
    stroke(218, 167, 85);
  } else if (flavour.equalsIgnoreCase("tropical")) {
    stroke(101, 90, 124);
  }
  
  //outlines for canned_drink
  if (flavour.equalsIgnoreCase("cherry_cola")) {
    stroke(155, 26, 43);
  } else if (flavour.equalsIgnoreCase("lemonade")) {
    stroke(240, 192, 29);
  } else if (flavour.equalsIgnoreCase("strawberry_lemonade")) {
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
    
    fill(255);
    stroke(50);
    strokeWeight(1);
    
    rect(boxX, boxY, 170, 90, 8);
    
    fill(30);
    textSize(12);
    textAlign(LEFT);
    
    text("drink: " + drink, boxX + 10, boxY + 20);
    text("flavour: " + flavour, boxX + 10, boxY + 42);
    text("size: " + size, boxX + 10, boxY + 64);
  }
}
