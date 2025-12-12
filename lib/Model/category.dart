class Category {
  String image;
  String name;

  Category({required this.image, required this.name});
}

List<Category> categorylist = [
  Category(image: "asset/image/burger.png", name: "All"),
  Category(image: "asset/image/burger.png", name: "Burger"),
  Category(image: "asset/image/pizza.png", name: "Pizza"),
  Category(image: "asset/image/coca.png", name: "Drink"),
  Category(image: "asset/image/fries.png", name: "Fries"),
];
