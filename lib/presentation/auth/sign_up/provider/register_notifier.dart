import 'package:circle_mart_app/core/app_provider.dart';
import 'package:circle_mart_app/core/helpers/pref_helper.dart';
import 'package:circle_mart_app/data/auth/data_source/auth_remote_data_source.dart';
import 'package:circle_mart_app/data/auth/data_source/auth_remote_data_source_impl.dart';
import 'package:circle_mart_app/data/auth/model/user_model.dart';
import 'package:circle_mart_app/data/auth/repository/auth_repo_impl.dart';
import 'package:circle_mart_app/domain/auth/entity/register_entity.dart';
import 'package:circle_mart_app/domain/auth/repository/auth_repo.dart';
import 'package:circle_mart_app/domain/auth/use_case/register_use_case.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/pick_image/image_picker_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/user/user_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RegisterNotifier extends AsyncNotifier<RegisterEntity?> {
  @override
  Future<RegisterEntity?> build() async {
    return null;
  }
  Future<bool> register({
    required String firstName,
    required String lastName,
    required String phoneCode,
    required String phone,
    required int cityId,
    String? invitationCode,
    String? imagePath,
  }) async {
    try {
      state = const AsyncLoading();

      final result = await ref.read(registerUseCaseProvider).call(
        firstName: firstName,
        lastName: lastName,
        phoneCode: phoneCode,
        phone: phone,
        cityId: cityId,
        invitationCode: invitationCode,
        imagePath: imagePath,
      );

      state = AsyncData(result);

      if (result.code == 200 || result.code == 201) {
        await PrefHelper.setString(
          PrefHelper.tokenKey,
          result.auth.token,
        );

        await PrefHelper.saveUser(
          result.user as UserModel,
        );
        ref.read(userProvider.notifier).refresh();

        ref.read(imagePickerProvider.notifier).removeImage();

        return true;
      }

      return false;
    } catch (e, stack) {
      state = AsyncError(e, stack);
      return false;
    }
  }
}

final authRemoteDataProvider = Provider<AuthRemoteDataSource>((ref) {
  return AuthRemoteDataSourceImpl(ref.read(dioProvider));
});
final authRepoProvider = Provider<AuthRepo>((ref) {
  return AuthRepoImpl(ref.read(authRemoteDataProvider));
});
final registerUseCaseProvider = Provider<RegisterUseCase>((ref) {
  return RegisterUseCase(ref.read(authRepoProvider));
});
