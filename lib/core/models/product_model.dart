class Product {
  final String name;
  final String price;
  final String imagePath;
  final String path;

  Product({
    required this.name,
    required this.price,
    required this.imagePath,
    required this.path,
  });
}

final List<Product> products = [
  Product(
    name: "Yamaha P-125 Digital Piano",
    price: "\$300.00",
    imagePath: "assets/products/Yamaha P-125 Digital Piano.jpg",
    path: "/p/earth-sky-planter-4awkk-nazcb-gcywh",
  ),
  Product(
    name: "Yamaha P-125 Digital Piano",
    price: "\$350.00",
    imagePath: "assets/products/Yamaha P-125 Digital Piano 1.webp",
    path: "/p/milk-dip-cup-92wf6-abmpj-6esj4",
  ),
  Product(
    name: "Roland TD-07KV Electronic Drum Kit",
    price: "\$400.00",
    imagePath: "assets/products/Roland TD-07KV Electronic Drum Kit.jpg",
    path: "/p/country-feast-set-3nybt-zczh5-wgtmx",
  ),
  Product(
    name: "Martin D-28 Acoustic Guitar",
    price: "\$500.00",
    imagePath: "assets/products/Martin D-28 Acoustic Guitar.jpg",
    path: "/p/golden-mist-cup-weny8-tys2x-8wd7b",
  ),
  Product(
    name: "Korg Minilogue XD Analog Synthesizer",
    price: "\$500.00",
    imagePath: "assets/products/Korg Minilogue XD Analog Synthesizer.jpg",
    path: "/p/spring-bowl-rltkk-4a48k-4g5hd",
  ),
  Product(
    name: "Shure SM58 Dynamic Vocal Microphone",
    price: "\$600.00",
    imagePath: "assets/products/Shure SM58 Dynamic Vocal Microphone.jpg",
    path: "/p/harvest-moon-cup-5fc72-96b49-wa5pc",
  ),
];
