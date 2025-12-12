import "dart:core";

import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter/widgets.dart";
import 'dart:ui';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:ht_tuan_kiem_nmcd1/actions/getAction.dart";
import "package:ht_tuan_kiem_nmcd1/models/chi_tiet_linh_kien_model.dart";
import "package:ht_tuan_kiem_nmcd1/models/cum_thiet_bi_model.dart";
import "package:ht_tuan_kiem_nmcd1/models/dropdown_value_model.dart";
import "package:ht_tuan_kiem_nmcd1/models/linh_kien_model.dart";
import "package:ht_tuan_kiem_nmcd1/models/noidungdo.dart";
import "package:ht_tuan_kiem_nmcd1/models/phan_xuong_model.dart";
import "package:ht_tuan_kiem_nmcd1/models/thiet_bi_model.dart";
import "package:ht_tuan_kiem_nmcd1/models/user_model.dart";
import "package:ht_tuan_kiem_nmcd1/models/user_provider.dart";
import "package:ht_tuan_kiem_nmcd1/widgets/CustomDropdownButtonFormField.dart";
import "package:ht_tuan_kiem_nmcd1/widgets/CustomElevatedButton.dart";
import "package:ht_tuan_kiem_nmcd1/widgets/CustomScaffoldLayout.dart";
import "package:ht_tuan_kiem_nmcd1/widgets/CustomTextFormFieldNoiDungDo.dart";
import "package:http/http.dart";
import "package:provider/provider.dart";

class EquipmentPatrolScreen extends StatefulWidget {
  EquipmentPatrolScreen({super.key});

  @override
  State<EquipmentPatrolScreen> createState() => _EquipmentPatrolScreenState();
}

class _EquipmentPatrolScreenState extends State<EquipmentPatrolScreen> {
  bool loading = true;
  String phanxuongValue = "";
  String cumThietBiValue = "";
  String thietBiValue = "";
  String linhKienValue = "";
  String trangThaiValue = "";
  String chiTietLkValue = "";
  String mucdoValue = "";
  bool showNoiDungDo = false;
  bool chonMucDo = false;
  TextEditingController _NDController = TextEditingController();
  TextEditingController _DRController = TextEditingController();
  TextEditingController _VTController = TextEditingController();
  TextEditingController _NoiDungController = TextEditingController();
  TextEditingController _GhiChuController = TextEditingController();
  List<DropdownValue> itemsPhanXuong = [];
  List<DropdownValue> itemsCumThietBi = [];
  List<DropdownValue> itemsThietBi = [];
  List<DropdownValue> itemsLinhKien = [];
  List<DropdownValue> itemsChiTietLk = [];

  List<TextEditingController> controllersChiSoDO = [];
  User? user;
  bool loadding = false;
  bool loaddingsend = false;
  List<NoiDungDo> listNoiDungDo = [
    NoiDungDo(id: 1, tenNoiDung: "Nhiệt Độ", donViDo: "°C"),
    NoiDungDo(id: 2, tenNoiDung: "Vận tốc", donViDo: "m/s"),
    NoiDungDo(id: 3, tenNoiDung: "Độ rung", donViDo: "m/s"),
    NoiDungDo(id: 4, tenNoiDung: "Độ sáng", donViDo: "nit"),
  ];
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance!.addPostFrameCallback((_) {
      User? user = Provider.of<AuthProvider>(context, listen: false).user;
      if (user == null) {
        Navigator.pushReplacementNamed(context, "/login");
        // or Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => LoginScreen()));
      } else {
        print("User is logged in.");
      }
    });
    _fetchPhanXuongData();

    for (int i = 0; i < listNoiDungDo.length; i++) {
      controllersChiSoDO.add(TextEditingController());
    }



  }

  @override
  void dispose() {
    for (int i = 0; i < controllersChiSoDO.length; i++) {
      controllersChiSoDO[i].dispose();
    }
    super.dispose();
  }

  void startTimeout() {
    Future.delayed(Duration(seconds: 3), () {
     // EasyLoading.dismiss();
     setState(() {
       loading = false;
     });
    });
  }

  onChangePhanXuongValue(value) {
    phanxuongValue = value;
    if(value != ""){
      setState(() {
        cumThietBiValue = "";
        thietBiValue = "";
        linhKienValue = "";
        chiTietLkValue = "";
        itemsChiTietLk = [];
        itemsCumThietBi = [];
        itemsThietBi =[];
        itemsLinhKien = [];

      });
      _fetchCumThietBi(value);
    }
  }

  onChangecumThietBiValue(value) {
    cumThietBiValue = value;
    if(value!=""){
      setState(() {
        thietBiValue = "";
        linhKienValue = "";
        itemsThietBi =[];
        itemsLinhKien = [];
        chiTietLkValue = "";
        itemsChiTietLk = [];
      });
      _fetchThietBi(value);
    }

  }

  onChangethietBiValue(value) {
    thietBiValue = value;
    if(value!=""){
      setState(() {
        linhKienValue = "";
        itemsLinhKien = [];
        chiTietLkValue = "";
        itemsChiTietLk = [];

      });
      _fetchLinhKien(value);
    }

  }

  onChangelinhKienValue(value) {
    linhKienValue = value;
    if(value!=""){
      setState(() {
        chiTietLkValue = "";
        itemsChiTietLk = [];
      });

      _fetchChiTietLinhKien(linhKienValue);
    }

  }
  onChangechitietlinhKienValue(value) {
    chiTietLkValue = value;
  }

  onChangetrangThaiValue(value) {
    if(value == "Không bình thường"){
      setState(() {
        chonMucDo = true;
      });
    }else{
      setState(() {
        chonMucDo = false;
      });
    }

    trangThaiValue = value;
  }

  onChangemucDoValue(value) {
    mucdoValue = value;
  }

  Future<void> _fetchPhanXuongData() async {
    setState(() {
      loadding = true;
    });
    user = Provider.of<AuthProvider>(context, listen: false).user;
    if (user != null) {
      try {
        List<PhanXuong> listPhanXuong =
        await GetAction.getPhanXuong(user!.token ?? "");
        setState(() {
          itemsPhanXuong = listPhanXuong
              .map((item) => DropdownValue(
            title: item.tenPX.toString(),
            value: item.id.toString(),
          ))
              .toList();
        });
      } catch (e) {
        // Handle error
        print('Error fetching PhanXuong: $e');
      }
    }
    setState(() {
      loadding = false;
    });
  }
  Future<void> _fetchCumThietBi(String id) async {
    user = Provider.of<AuthProvider>(context, listen: false).user;
    if (user != null) {
      try {
        List<CumThietBi> listCumThietBi =
        await GetAction.getCumThietBi(user!.token ?? "", id);
        setState(() {

          itemsCumThietBi = listCumThietBi.length!=0?listCumThietBi
              .map((item) => DropdownValue(
            title: item.tenCumTB.toString(),
            value: item.id.toString(),
          ))
              .toList(): [];
        });
        print(itemsCumThietBi);
      } catch (e) {
        // Handle error
        print('Error fetching PhanXuong: $e');
      }
    }
  }
  Future<void> _fetchThietBi(String id) async {
    user = Provider.of<AuthProvider>(context, listen: false).user;
    if (user != null) {
      try {
        List<ThietBi> listThietBi =
        await GetAction.getThietBi(user!.token ?? "", id);
        setState(() {

          itemsThietBi = listThietBi.length!=0?listThietBi
              .map((item) => DropdownValue(
            title: item.tenTB.toString(),
            value: item.id.toString(),
          ))
              .toList(): [];
        });
        print(itemsThietBi);
      } catch (e) {
        // Handle error
        print('Error fetching PhanXuong: $e');
      }
    }
  }
  Future<void> _fetchLinhKien(String id) async {
    user = Provider.of<AuthProvider>(context, listen: false).user;
    if (user != null) {
      try {
        List<LinhKien> listLinhKien =
        await GetAction.getLinhKien(user!.token ?? "", id);
        setState(() {

          itemsLinhKien = listLinhKien.length!=0?listLinhKien
              .map((item) => DropdownValue(
            title: item.tenLinhKien.toString(),
            value: item.id.toString(),
          ))
              .toList(): [];
        });
        print(itemsLinhKien);
      } catch (e) {
        // Handle error
        print('Error fetching LinhKien: $e');
      }
    }
  }
  Future<void> _fetchChiTietLinhKien(String id) async {
    user = Provider.of<AuthProvider>(context, listen: false).user;
    if (user != null) {
      try {
        List<ChiTietLk> listChiTietLk =
        await GetAction.getLinhKienChiTiet(user!.token ?? "", id);


        setState(() {

          itemsChiTietLk = listChiTietLk.length!=0?listChiTietLk
              .map((item) => DropdownValue(
            title: item.tenLinhKien.toString(),
            value: item.id.toString(),
          ))
              .toList(): [];
        });
        print(itemsLinhKien);
      } catch (e) {
        // Handle error
        print('Error fetching LinhKien: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {


    List<DropdownValue> items = [
      DropdownValue(title: "Phân Xưởng 1", value: "001"),
      DropdownValue(title: "Phân Xưởng 2", value: "002"),
      // Add more items as needed
    ];
    List<DropdownValue> itemsTinhTrang = [
      DropdownValue(title: "Bình thường", value: "Bình thường"),
      DropdownValue(title: "Không bình thường", value: "Không bình thường"),

      // Add more items as needed
    ];
    List<DropdownValue> itemsMucDo = [
      DropdownValue(title: "Cấp 1", value: "001"),
      DropdownValue(title: "Cấp 2", value: "002"),
      DropdownValue(title: "Cấp 3", value: "003"),
      // Add more items as needed
    ];
    final GlobalKey<FormState> _formChecking = GlobalKey<FormState>();
      if(loadding){
        return Center(child: CircularProgressIndicator(color: Colors.blue,));
      }
      else{
        return  CustomScaffoldLayout(
            selected: 1,
            children:ListView(
              key: PageStorageKey<String>('equipment_patrol'),
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              children: [
                Text(
                  "Đo chỉ số thiết bị",
                  style: TextStyle(color: Color(0xff194689), fontSize: 18, fontFamily: "RobotoBold", fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5),
                Form(
                  key: _formChecking,
                  child: Column(
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(top: 5, bottom: 3),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Phân xưởng",
                          ),
                        ),
                      ),
                      CustomDropdownButtonFormField(
                        items: itemsPhanXuong,
                        hintTextValue: "Lựa chọn phân xưởng",
                        changeValue: onChangePhanXuongValue,
                        textValue: phanxuongValue,
                        textLongbool: true,
                      ),
                      const Padding(
                        padding: EdgeInsets.only(top: 5, bottom: 3),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Cụm thiết bị",
                          ),
                        ),
                      ),
                      CustomDropdownButtonFormField(
                        items: itemsCumThietBi,
                        hintTextValue: "Lựa chọn cụm thiết bị",
                        changeValue: onChangecumThietBiValue,
                        textValue: cumThietBiValue,
                        textLongbool: true,
                      ),
                      const Padding(
                        padding: EdgeInsets.only(top: 5, bottom: 3),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Thiết bị",
                          ),
                        ),
                      ),
                      CustomDropdownButtonFormField(
                        items: itemsThietBi,
                        hintTextValue: "Lựa chọn thiết bị",
                        changeValue: onChangethietBiValue,
                        textValue: thietBiValue,
                        textLongbool: true,
                      ),
                      const Padding(
                        padding: EdgeInsets.only(top: 5, bottom: 3),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Linh kiện",
                          ),
                        ),
                      ),
                      CustomDropdownButtonFormField(
                        items: itemsLinhKien,
                        hintTextValue: "Lựa chọn linh kiện",
                        changeValue: onChangelinhKienValue,
                        textValue: linhKienValue,
                        textLongbool: true,
                      ),
                      const Padding(
                        padding: EdgeInsets.only(top: 5, bottom: 3),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Chi tiết linh kiện",
                          ),
                        ),
                      ),
                      CustomDropdownButtonFormField(
                        items: itemsChiTietLk,
                        hintTextValue: "Lựa chọn chi tiết linh kiện",
                        changeValue: onChangechitietlinhKienValue,
                        textValue: chiTietLkValue,
                        textLongbool: true,
                      ),
                      // Row(
                      //   children: [
                      //     Expanded(
                      //         flex: 2,
                      //         child: Column(
                      //           children: [
                      //             const Padding(
                      //               padding: EdgeInsets.only(top: 5, bottom: 3),
                      //               child: Align(
                      //                 alignment: Alignment.centerLeft,
                      //                 child: Text(
                      //                   "Tình Trạng",
                      //                 ),
                      //               ),
                      //             ),
                      //             CustomDropdownButtonFormField(
                      //               items: itemsTinhTrang,
                      //               hintTextValue: "Lựa chọn tình trạng",
                      //               changeValue: onChangetrangThaiValue,
                      //               textValue: trangThaiValue,
                      //             ),
                      //           ],
                      //         )),
                      //     SizedBox(
                      //       width: 10,
                      //     ),
                      //     Expanded(
                      //         flex: 1,
                      //
                      //         child: Column(
                      //           children: [
                      //             const Padding(
                      //               padding: EdgeInsets.only(top: 5, bottom: 3),
                      //               child: Align(
                      //                 alignment: Alignment.centerLeft,
                      //                 child: Text(
                      //                   "Mức độ",
                      //                 ),
                      //               ),
                      //             ),
                      //             chonMucDo ?
                      //             CustomDropdownButtonFormField(
                      //              items: itemsMucDo,
                      //               hintTextValue: "Lựa chọn mức độ",
                      //               changeValue: onChangemucDoValue,
                      //               textValue: mucdoValue,
                      //             ): TextFormField(
                      //               enabled: false,
                      //               decoration: InputDecoration(
                      //                 contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                      //                 disabledBorder: OutlineInputBorder(
                      //                     gapPadding: 0,
                      //                     borderRadius: BorderRadius.circular(15),
                      //                     borderSide: BorderSide(
                      //                       color: Color(0xff9a9a9a),
                      //                     )),
                      //               ),
                      //               initialValue: "lựa chọn" ,
                      //             ),
                      //           ],
                      //         )),
                      //   ],
                      // ),
                      // SizedBox(
                      //   height: 10,
                      // ),
                      // Align(
                      //   alignment: Alignment.centerLeft,
                      //   child: Row(
                      //     children: [
                      //       IconButton(
                      //           onPressed: () {
                      //             setState(() {
                      //               showNoiDungDo = !showNoiDungDo;
                      //             });
                      //           },
                      //           style: ButtonStyle(
                      //             backgroundColor: MaterialStateProperty.all(Color(0xffDADADA)),
                      //           ),
                      //           icon: !showNoiDungDo ? FaIcon(FontAwesomeIcons.plus) : FaIcon(FontAwesomeIcons.minus)),
                      //       SizedBox(
                      //         width: 5,
                      //       ),
                      //       !showNoiDungDo
                      //           ? Text(
                      //         "Thêm chỉ số đo",
                      //         style: TextStyle(color: Colors.grey),
                      //       )
                      //           : Text(
                      //         "Ẩn chỉ số đo",
                      //         style: TextStyle(color: Colors.grey),
                      //       )
                      //     ],
                      //   ),
                      // ),
                      SizedBox(
                        height: 10,
                      ),
                      Visibility(
                        visible: true,
                        child: LayoutGrid(
                          columnSizes: [auto, auto],

                          rowGap: 10,
                          columnGap: 10,
                          rowSizes: [
                            auto,
                            auto,
                            auto,
                            auto,
                          ],
                          children:[
                           for(var i = 0; i < listNoiDungDo.length; i++)
                              CustomTextFormFieldNoiDungDo(
                                  label: listNoiDungDo[i].tenNoiDung.toString() + " (" + listNoiDungDo[i].donViDo.toString() + ")",
                                  controller: controllersChiSoDO.length>0? controllersChiSoDO[i]: null )
                            // Column(
                            //   mainAxisAlignment: MainAxisAlignment.start,
                            //   crossAxisAlignment: CrossAxisAlignment.start,
                            //   children: [
                            //     Text("Nhiệt độ (°C)"),
                            //     SizedBox(
                            //       height: 3,
                            //     ),
                            //     TextFormField(
                            //         keyboardType: TextInputType.number,
                            //         controller: _NDController,
                            //         decoration: InputDecoration(
                            //           contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                            //           enabledBorder: OutlineInputBorder(
                            //               gapPadding: 0,
                            //               borderRadius: BorderRadius.circular(15),
                            //               borderSide: BorderSide(
                            //                 color: Color(0xff9a9a9a),
                            //               )),
                            //           focusedBorder: OutlineInputBorder(
                            //               gapPadding: 0,
                            //               borderRadius: BorderRadius.circular(15),
                            //               borderSide: BorderSide(
                            //                 color: Color(0xff9a9a9a),
                            //               )),
                            //         ),
                            //         onChanged: (value) {
                            //           _NDController.text = value;
                            //         })
                            //   ],
                            // ),
                            // Column(
                            //   mainAxisAlignment: MainAxisAlignment.start,
                            //   crossAxisAlignment: CrossAxisAlignment.start,
                            //   children: [
                            //     Text("Vận tốc (m/s)"),
                            //     SizedBox(
                            //       height: 3,
                            //     ),
                            //     TextFormField(
                            //         keyboardType: TextInputType.number,
                            //         controller: _VTController,
                            //         decoration: InputDecoration(
                            //           contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                            //           enabledBorder: OutlineInputBorder(
                            //               gapPadding: 0,
                            //               borderRadius: BorderRadius.circular(15),
                            //               borderSide: BorderSide(
                            //                 color: Color(0xff9a9a9a),
                            //               )),
                            //           focusedBorder: OutlineInputBorder(
                            //               gapPadding: 0,
                            //               borderRadius: BorderRadius.circular(15),
                            //               borderSide: BorderSide(
                            //                 color: Color(0xff9a9a9a),
                            //               )),
                            //         ),
                            //         onChanged: (value) {
                            //           _VTController.text = value;
                            //         })
                            //   ],
                            // ),
                            // Column(
                            //   mainAxisAlignment: MainAxisAlignment.start,
                            //   crossAxisAlignment: CrossAxisAlignment.start,
                            //   children: [
                            //     Text("Độ rung (m/s)"),
                            //     SizedBox(
                            //       height: 3,
                            //     ),
                            //     TextFormField(
                            //         keyboardType: TextInputType.number,
                            //         controller: _DRController,
                            //         decoration: InputDecoration(
                            //           contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                            //           enabledBorder: OutlineInputBorder(
                            //               gapPadding: 0,
                            //               borderRadius: BorderRadius.circular(15),
                            //               borderSide: BorderSide(
                            //                 color: Color(0xff9a9a9a),
                            //               )),
                            //           focusedBorder: OutlineInputBorder(
                            //               gapPadding: 0,
                            //               borderRadius: BorderRadius.circular(15),
                            //               borderSide: BorderSide(
                            //                 color: Color(0xff9a9a9a),
                            //               )),
                            //         ),
                            //         onChanged: (value) {
                            //           _DRController.text = value;
                            //         })
                            //   ],
                            // )
                          ],
                        ),
                      ),
                      // Row(
                      //   children: [
                      //     // Loại sự cố
                      //     Expanded(
                      //         flex: 1,
                      //         child: Column(
                      //           children: [
                      //             const Padding(
                      //               padding: EdgeInsets.only(top: 5, bottom: 3),
                      //               child: Align(
                      //                 alignment: Alignment.centerLeft,
                      //                 child: Text(
                      //                   "Nội dung",
                      //                 ),
                      //               ),
                      //             ),
                      //             TextFormField(
                      //                 controller: _NoiDungController,
                      //                 minLines: 4,
                      //                 maxLines: 4,
                      //                 decoration: InputDecoration(
                      //                   contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                      //                   enabledBorder: OutlineInputBorder(
                      //                       gapPadding: 0,
                      //                       borderRadius: BorderRadius.circular(15),
                      //                       borderSide: BorderSide(
                      //                         color: Color(0xff9a9a9a),
                      //                       )),
                      //                   focusedBorder: OutlineInputBorder(
                      //                       gapPadding: 0,
                      //                       borderRadius: BorderRadius.circular(15),
                      //                       borderSide: BorderSide(
                      //                         color: Color(0xff9a9a9a),
                      //                       )),
                      //                 ),
                      //                 onChanged: (value) {
                      //                   _NoiDungController.text = value;
                      //                 })
                      //           ],
                      //         )),
                      //     SizedBox(
                      //       width: 10,
                      //     ),
                      //     // Nguyên Nhân
                      //     Expanded(
                      //         flex: 1,
                      //         child: Column(
                      //           children: [
                      //             const Padding(
                      //               padding: EdgeInsets.only(top: 5, bottom: 3),
                      //               child: Align(
                      //                 alignment: Alignment.centerLeft,
                      //                 child: Text(
                      //                   "Ghi chú",
                      //                 ),
                      //               ),
                      //             ),
                      //             TextFormField(
                      //                 controller: _GhiChuController,
                      //                 minLines: 4,
                      //                 maxLines: 4,
                      //                 decoration: InputDecoration(
                      //                   contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                      //                   enabledBorder: OutlineInputBorder(
                      //                       gapPadding: 0,
                      //                       borderRadius: BorderRadius.circular(15),
                      //                       borderSide: BorderSide(
                      //                         color: Color(0xff9a9a9a),
                      //                       )),
                      //                   focusedBorder: OutlineInputBorder(
                      //                       gapPadding: 0,
                      //                       borderRadius: BorderRadius.circular(15),
                      //                       borderSide: BorderSide(
                      //                         color: Color(0xff9a9a9a),
                      //                       )),
                      //                 ),
                      //                 onChanged: (value) {
                      //                   _GhiChuController.text = value;
                      //                 })
                      //           ],
                      //         )),
                      //   ],
                      // ),
                      const Padding(
                        padding: EdgeInsets.only(top: 5, bottom: 3),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Người tạo",
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                              flex: 1,
                              child: TextFormField(
                                enabled: false,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                                  disabledBorder: OutlineInputBorder(
                                      gapPadding: 0,
                                      borderRadius: BorderRadius.circular(15),
                                      borderSide: BorderSide(
                                        color: Color(0xff9a9a9a),
                                      )),
                                ),
                                initialValue: user?.ma_nv ?? "26802",
                              )),
                          SizedBox(
                            width: 10,
                          ),
                          Expanded(
                              flex: 3,
                              child: TextFormField(
                                enabled: false,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                                  disabledBorder: OutlineInputBorder(
                                      gapPadding: 0,
                                      borderRadius: BorderRadius.circular(15),
                                      borderSide: BorderSide(
                                        color: Color(0xff9a9a9a),
                                      )),
                                ),
                                initialValue: user?.ho_ten ?? "Nguyễn Chí Thắng",
                              ))
                        ],
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      CustomElevatedButton(
                          loading: false,
                          value: "Sao lưu",
                          onPressed: () {
                            if (_formChecking.currentState!.validate()) {}
                            print(trangThaiValue);
                          }),
                      SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                )
              ],
            ));
      }

  }
}
