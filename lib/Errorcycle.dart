/*import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

/// ===============================
/// 🧩 كلاس ApiError
/// ===============================
/// الكلاس ده هو اللى بيستقبل كل الرسائل اللى جايه من الـ backend
/// يعنى لما السيرفر يرجع رسالة زى:
/// { "status": false, "message": "Password incorrect" }
/// فاحنا بنحطها هنا عشان نعرضها بشكل منسق وسهل للمستخدم
class ApiError {
  final String? message; // الرسالة اللى جايه من الـ backend
  final int? code; // كود الخطأ لو السيرفر مرجعه (مش دايمًا بيرجعه)

  ApiError({this.message, this.code});

  // الفاكتورى دى اللى بتحول json جاي من السيرفر لكائن (object) Dart
  factory ApiError.fromJson(Map<String, dynamic> json) {
    return ApiError(
      message: json['message'] ?? 'Unknown error occurred', // ناخد الرسالة
      code: json['code'], // كود الخطأ لو موجود
    );
  }
}

/// ===============================
/// ⚙ كلاس ApiExceptions
/// ===============================
/// ده بيهندل الأخطاء اللى جايه من Dio (الاتصال نفسه)
/// يعنى حاجات زى النت فصل، أو الـ Timeout، أو السيرفر مش شغال
class ApiExceptions {
  static ApiError handlerError(DioError error) {
    // DioError دى جايه من الباكدج Dio فيها نوع الخطأ
    switch (error.type) {
      case DioErrorType.connectionTimeout:
        // لما الاتصال ياخد وقت طويل جدًا
        return ApiError(message: "Connection Timeout, please try again");

      case DioErrorType.sendTimeout:
        // لما البيانات متتبعتش فى الوقت المحدد
        return ApiError(message: "Send Timeout, please try again");

      case DioErrorType.receiveTimeout:
        // لما السيرفر متأخر فى الرد
        return ApiError(message: "Receive Timeout, please try again");

      case DioErrorType.badResponse:
        // هنا السيرفر رد بس الرد فيه مشكلة
        // مثال: {"status": false, "message": "Password incorrect"}
        final response = error.response?.data;
        if (response is Map<String, dynamic>) {
          // نحول الرد لـ ApiError عشان نعرض الرسالة
          return ApiError.fromJson(response);
        }
        return ApiError(message: "Something went wrong with the response");

      case DioErrorType.cancel:
        // لما المستخدم يلغى الطلب بنفسه
        return ApiError(message: "Request was cancelled");

      case DioErrorType.unknown:
      default:
        // لما الخطأ غير معروف أو النت فصل
        return ApiError(message: "No Internet Connection or Unknown Error");
    }
  }
}

/// ===============================
/// 🔑 login method
/// ===============================
/// هنا بنكتب ميثود بتكلم السيرفر علشان تسجيل الدخول
/// وبنهندل كل حاجة فيها try / catch
Future<ApiError?> login(String email, String password) async {
  try {
    // ✅ هنا بنبعت الطلب للسيرفر
    final response = await Dio().post(
      "https://api.example.com/login", // لينك الـ API
      data: {
        "email": email, // الإيميل اللى المستخدم كاتبه
        "password": password, // الباسورد اللى المستخدم كاتبه
      },
    );

    // ✅ لو الرد جاي صح بنحوله لـ ApiError (عشان نعرض الرسالة لو فيه Error)
    final apiResponse = ApiError.fromJson(response.data);

    // ممكن يكون الرد ناجح أو فيه خطأ من الـ backend نفسه
    // مثلاً:
    // { "status": false, "message": "Password incorrect" }
    // أو
    // { "status": true, "message": "Login success" }
    return apiResponse;

  } on DioError catch (error) {
    // ❌ هنا لو حصل Error من Dio نفسه (زى النت فصل)
    final apiError = ApiExceptions.handlerError(error);
    return apiError; // بنرجع الـ ApiError عشان نعرضه

  } catch (e) {
    // ❌ أى Error تانى غير Dio
    return ApiError(message: "Unexpected error occurred");
  }
}

/// ===============================
/// 🎨 جزء الـ UI (عرض الرسالة على الشاشة)
/// ===============================
/// هنا بنعرض رسالة الخطأ أو النجاح فى SnackBar
class LoginScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // حقل الإيميل
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            const SizedBox(height: 10),

            // حقل الباسورد
            TextField(
              controller: passwordController,
              obscureText: true, // عشان الباسورد متظهرش
              decoration: const InputDecoration(labelText: "Password"),
            ),
            const SizedBox(height: 20),

            // زرار تسجيل الدخول
            ElevatedButton(
              onPressed: () async {
                final result = await login(
                  emailController.text,
                  passwordController.text,
                );

                // هنا بنعرض النتيجة فى SnackBar
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(result?.message ?? "No message")),
                );
              },
              child: const Text("Login"),
            ),
          ],
        ),
  ),
);
}
}
*/