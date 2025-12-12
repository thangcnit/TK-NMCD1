import 'package:flutter/material.dart';
import 'package:ht_tuan_kiem_nmcd1/actions/localStory.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../configs/toast_message.dart';

class SuCoAction {

  static Future<void> postSuCo(
      BuildContext context,
      String token,
      String id_thiet_bi,
      String anh_huong_san_xuat,
      String ca_kip,
      String ngay,
      String thoi_diem_nhan_thong_tin,
      String thoi_diem_bat_dau_xu_ly,
      String thoi_diem_ket_thuc_xu_ly,
      String thoi_diem_ban_giao,
      String thoi_gian_dung_cum_thiet_bi,
      String thoi_gian_dung_phan_xuong,
      String loai_su_co,
      String nguyen_nhan,
      String mo_ta_su_co,
      String so_bien_ban_SCTB,
      String id_user,
      Function onChangeLoaddingSend
      ) async {
    try {
      String baseUrl2 = await LocalStory.getData();
      print(baseUrl2);

      Map<String, String> body = {
        "id_thiet_bi": id_thiet_bi,
        "anh_huong_san_xuat": anh_huong_san_xuat,
        "ca_kip": ca_kip,
        "ngay" : ngay,
        "thoi_diem_nhan_thong_tin" : ngay + " " + thoi_diem_nhan_thong_tin,
        "thoi_diem_bat_dau_xu_ly" : ngay + " " + thoi_diem_bat_dau_xu_ly,
        "thoi_diem_ket_thuc_xu_ly" : ngay + " " + thoi_diem_ket_thuc_xu_ly,
        "thoi_diem_ban_giao" : ngay + " " + thoi_diem_ban_giao,
        "thoi_gian_dung_cum_thiet_bi": thoi_gian_dung_cum_thiet_bi==""?"0":thoi_gian_dung_cum_thiet_bi,
        "thoi_gian_dung_phan_xuong" : thoi_gian_dung_phan_xuong==""?"0":thoi_gian_dung_phan_xuong,
        "loai_su_co" : loai_su_co,
        "nguyen_nhan": nguyen_nhan,
        "mo_ta_su_co": mo_ta_su_co,
        "so_bien_ban_SCTB" : so_bien_ban_SCTB,
        "id_user": id_user
      };
      print(body.toString());
      var formData = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl2/tuankiemngay/insertsuco'),
      );



      formData.headers.addAll({
        'Authorization': token
      });
      print(token);
      print('$baseUrl2/tuankiemngay/insertsuco');

      // Thêm các trường dữ liệu vào FormData
      formData.fields.addAll(body);

      var response = await formData.send();

      print(response.statusCode);

      if (response.statusCode == 200) {
          ToastMessage.showMessageSuccess(context, "Cập nhật thành công");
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
