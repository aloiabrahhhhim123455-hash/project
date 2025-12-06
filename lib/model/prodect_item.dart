class ProdectItemodel {
  final String id;
  final String name;
  final String imgurl;
  final String descrption;
  final String catgry;
  final double price;
  bool isfavort;

  ProdectItemodel({
    required this.id,
    required this.name,
    required this.imgurl,
    required this.descrption,
    required this.catgry,
    required this.price,
    this.isfavort = false,
  });
}

List<ProdectItemodel> dummmyprodect = [
  ProdectItemodel(
    id: '1',
    name: 'iphon-13',
    imgurl: 'imges/fadb3082-f14b-4967-acdc-8b1acf5b3d23.png',
    descrption:
        "The iPhone 13 features a sleek design with an aluminum frame, glass back, and Ceramic Shield front, weighing approximately 174 grams. It comes in several colors, including (PRODUCT)RED, Starlight, Midnight, Blue, Pink, and Green. The device sports a 6.1-inch Super Retina XDR OLED display with a resolution of 2532 × 1170 pixels, offering up to 800 nits brightness in normal use and 1200 nits for HDR content. Powered by the A15 Bionic chip and around 4GB of RAM, it delivers excellent performance for apps, gaming,",
    catgry: 'price',
    price: 500,
  ),
  ProdectItemodel(
    id: '1',
    name: 'iphon-11',
    imgurl:
        'imges/b870ca20-57a9-426c-bc14-edf617d76bb9-thumbnail-500x500-70.jpg',
    descrption:
        "The iPhone 11 features a 6.1-inch Liquid Retina HD LCD display with a resolution of 1792 × 828 pixels and True Tone color support. It is powered by Apple’s A13 Bionic chip, providing fast and efficient performance for daily tasks and more demanding applications. The device comes in storage options of 64GB, 128GB, and 256GB, and supports water and dust resistance with an IP68 rating, allowing it to withstand submersion up to 2 meters for 30 minutes. Its design includes a variety of colors such as Black, Green, Yellow, Purple, White, and (PRODUCT)RED. The iPhone 11 has a dual 12MP rear camera system with a wide-angle and ultra-wide lens, featuring Night mode, optical image stabilization, and 4K video recording at up to 60 fps, while the front 12MP camera supports 4K video for selfies and video calls. Battery capacity is 3,110 mAh with support for fast charging and Qi wireless charging, offering up to 17 hours of video playback. Running iOS",
    catgry: 'price',
    price: 300,
  ),
  ProdectItemodel(
    id: '1',
    name: 'samsung-22',
    imgurl: 'imges/ksf.jpg',
    descrption:
        "The samsung-22 features a sleek design with an aluminum frame, glass back, and Ceramic Shield front, weighing approximately 174 grams. It comes in several colors, including (PRODUCT)RED, Starlight, Midnight, Blue, Pink, and Green. The device sports a 6.1-inch Super Retina XDR OLED display with a resolution of 2532 × 1170 pixels, offering up to 800 nits brightness in normal use and 1200 nits for HDR content. Powered by the A15 Bionic chip and around 4GB of RAM, it delivers excellent performance for apps, gaming",
    catgry: 'price',
    price: 700,
  ),
  ProdectItemodel(
    id: '1',
    name: 'iphon-16',
    imgurl: 'imges/im16.jpg',
    descrption:
        "The iPhone 16 features a sleek design with an aluminum frame, glass back, and Ceramic Shield front, weighing approximately 174 grams. It comes in several colors, including (PRODUCT)RED, Starlight, Midnight, Blue, Pink, and Green. The device sports a 6.1-inch Super Retina XDR OLED display with a resolution of 2532 × 1170 pixels, offering up to 800 nits brightness in normal use and 1200 nits for HDR content. Powered by the A15 Bionic chip and around 4GB of RAM, it delivers excellent performance for apps, gaming",
    catgry: 'price',
    price: 16.10,
  ),
  ProdectItemodel(
    id: '1',
    name: 'iphon-11',
    imgurl: 'imges/s-l1600_10.jpeg',
    descrption:
        "The iPhone 13 features a sleek design with an aluminum frame, glass back, and Ceramic Shield front, weighing approximately 174 grams. It comes in several colors, including (PRODUCT)RED, Starlight, Midnight, Blue, Pink, and Green. The device sports a 6.1-inch Super Retina XDR OLED display with a resolution of 2532 × 1170 pixels, offering up to 800 nits brightness in normal use and 1200 nits for HDR content. Powered by the A15 Bionic chip and around 4GB of RAM, it delivers excellent performance for apps, gaming",
    catgry: 'price',
    price: 16.10,
  ),
  ProdectItemodel(
    id: '1',
    name: 'iphon-13',
    imgurl: 'imges/fadb3082-f14b-4967-acdc-8b1acf5b3d23.png',
    descrption:
        "The iPhone 13 features a sleek design with an aluminum frame, glass back, and Ceramic Shield front, weighing approximately 174 grams. It comes in several colors, including (PRODUCT)RED, Starlight, Midnight, Blue, Pink, and Green. The device sports a 6.1-inch Super Retina XDR OLED display with a resolution of 2532 × 1170 pixels, offering up to 800 nits brightness in normal use and 1200 nits for HDR content. Powered by the A15 Bionic chip and around 4GB of RAM, it delivers excellent performance for apps, gaming,",
    catgry: 'price',
    price: 500,
  ),
  ProdectItemodel(
    id: '1',
    name: 'iphon-11',
    imgurl:
        'imges/b870ca20-57a9-426c-bc14-edf617d76bb9-thumbnail-500x500-70.jpg',
    descrption:
        "The iPhone 11 features a 6.1-inch Liquid Retina HD LCD display with a resolution of 1792 × 828 pixels and True Tone color support. It is powered by Apple’s A13 Bionic chip, providing fast and efficient performance for daily tasks and more demanding applications. The device comes in storage options of 64GB, 128GB, and 256GB, and supports water and dust resistance with an IP68 rating, allowing it to withstand submersion up to 2 meters for 30 minutes. Its design includes a variety of colors such as Black, Green, Yellow, Purple, White, and (PRODUCT)RED. The iPhone 11 has a dual 12MP rear camera system with a wide-angle and ultra-wide lens, featuring Night mode, optical image stabilization, and 4K video recording at up to 60 fps, while the front 12MP camera supports 4K video for selfies and video calls. Battery capacity is 3,110 mAh with support for fast charging and Qi wireless charging, offering up to 17 hours of video playback. Running iOS",
    catgry: 'price',
    price: 300,
  ),
];

List<ProdectItemodel> favoriteList = [];
