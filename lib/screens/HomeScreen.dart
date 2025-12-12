import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:ht_tuan_kiem_nmcd1/actions/getAction.dart';
import 'package:ht_tuan_kiem_nmcd1/actions/loginAction.dart';
import 'package:ht_tuan_kiem_nmcd1/components/CardComponent.dart';
import 'package:ht_tuan_kiem_nmcd1/components/RowDeviceComponent.dart';
import 'package:ht_tuan_kiem_nmcd1/models/DataKBTModel.dart';
import 'package:ht_tuan_kiem_nmcd1/models/SuCoLinhKienModel.dart';
import 'package:ht_tuan_kiem_nmcd1/models/phan_xuong_model.dart';
import 'package:ht_tuan_kiem_nmcd1/models/user_model.dart';
import 'package:ht_tuan_kiem_nmcd1/widgets/CustomScaffoldLayout.dart';
import 'package:ht_tuan_kiem_nmcd1/widgets/CustomScaffoldLogin.dart';
import 'package:provider/provider.dart';

import '../models/user_provider.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}



class _HomeScreenState extends State<HomeScreen> {

  int phanXuong = 0;
  int cumThietBi = 0;
  int thietBi = 0;
  int linhKien = 0;
  List<SuCoLinhKienModel> dataSuCo = [];


  List<Widget> listItem = [];

  Future<void> _fetchPhanXuongData(token) async {
      try {
        int px = await GetAction.getSoLuongPhanXuong(token ?? "");
        int ctb = await GetAction.getSoLuongCumThietBi(token ?? "");
        int tb = await GetAction.getSoLuongThietBi(token ?? "");
        int lk = await GetAction.getSoLuongLinhKien(token ?? "");
        List<SuCoLinhKienModel> _dataSuCo = [];
        List<Widget> _listItem = [];
        List<DataKBTModel> dataKBT = await GetAction.getSoLuongKBT(token ?? "");
        for(int i =0; i < dataKBT.length; i++){
          Widget item = Expanded(
                  child: Card(
                    color: Color(0xffdef2ff),
                    shadowColor: Colors.blue,
                    child: Container(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  dataKBT[i].tenPhanXuong.toString(),
                                  style: TextStyle( fontSize: 10, fontFamily: "RobotoBold", fontWeight: FontWeight.w600),
                                ),
                                FaIcon(FontAwesomeIcons.ellipsisVertical, size: 14,)
                              ],
                            ),

                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [Text(
                                dataKBT[i].soLuongKBT.toString(),
                                style: TextStyle(fontSize: 28, fontFamily: "RobotoBold", fontWeight: FontWeight.bold),
                              ),]
                            ),
                            SizedBox(
                              height: 2,
                            ),
                            Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [Text(
                                  "Lần không bình thường",
                                  style: TextStyle(fontSize: 8, fontFamily: "RobotoBold", fontWeight: FontWeight.w400),
                                ),]
                            ),



                          ],
                        ),
                      ),
                    ),
                  ));

          _listItem.add(item);
        }
        setState(() {
          phanXuong = px;
          cumThietBi = ctb;
          thietBi = tb;
          linhKien = lk;
          dataSuCo = _dataSuCo;
          listItem = _listItem;
        });
      } catch (e) {
        // Handle error
        print('Error fetching PhanXuong: $e');
      }

  }

  @override
  void initState() {
    super.initState();
    // Use a post-frame callback to ensure the context is valid
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      User? user = Provider.of<AuthProvider>(context, listen: false).user;
      if (user == null) {
        Navigator.pushReplacementNamed(context, "/login");
        // or Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen()));
      } else {
        print("User is logged in.");
        _fetchPhanXuongData(user.token);

      }

    });
  }

  @override
  Widget build(BuildContext context) {


    return CustomScaffoldLayout(
        selected: 0,
        children: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: ListView(
            children: [
              CardComponent(),
              SizedBox(
                height: 10,
              ),
              Text(
                "Tổng quan",
                style: TextStyle(color: Color(0xff194689), fontSize: 16, fontFamily: "RobotoBold", fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 10,
              ),
              RowDeviceComponent(px: phanXuong, ctb: cumThietBi, tb: thietBi, lk: linhKien,),
              SizedBox(
                height: 10,
              ),
              Divider(
                color: Color(0x20194689),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "Số lần không bình thường",
                style: TextStyle(color: Color(0xff194689), fontSize: 16, fontFamily: "RobotoBold", fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 10,
              ),
              GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: (1.5),
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: listItem
              ),
            ],
          ),
        ));
  }
}


