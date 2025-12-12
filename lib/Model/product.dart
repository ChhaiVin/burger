class Product {
  String image;
  String name;
  String des;
  double price;
   String type;

  Product({
    required this.image,
    required this.name,
    required this.des,
    required this.price,
    required this.type,
  });
}

List<Product> productlist = [
  Product(
    image: "asset/image/burger.png",
    name: "Burger",
    des:
        "A burger is a patty of ground beef grilled and placed between two halves of a bun. Slices of raw onion, lettuce, bacon, mayonnaise, and other ingredients add flavor. Burgers are considered an American food but are popular around the world.",
    price: 2.00,
    type: "Burger",
  ),
  Product(
    image: "asset/image/pizza.png",
    name: "Pizza",
    des:
        "Pizza is an Italian dish typically consisting of a flat base of leavened wheat-based dough topped with tomato, cheese, and other ingredients, baked at a high temperature, traditionally in a wood-fired oven.",
    price: 8.00,
    type: "Pizza",
  ),
  Product(
    image: "asset/image/coca.png",
    name: "Drink",
    des: "",
    price: 8.00,
    type: "Drink",
  ),
  Product(
    image: "asset/image/fries.png",
    name: "Fries",
    des: "",
    price: 3.00,
    type: "Fries",
  ),
  Product(
    image: "asset/image/cheeseburger.png",
    name: "CheeseBurger",
    des: "",
    price: 4.00,
    type: "Burger",
  ),
];
