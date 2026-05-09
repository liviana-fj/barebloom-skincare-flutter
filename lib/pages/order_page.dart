import 'package:flutter/material.dart';

class OrderPage extends StatefulWidget {
  @override
  _OrderPageState createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  final _formKey = GlobalKey<FormState>();

  String? nama;
  String? produk;
  int? jumlah;

  List<String> skincareProducts = [
    'Glow Serum',
    'Hydrating Toner',
    'Moisturizer Cream',
    'Brightening Mask',
    'Sunscreen',
    'Facial Cleanser',
  ];

  String? selectedProduct;

  void submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      showDialog(
        context: context,

        builder: (context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),

            title: Text(
              'Order Success',

              style: TextStyle(
                color: Color(0xFF8B6F61),
                fontWeight: FontWeight.bold,
              ),
            ),

            content: Text('Thank you for your order, $nama 🤍'),

            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },

                child: Text('OK', style: TextStyle(color: Color(0xFF8B6F61))),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFDF7F2),

      appBar: AppBar(
        elevation: 0,

        backgroundColor: Color(0xFFD8B7A3),

        title: Text(
          'Beauty Order',

          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
        ),

        iconTheme: IconThemeData(color: Colors.black87),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // TITLE
              Text(
                'Complete Your Beauty Order',

                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width * 0.07,

                  fontWeight: FontWeight.bold,

                  color: Color(0xFF8B6F61),
                ),
              ),

              SizedBox(height: 10),

              Text(
                'Fill in your skincare order details below.',

                style: TextStyle(
                  fontSize: 16,

                  color: Colors.black54,

                  height: 1.5,
                ),
              ),

              SizedBox(height: 35),

              // FORM CARD
              Container(
                padding: EdgeInsets.all(22),

                decoration: BoxDecoration(
                  color: Color(0xFFF1DDD1),

                  borderRadius: BorderRadius.circular(28),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),

                child: Form(
                  key: _formKey,

                  child: Column(
                    children: [
                      // NAME
                      TextFormField(
                        decoration: InputDecoration(
                          filled: true,

                          fillColor: Colors.white,

                          labelText: 'Your Name',

                          prefixIcon: Icon(
                            Icons.person,
                            color: Color(0xFF8B6F61),
                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),

                            borderSide: BorderSide.none,
                          ),
                        ),

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your name';
                          }

                          return null;
                        },

                        onSaved: (value) {
                          nama = value;
                        },
                      ),

                      SizedBox(height: 20),

                      // PRODUCT
                      TextFormField(
                        decoration: InputDecoration(
                          filled: true,

                          fillColor: Colors.white,

                          labelText: 'Product Name',

                          prefixIcon: Icon(Icons.spa, color: Color(0xFF8B6F61)),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),

                            borderSide: BorderSide.none,
                          ),
                        ),

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter product name';
                          }

                          return null;
                        },

                        onSaved: (value) {
                          produk = value;
                        },
                      ),

                      SizedBox(height: 20),

                      // QUANTITY
                      TextFormField(
                        keyboardType: TextInputType.number,

                        decoration: InputDecoration(
                          filled: true,

                          fillColor: Colors.white,

                          labelText: 'Quantity',

                          prefixIcon: Icon(
                            Icons.add_circle_outline,
                            color: Color(0xFF8B6F61),
                          ),

                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),

                            borderSide: BorderSide.none,
                          ),
                        ),

                        validator: (value) {
                          int? qty = int.tryParse(value!);

                          if (qty == null || qty <= 0) {
                            return 'Quantity must be greater than 0';
                          }

                          return null;
                        },

                        onSaved: (value) {
                          jumlah = int.tryParse(value!);
                        },
                      ),

                      SizedBox(height: 30),

                      // BUTTON
                      SizedBox(
                        width: double.infinity,

                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFD8B7A3),

                            padding: EdgeInsets.symmetric(vertical: 18),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),

                          onPressed: submitForm,

                          child: Text(
                            'Submit Order',

                            style: TextStyle(
                              color: Colors.white,

                              fontSize: 16,

                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
