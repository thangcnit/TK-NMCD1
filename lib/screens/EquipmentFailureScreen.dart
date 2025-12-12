import "package:flutter/material.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:ht_tuan_kiem_nmcd1/actions/suCoAction.dart";
import "package:ht_tuan_kiem_nmcd1/models/dropdown_value_model.dart";
import "package:ht_tuan_kiem_nmcd1/screens/QRViewSreen.dart";
import "package:ht_tuan_kiem_nmcd1/widgets/CustomDropdownButtonFormField.dart";
import "package:ht_tuan_kiem_nmcd1/widgets/CustomElevatedButton.dart";
import "package:ht_tuan_kiem_nmcd1/widgets/CustomScaffoldLayout.dart";
import "package:ht_tuan_kiem_nmcd1/models/cum_thiet_bi_model.dart";
import "package:ht_tuan_kiem_nmcd1/models/linh_kien_model.dart";
import "package:ht_tuan_kiem_nmcd1/models/phan_xuong_model.dart";
import "package:ht_tuan_kiem_nmcd1/models/thiet_bi_model.dart";
import "package:provider/provider.dart";

import "../actions/getAction.dart";
import "../actions/loginAction.dart";
import "../configs/toast_message.dart";
import "../models/phan_xuong_model.dart";
import "../models/user_model.dart";
import "../models/user_provider.dart";

class EquipmentFailureScreen extends StatefulWidget {
  EquipmentFailureScreen({super.key});

  @override
  State<EquipmentFailureScreen> createState() => _EquipmentFailureScreenState();
}

class _EquipmentFailureScreenState extends State<EquipmentFailureScreen> {
  String phanxuongValue = "";
  String cumThietBiValue = "";
  String thietBiValue = "";
  String trangThaiValue = "";
  String anhHuongValue = "01";
  String caKipValue = "1A";
  String loaiSuCoValue = "Nhẹ";
  String nguyenNhanValue = "";
  TextEditingController _dateController = TextEditingController();
  TextEditingController _TDTNTTController = TextEditingController();
  TextEditingController _TDBDXLController = TextEditingController();
  TextEditingController _TDKTXLSCController = TextEditingController();
  TextEditingController _TDBGController = TextEditingController();
  TextEditingController _TGDXController = TextEditingController();
  TextEditingController _TGDCTBController = TextEditingController();
  TextEditingController _NDController = TextEditingController();
  TextEditingController _SBBSCController = TextEditingController();
  TextEditingController _nguyenNhanController = TextEditingController();

  bool loadding = false;
  bool loaddingsend = false;

  List<DropdownValue> itemsPhanXuong = [];
  List<DropdownValue> itemsCumThietBi = [];
  List<DropdownValue> itemsThietBi = [];
  User? user;

  onChangePhanXuongValue(value) {
    phanxuongValue = value;
    if(value != ""){
      setState(() {
        cumThietBiValue = "";
        thietBiValue = "";
        itemsCumThietBi = [];
        itemsThietBi =[];
      });
      _fetchCumThietBi(value);
    }
  }

  onChangeLoaddingSend(){
    setState(() {
      loaddingsend = false;
    });
  }

  onChangecumThietBiValue(value) {
    cumThietBiValue = value;
    if(value!=""){
      setState(() {
        thietBiValue = "";
        itemsThietBi =[];
      });
      _fetchThietBi(value);
    }

  }

  onChangethietBiValue(value) {
    thietBiValue = value;


  }


  onChangetrangThaiValue(value) {
      trangThaiValue = value;
  }

  onChangeanhHuongValue(value) {
      anhHuongValue = value;
  }

  onChangecaKipValue(value) {
      caKipValue = value;
  }

  onChangeloaiSuCoValue(value) {
    loaiSuCoValue = value;
  }

  onChangenguyenNhanValue(value) {
    nguyenNhanValue = value;
  }
  @override
  void initState() {
    super.initState();
    setState(() {
      loadding = true;
    });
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

  }
  Future<void> _fetchPhanXuongData() async {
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

  // Chọn ngày sự cố
  Future<void> selectDate() async {
    DateTime? _picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime (2000),
        lastDate: DateTime (2100)
    );
    if(_picked != null){

        _dateController.text = _picked.toString().split(" ")[0];

    }
  }
  // Chọn thời điểm tiếp nhận thông tin
  Future<void> selectTDTNTT() async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) {

        _TDTNTTController.text = '${pickedTime.hour}:${pickedTime.minute}';

    }
  }
  // Chọn thời điểm bắt đầu xử lý
  Future<void> selectBDXL() async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) {

        _TDBDXLController.text = '${pickedTime.hour}:${pickedTime.minute}';

    }
  }
  // Chọn thời điểm kết thúc xử lý
  Future<void> selectTDKTXL() async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) {

        _TDKTXLSCController.text = '${pickedTime.hour}:${pickedTime.minute}';

    }
  }
  // Chọn thời điểm bàn giao
  Future<void> selectTDBG() async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) {

        _TDBGController.text = '${pickedTime.hour}:${pickedTime.minute}';

    }
  }
  @override
  Widget build(BuildContext context) {

    List<DropdownValue> itemsanhHuong = [
      DropdownValue(title: "Không", value: "01"),
      DropdownValue(title: "Có", value: "02"), // Add more items as needed
    ];
    List<DropdownValue> itemsCakip = [
      DropdownValue(title: "1A", value: "1A"),
      DropdownValue(title: "1B", value: "1B"),
      DropdownValue(title: "2A", value: "2A"),
      DropdownValue(title: "2B", value: "2B"),
      DropdownValue(title: "3A", value: "3A"),
      DropdownValue(title: "3B", value: "3B"),
    ];
    List<DropdownValue> itemsLoaiSuCo = [
      DropdownValue(title: "Nhẹ", value: "Nhẹ"),
      DropdownValue(title: "Trung bình", value: "Trung bình"),
      DropdownValue(title: "Cao", value: "Cao"),
    ];

    final GlobalKey<FormState> _formChecking = GlobalKey<FormState>();

    return CustomScaffoldLayout(
        selected: 2,
        children: loadding? Center(child: CircularProgressIndicator(color: Colors.blue,)): ListView(
          key: PageStorageKey<String>('equipment_failure'),
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Báo cáo sự cố thiết bị",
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
                      if(scannedData.toString().split("-").length==3){
                        await onChangePhanXuongValue(scannedData.toString().split("-")[0]);
                        await onChangecumThietBiValue(scannedData.toString().split("-")[1]);
                        await onChangethietBiValue(scannedData.toString().split("-")[2]);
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
                  ),


                  Row(
                    children: [
                      Expanded(
                          flex: 1,
                          child: Column(
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 5, bottom: 3),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "Ảnh hưởng SX",
                                  ),
                                ),
                              ),
                              CustomDropdownButtonFormField(
                                items: itemsanhHuong,
                                hintTextValue: "Lựa chọn",
                                changeValue: onChangeanhHuongValue,
                                textValue: anhHuongValue,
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
                                    "Ca/Kíp",
                                  ),
                                ),
                              ),
                              CustomDropdownButtonFormField(
                                items: itemsCakip,
                                hintTextValue: "Lựa chọn",
                                changeValue: onChangecaKipValue,
                                textValue: caKipValue,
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
                                    "Ngày",
                                  ),
                                ),
                              ),

                              TextFormField(
                                keyboardType: TextInputType.datetime,
                                controller: _dateController,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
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
                                onTap: (){
                                  selectDate();
                                },

                              )
                            ],
                          )),

                    ],
                  ),
                  Row(
                    children: [
                      // Thời điểm tiếp nhận thông tin
                      Expanded(
                          flex: 1,
                          child: Column(
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 5, bottom: 3),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "TĐ nhận thông tin",
                                  ),
                                ),
                              ),

                              TextFormField(
                                controller: _TDTNTTController,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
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
                                onTap: (){
                                  selectTDTNTT();
                                },

                              )
                            ],
                          )),
                      SizedBox(
                        width: 10,
                      ),
                      // Thời điểm bắt đầu xử lý
                      Expanded(
                          flex: 1,
                          child: Column(
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 5, bottom: 3),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "TĐ bắt đầu xử lý",
                                  ),
                                ),
                              ),

                              TextFormField(
                                controller: _TDBDXLController,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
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
                                onTap: (){
                                  selectBDXL();
                                },

                              )
                            ],
                          )),
                      SizedBox(
                        width: 10,
                      ),
                      // Thời điểm kết thúc xử lý
                      Expanded(
                          flex: 1,
                          child: Column(
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 5, bottom: 3),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "TĐ kết thúc xử lý",
                                  ),
                                ),
                              ),

                              TextFormField(
                                controller: _TDKTXLSCController,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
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
                                onTap: (){
                                  selectTDKTXL();
                                },

                              )
                            ],
                          )),

                    ],
                  ),
                  Row(
                    children: [
                      // Thời điểm tiếp nhận thông tin
                      Expanded(
                          flex: 1,
                          child: Column(
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 5, bottom: 3),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "TĐ bàn giao",
                                  ),
                                ),
                              ),

                              TextFormField(
                                controller: _TDBGController,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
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
                                onTap: (){
                                  selectTDBG();
                                },

                              )
                            ],
                          )),
                      SizedBox(
                        width: 10,
                      ),
                      // Thời gian dừng cụm thiết bị
                      Expanded(
                          flex: 1,
                          child: Column(
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 5, bottom: 3),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "TG dừng cụm TB",
                                  ),
                                ),
                              ),

                              TextFormField(
                                  keyboardType: TextInputType.number,

                                  controller: _TGDCTBController,
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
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
                                  onChanged: (value){
                                    _TGDCTBController.text = value;
                                  }
                              )
                            ],
                          )),
                      SizedBox(
                        width: 10,
                      ),
                      // Thời gian dừng phân xưởng
                      Expanded(
                          flex: 1,
                          child: Column(
                            children: [
                              const Padding(
                                padding: EdgeInsets.only(top: 5, bottom: 3),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    "TG dừng P xưởng",
                                  ),
                                ),
                              ),

                              TextFormField(
                                keyboardType: TextInputType.number,
                                controller: _TGDXController,
                                decoration: InputDecoration(
                                  contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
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
                                onChanged: (value){
                                  _TGDXController.text = value;

                                },

                              )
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
                                    "Loại sự cố",
                                  ),
                                ),
                              ),

                              CustomDropdownButtonFormField(
                                items: itemsLoaiSuCo,
                                hintTextValue: "Loại sự cố",
                                changeValue: onChangeloaiSuCoValue,
                                textValue: loaiSuCoValue,
                              ),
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
                                    "Nguyên nhân",
                                  ),
                                ),
                              ),

                              TextFormField(
                                controller: _nguyenNhanController,

                                decoration: InputDecoration(
                                  hintText: "Nguyên nhân",
                                  contentPadding: EdgeInsets.symmetric(vertical: 2, horizontal: 10),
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
                                onChanged: (value){
                                  _nguyenNhanController.text = value;

                                },

                              )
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
                                  controller: _NDController,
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
                                  onChanged: (value){
                                    _NDController.text = value;
                                  }
                              )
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
                                    "Số biên bản sự cố",
                                  ),
                                ),
                              ),

                              TextFormField(
                                  controller: _SBBSCController,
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
                                  onChanged: (value){
                                    _SBBSCController.text = value;
                                  }
                              )
                            ],
                          )),


                    ],
                  ),

                  // NGƯỜI TẠO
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
                            initialValue: user?.ma_nv ??  "HPDQ26802",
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
                      onPressed: () {

                      if(!loaddingsend){
                        print(_dateController.text);
                        print(_TDTNTTController.text);

                        if(
                            phanxuongValue == "" ||
                            cumThietBiValue == "" ||
                            thietBiValue == "" ||
                            _dateController.text == "" ||
                            _TDTNTTController.text == ""||
                            _TDBDXLController.text == "" ||
                            _TDKTXLSCController.text == "" ||
                            _TDBGController.text == "" ||
                            _nguyenNhanController.text == ""||
                          _NDController.text == ""


                        ){
                          ToastMessage.showMessageError(context, "Vui lòng nhập đầy đủ thông tin");

                        }

                        else{

                          setState(() {
                            loaddingsend =true;
                          });
                          SuCoAction.postSuCo(
                              context,
                              user?.token??"",
                              thietBiValue,
                              anhHuongValue,
                              caKipValue,
                              _dateController.text,
                              _TDTNTTController.text,
                              _TDBDXLController.text,
                              _TDKTXLSCController.text,
                              _TDBGController.text,
                              _TGDCTBController.text,
                              _TGDXController.text,
                              loaiSuCoValue,
                              _nguyenNhanController.text,
                              _NDController.text,
                              _SBBSCController.text,
                              user?.id.toString()?? "" ,
                              onChangeLoaddingSend
                          );

                        }
                    }
                    }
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
