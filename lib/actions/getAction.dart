import 'package:ht_tuan_kiem_nmcd1/actions/localStory.dart';
import 'package:ht_tuan_kiem_nmcd1/models/DataKBTModel.dart';
import 'package:ht_tuan_kiem_nmcd1/models/chi_tiet_linh_kien_model.dart';
import 'package:ht_tuan_kiem_nmcd1/models/cum_thiet_bi_model.dart';
import 'package:ht_tuan_kiem_nmcd1/models/linh_kien_model.dart';
import 'package:ht_tuan_kiem_nmcd1/models/noi_dung_do_model.dart';
import 'package:ht_tuan_kiem_nmcd1/models/phan_xuong_model.dart';
import 'package:ht_tuan_kiem_nmcd1/models/thiet_bi_model.dart';
import 'package:ht_tuan_kiem_nmcd1/models/user_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class GetAction {

  // static Future<List<PhanXuong>> getPhanXuong(String token) async {
  static Future<List<PhanXuong>> getPhanXuong(String token) async {
    List<PhanXuong> phanxuongs = [];
    try {
      String baseUrl2 = await LocalStory.getData();
      var response = await http.get(
        Uri.parse('$baseUrl2/tuankiemngay/geteq'),
        headers: {'Content-Type': 'application/json', 'Authorization': token},
      );

      if (response.statusCode == 200) {
        dynamic responseData = json.decode(response.body)['data'];
          if (responseData is List) {
          responseData.forEach((item) {
            if (item is Map<String, dynamic>) {
              PhanXuong newPhanXuong = PhanXuong(
                id: int.parse(item['id'].toString()),
                maPX: item['maEQ'],
                tenPX: item['tenEQ'],
                trangThai: item['trangThai'],
              );
              phanxuongs.add(newPhanXuong);
            }
          });
          print(phanxuongs[0].tenPX);
          return phanxuongs;
        } else {
          print('Response data is not a List');
          return phanxuongs;
        }
      } else {
        Map<String, dynamic> responseData = json.decode(response.body);
        String message = responseData['message'].toString();
        return phanxuongs;
      }
    } catch (e) {
      print('Error: $e');
      return phanxuongs;
    }
  }
  static Future<List<CumThietBi>> getCumThietBi(String token, String id) async {
    List<CumThietBi> cumThietBis = [];
    try {
      String baseUrl2 = await LocalStory.getData();
      var response = await http.get(
        Uri.parse('$baseUrl2/TuanKiemNgay/GetEQ?id=$id'),
        headers: {'Content-Type': 'application/json', 'Authorization': token},
      );

      if (response.statusCode == 200) {
        dynamic responseData = json.decode(response.body)['data'];

        if (responseData is List) {
          responseData.forEach((item) {
            if (item is Map<String, dynamic>) {
              CumThietBi newCumThietBi = CumThietBi(
                id: int.parse(item['id'].toString()),
               trangThai: item['trangThai'],
                tenPX: "",
                idpx: item['idParent'],
                maCumTB: item['maEQ'],
                phanXuong: item['phanXuong'],
                tenCumTB: item['tenEQ']

              );
              cumThietBis.add(newCumThietBi);
            }
          });

          return cumThietBis;
        } else {
          print('Response data is not a List');
          return cumThietBis;
        }
      } else {
        Map<String, dynamic> responseData = json.decode(response.body);
        String message = responseData['message'].toString();
        return cumThietBis;
      }
    } catch (e) {
      print('Error: $e');
      return cumThietBis;
    }
  }
  static Future<List<ThietBi>> getThietBi(String token, String id) async {
    List<ThietBi> thietBis = [];
    try {
      String baseUrl2 = await LocalStory.getData();
      var response = await http.get(
        Uri.parse('$baseUrl2/TuanKiemNgay/GetEQ?id=$id'),
        headers: {'Content-Type': 'application/json', 'Authorization': token},
      );

      if (response.statusCode == 200) {
        dynamic responseData = json.decode(response.body)['data'];

        if (responseData is List) {
          responseData.forEach((item) {
            if (item is Map<String, dynamic>) {
              ThietBi newThietBi = ThietBi(
                  id: int.parse(item['id'].toString()),
                  trangThai: item['trangThai'],
                tenCumTB: "",
                idCumTB: item['idParent'],
                maTB: item['maEQ'],
                tenTB: item['tenEQ']
              );
              thietBis.add(newThietBi);
            }
          });

          return thietBis;
        } else {
          print('Response data is not a List');
          return thietBis;
        }
      } else {
        Map<String, dynamic> responseData = json.decode(response.body);
        String message = responseData['message'].toString();
        return thietBis;
      }
    } catch (e) {
      print('Error: $e');
      return thietBis;
    }
  }
  static Future<List<LinhKien>> getLinhKien(String token, String id) async {
    List<LinhKien> linhKiens = [];
    try {
      String baseUrl2 = await LocalStory.getData();
      var response = await http.get(
        Uri.parse('$baseUrl2/TuanKiemNgay/GetCTlkDO?id=${id}&loai=2'),
        headers: {'Content-Type': 'application/json', 'Authorization': token},
      );

      if (response.statusCode == 200) {
        dynamic responseData = json.decode(response.body)['data'];
        print(responseData);

        if (responseData is List) {
          if(responseData.length== 0){
            return linhKiens;
          }
          responseData.forEach((item) {
            if (item is Map<String, dynamic>) {

              LinhKien newLinhKien = LinhKien(
                  id: item['id'],
                  idThietBi: item['idEQ'],
                  tenLinhKien: item['tenChiTiet'].toString(),
                  tenNgan: item['tenChiTiet'].toString(),
                  mvt: item['idMVT'].toString()??"",
                  maLinhKien: "",
                  trangThai: item['trang_thai']
              );
              linhKiens.add(newLinhKien);
            }
          });
          print("linhkieenj");
          print(linhKiens);

          return linhKiens;
        } else {
          return linhKiens;
        }
      } else {
        Map<String, dynamic> responseData = json.decode(response.body);
        return linhKiens;
      }
    } catch (e) {
      print('Error: $e');
      return linhKiens;
    }
  }

  static Future<List<ChiTietLk>> getLinhKienChiTiet(String token, String id) async {
    List<ChiTietLk> ChiTietLks = [];

    try {
      String baseUrl2 = await LocalStory.getData();
      var response = await http.get(
        Uri.parse('$baseUrl2/TuanKiemNgay/GetCTlkDO?id=${id}&loai=3'),
        headers: {'Content-Type': 'application/json', 'Authorization': token},
      );


      if (response.statusCode == 200) {
        dynamic responseData = json.decode(response.body)['data'];
        print(responseData);

        if (responseData is List) {
          if(responseData.length== 0){
            return ChiTietLks;
          }
          responseData.forEach((item) {
            if (item is Map<String, dynamic>) {
              ChiTietLk newChiTietLk = ChiTietLk(
                  id: item['id'],
                  idThietBi: item['idEQ'],
                  tenLinhKien: item['tenChiTiet'].toString(),
                  tenNgan: item['tenChiTiet'].toString(),
                  mvt: item['idMVT'].toString()??"",
                  maLinhKien: "",
                  trangThai: item['trang_thai']

              );
              ChiTietLks.add(newChiTietLk);
            }
          });

          return ChiTietLks;
        } else {
          print('Response data is not a List');
          return ChiTietLks;
        }
      } else {
        Map<String, dynamic> responseData = json.decode(response.body);
        String message = responseData['message'].toString();
        return ChiTietLks;
      }
    } catch (e) {
      print('Error: $e');
      return ChiTietLks;
    }
  }

  static Future<List<NoiDungDoA>> getNoiDungDo(String token) async {
    List<NoiDungDoA> noidungdos = [];

    try {
      String baseUrl2 = await LocalStory.getData();
      var response = await http.get(
        Uri.parse('$baseUrl2/tuankiemngay/GetNoiDungDo'),
        headers: {'Content-Type': 'application/json', 'Authorization': token},
      );


      if (response.statusCode == 200) {
        dynamic responseData = json.decode(response.body);
        print(responseData);

        if (responseData is List) {

          responseData.forEach((item) {
            if (item is Map<String, dynamic>) {
              NoiDungDoA newNoiDungDo = NoiDungDoA(
                  id: item['id'],
                  donVi: item["donViDo"]??"m/s",
                dinhMuc: item['dinhMuc']??0,
                idNoiDungDo: item['idNhomLK'],
                noiDungDo: item["noiDungDo"]??"",

              );
              noidungdos.add(newNoiDungDo);

            }
          });
          return noidungdos;
        } else {
          print('Response data is not a List');
          return noidungdos;
        }
      } else {
        Map<String, dynamic> responseData = json.decode(response.body);
        String message = responseData['message'].toString();
        return noidungdos;
      }
    } catch (e) {
      print('Error: $e');
      return noidungdos;
    }
  }

  static Future<int> getSoLuongPhanXuong(String token) async {

    try {
      String baseUrl2 = await LocalStory.getData();
      var response = await http.get(
        Uri.parse('$baseUrl2/tuankiemngay/GetSLEQ?loai=0'),
        headers: {'Content-Type': 'application/json', 'Authorization': token},
      );


      if (response.statusCode == 200) {
        dynamic responseData = json.decode(response.body);
        print(responseData['data']);
        return responseData['data'];
      } else {

        return 0;
      }
    } catch (e) {
      print('Error: $e');
      return 0;
    }
  }

  static Future<int> getSoLuongCumThietBi(String token) async {

    try {
      String baseUrl2 = await LocalStory.getData();
      var response = await http.get(
        Uri.parse('$baseUrl2/tuankiemngay/GetSLEQ?loai=1'),
        headers: {'Content-Type': 'application/json', 'Authorization': token},
      );


      if (response.statusCode == 200) {
        dynamic responseData = json.decode(response.body);
        print(responseData['data']);
        return responseData['data'];
      } else {

        return 0;
      }
    } catch (e) {
      print('Error: $e');
      return 0;
    }
  }
  static Future<int> getSoLuongThietBi(String token) async {

    try {
      String baseUrl2 = await LocalStory.getData();
      var response = await http.get(
        Uri.parse('$baseUrl2/tuankiemngay/GetSLEQ?loai=2'),
        headers: {'Content-Type': 'application/json', 'Authorization': token},
      );


      if (response.statusCode == 200) {
        dynamic responseData = json.decode(response.body);
        print(responseData['data']);

        return responseData['data'];
      } else {

        return 0;
      }
    } catch (e) {
      print('Error: $e');
      return 0;
    }
  }

  static Future<int> getSoLuongLinhKien(String token) async {

    try {
      String baseUrl2 = await LocalStory.getData();
      var response = await http.get(
        Uri.parse('$baseUrl2/tuankiemngay/GetSLLK'),
        headers: {'Content-Type': 'application/json', 'Authorization': token},
      );


      if (response.statusCode == 200) {
        dynamic responseData = json.decode(response.body);
        print(responseData['data']);
        return responseData['data'];
      } else {

        return 0;
      }
    } catch (e) {
      print('Error: $e');
      return 0;
    }
  }

  static Future<List<DataKBTModel>> getSoLuongKBT(String token) async {

    try {
      List<DataKBTModel> datas = [];
      String baseUrl2 = await LocalStory.getData();
      var response = await http.get(
        Uri.parse('$baseUrl2/tuankiemngay/GetSLKBT'),
        headers: {'Content-Type': 'application/json', 'Authorization': token},
      );


      if (response.statusCode == 200) {
        dynamic responseData = json.decode(response.body);
          responseData['data'].forEach((item) {
          if (item is Map<String, dynamic>) {
            DataKBTModel newDataKBTModel = DataKBTModel(
              id: item['id'],
              tenPhanXuong: item['tenPhanXuong'] ??"",
              soLuongKBT: item['soLuongKBT']?? 0
            );
            datas.add(newDataKBTModel);

          }
        });
        return datas;
      } else {

        return [];
      }
    } catch (e) {
      print('Error: $e');
      return [];
    }
  }

}

