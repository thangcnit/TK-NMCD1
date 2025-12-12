import 'package:flutter/material.dart';
import 'package:ht_tuan_kiem_nmcd1/configs/toast_message.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStory {

  static Future<void> saveData(String api, BuildContext context) async {
    try{
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString('API', api);
    }catch(e){
      ToastMessage.showMessageError(context, e.toString());
    }
  }

  static Future<String> getData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String myStringValue = prefs.getString('API')??"https://nmcd1.hoaphatdungquat.vn/api";
    return myStringValue;
  }
}
