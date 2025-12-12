import 'package:flutter/material.dart';
import 'package:ht_tuan_kiem_nmcd1/actions/localStory.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'dart:convert';

import '../configs/toast_message.dart';
import '../models/user_provider.dart';

class ResetpasAction {

  static Future<void> resetPass(BuildContext context, String MatKhau, Function setLoadding) async {
    try {
      String baseUrl2 = await LocalStory.getData();


      Map<String, String> body = {
        "id" : await Provider.of<AuthProvider>(context, listen: false).user?.id.toString() ?? "",
        "mat_khau" : MatKhau,
      };

      var formData = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl2/auth/resetpassword'),
      );



      formData.headers.addAll({
        'Authorization': Provider.of<AuthProvider>(context, listen: false).user?.token ?? "",
      });

      formData.fields.addAll(body);

      var response = await formData.send();



      if(response.statusCode == 200){
        Provider.of<AuthProvider>(context, listen: false).logout();
          ToastMessage.showMessageSuccess(context, "Cập nhật mật khẩu thành công");
          Navigator.pushNamed(context, "/login");

      }else{
        Provider.of<AuthProvider>(context, listen: false).logout();
        ToastMessage.showMessageError(context, "Cập nhật mật khẩu không thành công");
        Navigator.pushNamed(context, "/login");
      }
    } catch (e) {
      print('Error: $e');
      Provider.of<AuthProvider>(context, listen: false).logout();
      ToastMessage.showMessageError(context, "Cập nhật mật khẩu không thành công");
      Navigator.pushNamed(context, "/login");
    }
    setLoadding();
  }
}
