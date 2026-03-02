class Product {
  final String name;
  final String price;
  final String imagePath;

  Product({
    required this.name,
    required this.price,
    required this.imagePath,
  });
}

final List<Product> products = [
  Product(
    name: "Yamaha P-125 Digital Piano",
    price: "\$300.00",
    imagePath: "assets/products/Yamaha P-125 Digital Piano.jpg",
  ),
  Product(
    name: "Yamaha P-125 Digital Piano",
    price: "\$350.00",
    imagePath: "assets/products/Yamaha P-125 Digital Piano 1.jpg",
  ),
  Product(
    name: "Roland TD-07KV Electronic Drum Kit",
    price: "\$400.00",
    imagePath: "assets/products/Roland TD-07KV Electronic Drum Kit.jpg",
  ),
  Product(
    name: "Martin D-28 Acoustic Guitar",
    price: "\$500.00",
    imagePath: "assets/products/Martin D-28 Acoustic Guitar.jpg",
  ),
  Product(
    name: "Korg Minilogue XD Analog Synthesizer",
    price: "\$500.00",
    imagePath: "assets/products/Korg Minilogue XD Analog Synthesizer.jpg",
  ),
  Product(
    name: "Shure SM58 Dynamic Vocal Microphone",
    price: "\$600.00",
    imagePath: "assets/products/Shure SM58 Dynamic Vocal Microphone.jpg",
  ),
];
