

class Category {
  final String image;
  final String title;

  Category({required this.image, required this.title});
}

List<Category> categoriesMap = [
  Category(image: 'images/cookies.jpeg', title: 'Cookies'),
  Category(image: 'images/iced_tea.jpg', title: 'Iced Tea'),
  Category(image: 'images/lemonade.jpg', title: 'Lemonade'),
  Category(image: 'images/orange_juice.jpg', title: 'Orange Juice'),
];

class Product {
  final String imageName;
  final String title;

  Product({required this.imageName, required this.title});
}

List<Product> _fruits = [
  Product(imageName: 'images/cookies.jpeg', title: 'Cookies'),
  Product(imageName: 'images/iced_tea.jpg', title: 'Iced Tea'),
  Product(imageName: 'images/lemonade.jpg', title: 'Lemonade'),
  Product(imageName: 'images/orange_juice.jpg', title: 'Orange Juice'),
];

List<Product> _vegetables = [
  Product(imageName: 'images/apples.jpg', title: 'Apples'),
  Product(imageName: 'images/banana.jpg', title: 'Bananas'),
  Product(imageName: 'images/beans.jpg', title: 'Beans'),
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
