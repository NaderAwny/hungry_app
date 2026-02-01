import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';


class PrefHelper {
  static const String _tokenkey = 'auth_token';

 static Future<void>saveToken(String token)async {
try{
final prefs=await SharedPreferences.getInstance();
await prefs.setString(_tokenkey, token);
}on PlatformException catch(e){
  print('Error saving token: ${e.message}');
}catch(e){
  print('Unexpected error saving token: $e');
}
 }
static Future<String?>getToken()async {
try{
final prefs=await SharedPreferences.getInstance();
  return prefs.getString(_tokenkey);
}on PlatformException catch(e){
  print('Error getting token: ${e.message}');
  return null;
}catch(e){
  print('Unexpected error getting token: $e');
  return null;
}
 }

static Future<void>removeToken()async {
try{
final prefs=await SharedPreferences.getInstance();
await prefs.remove(_tokenkey);
}on PlatformException catch(e){
  print('Error removing token: ${e.message}');
}catch(e){
  print('Unexpected error removing token: $e');
}
 }

}
