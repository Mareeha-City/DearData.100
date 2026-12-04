final String[] DRINKS = {"matcha", "coffee", "iced_tea", "canned_drink"};

Table data;

void setup() {
  size(600, 700);
  background(150);

  data = loadTable("myData.csv", "header");  //loading the table into the csv file
  
  //Table table = loadTable("myData.csv", "header, csv");
  //for (TableRow row:table.rows()) {
  //  classname.add(new classname(row)
  
}

void draw() {
  colours();
}


void drawShape(int row) {
  int col = row % 10;
  int r = row / 10;

  strokeWeight(4);
  circle(30 + col * 60, 30 + r * 70, 40);
}

//add this to a circle
void colours() {
  for (int row = 0; row < data.getRowCount(); row += 1) {

    String drink = data.getString(row, "Drinks ");

    if (drink.equalsIgnoreCase("matcha")) {
      fill(132, 170, 110);
    } else if (drink.equalsIgnoreCase("iced_tea")) {
      fill(227, 136, 76);
    } else if (drink.equalsIgnoreCase("coffee")) {
      fill(157, 98, 60);
    } else {
      fill(74, 44, 40);
    }

    String flavour = data.getString(row, "Flavour ");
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


//new colours(rows);

//methods in classes should not be void



void key_square() {  //this is the method creating the key, and how it appears
}

//there should be another interactable section where from left to right, the circles change to the right size
