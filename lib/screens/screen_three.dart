import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/plant_provider.dart';
import '../providers/cart_provider.dart';
import 'plant_detail_screen.dart';
import 'cart_screen.dart';

class ScreenThree extends StatefulWidget {
   ScreenThree({super.key});

  @override
  State<ScreenThree> createState() => _ScreenThreeState();
}

class _ScreenThreeState extends State<ScreenThree> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final plantProvider = Provider.of<PlantProvider>(context);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor:  Color(0xFFF8F6F0),


        bottomNavigationBar: Container(
          height: 75,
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

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [

              GestureDetector(

                onTap: () => setState(() => _currentIndex = 2),

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.article_outlined,
                      color: _currentIndex == 2 ?  Color(0xFF1B5E20) : Colors.grey,
                      size: 24,
                    ),

                     SizedBox(height: 4),
                    Text('المقالات',
                      style: TextStyle(
                        fontSize: 11,
                        color: _currentIndex == 2 ?  Color(0xFF1B5E20) : Colors.grey,
                        fontWeight: _currentIndex == 2 ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),


              Transform.translate(
                offset:  Offset(0, -15),

                child:
                GestureDetector(
                  onTap: () => setState(() => _currentIndex = 0),

                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: _currentIndex == 0 ?  Color(0xFF1B5E20) :  Color(0xFF335C37),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 8,
                          offset:  Offset(0, 4),
                        ),
                      ],
                    ),

                    child:  Icon(Icons.home,
                        color: Colors.white,
                        size: 30),
                  ),
                ),
              ),


              GestureDetector(
                onTap: () async {
                  setState(() => _currentIndex = 1);
                  await context.read<CartProvider>().loadCart();
                  if (mounted) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  CartScreen()),
                    );
                  }
                },

                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      color: _currentIndex == 1 ?  Color(0xFF1B5E20) : Colors.grey,
                      size: 24,
                    ),
                     SizedBox(height: 4),
                    Text(
                      'السلة',
                      style: TextStyle(
                        fontSize: 11,
                        color: _currentIndex == 1 ?  Color(0xFF1B5E20) : Colors.grey,
                        fontWeight: _currentIndex == 1 ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,

          leading: IconButton(
            icon:  Icon(Icons.menu,
                color: Color(0xFF1B5E20),
                size: 32),

            onPressed: null,
          ),

          title: Image.asset('assets/5.png', height: 50),
          centerTitle: true,

          actions: [
            Padding(
              padding:  EdgeInsets.only(left: 10),
              child: IconButton(
                icon:  Icon(Icons.notifications_none_rounded,
                    color: Color(0xFF1B5E20),
                    size: 28),
                onPressed: () {},
              ),
            ),
          ],
        ),

        body: SingleChildScrollView(
          physics:  BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Padding(
                padding:  EdgeInsets.all(20.0),
                child: Container(
                  width: double.infinity,
                  height: 160,
                  decoration: BoxDecoration(
                    gradient:  LinearGradient(
                      colors: [Color(0xFF2E4B31), Color(0xFF5A7D5F)],
                      begin: Alignment.centerRight,
                      end: Alignment.centerLeft,
                    ),

                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Padding(
                          padding:  EdgeInsets.all(10.0),
                          child: Image.asset('assets/3.jpeg',
                              fit: BoxFit.contain),
                        ),
                      ),

                      Expanded(
                        flex: 1,
                        child: Padding(
                          padding:  EdgeInsets.only(left: 15.0, top: 25, bottom: 25),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children:  [
                              Row(
                                children: [
                                  Text('مرحبا بك',
                                    style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white),
                                  ),

                                  SizedBox(width: 8),
                                  Icon(Icons.eco, color: Color(0xFF81C784), size: 22),
                                ],
                              ),

                              SizedBox(height: 10),
                              Text(
                                'كل يوم عناية صغيرة \nتنعش نباتك دائماً',
                                style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.white70,
                                    height: 1.5),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),


              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  children:  [
                    Icon(Icons.eco, color: Color(0xFF1B5E20), size: 24),
                    SizedBox(width: 8),
                    Text('نباتاتي',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B5E20)),
                    ),
                  ],
                ),
              ),

               SizedBox(height: 15),

              SizedBox(height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics:  BouncingScrollPhysics(),
                  padding:  EdgeInsets.symmetric(horizontal: 20),

                  itemCount: plantProvider.plants.length,
                  itemBuilder: (context, index) {
                    final plant = plantProvider.plants[index];
                    return GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => PlantDetailScreen(plant: plant)),
                      ),

                      child: Container(
                        width: 130,
                        margin:  EdgeInsets.only(left: 15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset:  Offset(0, 5),
                            ),
                          ],
                        ),

                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Padding(
                                padding:  EdgeInsets.all(10.0),
                                child:
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
                                  child: Image.asset(plant.image,
                                      fit: BoxFit.contain),
                                ),
                              ),
                            ),

                            Text(
                              plant.name,
                              style:  TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1B5E20),
                                fontSize: 16,
                              ),
                            ),

                             SizedBox(height: 5),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children:  [
                                Text('جيد',
                                    style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12)),
                                SizedBox(width: 5),
                                Icon(Icons.circle, color: Color(0xFF689F38), size: 10),
                              ],
                            ),
                             SizedBox(height: 15),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

               SizedBox(height: 25),


              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children:  [
                    Text('تذكيرات اليوم',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B5E20)),
                    ),

                    SizedBox(width: 8),
                    Icon(Icons.eco,
                        color: Color(0xFF689F38),
                        size: 22),

                  ],
                ),
              ),

               SizedBox(height: 15),

              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 20.0),
                child: GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics:  NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.72,
                  children: [

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 8,
                            offset:  Offset(0, 4),
                          ),
                        ],
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius:  BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),

                            child: Image.asset('assets/13.png',
                                height: 110,
                                width: double.infinity,
                                fit: BoxFit.cover),
                          ),

                          Expanded(
                            child: Padding(
                              padding:  EdgeInsets.all(10.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                       Expanded(
                                        child: Text('ري النباتات الداخلية',
                                          style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF1B5E20)),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),

                                       CircleAvatar(
                                        radius: 12,
                                        backgroundColor: Color(0xFFE8F5E9),
                                        child: Icon(Icons.water_drop_outlined,
                                            color: Color(0xFF335C37),
                                            size: 14),
                                      ),
                                    ],
                                  ),
                                   Text('يحتاج النبات إلى رطوبة خفيفة حسب نوعه.',
                                    style: TextStyle(
                                        fontSize: 9,
                                        color: Colors.grey,
                                        height: 1.3),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),

                                  Row(
                                    children:  [
                                      Icon(Icons.calendar_today,
                                          size: 9,
                                          color: Colors.grey),

                                      SizedBox(width: 3),
                                      Text('2025/09/10',
                                          style: TextStyle(
                                              fontSize: 8,
                                              color: Colors.grey)),

                                      SizedBox(width: 6),
                                      Icon(Icons.access_time,
                                          size: 9,
                                          color: Colors.grey),

                                      SizedBox(width: 3),
                                      Text('08:00 م',
                                          style: TextStyle(
                                              fontSize: 8,
                                              color: Colors.grey)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),


                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 8,
                            offset:  Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius:  BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                            child: Image.asset('assets/12.png',
                                height: 110,
                                width: double.infinity,
                                fit: BoxFit.cover),
                          ),

                          Expanded(
                            child: Padding(
                              padding:  EdgeInsets.all(10.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                       Expanded(
                                        child: Text('التسميد الدوري',
                                          style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF1B5E20)),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),

                                       CircleAvatar(
                                        radius: 12,
                                        backgroundColor: Color(0xFFE8F5E9),
                                        child: Icon(Icons.water_drop_outlined,
                                            color: Color(0xFF335C37),
                                            size: 14),
                                      ),
                                    ],
                                  ),
                                   Text('إضافة سماد مغذي لتعزيز النمو في هذا الموسم.',
                                    style: TextStyle(
                                        fontSize: 9,
                                        color: Colors.grey,
                                        height: 1.3),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Row(
                                    children:  [
                                      Icon(Icons.calendar_today,
                                          size: 9,
                                          color: Colors.grey),

                                      SizedBox(width: 3),
                                      Text('2025/09/12',
                                          style: TextStyle(
                                              fontSize: 8,
                                              color: Colors.grey)),
                                      SizedBox(width: 6),
                                      Icon(Icons.access_time,
                                          size: 9,
                                          color: Colors.grey),
                                      SizedBox(width: 3),
                                      Text('10:00 ص',
                                          style: TextStyle(
                                              fontSize: 8,
                                              color: Colors.grey)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),


                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 8,
                            offset:  Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius:  BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                            child: Image.asset('assets/14.png',
                                height: 110,
                                width: double.infinity,
                                fit: BoxFit.cover),
                          ),
                          Expanded(
                            child: Padding(
                              padding:  EdgeInsets.all(10.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                       Expanded(
                                        child: Text('تقليم الأوراق الجافة',
                                          style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF1B5E20)),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                       CircleAvatar(
                                        radius: 12,
                                        backgroundColor: Color(0xFFE8F5E9),
                                        child: Icon(Icons.water_drop_outlined,
                                            color: Color(0xFF335C37), size: 14),
                                      ),
                                    ],
                                  ),
                                   Text('إزالة الأوراق الميتة لتحفيز نمو براعم جديدة.',
                                    style: TextStyle(
                                        fontSize: 9,
                                        color: Colors.grey,
                                        height: 1.3),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Row(
                                    children:  [
                                      Icon(Icons.calendar_today,
                                          size: 9,
                                          color: Colors.grey),

                                      SizedBox(width: 3),
                                      Text('2025/09/13',
                                          style: TextStyle(
                                              fontSize: 8,
                                              color: Colors.grey)),
                                      SizedBox(width: 6),
                                      Icon(Icons.access_time,
                                          size: 9,
                                          color: Colors.grey),
                                      SizedBox(width: 3),
                                      Text('04:00 م',
                                          style: TextStyle(
                                              fontSize: 8,
                                              color: Colors.grey)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),


                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 8,
                            offset:  Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius:  BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                            child: Image.asset('assets/16.png',
                                height: 110,
                                width: double.infinity,
                                fit: BoxFit.cover),
                          ),
                          Expanded(
                            child: Padding(
                              padding:  EdgeInsets.all(10.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                       Expanded(
                                        child: Text('فحص التربة والشمس',
                                          style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF1B5E20)),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                       CircleAvatar(
                                        radius: 12,
                                        backgroundColor: Color(0xFFE8F5E9),
                                        child: Icon(Icons.water_drop_outlined,
                                            color: Color(0xFF335C37),
                                            size: 14),
                                      ),
                                    ],
                                  ),
                                   Text('التأكد من وصول الإضاءة الكافية وجفاف التربة.',
                                    style: TextStyle(
                                        fontSize: 9,
                                        color: Colors.grey,
                                        height: 1.3),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Row(
                                    children:  [
                                      Icon(Icons.calendar_today,
                                          size: 9,
                                          color: Colors.grey),

                                      SizedBox(width: 3),
                                      Text('2025/09/14',
                                          style: TextStyle(
                                              fontSize: 8,
                                              color: Colors.grey)),
                                      SizedBox(width: 6),
                                      Icon(Icons.access_time,
                                          size: 9,
                                          color: Colors.grey),
                                      SizedBox(width: 3),
                                      Text('09:00 ص',
                                          style: TextStyle(
                                              fontSize: 8,
                                              color: Colors.grey)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),


                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 8,
                            offset:  Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius:  BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                            child: Image.asset('assets/17.png',
                                height: 110,
                                width: double.infinity,
                                fit: BoxFit.cover),
                          ),
                          Expanded(
                            child: Padding(
                              padding:  EdgeInsets.all(10.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                       Expanded(
                                        child: Text('رش الأوراق بالماء',
                                          style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF1B5E20)),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                       CircleAvatar(
                                        radius: 12,
                                        backgroundColor: Color(0xFFE8F5E9),
                                        child: Icon(Icons.water_drop_outlined,
                                            color: Color(0xFF335C37),
                                            size: 14),
                                      ),
                                    ],
                                  ),
                                   Text('رفع مستوى الرطوبة للأوراق في الجو الجاف.',
                                    style: TextStyle(
                                        fontSize: 9,
                                        color: Colors.grey,
                                        height: 1.3),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Row(
                                    children:  [
                                      Icon(Icons.calendar_today,
                                          size: 9,
                                          color: Colors.grey),

                                      SizedBox(width: 3),
                                      Text('2025/09/15',
                                          style: TextStyle(
                                              fontSize: 8,
                                              color: Colors.grey)),
                                      SizedBox(width: 6),
                                      Icon(Icons.access_time,
                                          size: 9,
                                          color: Colors.grey),
                                      SizedBox(width: 3),
                                      Text('02:00 م',
                                          style: TextStyle(
                                              fontSize: 8,
                                              color: Colors.grey)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),


                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 8,
                            offset:  Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius:  BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                            child: Image.asset('assets/15.png',
                                height: 110,
                                width: double.infinity,
                                fit: BoxFit.cover),
                          ),
                          Expanded(
                            child: Padding(
                              padding:  EdgeInsets.all(10.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                       Expanded(
                                        child: Text('تغيير أصيص النبات',
                                          style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFF1B5E20)),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                       CircleAvatar(
                                        radius: 12,
                                        backgroundColor: Color(0xFFE8F5E9),
                                        child: Icon(Icons.water_drop_outlined,
                                            color: Color(0xFF335C37),
                                            size: 14),
                                      ),
                                    ],
                                  ),
                                   Text('نقل النبات إلى أصيص أكبر ليتسع لجذوره.',
                                    style: TextStyle(
                                        fontSize: 9,
                                        color: Colors.grey,
                                        height: 1.3),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Row(
                                    children:  [
                                      Icon(Icons.calendar_today,
                                          size: 9,
                                          color: Colors.grey),

                                      SizedBox(width: 3),
                                      Text('2025/09/16',
                                          style: TextStyle(
                                              fontSize: 8,
                                              color: Colors.grey)),
                                      SizedBox(width: 6),
                                      Icon(Icons.access_time,
                                          size: 9,
                                          color: Colors.grey),
                                      SizedBox(width: 3),
                                      Text('11:00 ص',
                                          style: TextStyle(
                                              fontSize: 8,
                                              color: Colors.grey)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

               SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}