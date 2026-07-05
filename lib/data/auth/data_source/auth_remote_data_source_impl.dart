import 'package:circle_mart_app/core/app_url/app_url.dart';
import 'package:circle_mart_app/core/helpers/pref_helper.dart';
import 'package:circle_mart_app/data/auth/data_source/auth_remote_data_source.dart';
import 'package:circle_mart_app/data/auth/model/city_response_model.dart';
import 'package:circle_mart_app/data/auth/model/log_out_model.dart';
import 'package:circle_mart_app/data/auth/model/login_model.dart';
import 'package:circle_mart_app/data/auth/model/register_model.dart';
import 'package:circle_mart_app/data/datasource/remote/dio/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final DioClient dioClient;

  AuthRemoteDataSourceImpl(this.dioClient);
  @override
  Future<RegisterModel> register({
    required String firstName,
    required String lastName,
    required String phoneCode,
    required String phone,
    required int cityId,
    String? invitationCode,
    String? imagePath,
  })async {
    print("Remote image = $imagePath");
    final formData = FormData.fromMap({
      'first_name': firstName,
      'last_name': lastName,
      'phone_code': phoneCode,
      'phone': phone,
      'city_id': cityId,
      'invitation_code': invitationCode,
      if (imagePath != null)
        'image': await MultipartFile.fromFile(
          imagePath,
          filename: imagePath.split('/').last,
        ),
    });
    print(formData.fields);
    print(formData.files);


    final response = await dioClient.post(AppUrls.signUp, formData: formData);
    print(response.data['data']['user']['image']);
    return RegisterModel.fromJson(response.data);
  }

  @override
  Future<LoginModel> login({
    required String phoneCode,
    required String phone,
  }) async {
    try {
      final formData = FormData.fromMap({
        'phone_code': phoneCode,
        'phone': phone,
      });

      final response = await dioClient.post(
        AppUrls.login,
        formData: formData,
      );

      return LoginModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.toString());
    }
  }
  @override
  Future<void> sendOtp({
    required String phone,
    required void Function(String verificationId) onCodeSent,
  }) async {
    final firebasePhone =
        "+20${phone.startsWith('0') ? phone.substring(1) : phone}";
    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: firebasePhone,
      verificationCompleted: (_) {},
      verificationFailed: (e) {
        throw Exception(e.message);
      },
      codeSent: (verificationId, resendToken) {
        onCodeSent(verificationId);
      },
      codeAutoRetrievalTimeout: (_) {},
    );
  }
  @override
  Future<void> verifyOtp({
    required String verificationId,
    required String code,
  }) async {
    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: code,
    );


    final userCredential =
    await FirebaseAuth.instance.signInWithCredential(credential);

    final firebaseToken =
    await userCredential.user!.getIdToken();

    await PrefHelper.setString(
      PrefHelper.firebaseTokenKey,
      firebaseToken!,
    );

    print(firebaseToken);
  }
  @override
  Future<CitiesResponseModel> getCities() async{
    try {
      final response = await dioClient.get(AppUrls.cities);
      return CitiesResponseModel.fromJson(
        response.data as Map<String, dynamic>,
      );
    }catch (e){
      throw Exception(e.toString());
    }
  }
  @override
  Future<RegisterModel> updateProfile({
    required String firstName,
    required String lastName,
    String? imagePath,
  }) async {
    final formData = FormData.fromMap({
      'first_name': firstName,
      'last_name': lastName,
      if (imagePath != null)
        'image': await MultipartFile.fromFile(
          imagePath,
          filename: imagePath.split('/').last,
        ),
    });

    final response = await dioClient.post(
      AppUrls.updateProfile,
      formData: formData,
    );

    return RegisterModel.fromJson(response.data);
  }
  @override
  Future<LogoutModel> logout({
    required String firebaseToken,
  }) async {
    final formData = FormData.fromMap({
      'token': firebaseToken,
    });

    final response = await dioClient.post(
      AppUrls.logout,
      formData: formData,
    );

    return LogoutModel.fromJson(response.data);
  }
  @override
  Future<void> deleteAccount() async {
    try {
      await dioClient.post(
        AppUrls.deleteAccount,
      );
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Delete account failed',
      );
    }
  }
}
