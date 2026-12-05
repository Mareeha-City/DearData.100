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
    
  }
}

void draw() {
  background(150);
  colours();
}


void drawShape(int row) {
  int col = row % 10;
  int r = row / 10;

  strokeWeight(5);
  circle(30 + col * 60, 30 + r * 70, 40);
}

//add this to a circle
void colours() {
  for (int row = 0; row < data.getRowCount(); row += 1) {

    //String drink = data.getString(row, "Drinks ");

    if (drink.equalsIgnoreCase("matcha")) {
      fill(132, 170, 110);
    } else if (drink.equalsIgnoreCase("iced_tea")) {
      fill(227, 136, 76);
    } else if (drink.equalsIgnoreCase("coffee")) {
      fill(157, 98, 60);
    } else {
      fill(74, 44, 40);
    }

    //String flavour = data.getString(row, "Flavour ");
    //the colour pallete for the matcha
    if (flavour.equalsIgnoreCase("blueberry")) {
      stroke(58, 71, 211);
    } else if (flavour.equalsIgnoreCase("strawberry")) {
      stroke(246, 144, 157);
    } else if (flavour.equalsIgnoreCase("white_choc")) {
      stroke(229, 210, 136);
    }

    //the colour pallete for coffee
    if (flavour.equalsIgnoreCase("brown_sugar")) {
      stroke(210, 171, 128);
    } else if (flavour.equalsIgnoreCase("mocha")) {
      stroke(113, 74, 54);
    } else if (flavour.equalsIgnoreCase("hot_choc")) {
      stroke(93, 53, 26);
    }

    //iced tea colour pallete

    if (flavour.equalsIgnoreCase("peach")) {
      stroke(218, 167, 85);
    } else if (flavour.equalsIgnoreCase("tropical")) {
      stroke(101, 90, 124);
    }

    //canned drink flavours

    if (flavour.equalsIgnoreCase("cherry_cola")) {
      stroke(155, 26, 43);
    } else if (flavour.equalsIgnoreCase("lemonade")) {
      stroke(240, 192, 29);
    } else if (flavour.equalsIgnoreCase("strawberry_lemonade")) {
      stroke(253, 128, 150);
    } else if (flavour.equalsIgnoreCase("lychee")) {
      stroke(249, 154, 171);
    }

    drawShape(row);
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
  }
  
}
