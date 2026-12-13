import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/plant_provider.dart';
import '../providers/cart_provider.dart';

class PlantDetailScreen extends StatelessWidget {
  final PlantModel plant;

  PlantDetailScreen({super.key, required this.plant});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,

        body: CustomScrollView(
          physics: BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              expandedHeight: MediaQuery.of(context).size.height * 0.65,
              pinned: true,

              backgroundColor: Colors.white,
              elevation: 0,

              leading: IconButton(
                icon: Icon(Icons.arrow_back_ios,
                    color: Color(0xFF1B5E20)),

                onPressed: () => Navigator.pop(context),
              ),

              actions: [
                IconButton(
                  icon: Icon(Icons.more_horiz,
                      color: Color(0xFF1B5E20)),
                  onPressed: () {},
                ),
              ],

              flexibleSpace: FlexibleSpaceBar(
                collapseMode: CollapseMode.parallax,
                background: Image.asset(plant.image,
                  fit: BoxFit.cover,
                ),
              ),

              bottom: PreferredSize(
                preferredSize: Size.fromHeight(30),

                child: Container(
                  height: 30,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40),
                    ),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 15,
                        spreadRadius: 2,
                        offset: Offset(0, -8),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Container(
                color: Colors.white,
                padding: EdgeInsets.fromLTRB(25, 5, 25, 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(plant.name,
                              style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1B5E20)),
                            ),

                            Text(plant.scientificName,
                              style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF689F38)),
                            ),
                          ],
                        ),


                        GestureDetector(
                          onTap: () async {
                            await context.read<CartProvider>().addToCart(
                              plant.name,
                              plant.image,
                              plant.description,
                              50.0,
                            );

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('تمت إضافة ${plant.name} للسلة بنجاح 🌿',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      fontSize: 15,
                                      color: Colors.white),
                                ),

                                backgroundColor: Color(0xFF1B5E20),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          },

                          child: CircleAvatar(
                            radius: 22,
                            backgroundColor: Color(0xFFF8F6F0),
                            child: Icon(
                              Icons.shopping_cart_outlined,
                              color: Color(0xFF689F38),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                            child: _buildCareIcon(Icons.water_drop_outlined,
                                'رطوبة',
                                plant.humidity)),
                        Expanded(
                            child: _buildCareIcon(Icons.thermostat_outlined,
                                'حرارة',
                                plant.temperature)),
                        Expanded(
                            child: _buildCareIcon(
                                Icons.wb_sunny_outlined,
                                'ضوء',
                                plant.light)),
                        Expanded(
                            child: _buildCareIcon(
                                Icons.water_outlined,
                                'ري',
                                plant.watering)),
                      ],
                    ),
                    SizedBox(height: 30),
                    Row(
                      children: [
                        Icon(Icons.eco_outlined,
                            color: Color(0xFF689F38)),

                        SizedBox(width: 8),
                        Text('نبذة عن النبات',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1B5E20))),
                      ],
                    ),
                    SizedBox(height: 10),
                    Text(plant.description,
                      style: TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          height: 1.5),
                    ),

                    SizedBox(height: 25),
                    Row(
                      children: [
                        Icon(Icons.spa_outlined,
                            color: Color(0xFF689F38)),

                        SizedBox(width: 8),
                        Text('نصائح العناية',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1B5E20))),
                      ],
                    ),


                    SizedBox(height: 15),
                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Color(0xFFF8F6F0),
                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                color: Color(0xFFE8F5E9),
                                borderRadius: BorderRadius.circular(10)),

                            child: Icon(Icons.water_drop,
                                color: Color(0xFF689F38)),
                          ),

                          SizedBox(width: 15),
                          Expanded(
                            child: Text(plant.careTip,
                              style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.black87,
                                  height: 1.5),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCareIcon(IconData icon, String title, String subtitle) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 21,
          backgroundColor: Color(0xFFF8F6F0),
          child: Icon(icon,
              color: Color(0xFF689F38),
              size: 22),
        ),

        SizedBox(height: 6),
        Text(
          title,
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1B5E20)),
        ),

        SizedBox(height: 2),
        Text(
          subtitle,
          style: TextStyle(
              fontSize: 9,
              color: Colors.black54),

          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}