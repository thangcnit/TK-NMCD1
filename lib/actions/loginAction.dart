
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ht_tuan_kiem_nmcd1/actions/localStory.dart';
import 'package:ht_tuan_kiem_nmcd1/models/user_provider.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:ht_tuan_kiem_nmcd1/configs/toast_message.dart';

import 'package:provider/provider.dart';

import '../models/user_model.dart';

class LoginAction {
  static const String baseUrl = 'https://nmcd1.hoaphatdungquat.vn/api';

  static Future<void> login(BuildContext context,String username, String password, Function setLoadding) async {

    try {

      String baseUrl2 = await LocalStory.getData();

      Map<String, String> body = {
        'MaNV': username,
        'MatKhau': password,
      };

      var response = await http.post(
        Uri.parse('$baseUrl2/auth/login'),
        body: json.encode(body),
        headers: {
          'Content-Type': 'application/json',
        },
      );
      print(Uri.parse('$baseUrl2/auth/login'));
      print(json.encode(body));


      if(response.statusCode == 200){
        Map<String, dynamic> responseData = json.decode(response.body);
        Map<String, dynamic> header = response.headers;
         String token = header['authorization'].toString();
        String id = responseData['id'].toString();

        String ma_nv = responseData['maNV'].toString();
        String ho_ten = responseData['hoTen'].toString();
        String vi_tri = responseData['viTri'].toString();
        String bo_phan = responseData['boPhan'].toString();
        String ca_kip = responseData['caKip'].toString();
        String role = responseData['role'].toString();
         User user = User(
            id: int.parse(id),
            ma_nv: ma_nv,
            ho_ten: ho_ten,
            vi_tri: vi_tri,
            bo_phan: bo_phan,
            ca_kip: ca_kip,
            role: role,
            token: token
        );
        print(user.id);
         print(user.ma_nv);
        print(user.ho_ten);
        print(user.vi_tri);
        print(user.ca_kip);
        print(user.bo_phan);
        print(user.role);
        print(user.token);

        Provider.of<AuthProvider>(context, listen: false).changeuser(user);


        bool islogin = Provider.of<AuthProvider>(context, listen: false).isLoggedIn;
        if(islogin){
          Navigator.pushNamed(context, "/");
        }

      }else{
        Map<String, dynamic> responseData = json.decode(response.body);
        String message = responseData['message'].toString();
        ToastMessage.showMessageError(context, message);

      }
         } catch (e) {
      print('Error: $e');
      ToastMessage.showMessageError(context, "Đã xảy ra lỗi vui lòng thử lại sau");
    }
    setLoadding();
  }
  static void logout(BuildContext context) {

    Provider.of<AuthProvider>(context, listen: false).logout();
    Navigator.pushNamed(context, "/login");
  }

}