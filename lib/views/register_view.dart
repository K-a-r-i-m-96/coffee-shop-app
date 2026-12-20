import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_task_7/views/login_view.dart';
import 'package:flutter_task_7/widgets/auth_text_field.dart';

class RegisterView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/login.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xff030304),
                Color(0xff030304),
                Color(0x00030304),
                Color(0x99030304),
                Color(0x99030304),
                Color(0x99030304),
              ],
              stops: [0.0, 0.55, 0.6, 0.7, 0.8, 1],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 13, right: 13, top: 146),
            child: Column(
              children: [
                Text(
                  'Register your Account',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 28),
                AuthTextField(hintText: 'Full Name'),
                SizedBox(height: 10),
                AuthTextField(hintText: 'E-mail Address'),
                SizedBox(height: 10),
                AuthTextField(hintText: 'Password'),
                SizedBox(height: 10),
                AuthTextField(hintText: 'Confirm Password'),
                SizedBox(height: 43),
                SizedBox(
                  width: 350,
                  height: 63,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginView()),
                      );
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Color(0xffCE9760),
                      shape: ContinuousRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(10),
                      ),
                    ),
                    child: Text(
                      'Register',
                      style: TextStyle(
                        color: Color(0xff543a20),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 93),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: 94,
                        height: 64,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/icons/facebook logo.svg',
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: 94,
                        height: 64,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/icons/Google logo.svg',
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Container(
                        width: 94,
                        height: 64,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Center(
                          child: SvgPicture.asset('assets/icons/twitter.svg'),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
