// import 'package:flutter/material.dart';
// import 'package:ht_tuan_kiem_nmcd1/models/chi_so_do_input_model.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// import '../configs/toast_message.dart';
//
// class TuanKiemAction {
//   static const String baseUrl = 'https://10.0.2.2:7057/api';
//
//   static Future<void> postTuanKiem(
//       BuildContext context,
//       String token,
//       String id_chi_tiet_vt,
//       String trang_thai,
//       String ghi_chu,
//       String muc_do,
//       String noi_dung_kbt,
//       String id_user,
//       String thoi_diem_do,
//       String ca_kip,
//       List<ChiSoDoInput> list_chi_so_do,
//       Function onChangeLoaddingSend
//       ) async {
//     try {
//       Map<String, dynamic> body = {
//         "id_chi_tiet_vt": id_chi_tiet_vt,
//         "trang_thai": trang_thai,
//         "ghi_chu": ghi_chu,
//         "muc_do": muc_do,
//         "noi_dung_kbt": noi_dung_kbt,
//         "id_user": id_user,
//         "thoi_diem_do": thoi_diem_do,
//         "ca_kip": ca_kip,
//         "chiso" : list_chi_so_do
//       };
//
//       print(json.encode(body));
//
//       var response = await http.post(
//         Uri.parse('$baseUrl/tuankiemngay/insertchiso'),
//         body: json.encode(body),
//         headers: {
//           'Content-Type': 'application/json',
//           'Authorization': token
//         },
//       );
//
//       Map<String, dynamic> responseData = json.decode(response.body);
//
//         if(responseData['status'].toString()== "1"){
//           ToastMessage.showMessageSuccess(context, "Cập nhật thành công");
//         }else{
//           ToastMessage.showMessageError(context, "Đã xảy ra lỗi");
//         }
//
//       onChangeLoaddingSend();
//     } catch (e) {
//       print('Error: $e');
//       onChangeLoaddingSend();
//       ToastMessage.showMessageError(context, "Đã xảy ra lỗi");
//     }
//   }
// }


import 'package:flutter/material.dart';
import 'package:ht_tuan_kiem_nmcd1/actions/localStory.dart';
import 'package:ht_tuan_kiem_nmcd1/models/NoiDungDoPost.dart';
import 'package:ht_tuan_kiem_nmcd1/models/chi_so_do_input_model.dart';
import 'package:http/http.dart' as http;
import '../configs/toast_message.dart';

class TuanKiemAction {
  //   static const String baseUrl = 'https://10.0.2.2:7057/api';

  static bool CheckIsNumber(String str) {
    return str!="" || str!=null || int.tryParse(str) != null;
  }

  static Future<void> postTuanKiem(
      BuildContext context,
      String token,
      String id_thiet_bi,
      String id_linh_kien,
      String id_chi_tiet_linh_kien,
      String trang_thai,
      String ghi_chu,
      String muc_do,
      String noi_dung_kbt,
      String id_user,
      String thoi_diem_do,
      String ca_kip,
      List<NoiDungDoPost> list_chi_so_do,
      Function onChangeLoaddingSend,
      ) async {
    try {
      String baseUrl2 = await LocalStory.getData();
      var formData = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl2/tuankiemngay/insertchiso'),
      );

      // Add fields to formData
      formData.fields['id_thiet_bi'] = id_thiet_bi.toString();
      formData.fields['id_chi_tiet_vt'] = CheckIsNumber(id_chi_tiet_linh_kien)?id_chi_tiet_linh_kien:id_linh_kien;
      formData.fields['trang_thai'] = trang_thai.toString();
      formData.fields['ghi_chu'] = ghi_chu.toString();
      formData.fields['muc_do'] = muc_do.toString();
      formData.fields['noi_dung_kbt'] = noi_dung_kbt.toString();
      formData.fields['id_user'] = id_user.toString();
      formData.fields['thoi_diem_do'] = thoi_diem_do.toString().substring(0,19);
      formData.fields['ca_kip'] = ca_kip.toString();

      print(thoi_diem_do.toString().substring(0,19));

      //Add list_chi_so_do to formData
      if (list_chi_so_do.length>0) {
        for (int i = 0; i < list_chi_so_do.length; i++) {
          formData.fields['chisos[$i][id_noi_dung_do]'] =
              list_chi_so_do[i].idNoiDungDo.toString();
          formData.fields['chisos[$i][chi_so_do]'] =
              list_chi_so_do[i].chiSoController?.text??"0";
          formData.fields['chisos[$i][dinh_muc]'] =
              list_chi_so_do[i].dinhMucController?.text??"0";
        }
      }

      // Add authorization header
      formData.headers.addAll({
        "Content-Type": "multipart/form-data",
        'Authorization': token,
      });
      print(formData);

      var response = await formData.send();
      print(response.statusCode);


      if (response.statusCode == 200) {
        ToastMessage.showMessageSuccess(context, "Báo các sự cố thành công");
      } else {
        ToastMessage.showMessageError(context, "Đã xảy ra lỗi");
      }

      onChangeLoaddingSend();
    } catch (e) {
      print('Error: $e');
      onChangeLoaddingSend();
      ToastMessage.showMessageError(context, "Đã xảy ra lỗi");
    }
  }
}
