import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:ht_tuan_kiem_nmcd1/widgets/DrawerWidget.dart';

class CustomScaffoldLayout extends StatelessWidget {
  CustomScaffoldLayout({super.key, required this.children, required this.selected});
  final Widget children;
  final int selected;

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        key: _scaffoldKey,
        appBar: AppBar(
          shadowColor: const Color(0xff194689),
          leading: IconButton(
            icon: const Icon(Icons.menu, size: 45, ), // Set the icon to use for the drawer
            color: const Color(0xff194689), // Set the color of the icon
            onPressed: () {
              _scaffoldKey.currentState!.openDrawer(); // Open the drawer when the icon is pressed
            },
          ),


          actions: [
            Container(
              margin: const EdgeInsets.only(top: 10),
              width: 100,
              child: const Image(
                image: AssetImage("assets/images/logo.png"),
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: children,
        ),

        drawer: const CustomDrawer(),
        bottomNavigationBar: BottomNavigationBar(


          selectedItemColor: const Color(0xff194689),
          currentIndex: selected,
          unselectedItemColor: const Color(0x74474747),
          unselectedLabelStyle: const TextStyle(
            fontSize: 12
          ),
          selectedLabelStyle: const TextStyle(
              fontSize: 12
          ),
    showUnselectedLabels: true,
    onTap: (int index){
            switch (index){
              case 0 : if(selected!=0){Navigator.pushNamed(context, '/'); break;}else{break;}
              case 1 : if(selected!=1){Navigator.pushNamed(context, '/checking'); break;}else{break;}
              case 2 : if(selected!=2){Navigator.pushNamed(context, '/failure'); break;}else{break;}
              case 3 : if(selected!=3){Navigator.pushNamed(context, '/user'); break;}else{break;}

            }
    },

    items: const [
      BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.house, size: 25), label: "Trang chủ"),
          BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.solidPenToSquare, size: 25,), label: "Tuần kiểm TB"),
      BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.clipboard, size: 25,), label: "Sự cố TB"),
      BottomNavigationBarItem(icon: FaIcon(FontAwesomeIcons.user), label: "Người dùng"),

    ],
    ),
    );
  }
}
