class Category {
  final String image;
  final String title;

  Category({required this.image, required this.title});
}

List<Category> categoriesMap = [
  Category(image: 'images/fruits.jpg', title: 'Fruits'),
  Category(image: 'images/veggies.jpg', title: 'Vegetables'),
  Category(image: 'images/snacks.jpg', title: 'Snacks'),
  Category(image: 'images/beverages.jpg', title: 'Beverages'),
  Category(image: 'images/fashion.jpg', title: 'Fashion'),
  Category(image: 'images/gadgets.jpg', title: 'Gadgets'),
  Category(image: 'images/shoes.jpg', title: 'Footwear'),
  Category(image: 'images/cosmetics.jpeg', title: 'Cosmetics'),
];

class Product {
  final String imageName;
  final String title;

  Product({required this.imageName, required this.title});
}

List<Product> _fruits = [
  Product(imageName: 'images/apples.jpg', title: 'Apples'),
  Product(imageName: 'images/bananas.jpg', title: 'Bananas'),
  Product(imageName: 'images/mangoes.jpg', title: 'Mangoes'),
  Product(imageName: 'images/guava.jpg', title: 'Guava'),
  Product(imageName: 'images/pears.jpg', title: 'Pears'),
  Product(imageName: 'images/grapes.jpg', title: 'Grapes'),
];

List<Product> _vegetables = [
  Product(imageName: 'images/apples.jpg', title: 'Apples'),
  Product(imageName: 'images/banana.jpg', title: 'Bananas'),
  Product(imageName: 'images/beans.jpg', title: 'Beans'),
  Product(imageName: 'images/carrots.jpg', title: 'Carrots'),
  Product(imageName: 'images/carrots.jpg', title: 'Carrots'),
];

List<Product> _snacks = [
  Product(imageName: 'images/apples.jpg', title: 'Apples'),
  Product(imageName: 'images/banana.jpg', title: 'Bananas'),
  Product(imageName: 'images/beans.jpg', title: 'Beans'),
  Product(imageName: 'images/carrots.jpg', title: 'Carrots'),
];

List<Product> _beverages = [
  Product(imageName: 'images/apples.jpg', title: 'Apples'),
  Product(imageName: 'images/banana.jpg', title: 'Bananas'),
  Product(imageName: 'images/beans.jpg', title: 'Beans'),
  Product(imageName: 'images/carrots.jpg', title: 'Carrots'),
];

List<Product> _fashion = [
  Product(imageName: 'images/apples.jpg', title: 'Apples'),
  Product(imageName: 'images/banana.jpg', title: 'Bananas'),
  Product(imageName: 'images/beans.jpg', title: 'Beans'),
  Product(imageName: 'images/carrots.jpg', title: 'Carrots'),
];

List<Product> _gadgets = [
  Product(imageName: 'images/apples.jpg', title: 'Apples'),
  Product(imageName: 'images/banana.jpg', title: 'Bananas'),
  Product(imageName: 'images/beans.jpg', title: 'Beans'),
  Product(imageName: 'images/carrots.jpg', title: 'Carrots'),
];

List<Product> _footwear = [
  Product(imageName: 'images/apples.jpg', title: 'Apples'),
  Product(imageName: 'images/banana.jpg', title: 'Bananas'),
  Product(imageName: 'images/beans.jpg', title: 'Beans'),
  Product(imageName: 'images/carrots.jpg', title: 'Carrots'),
];

List<Product> _cosmetics = [
  Product(imageName: 'images/apples.jpg', title: 'Apples'),
  Product(imageName: 'images/banana.jpg', title: 'Bananas'),
  Product(imageName: 'images/beans.jpg', title: 'Beans'),
  Product(imageName: 'images/carrots.jpg', title: 'Carrots'),
];

Map<String, List<Product>> productsMap = {
  'Fruits': _fruits,
  'Vegetables': _vegetables,
  'Snacks': _snacks,
  'Beverages': _beverages,
  'Fashion': _fashion,
  'Gadgets': _gadgets,
  'Footwear': _footwear,
  'Cosmetics': _cosmetics,
};
