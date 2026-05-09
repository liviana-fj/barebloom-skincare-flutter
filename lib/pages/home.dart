import 'package:flutter/material.dart';
import 'order_page.dart';

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Map<String, dynamic>> skincareMenu = [
    {'title': 'Serum', 'icon': Icons.spa},

    {'title': 'Toner', 'icon': Icons.water_drop},

    {'title': 'Mask', 'icon': Icons.face},

    {'title': 'Cream', 'icon': Icons.favorite},

    {'title': 'Sunscreen', 'icon': Icons.wb_sunny},

    {'title': 'Cleanser', 'icon': Icons.clean_hands},
  ];

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;

    // PRODUCT DATA
    List<Map<String, String>> products = [
      {'name': 'Serum', 'image': 'assets/images/serum.jpg'},

      {'name': 'Toner', 'image': 'assets/images/toner.jpg'},

      {'name': 'Mask', 'image': 'assets/images/mask.jpg'},

      {'name': 'Cream', 'image': 'assets/images/cream.jpg'},

      {'name': 'Sunscreen', 'image': 'assets/images/sunscreen.jpg'},

      {'name': 'Cleanser', 'image': 'assets/images/cleanser.jpg'},
    ];

    return Scaffold(
      backgroundColor: Color(0xFFFDF7F2),

      appBar: AppBar(
        elevation: 0,

        backgroundColor: Color(0xFFD8B7A3),

        leading: IconButton(
          icon: Icon(Icons.menu, color: Colors.black87),

          onPressed: () {},
        ),

        title: Text(
          'BareBloom Skincare',

          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
        ),

        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.black87),

            onPressed: () {},
          ),

          PopupMenuButton(
            icon: Icon(Icons.more_vert, color: Colors.black87),

            itemBuilder: (context) {
              return skincareMenu.map((item) {
                return PopupMenuItem(
                  child: Row(
                    children: [
                      Icon(item['icon'], color: Color(0xFF8B6F61)),

                      SizedBox(width: 10),

                      Text(item['title']),
                    ],
                  ),
                );
              }).toList();
            },
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFFD8B7A3),

        onPressed: () {
          Navigator.push(
            context,

            MaterialPageRoute(builder: (context) => OrderPage()),
          );
        },

        child: Icon(Icons.shopping_bag, color: Colors.white),
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,

        selectedItemColor: Color(0xFF8B6F61),

        unselectedItemColor: Colors.black45,

        type: BottomNavigationBarType.fixed,

        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Wishlist',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Cart',
          ),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // HEADER
                Container(
                  width: double.infinity,

                  decoration: BoxDecoration(
                    color: Color(0xFFF1DDD1),

                    borderRadius: BorderRadius.circular(30),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 12,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),

                  child: Padding(
                    padding: EdgeInsets.all(25),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Naturally ',

                                style: TextStyle(
                                  color: Colors.white,

                                  fontSize:
                                      MediaQuery.of(context).size.width * 0.08,

                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              TextSpan(
                                text: 'Glow ',

                                style: TextStyle(
                                  color: Colors.black87,

                                  fontSize:
                                      MediaQuery.of(context).size.width * 0.08,

                                  fontStyle: FontStyle.italic,
                                ),
                              ),

                              TextSpan(
                                text: 'Better',

                                style: TextStyle(
                                  color: Color(0xFF8B6F61),

                                  fontSize:
                                      MediaQuery.of(context).size.width * 0.08,

                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 15),

                        Text(
                          'Healthy skin,\nhealthy confidence.',

                          style: TextStyle(
                            fontSize: 16,

                            color: Colors.black54,

                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 25),

                // MAIN IMAGE
                ClipRRect(
                  borderRadius: BorderRadius.circular(25),

                  child: Image.asset(
                    'assets/images/logo.jpg',

                    width: double.infinity,

                    height: orientation == Orientation.portrait ? 260 : 220,

                    fit: BoxFit.cover,
                  ),
                ),

                SizedBox(height: 25),

                // BUTTONS
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFD8B7A3),

                          padding: EdgeInsets.symmetric(vertical: 18),

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),

                        onPressed: () {
                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder: (context) => OrderPage(),
                            ),
                          );
                        },

                        child: Text(
                          'Buy Now',

                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ),

                    SizedBox(width: 15),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(18),

                        boxShadow: [
                          BoxShadow(color: Colors.black12, blurRadius: 8),
                        ],
                      ),

                      child: IconButton(
                        onPressed: () {},

                        icon: Icon(Icons.favorite, color: Colors.redAccent),

                        iconSize: 32,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 35),

                // TITLE
                Text(
                  'Products',

                  style: TextStyle(
                    fontSize: 24,

                    fontWeight: FontWeight.bold,

                    color: Color(0xFF8B6F61),
                  ),
                ),

                SizedBox(height: 16),

                // PRODUCT GRID
                GridView.builder(
                  shrinkWrap: true,

                  physics: NeverScrollableScrollPhysics(),

                  itemCount: products.length,

                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: orientation == Orientation.portrait ? 2 : 4,

                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,

                    childAspectRatio: orientation == Orientation.portrait
                        ? 0.78
                        : 1.0,
                  ),

                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(22),

                        boxShadow: [
                          BoxShadow(color: Colors.black12, blurRadius: 8),
                        ],
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          // PRODUCT IMAGE
                          ClipRRect(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(22),

                              topRight: Radius.circular(22),
                            ),

                            child: SizedBox(
                              height: 170,

                              width: double.infinity,

                              child: Image.asset(
                                products[index]['image']!,

                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          // PRODUCT INFO
                          Padding(
                            padding: EdgeInsets.all(12),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  products[index]['name']!,

                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,

                                    fontSize: 16,

                                    color: Colors.black87,
                                  ),
                                ),

                                SizedBox(height: 5),

                                SizedBox(height: 8),

                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
