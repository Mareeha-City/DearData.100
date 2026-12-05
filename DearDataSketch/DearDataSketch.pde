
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
    
    drinks.add(new DrinkCircle(drink, flavour, size, x, y));
  }
}

void draw() {
  background(150); //background is in draw to constantly refresh it 
  
  for (drinkCircle d : drinks) {
    d.circles();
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
  
  void circles() {
    
    //first, the method goes through each row and fills in the circles depending on the Drinks column
    if (drink.equalsIgnoreCase("matcha")) {
      fill(132, 170, 110);
    } else if (drink.equalsIgnoreCase("iced_tea")) {
      fill(227, 136, 76);
    } else if (drink.equalsIgnoreCase("coffee")) {
      fill(157, 98, 60);
    } else {
      fill(74, 44, 40);
    }
    
  }
  
}
