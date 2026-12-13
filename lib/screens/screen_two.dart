import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/login_provider.dart';
import 'screen_three.dart';
import 'register_screen.dart';

class ScreenTwo extends StatelessWidget {
  ScreenTwo({super.key});

  @override
  Widget build(BuildContext context) {
    bool isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;
    final loginProvider = context.read<LoginProvider>();

    return Scaffold(
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: false,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/1.png'),
            fit: BoxFit.cover,
            opacity: 0.8,
          ),
        ),

        child: Stack(
          children: [
            Positioned.fill(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(bottom: isKeyboardOpen ? 20 : 0),
                physics: BouncingScrollPhysics(),
                child: Form(
                  key: loginProvider.formKey,
                  child: Column(
                    children: [
                      SizedBox(height: isKeyboardOpen ? 40 : 80),
                      Image.asset('assets/2.png',
                        height: isKeyboardOpen ? 80 : 150,
                      ),

                      SizedBox(height: isKeyboardOpen ? 15 : 30),
                      Text('مرحباً بك',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B5E20),
                        ),
                      ),

                      SizedBox(height: 5),
                      Text('سجل دخولك للمتابعة في رحلتك مع النباتات',
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(0xFF1B5E20),
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Divider(
                              color: Colors.black38,
                              thickness: 1,
                              indent: 130,
                              endIndent: 15,
                            ),
                          ),
                          Icon(
                            Icons.eco,
                            color: Color(0xFF689F38),
                            size: 20,
                          ),

                          Expanded(
                            child: Divider(
                              color: Colors.black38,
                              thickness: 1,
                              indent: 15,
                              endIndent: 130,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: isKeyboardOpen ? 20 : 80),
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            children: [

                              TextFormField(
                                controller: loginProvider.emailController,
                                validator: loginProvider.validateEmail,

                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.white.withOpacity(0.6),
                                  hintText: 'البريد الإلكتروني أو رقم الجوال',
                                  hintStyle: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 14,
                                  ),

                                  prefixIcon: Icon(
                                    Icons.person_outline,
                                    color: Colors.black54,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide.none,
                                  ),

                                  contentPadding: EdgeInsets.symmetric(vertical: 18),

                                ),
                              ),

                              SizedBox(height: 20),


                              TextFormField(
                                controller: loginProvider.passwordController,
                                obscureText: context.watch<LoginProvider>().isObscure,
                                validator: loginProvider.validatePassword,

                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.white.withOpacity(0.6),
                                  hintText: 'كلمة المرور',
                                  hintStyle: TextStyle(
                                    color: Colors.black54,
                                    fontSize: 14,
                                  ),

                                  prefixIcon: IconButton(
                                    icon: Icon(
                                      context.watch<LoginProvider>().isObscure
                                          ? Icons.visibility_off_outlined
                                          : Icons.visibility_outlined,
                                      color: Colors.black54,
                                    ),
                                    onPressed: () {
                                      loginProvider.toggleObscure();
                                    },
                                  ),

                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide.none,
                                  ),

                                  contentPadding: EdgeInsets.symmetric(vertical: 18),

                                ),
                              ),

                              SizedBox(height: 40),


                              ElevatedButton(
                                onPressed: () async {
                                  FocusScope.of(context).unfocus();

                                  bool isSuccess = await loginProvider.canLogin();

                                  if (isSuccess) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(builder: (context) => ScreenThree()),
                                    );
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('البريد الإلكتروني أو كلمة السر غير صحيحة'),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFF1B5E20),
                                  minimumSize: Size(double.infinity, 55),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),

                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.arrow_back,
                                        color: Colors.white),
                                    SizedBox(width: 10),
                                    Text('دخول',
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              SizedBox(height: 15),


                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (context) =>  RegisterScreen()),
                                  );
                                },
                                child: Text('ليس لديك حساب؟ إنشاء حساب جديد',
                                  style: TextStyle(
                                    color: Color(0xFF1B5E20),
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              SizedBox(height: 15),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: Divider(
                                      color: Colors.black38,
                                      thickness: 1,
                                      indent: 120,
                                      endIndent: 15,
                                    ),
                                  ),
                                  Icon(
                                    Icons.eco,
                                    color: Color(0xFF689F38),
                                    size: 20,
                                  ),
                                  Expanded(
                                    child: Divider(
                                      color: Colors.black38,
                                      thickness: 1,
                                      indent: 15,
                                      endIndent: 120,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            IgnorePointer(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Image.asset('assets/4.png',
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}