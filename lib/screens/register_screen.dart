import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/register_provider.dart';

class RegisterScreen extends StatelessWidget {
   RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;
    final registerProvider = context.read<RegisterProvider>();

    return Scaffold(
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: false,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        iconTheme:  IconThemeData(color: Colors.white),
      ),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration:  BoxDecoration(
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
                physics:  BouncingScrollPhysics(),
                child: Form(
                  key: registerProvider.formKey,

                  child: Column(
                    children: [
                      SizedBox(height: isKeyboardOpen ? 40 : 70),
                      Image.asset('assets/2.png',
                        height: isKeyboardOpen ? 70 : 120,
                      ),

                       SizedBox(height: 15),
                       Text('حساب جديد',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B5E20),
                        ),
                      ),

                       SizedBox(height: 5),
                       Text('أنشئ حسابك للبدء في اكتشاف النباتات',
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(0xFF1B5E20),
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(height: isKeyboardOpen ? 15 : 40),
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Padding(
                          padding:  EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            children: [


                              TextFormField(
                                controller: registerProvider.emailController,
                                validator: registerProvider.validateEmail,

                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.white.withOpacity(0.6),
                                  hintText: 'البريد الإلكتروني',
                                  hintStyle:  TextStyle(
                                      color: Colors.black54,
                                      fontSize: 14),

                                  prefixIcon:  Icon(Icons.email_outlined,
                                      color: Colors.black54),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide.none,
                                  ),

                                  contentPadding:  EdgeInsets.symmetric(vertical: 18),
                                ),
                              ),


                               SizedBox(height: 15),


                              TextFormField(
                                controller: registerProvider.passwordController,
                                obscureText: context.watch<RegisterProvider>().isObscurePassword,
                                validator: registerProvider.validatePassword,

                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.white.withOpacity(0.6),
                                  hintText: 'كلمة المرور',
                                  hintStyle:  TextStyle(
                                      color: Colors.black54,
                                      fontSize: 14),

                                  prefixIcon: IconButton(
                                    icon: Icon(
                                      context.watch<RegisterProvider>().isObscurePassword
                                          ? Icons.visibility_off_outlined
                                          : Icons.visibility_outlined,
                                      color: Colors.black54,
                                    ),

                                    onPressed: () => registerProvider.toggleObscurePassword(),

                                  ),

                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide.none,
                                  ),

                                  contentPadding:  EdgeInsets.symmetric(vertical: 18),

                                ),
                              ),
                               SizedBox(height: 15),


                              TextFormField(
                                controller: registerProvider.confirmPasswordController,
                                obscureText: context.watch<RegisterProvider>().isObscureConfirm,
                                validator: registerProvider.validateConfirmPassword,

                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.white.withOpacity(0.6),
                                  hintText: 'تأكيد كلمة المرور',
                                  hintStyle:  TextStyle(
                                      color: Colors.black54,
                                      fontSize: 14),

                                  prefixIcon: IconButton(
                                    icon: Icon(
                                      context.watch<RegisterProvider>().isObscureConfirm
                                          ? Icons.visibility_off_outlined
                                          : Icons.visibility_outlined,
                                      color: Colors.black54,
                                    ),

                                    onPressed: () => registerProvider.toggleObscureConfirm(),

                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide.none,
                                  ),

                                  contentPadding:  EdgeInsets.symmetric(vertical: 18),

                                ),
                              ),

                               SizedBox(height: 30),


                              ElevatedButton(
                                onPressed: () async {
                                  FocusScope.of(context).unfocus();
                                  bool success = await registerProvider.register();

                                  if (success) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                       SnackBar(
                                        content: Text('تم إنشاء الحساب بنجاح! يمكنك تسجيل الدخول الآن'),
                                        backgroundColor: Colors.green,
                                      ),
                                    );

                                    Navigator.pop(context);

                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                       SnackBar(
                                        content: Text('البريد الإلكتروني مسجل بالفعل أو حدث خطأ'),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  }
                                },

                                style: ElevatedButton.styleFrom(
                                  backgroundColor:  Color(0xFF1B5E20),
                                  minimumSize:  Size(double.infinity, 55),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),

                                child:  Text('إنشاء الحساب',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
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
          ],
        ),
      ),
    );
  }
}