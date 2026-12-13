import 'package:flutter/material.dart';
import 'screen_two.dart';

class ScreenOne extends StatelessWidget{
   ScreenOne({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('assets/1.png'),
          fit: BoxFit.cover,)
        ),

        child:Column(
          children: [
            SizedBox(height: 200),
            Image.asset('assets/2.png',
            height: 180),

            SizedBox(height: 150),
            Expanded(child: 
            Container(
              width:double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.60),
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40),
                      topRight: Radius.circular(40)
                  )),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text('مرشدك للعناية بالنباتات',
                style: TextStyle(
                  height: 3,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B5E20),
                ),),

                Text('تعرف على نباتاتك ، واعتن بها و استمتع\n بجمالها كل يوم',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  color: Colors.black87,
                  height: 1.5,
                ),),

                SizedBox(height:60),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  ScreenTwo()),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor:  Color(0xFF1B5E20),
                    minimumSize:  Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),

                  child:  Text('ابدأ الآن',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height:20),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) =>  ScreenTwo()),
                    );
                  },

                  child:  Text('لديك حساب؟ تسجيل الدخول',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1B5E20),
                    ),
                  ),
                ),
                SizedBox(height: 40),
              ],
            ),
            )),
              ],
            ),
            ),
            );

  }
}
