import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../actions/loginAction.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
          
          width: double.infinity,
          height: 220,
          decoration: BoxDecoration(
              gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Color(0x101B4A9B),
              Color(0x1052a1cb),
            ],
          )),
          child: const Column(
            children: [
              Image(
                  image: AssetImage("assets/images/logo.png"),
                  fit: BoxFit.contain,
                height: 120,
                ),

              Text(
                "NHÀ MÁY CƠ ĐIỆN 1",
                style: TextStyle(
                  fontSize: 16,
                  fontFamily: "RobotoBold",

                  color: Color(0xff194689),),
              ),
              SizedBox(height: 6,),
              Text(
                "BẢO TRÌ BẢO DƯỠNG THIẾT BỊ",
                style: TextStyle(
                  fontSize: 13,
                  fontFamily: "RobotoBold",
                  color: Color(0xff077b9a),),
              ),

            ],
          ),
        ),
        SizedBox(height: 20,),
        ListTile(
          leading: FaIcon(FontAwesomeIcons.house),
          title: const Text('Trang chủ', style: TextStyle(fontFamily: "Roboto", fontSize: 16),),
          onTap: () {
            Navigator.pushNamed(context, '/');
          },
        ),

        ListTile(
          leading: FaIcon(FontAwesomeIcons.solidPenToSquare),
          title: const Text('Tuần kiểm thiết bị', style: TextStyle(fontFamily: "Roboto", fontSize: 16),),
          onTap: () {
            Navigator.pushNamed(context, '/checking');
          },
        ),
        ListTile(
          leading: FaIcon(FontAwesomeIcons.clipboard),
          title: const Text('Sự cố thiết bị', style: TextStyle(fontFamily: "Roboto", fontSize: 16),),
          onTap: () {
            Navigator.pushNamed(context, '/failure');
          },
        ),
        ListTile(
          leading: FaIcon(FontAwesomeIcons.user),
          title: const Text('Người dùng', style: TextStyle(fontFamily: "Roboto", fontSize: 16),),
          onTap: () {
            Navigator.pushNamed(context, '/user');
          },
        ),
        ListTile(

          leading: FaIcon(FontAwesomeIcons.signOut, color: Colors.red,),
          title: const Text('Đăng xuất', style: TextStyle(fontFamily: "Roboto", fontSize: 16),),
          onTap: () {
            LoginAction.logout(context);
          },
        ),
      ],
    ));
  }
}
