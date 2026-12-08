ArrayList<DrinkCircle> drinks = new ArrayList<DrinkCircle>();  //creating an arraylist to store all the objects from drinkcircle

Table data;  //table variable is declared to hold the information from the csv file

void setup() {
  size(700, 700);

  data = loadTable("myData.csv", "header");  //loading the table from csv file
  
  if(data == null) {  //a check - checks if the csv file was loaded into the data
    println("CSV file not found");  //the csv file was not loaded 
    return;
  }
  
  print("CSV file loaded");
  println("number of rows: " + data.getRowCount());  //the csv file was loaded 
  

  textFont(createFont("Dialog", 10));  //changing the text font of the deafauklt one processing has

  for (int row = 0; row < data.getRowCount(); row++) {  //for loop to go through each row in the csv file
  //saves each row as an object into the arraylist
    String drink = data.getString(row, "Drinks ").trim();   
    String flavour = data.getString(row, "Flavour ").trim();  
    String size = data.getString(row, "Size").trim();

    int col = row % 10;  //calculates which column the circle should be in
    int r = row / 10;  //calculates which row the circle should be in 
    float x = 30 + col * 70;  //calculating the circle's x position
    float y = 30 + r * 70;  //calculating circle's y position 
    
    //adding each new drink circle object to the arraylist, saving the x and y position 
    drinks.add(new DrinkCircle(drink, flavour, size, x, y));  
  }
}

void draw() {
  background(223,206,227); //background is in draw to constantly refresh it

  //draws the circles, changes the size of the circles 
  for (DrinkCircle d : drinks) {
    d.changeSize();
    d.drawCircle();
  }
  
  //checks whether the mouse is being displayed, displays information box 
  for (DrinkCircle d : drinks) {
    if (d.isMouseOver()) {
      d.displayInfo();
    }
  }
}

class DrinkCircle {  //main class of the sketch is declared

  //setting up fields, storing drink, flavour, size, x, y of circles
  //diameter is set to a defualt of 40 
  String drink;
  String flavour;
  String size;

  float x;
  float y;
  float diameter = 40;

  //creating the constructor
  //is run whenever a new drinkcircle object is created, recieving information about it
  DrinkCircle(String drink, String flavour, String size, float x, float y) {
    
    //assigns the drink information to the current object's fields
    this.drink = drink;
    this.flavour = flavour;
    this.size = size;

    this.x = x;
    this.y = y;
  }
  
  //method to change circle size depending on size column
  void changeSize() {
    float targetDiameter = 40;  //this is the original and default size of the circles
    
    if (size.equalsIgnoreCase("small")) {  //these if statements check the datapoints to change circle size
      targetDiameter = 25;
    } else if (size.equalsIgnoreCase("medium")) {
      targetDiameter = 40;
    } else if (size.equalsIgnoreCase("large")) {
      targetDiameter = 55;
    }
    
    //maps the mouse's horixontal position between the values 0 and 1, making sure it can only stay that way 
    //lerp gradually chnages the diameter from 40 pixels to the now targetdiameter
    float amount = map(mouseX, 0, width, 0, 1);
    amount = constrain(amount, 0, 1);
    
    diameter = lerp(40, targetDiameter, amount);  //makes circle change size gradually
  }
  
  //method to actually create the circles 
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

    //the method now through each row of the 'flavour' column and colours the outline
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

    //draws the circle using the x and y positions from the constructor, as well as the current diameter 
    strokeWeight(5);

    circle(x, y, diameter);
  }

  //method to check whether the mouse is hovering over a circle
  boolean isMouseOver() {
    float distance = dist(mouseX, mouseY, x, y);  //calculates the distance between the mouse and centre of the circle
    
    //returns true or false whether the mouse is inside the circle or not 
    if (distance < diameter/2) {
      return true;
    } else {
      return false;
    }
  }
  
  //method for the info box - deciding size, making sure it stays in the sketch 
  void displayInfo() {
    
    //box is slightly below mouse, as to not cover it or the circle - better readability
    float boxX = mouseX + 15;
    float boxY = mouseY + 15;
    
    //if statements to amke sure the box will be inside the sketch
    //if box is too far to the right, move it to the left instead 
    if (boxX + 170 > width) {
      boxX = mouseX - 185;
    }
    
    //if box is too far down, move it upwards instead 
    if (boxY + 90 > height) {
      boxY = mouseY - 105;
    }
    
    //creating the actual box 
    fill(239, 225, 242);
    stroke(50);
    strokeWeight(1);

    rect(boxX, boxY, 170, 90, 8);
    
    //creating the text inside the box 
    fill(25);
    textSize(15);
    textAlign(LEFT);
    
    //displays the drink, flavour and size of that specific circle (object) in the box
    text("drink: " + drink, boxX + 10, boxY + 20);
    text("flavour: " + flavour, boxX + 10, boxY + 42);
    text("size: " + size, boxX + 10, boxY + 64);
  }
}
