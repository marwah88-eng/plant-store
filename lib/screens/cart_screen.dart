import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatefulWidget {
   CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<CartProvider>().loadCart());
  }

  double _calculateSubtotal(List<Map<String, dynamic>> items) {
    double total = 0.0;
    for (var item in items) {
      total += (item['price'] as num) * (item['quantity'] as int);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();
    final cartItems = cartProvider.cartItems;
    final subtotal = _calculateSubtotal(cartItems);
    final double deliveryFee = cartItems.isNotEmpty ? 15.0 : 0.0;
    final totalPrice = subtotal + deliveryFee;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor:  Color(0xFFF8F6F0),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon:  Icon(Icons.arrow_back_ios,
                color: Color(0xFF1B5E20)),

            onPressed: () => Navigator.pop(context),
          ),

          title:  Text('سلة النباتات',
            style: TextStyle(
              color: Color(0xFF1B5E20),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),


          centerTitle: true,

          actions: [
            if (cartItems.isNotEmpty)
              IconButton(
                icon:  Icon(Icons.delete_sweep_outlined,
                    color: Colors.redAccent,
                    size: 26),


                onPressed: () {

                  for (var item in List.from(cartItems)) {
                    cartProvider.removeItem(item['name']);
                  }
                },
              ),

             SizedBox(width: 8),
          ],
        ),

        body: cartItems.isEmpty
            ? Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children:  [
              Icon(
                Icons.shopping_bag_outlined,
                size: 80,
                color: Colors.grey,
              ),
              SizedBox(height: 15),
              Text('السلة فارغة حالياً 🌿',
                style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey),
              ),
            ],
          ),
        )

            : Column(
          children: [
            Expanded(
              child: ListView.builder(
                physics:  BouncingScrollPhysics(),
                padding:  EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10),

                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  final item = cartItems[index];
                  return Container(
                    margin:  EdgeInsets.only(bottom: 15),
                    padding:  EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset:  Offset(0, 4),
                        ),
                      ],
                    ),


                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(item['image'],
                            width: 75,
                            height: 75,
                            fit: BoxFit.cover,
                          ),
                        ),

                         SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(item['name'],
                                    style:  TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF1B5E20),
                                    ),
                                  ),

                                  IconButton(constraints:  BoxConstraints(),
                                    padding: EdgeInsets.zero,
                                    icon:  Icon(Icons.delete_outline_rounded,
                                      color: Colors.redAccent,
                                      size: 20,
                                    ),

                                    onPressed: () {
                                      cartProvider.removeItem(item['name']);
                                    },
                                  ),
                                ],
                              ),


                               SizedBox(height: 4),
                              Text('${item['price']} ر.ي',
                                style:  TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF689F38),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                               SizedBox(height: 8),
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      cartProvider.updateQuantity(
                                        item['name'],
                                        item['quantity'] - 1,
                                      );
                                    },

                                    child: Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color:  Color(0xFFF8F6F0),
                                        borderRadius: BorderRadius.circular(8),
                                      ),

                                      child:  Icon(Icons.remove,
                                          size: 16,
                                          color: Color(0xFF1B5E20)),
                                    ),
                                  ),

                                  Padding(
                                    padding:  EdgeInsets.symmetric(horizontal: 12),
                                    child: Text('${item['quantity']}',
                                      style:  TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  GestureDetector(
                                    onTap: () {
                                      cartProvider.updateQuantity(
                                        item['name'],
                                        item['quantity'] + 1,
                                      );
                                    },

                                    child: Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color:  Color(0xFFE8F5E9),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child:  Icon(Icons.add,
                                          size: 16,
                                          color: Color(0xFF1B5E20)),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // ملخص الفاتورة وإتمام الطلب
            Container(
              padding:  EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:  BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset:  Offset(0, -5),
                  ),
                ],
              ),

              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                       Text('المجموع الفرعي',
                        style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14),
                      ),

                      Text('${subtotal.toStringAsFixed(2)} ر.ي',
                        style:  TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B5E20),
                        ),
                      ),
                    ],
                  ),

                   SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                       Text('رسوم التوصيل',
                        style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14),
                      ),

                      Text('${deliveryFee.toStringAsFixed(2)} ر.ي',
                        style:  TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B5E20),
                        ),
                      ),
                    ],
                  ),
                   Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Divider(),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                       Text('الإجمالي الكلي',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B5E20),
                        ),
                      ),

                      Text('${totalPrice.toStringAsFixed(2)} ر.ي',
                        style:  TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF689F38),
                        ),
                      ),
                    ],
                  ),

                   SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),

                          title:  Text('تم بنجاح! 🌿',
                              textAlign: TextAlign.center),
                          content:  Text('تم استلام طلبك بنجاح وسنتواصل معك قريباً لتأكيد التوصيل.',
                            textAlign: TextAlign.center,
                          ),

                          actions: [
                            TextButton(
                              onPressed: () {

                                for (var item in List.from(cartItems)) {
                                  cartProvider.removeItem(item['name']);
                                }
                                Navigator.pop(context);
                              },
                              child:  Text('حسناً',
                                  style: TextStyle(
                                      color: Color(0xFF1B5E20))),
                            ),
                          ],
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor:  Color(0xFF1B5E20),
                      minimumSize:  Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),

                    child:  Text('إتمام الطلب',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}