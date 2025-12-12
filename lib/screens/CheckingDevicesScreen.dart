import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "dart:ui";
import 'dart:core';
import 'package:flutter_layout_grid/flutter_layout_grid.dart';
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:ht_tuan_kiem_nmcd1/actions/getAction.dart";
import "package:ht_tuan_kiem_nmcd1/actions/tuanKiemAction.dart";
import "package:ht_tuan_kiem_nmcd1/configs/toast_message.dart";
import "package:ht_tuan_kiem_nmcd1/models/NoiDungDoPost.dart";
import "package:ht_tuan_kiem_nmcd1/models/chi_so_do_input_model.dart";
import "package:ht_tuan_kiem_nmcd1/models/chi_tiet_linh_kien_model.dart";
import "package:ht_tuan_kiem_nmcd1/models/cum_thiet_bi_model.dart";
import "package:ht_tuan_kiem_nmcd1/models/dropdown_value_model.dart";
import "package:ht_tuan_kiem_nmcd1/models/linh_kien_model.dart";
import "package:ht_tuan_kiem_nmcd1/models/noi_dung_do_model.dart";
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

import "../actions/loginAction.dart";

class CheckingDevicesScreen extends StatefulWidget {
  CheckingDevicesScreen({super.key});

  @override
  State<CheckingDevicesScreen> createState() => _CheckingDevicesScreenState();
}

class _CheckingDevicesScreenState extends State<CheckingDevicesScreen> {
  bool loading = true;
  bool loadingPost = false;
  String phanxuongValue = "";
  String cumThietBiValue = "";
  String thietBiValue = "";
  String linhKienValue = "";
  String trangThaiValue = "";
  String chiTietLkValue = "";
  String mucdoValue = "";
  bool chonMucDo = false;
  String noiDungDoValue ="";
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
  List<DropdownValue> itemsNoiDungDo = [];
  List<NoiDungDoA> listNoiDungDo =[];
  List<TrackSize> listRowSize = [];
  List<String> ListNoiDungDoId = [];
  List<NoiDungDoPost> listNoiDungDoPost =[];


  List<TextEditingController> controllersChiSoDO = [];
  User? user;
  bool loadding = false;
  bool loaddingsend = false;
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
    _fetchNoiDungDo();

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
          listRowSize = [];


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
          listRowSize = [];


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
          listRowSize = [];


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
          listRowSize = [];

        });
        _fetchChiTietLinhKien(value);

      }


  }
  onChangechitietlinhKienValue(value) {


      setState(() {
        chiTietLkValue = value;
      });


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
    mucdoValue = "";

    trangThaiValue = value;
  }

  onChangemucDoValue(value) {
    mucdoValue = value;
  }
  onChangeLoaddingSend(){
    setState(() {
      loaddingsend = false;
    });
  }

  onChangeNoiDungDoValue(value) {
    if(value != ""){
      setState(() {
        noiDungDoValue = value;

      });
    }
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
          controllersChiSoDO = [];
          for (int i = 0; i < listNoiDungDo.length; i++) {
            controllersChiSoDO.add(TextEditingController());
          }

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

  Future<void> _fetchNoiDungDo() async {
    user = Provider.of<AuthProvider>(context, listen: false).user;
    if (user != null) {
      try {

        List<NoiDungDoA> listNoiDungDoas =
        await GetAction.getNoiDungDo(user!.token ?? "");
        setState(() {

          itemsNoiDungDo = listNoiDungDoas.length!=0?listNoiDungDoas
              .map((item) => DropdownValue(
            title: item.noiDungDo.toString(),
            value: item.id.toString(),
          ))
              .toList(): [];
          listNoiDungDo = listNoiDungDoas;
        });

      } catch (e) {
        // Handle error
        print('Error fetching LinhKien: $e');
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    List<DropdownValue> itemsTinhTrang = [
      DropdownValue(title: "Bình thường", value: "Bình thường"),
      DropdownValue(title: "Không bình thường", value: "Không bình thường"),

      // Add more items as needed
    ];
    List<DropdownValue> itemsMucDo = [
      DropdownValue(title: "Thấp", value: "Thấp"),
      DropdownValue(title: "TB", value: "Trung bình"),
      DropdownValue(title: "Cao", value: "Cao"),
      // Add more items as needed
    ];

    final GlobalKey<FormState> _formChecking = GlobalKey<FormState>();
      if(loadding){
        return CustomScaffoldLayout(
            selected: 1,
            children: Center(child: CircularProgressIndicator(color: Colors.blue,))
        );
      }
      else{
        return  CustomScaffoldLayout(
            selected: 1,
            children:ListView(
              key: PageStorageKey<String>('checking_devices'),
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Tuần kiểm thiết bị",
                      style: TextStyle(color: Color(0xff194689), fontSize: 18, fontFamily: "RobotoBold", fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      onPressed: () async {
                        final scannedData = await Navigator.pushNamed(
                          context,
                          "/qrview",
                        );

                        // Xử lý dữ liệu đã đọc
                        if (scannedData != null) {
                          if(scannedData.toString().split("-").length>=3){
                            await onChangePhanXuongValue(scannedData.toString().split("-")[0]);
                            await onChangecumThietBiValue(scannedData.toString().split("-")[1]);
                            await onChangethietBiValue(scannedData.toString().split("-")[2]);
                            if(scannedData.toString().split("-").length>3){
                              await onChangelinhKienValue(scannedData.toString().split("-")[3]);
                              if(scannedData.toString().split("-").length>4){
                                await onChangechitietlinhKienValue(scannedData.toString().split("-")[4]);
                              }
                            }
                          }else{
                            ToastMessage.showMessageError(context, "Mã QR này không phải của thiết bị");
                          }


                        }
                      },
                      icon: FaIcon(
                        FontAwesomeIcons.camera,
                        size: 22,
                        color: Colors.black54,
                      ),
                    ),


                  ],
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
                      Row(
                        children: [
                          Expanded(
                              flex: 2,
                              child: Column(
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.only(top: 5, bottom: 3),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        "Tình Trạng",
                                      ),
                                    ),
                                  ),
                                  CustomDropdownButtonFormField(
                                    items: itemsTinhTrang,
                                    hintTextValue: "Lựa chọn tình trạng",
                                    changeValue: onChangetrangThaiValue,
                                    textValue: trangThaiValue,
                                  ),
                                ],
                              )),
                          SizedBox(
                            width: 10,
                          ),
                          Expanded(
                              flex: 1,

                              child: Column(
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.only(top: 5, bottom: 3),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        "Mức độ",
                                      ),
                                    ),
                                  ),
                                  chonMucDo ?
                                  CustomDropdownButtonFormField(
                                   items: itemsMucDo,
                                    hintTextValue: "Lựa chọn mức độ",
                                    changeValue: onChangemucDoValue,
                                    textValue: mucdoValue,
                                  ): TextFormField(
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
                                    initialValue: "lựa chọn" ,
                                  ),
                                ],
                              )),
                        ],
                      ),

                      Row(
                        children: [
                          // Loại sự cố
                          Expanded(
                              flex: 1,
                              child: Column(
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.only(top: 5, bottom: 3),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        "Nội dung",
                                      ),
                                    ),
                                  ),
                                  TextFormField(
                                      controller: _NoiDungController,
                                      minLines: 4,
                                      maxLines: 4,
                                      decoration: InputDecoration(
                                        contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                        enabledBorder: OutlineInputBorder(
                                            gapPadding: 0,
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide(
                                              color: Color(0xff9a9a9a),
                                            )),
                                        focusedBorder: OutlineInputBorder(
                                            gapPadding: 0,
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide(
                                              color: Color(0xff9a9a9a),
                                            )),
                                      ),
                                      onChanged: (value) {
                                        _NoiDungController.text = value;
                                      })
                                ],
                              )),
                          SizedBox(
                            width: 10,
                          ),
                          // Nguyên Nhân
                          Expanded(
                              flex: 1,
                              child: Column(
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.only(top: 5, bottom: 3),
                                    child: Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        "Ghi chú",
                                      ),
                                    ),
                                  ),
                                  TextFormField(
                                      controller: _GhiChuController,
                                      minLines: 4,
                                      maxLines: 4,
                                      decoration: InputDecoration(
                                        contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                        enabledBorder: OutlineInputBorder(
                                            gapPadding: 0,
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide(
                                              color: Color(0xff9a9a9a),
                                            )),
                                        focusedBorder: OutlineInputBorder(
                                            gapPadding: 0,
                                            borderRadius: BorderRadius.circular(15),
                                            borderSide: BorderSide(
                                              color: Color(0xff9a9a9a),
                                            )),
                                      ),
                                      onChanged: (value) {
                                        _GhiChuController.text = value;
                                      })
                                ],
                              )),
                        ],
                      ),

                      //chỉ số đo ở đây

                      SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: EdgeInsets.all(0),
                        child: listNoiDungDoPost.length > 0 ?
                        Column(
                          key: PageStorageKey<String>('checking_devices22'),
                          children: listNoiDungDoPost.asMap().entries.map((entry) {
                            int index = entry.key;
                            NoiDungDoPost item = entry.value;
                            int index1 = entry.key+1;
                            return Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(top: 5, bottom: 3),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                        "Chỉ số $index1"
                                    ),
                                  ),
                                ),
                                CustomDropdownButtonFormField(
                                  items: itemsNoiDungDo,
                                  hintTextValue: "Lựa chọn nội dung do",
                                  changeValue: (value)=>{
                                    if(value!= ""){
                                      for(int i = 0; i < listNoiDungDo.length; i++){
                                         if(listNoiDungDo[i].id.toString() == value){
                                          setState(() {
                                            listNoiDungDoPost[index].idNoiDungDo = value;
                                            listNoiDungDoPost[index].donViDo = listNoiDungDo[i].donVi ?? "";
                                            listNoiDungDoPost[index].dinhMucController?.text = listNoiDungDo[i].dinhMuc.toString()??"0";
                                          })

                                        }
                                      }

                                    }
                                  },
                                  textValue: listNoiDungDoPost[index].idNoiDungDo ?? "",
                                  textLongbool: true,
                                ),
                                Row(
                                  children: [
                                    Flexible(
                                      flex: 2,
                                        child: Column(
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.only(top: 5, bottom: 3),
                                                child: Align(
                                                  alignment: Alignment.centerLeft,
                                                  child: Text(
                                                      "Chỉ số đo"
                                                  ),
                                                ),
                                              ),
                                              TextFormField(
                                                  enabled: listNoiDungDoPost[index].idNoiDungDo != "",
                                                  controller: listNoiDungDoPost[index].chiSoController,
                                                  keyboardType: TextInputType.number,
                                                  decoration: InputDecoration(

                                                    contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                                    enabledBorder: OutlineInputBorder(
                                                        gapPadding: 0,

                                                        borderRadius: BorderRadius.circular(15),
                                                        borderSide: BorderSide(
                                                          color: Color(0xff9a9a9a),
                                                        )),


                                                    disabledBorder: OutlineInputBorder(
                                                        gapPadding: 0,
                                                        borderRadius: BorderRadius.circular(15),
                                                        borderSide: BorderSide(
                                                          color: Color(0x609a9a9a),
                                                        )),


                                                    focusedBorder: OutlineInputBorder(
                                                        gapPadding: 0,
                                                        borderRadius: BorderRadius.circular(15),
                                                        borderSide: BorderSide(
                                                          color: Color(0xff9a9a9a),
                                                        )),
                                                  ),

                                                  onChanged: (value) {
                                                     listNoiDungDoPost[index].chiSoController?.text = value;

                                                  })
                                            ],
                                    )),
                                    SizedBox(width: 10,),
                                    Flexible(
                                        flex: 1,
                                        child: Column(
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.only(top: 5, bottom: 3),
                                              child: Align(
                                                alignment: Alignment.centerLeft,
                                                child: Text(
                                                    "Định mức"
                                                ),
                                              ),
                                            ),
                                            TextFormField(
                                                enabled: listNoiDungDoPost[index].idNoiDungDo != "",
                                                controller: listNoiDungDoPost[index].dinhMucController,
                                                keyboardType: TextInputType.number,
                                                decoration: InputDecoration(
                                                  contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                                                  enabledBorder: OutlineInputBorder(
                                                      gapPadding: 0,
                                                      borderRadius: BorderRadius.circular(15),
                                                      borderSide: BorderSide(
                                                        color: Color(0xff9a9a9a),
                                                      )),
                                                  focusedBorder: OutlineInputBorder(
                                                      gapPadding: 0,
                                                      borderRadius: BorderRadius.circular(15),
                                                      borderSide: BorderSide(
                                                        color: Color(0xff9a9a9a),
                                                      )),
                                                  disabledBorder: OutlineInputBorder(
                                                      gapPadding: 0,
                                                      borderRadius: BorderRadius.circular(15),
                                                      borderSide: BorderSide(
                                                        color: Color(0x609a9a9a),
                                                      )),
                                                ),


                                                onChanged: (value) {

                                                    listNoiDungDoPost[index].dinhMucController?.text = value;


                                                })
                                          ],
                                        ))
                                  ],
                                )
                              ],
                            );
                          }).toList(),
                        ) :
                        SizedBox.shrink(), // This will render nothing if ListNoiDungDoId is empty
                      ),



                      // const Padding(
                      //   padding: EdgeInsets.only(top: 5, bottom: 3),
                      //   child: Align(
                      //     alignment: Alignment.centerLeft,
                      //     child: Text(
                      //       "Tên nội dung",
                      //     ),
                      //   ),
                      // ),
                      // CustomDropdownButtonFormField(
                      //   items: itemsNoiDungDo,
                      //   hintTextValue: "Lựa chọn nội dung do",
                      //   changeValue: onChangeNoiDungDoValue,
                      //   textValue: noiDungDoValue,
                      //   textLongbool: true,
                      // ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 5, bottom: 3),
                            child: Align(
                                alignment: Alignment.centerLeft,
                                child: Row(
                                  children: [
                                    IconButton(
                                        onPressed: (){
                                          setState(() {
                                            NoiDungDoPost newNoiDungDo = NoiDungDoPost(
                                              idNoiDungDo: "",
                                              chiSoController: TextEditingController(),
                                              dinhMucController: TextEditingController()
                                            );
                                            listNoiDungDoPost.add(newNoiDungDo);
                                          });
                                        }, icon: FaIcon(FontAwesomeIcons.plus)),
                                    Text("Thêm chỉ số")
                                  ],
                                )
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 5, bottom: 3),
                            child: Align(
                                alignment: Alignment.centerRight,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text("Xóa chỉ số"),
                                    IconButton(
                                        onPressed: (){
                                          setState(() {
                                            if(
                                            listNoiDungDoPost.length > 0
                                            ) {
                                              listNoiDungDoPost.removeLast();
                                            }
                                          });
                                        }, icon: FaIcon(FontAwesomeIcons.minus))

                                  ],
                                )
                            ),
                          ),

                        ],
                      ),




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
                      // SizedBox(
                      //   height: 10,
                      // ),
                      // Visibility(
                      //   visible: showNoiDungDo,
                      //   child: LayoutGrid(
                      //     columnSizes: [auto, auto],
                      //     rowGap: 15,
                      //
                      //     columnGap: 20,
                      //     rowSizes: listRowSize.length>0? listRowSize: [auto, auto],
                      //
                      //     children:[
                      //       for(var i = 0; i < listNoiDungDo.length; i++)
                      //         CustomTextFormFieldNoiDungDo(
                      //             label: listNoiDungDo[i].noiDungDo!.length<25?
                      //             listNoiDungDo[i].noiDungDo.toString() + " (" + listNoiDungDo[i].donVi.toString() + ")":
                      //             listNoiDungDo[i].noiDungDo.toString() + " (" + listNoiDungDo[i].donVi.toString() + ")"
                      //             ,
                      //             controller: controllersChiSoDO.length>0? controllersChiSoDO[i]: null )
                      //       // Column(
                      //       //   mainAxisAlignment: MainAxisAlignment.start,
                      //       //   crossAxisAlignment: CrossAxisAlignment.start,
                      //       //   children: [
                      //       //     Text("Nhiệt độ (°C)"),
                      //       //     SizedBox(
                      //       //       height: 3,
                      //       //     ),
                      //       //     TextFormField(
                      //       //         keyboardType: TextInputType.number,
                      //       //         controller: _NDController,
                      //       //         decoration: InputDecoration(
                      //       //           contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                      //       //           enabledBorder: OutlineInputBorder(
                      //       //               gapPadding: 0,
                      //       //               borderRadius: BorderRadius.circular(15),
                      //       //               borderSide: BorderSide(
                      //       //                 color: Color(0xff9a9a9a),
                      //       //               )),
                      //       //           focusedBorder: OutlineInputBorder(
                      //       //               gapPadding: 0,
                      //       //               borderRadius: BorderRadius.circular(15),
                      //       //               borderSide: BorderSide(
                      //       //                 color: Color(0xff9a9a9a),
                      //       //               )),
                      //       //         ),
                      //       //         onChanged: (value) {
                      //       //           _NDController.text = value;
                      //       //         })
                      //       //   ],
                      //       // ),
                      //       // Column(
                      //       //   mainAxisAlignment: MainAxisAlignment.start,
                      //       //   crossAxisAlignment: CrossAxisAlignment.start,
                      //       //   children: [
                      //       //     Text("Vận tốc (m/s)"),
                      //       //     SizedBox(
                      //       //       height: 3,
                      //       //     ),
                      //       //     TextFormField(
                      //       //         keyboardType: TextInputType.number,
                      //       //         controller: _VTController,
                      //       //         decoration: InputDecoration(
                      //       //           contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                      //       //           enabledBorder: OutlineInputBorder(
                      //       //               gapPadding: 0,
                      //       //               borderRadius: BorderRadius.circular(15),
                      //       //               borderSide: BorderSide(
                      //       //                 color: Color(0xff9a9a9a),
                      //       //               )),
                      //       //           focusedBorder: OutlineInputBorder(
                      //       //               gapPadding: 0,
                      //       //               borderRadius: BorderRadius.circular(15),
                      //       //               borderSide: BorderSide(
                      //       //                 color: Color(0xff9a9a9a),
                      //       //               )),
                      //       //         ),
                      //       //         onChanged: (value) {
                      //       //           _VTController.text = value;
                      //       //         })
                      //       //   ],
                      //       // ),
                      //       // Column(
                      //       //   mainAxisAlignment: MainAxisAlignment.start,
                      //       //   crossAxisAlignment: CrossAxisAlignment.start,
                      //       //   children: [
                      //       //     Text("Độ rung (m/s)"),
                      //       //     SizedBox(
                      //       //       height: 3,
                      //       //     ),
                      //       //     TextFormField(
                      //       //         keyboardType: TextInputType.number,
                      //       //         controller: _DRController,
                      //       //         decoration: InputDecoration(
                      //       //           contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
                      //       //           enabledBorder: OutlineInputBorder(
                      //       //               gapPadding: 0,
                      //       //               borderRadius: BorderRadius.circular(15),
                      //       //               borderSide: BorderSide(
                      //       //                 color: Color(0xff9a9a9a),
                      //       //               )),
                      //       //           focusedBorder: OutlineInputBorder(
                      //       //               gapPadding: 0,
                      //       //               borderRadius: BorderRadius.circular(15),
                      //       //               borderSide: BorderSide(
                      //       //                 color: Color(0xff9a9a9a),
                      //       //               )),
                      //       //         ),
                      //       //         onChanged: (value) {
                      //       //           _DRController.text = value;
                      //       //         })
                      //       //   ],
                      //       // )
                      //     ],
                      //   ),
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
                      !loaddingsend?

                      CustomElevatedButton(
                          loading: loaddingsend,
                          value: "Sao lưu",
                          onPressed: (){
                            if(!loaddingsend){
                              setState(() {
                                loaddingsend = true;
                              });
                              if(thietBiValue != ""){

                                if(trangThaiValue == "" && listNoiDungDoPost.length == 0){
                                  ToastMessage.showMessageError(context, "Vui lòng chọn trạng thái hoặc thêm chỉ số!");
                                }
                                else{
                                  if(trangThaiValue == "Không bình thường" ){
                                    if(mucdoValue == "" || _NoiDungController.text == ""){
                                      ToastMessage.showMessageError(context, "Vui lòng nhập cấp độ và nội dung!");
                                    }
                                    else{
                                      if(listNoiDungDoPost.length>0){
                                        var check = true;
                                        for(int i =0; i < listNoiDungDoPost.length; i++){
                                          if(listNoiDungDoPost[i].idNoiDungDo == "" || listNoiDungDoPost[i].dinhMucController?.text == "" || listNoiDungDoPost[i].chiSoController?.text == ""){
                                            check = false;
                                          }
                                        }
                                        if(!check){
                                          ToastMessage.showMessageError(context, "Vui lòng nhập đủ các chỉ số!");
                                        }else{
                                          //có mảng
                                          DateTime today = DateTime.now();
                                          TuanKiemAction.postTuanKiem(
                                              context,
                                              user?.token ?? "",
                                              thietBiValue,
                                              linhKienValue,
                                              chiTietLkValue,
                                              trangThaiValue,
                                              _GhiChuController.text,
                                              mucdoValue,
                                              _NoiDungController.text,
                                              user?.id.toString() ?? "",
                                              today.toString().substring(0, 19),
                                              user?.ca_kip ?? "1A",
                                              //list_chi_so_do,
                                              listNoiDungDoPost,
                                              onChangeLoaddingSend
                                          );


                                        }

                                      }else{
                                        //không có mảng
                                        DateTime today = DateTime.now();
                                        TuanKiemAction.postTuanKiem(
                                            context,
                                            user?.token ?? "",
                                            thietBiValue,
                                            linhKienValue,
                                            chiTietLkValue,
                                            trangThaiValue,
                                            _GhiChuController.text,
                                            mucdoValue,
                                            _NoiDungController.text,
                                            user?.id.toString() ?? "",
                                            today.toString().substring(0, 19),
                                            user?.ca_kip ?? "1A",
                                            //list_chi_so_do,
                                            [],
                                            onChangeLoaddingSend
                                        );

                                      }

                                    }
                                  }
                                  else{
                                    if(listNoiDungDoPost.length>0){
                                      var check = true;
                                      for(int i =0; i < listNoiDungDoPost.length; i++){
                                        if(listNoiDungDoPost[i].idNoiDungDo == "" || listNoiDungDoPost[i].dinhMucController?.text == "" || listNoiDungDoPost[i].chiSoController?.text == ""){
                                          check = false;
                                        }
                                      }
                                      if(!check){
                                        ToastMessage.showMessageError(context, "Vui lòng nhập đủ các chỉ số!");
                                      }else{
                                        //có mảng
                                        DateTime today = DateTime.now();
                                        TuanKiemAction.postTuanKiem(
                                            context,
                                            user?.token ?? "",
                                            thietBiValue,
                                            linhKienValue,
                                            chiTietLkValue,
                                            trangThaiValue,
                                            _GhiChuController.text,
                                            mucdoValue,
                                            _NoiDungController.text,
                                            user?.id.toString() ?? "",
                                            today.toString().substring(0, 19),
                                            user?.ca_kip ?? "1A",
                                            //list_chi_so_do,
                                            listNoiDungDoPost,
                                            onChangeLoaddingSend
                                        );


                                      }

                                    }else{
                                      //không có mảng
                                      DateTime today = DateTime.now();
                                      TuanKiemAction.postTuanKiem(
                                          context,
                                          user?.token ?? "",
                                          thietBiValue,
                                          linhKienValue,
                                          chiTietLkValue,
                                          trangThaiValue,
                                          _GhiChuController.text,
                                          mucdoValue,
                                          _NoiDungController.text,
                                          user?.id.toString() ?? "",
                                          today.toString().substring(0, 19),
                                          user?.ca_kip ?? "1A",
                                          //list_chi_so_do,
                                          [],
                                          onChangeLoaddingSend
                                      );

                                    }

                                  }

                                }
                              }
                              else{
                                ToastMessage.showMessageError(context, "Vui lòng chọn thiết bị");
                              }

                            }

                          },

                          ):
                      ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all<Color>(Colors.blue),
                          minimumSize: MaterialStateProperty.all<Size>(Size(double.infinity, 64)),
                        ),
                        onPressed: (){},
                        child: CircularProgressIndicator(color: Colors.white,)),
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
