//all function from auth
// اى ايرور حطلها
//throw
//عشان يرميها لل
//Api exption
// عشان يعرضها لل
//user
import 'package:dio/dio.dart';
import 'package:hungry/core/network/api__service.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/core/network/api_exptions.dart';
import 'package:hungry/core/utils/pref_helper.dart';
import 'package:hungry/features/auth/data/auth_model.dart';

class AuthRepo {
  ApiService apiservice = ApiService();
  bool isGuest = false;

  //عشان يخزن معلومات الواحد اول مره يعمل لوجين
  UserModel? cureentuser;
  //login
  Future<UserModel?> login(String email, String password) async {
    try {
      final responce = await apiservice.post('/login', {
        "email": email,
        "password": password,
      });

      if (responce is ApiError) {
        throw responce;
      }

      if (responce is Map<String, dynamic>) {
        final msg = responce["message"];
        final code = responce["code"];
        final data = responce["data"];
        print("code$code:data$data");
        final coder = code is int ? code : int.tryParse(code.toString());
        if (coder != 200 && coder != 201) {
          throw ApiError(message: msg);
        }

        final user = UserModel.fromJson(responce["data"]);
        if (user.token != null) {
          await PrefHelper.saveToken(user.token!);
        }
        isGuest = false;
        cureentuser = user;
        return user;
      } else {
        throw ApiError(message: 'UnAcpcited Error');
      }
      // ده الى مسؤول على الايرور بتاع باسورد
      // ignore: deprecated_member_use
    } on DioError catch (error) {
      throw ApiExptions.handlerError(error);
    } catch (error) {
      throw ApiError(message: error.toString());
    }
  }

  //register
  Future<UserModel?> register(
    String name,
    String email,
    String password,
  ) async {
    try {
      final responce = await apiservice.post('/register', {
        "name": name,
        "email": email,
        "password": password,
      });
      if (responce is ApiError) {
        throw responce;
      }
      print(responce);

      if (responce is Map<String, dynamic>) {
        final msg = responce["message"];
        final code = responce["code"];
        final data = responce["data"];
        final coder = int.tryParse(code);
        if (coder != 200 && coder != 201 || data != null) {
          throw ApiError(message: msg);
        }
        //condition assment
        final user = UserModel.fromJson(responce["data"]);
        if (user.token != null) {
          await PrefHelper.saveToken(user.token!);
          print("man");
        }
        isGuest = false;
        cureentuser = user;
        return user;
      }
      else{
        throw ApiError(message: 'UnAcpcited Error');
      }

      // ignore: deprecated_member_use
    } on DioError catch (error) {
      throw ApiExptions.handlerError(error);
    } catch (error) {
      throw ApiError(message: error.toString());
    }
  }

  //get prifile
  // ignore: body_might_complete_normally_nullable
  Future<UserModel?> getprofileData() async {
    try {
      final token = await PrefHelper.getToken();

      // ignore: unnecessary_null_comparison
      if (token == null || token == 'guest') {
        return null;
      }

      final Response = await apiservice.get('/profile');

      final user = UserModel.fromJson(Response['data']);
      cureentuser = user;
      return user;

      //عشان احنا عاوزين ناخد المعلومات نعرضعها يعنى نمسكها فى ايدينا يبقلى لازم ريتيرن

      // ignore: deprecated_member_use
    } on DioError catch (error) {
      throw ApiExptions.handlerError(error);
    } catch (e) {
      ApiError(message: e.toString());
    }
  }

  Future<UserModel?> Updateprofile({
    required String name,
    required String email,
    required String address,
    String? Visa,
    String? pathimage,
  }) async {
    try {
      final formData = FormData.fromMap({
        "name": name,
        "email": email,
        "address": address,
        if (Visa != null && Visa.isNotEmpty) "Visa": Visa,
        if (pathimage != null && pathimage.isNotEmpty)
          "image": await MultipartFile.fromFile(
            pathimage,
            filename: "profil.jpg",
          ),
      });

      final responce = await apiservice.post('/update-profile', formData);
      if (responce is ApiError) {
        throw responce;
      }
      print(responce);

      if (responce is Map<String, dynamic>) {
        final msg = responce["message"];
        final code = responce["code"];
        final data = responce["data"];
        final coder = code;
        if (coder != 200 && coder != 201 || data != null) {
          throw ApiError(message: msg);
        }

        final user = UserModel.fromJson(responce["data"]);
        if (user.token != null) {
          await PrefHelper.saveToken(user.token!);
          print("man");
        }
        cureentuser = user;
        return user;
      }
      {
        throw ApiError(message: 'UnAcpcited Error');
      }

      // ignore: deprecated_member_use
    } on DioError catch (error) {
      throw ApiExptions.handlerError(error);
    } catch (error) {
      throw ApiError(message: error.toString());
    }
  }

  //delete profile
  Future<void> logout() async {
    try {
      final responce = await apiservice.post("/logout", {});
      if (responce is ApiError) {
        throw responce;
      }
      print(responce);

      final msg = responce["message"];
      final code = responce["code"];
      final data = responce["data"];

      print(code);
      print(msg);
      print(data);

      await PrefHelper.removeToken();

      cureentuser = null;
      isGuest = true;
      // ignore: deprecated_member_use
    } on DioError catch (error) {
      throw ApiExptions.handlerError(error);
    } catch (error) {
      throw ApiError(message: error.toString());
    }
  }

  Future<void> continueasguest() async {
    isGuest = true;
    cureentuser = null;
    await PrefHelper.saveToken('guest');
  }

  //Auto login
  Future<UserModel?> Autologin() async {
    final token = await PrefHelper.getToken();
    // ignore: unnecessary_null_comparison
    if (token == null || token == "guest") {
      isGuest = true;
      cureentuser = null;
      return null;
    }

    isGuest = false;
try{

final user=await getprofileData();
cureentuser=user;
return user;

}catch(_){

await PrefHelper.removeToken();
isGuest=true;
cureentuser=null;
return null;

}


  }
  UserModel? get CurrentUser=>cureentuser;
  bool get islogedin=>!isGuest&& cureentuser!=null;
}
