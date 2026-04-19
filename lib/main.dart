import 'package:flutter/material.dart';

// 🔥 Global sepet listesi
List<Map<String, dynamic>> cart = [];

void main() {
  runApp(MyApp());
}

// 🔥 Ana uygulama
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini Katalog',

      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Color(0xFFF5EDE3), // sütlü kahve
      ),

      home: HomePage(),
    );
  }
}

// 🔥 Ana sayfa
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

// 🔥 Ana sayfa state
class _HomePageState extends State<HomePage> {

  // 🔥 Ürün listesi
  final List<Map<String, dynamic>> products = [
    {
      "name": "Kulaklık",
      "image": "assets/images/airpods.jpg",
      "description": "Kablosuz kulaklık",
       "price": 1000,
      "features": {"Batarya": "20 Saat", "Bağlantı": "Bluetooth"}
    },
    {
      "name": "Telefon",
      "image": "assets/images/phone.jpg",
      "description": "Akıllı telefon",
       "price": 7000,
      "features": {"RAM": "8 GB", "Depolama": "128 GB"}
    },
    {
      "name": "Laptop",
      "image": "assets/images/laptop.jpg",
      "description": "Güçlü laptop",
       "price": 9000,
      "features": {"RAM": "16 GB", "İşlemci": "i7"}
    },
    {
      "name": "Saat",
      "image": "assets/images/watch.jpg",
       "price": 4000,
      "description": "Akıllı saat",
      "features": {"Batarya": "2 Gün", "Ekran": "AMOLED"}
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // 🔥 Üst bar + sepet
      appBar: AppBar(
        title: Text("Mini Katalog"),
        centerTitle: true,
        backgroundColor: Color(0xFF6D4C41), // koyu kahve

        actions: [
          IconButton(
            icon: Stack(
              children: [
                Icon(Icons.shopping_cart),

                // 🔥 Sepet badge
                if (cart.isNotEmpty)
                  Positioned(
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
child: Text(
  cart.fold(0, (sum, item) => sum + (item["quantity"] as int)).toString(),
  style: TextStyle(
    color: Colors.white,
    fontSize: 10,
    fontWeight: FontWeight.bold,
  ),
),
                    ),
                  ),
              ],
            ),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartPage()),
              );
              setState(() {}); // 🔥 geri gelince güncelle
            },
          ),
        ],
      ),

      // 🔥 Grid 
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 700),

          child: Padding(
            padding: EdgeInsets.all(16),

            child: GridView.builder(
              itemCount: products.length,

              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.0, 
              ),

              itemBuilder: (context, index) {
                final product = products[index];

                return GestureDetector(

onTap: () async {
  final result = await Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => DetailPage(
        name: product["name"],
        image: product["image"],
        description: product["description"],
        price: product["price"],
        features: product["features"],
      ),
    ),
  );

  if (result == true) {
    setState(() {}); // 🔥 SADECE sepete eklenince günceller
  }
},

                  // 🔥 Kart
                  child: Card(
                    margin: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 3,

                    child: Column(
                      children: [

                        // 🔥 Görsel
Expanded(
  child: ClipRRect(
    borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
    child: Padding(
      padding: EdgeInsets.all(10), // 🔥 tek boşluk burada
      child: Image.asset(
        products[index]["image"],
        fit: BoxFit.cover,
      ),
    ),
  ),
),

                        // 🔥 Ürün adı
                        Padding(
                          padding: EdgeInsets.all(8),
                          child: Text(
                            product["name"],
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

// 🔥 Detay sayfası
class DetailPage extends StatelessWidget {
  final String name;
  final String image;
  final String description;
  final Map<String, String> features;
  final int price;

  DetailPage({
    required this.name,
    required this.image,
    required this.description,
    required this.features,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text(name),
       backgroundColor: Color(0xFF6D4C41), // koyu kahve
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 500),

          child: SingleChildScrollView(
            padding: EdgeInsets.all(10),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // 🔥 Görsel
AspectRatio(
  aspectRatio: 1,
  child: ClipRRect(
    borderRadius: BorderRadius.circular(16),
    child: Image.asset(
      image,
      fit: BoxFit.contain,
    ),
  ),
),

                SizedBox(height: 16),

                Text(
                  name,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 10),

                Text(description),

                SizedBox(height: 20),

                Text(
                  "Teknik Özellikler",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 8),

                ...features.entries.map((e) => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(e.key),
                        Text(e.value),
                      ],
                    )),
SizedBox(height: 10),

Center(
  child: Text(
    "₺ $price",
    style: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
      color: Colors.indigo,
    ),
  ),
),
                SizedBox(height: 25),

                Center(
                  child: ElevatedButton(
onPressed: () {

  bool bulundu = false;

  for (var item in cart) {
    if (item["name"] == name) {
      item["quantity"] += 1;
      bulundu = true;
      break;
    }
  }

  if (!bulundu) {
    cart.add({
      "name": name,
      "image": image,
      "price": price,
      "quantity": 1,
    });
  }
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text("✔ $name sepete eklendi"),
    backgroundColor: Colors.green,
    behavior: SnackBarBehavior.floating,
    duration: Duration(seconds: 2),
  ),
);
  Navigator.pop(context, true);
},
                    child: Text("Sepete Ekle"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// 🔥 Sepet sayfası
class CartPage extends StatefulWidget {
  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sepet")),

      body: cart.isEmpty
          ? Center(child: Text("Sepet boş"))
          : Column(
              children: [

                // 🔥 Ürün listesi
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      return Card(
  color: Colors.white,
                        margin: EdgeInsets.all(10),
                        child: ListTile(
leading: Image.asset(
  cart[index]["image"],
  width: 50,
  height: 50,
  fit: BoxFit.contain,
),

title: Text(cart[index]["name"]),

subtitle: Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [

    // 🔥 - BUTONU
    Row(
      children: [
        IconButton(
          icon: Icon(Icons.remove),
          onPressed: () {
            setState(() {
              if (cart[index]["quantity"] > 1) {
                cart[index]["quantity"]--;
              } else {
                cart.removeAt(index);
              }
            });
          },
        ),

        Text(
          cart[index]["quantity"].toString(),
          style: TextStyle(fontSize: 16),
        ),

        // 🔥 + BUTONU
        IconButton(
          icon: Icon(Icons.add),
          onPressed: () {
            setState(() {
              cart[index]["quantity"]++;
            });
          },
        ),
      ],
    ),

    // 🔥 FİYAT
    Text(
      "₺ ${(cart[index]["price"] as int) * (cart[index]["quantity"] as int)}",
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.indigo,
      ),
    ),
  ],
),

                          trailing: IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                cart.removeAt(index);
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),

Padding(
  padding: EdgeInsets.all(16),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [

      // 🔥 TOPLAM
      Text(
        "Toplam: ₺ ${cart.fold(0, (sum, item) => sum + (item["price"] as int) * (item["quantity"] as int))}",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),

      SizedBox(height: 8),

      // 🔥 BUTON
      SizedBox(
        width: double.infinity, // 🔥 full genişlik
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            padding: EdgeInsets.symmetric(vertical: 12),
          ),
          onPressed: () {
            setState(() {
              cart.clear();
            });
          },
          child: Text("Sepeti Temizle"),
        ),
      ),
    ],
  ),
),

              ],
            ),
    );
  }
}