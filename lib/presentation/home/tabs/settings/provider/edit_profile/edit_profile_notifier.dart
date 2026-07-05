import 'package:circle_mart_app/core/helpers/pref_helper.dart';
import 'package:circle_mart_app/data/auth/model/user_model.dart';
import 'package:circle_mart_app/domain/auth/entity/register_entity.dart';
import 'package:circle_mart_app/domain/auth/use_case/update_profile_use_case.dart';
import 'package:circle_mart_app/presentation/auth/sign_up/provider/register_notifier.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/pick_image/image_picker_provider.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/user/user_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UpdateProfileNotifier extends AsyncNotifier<RegisterEntity?> {
  @override
  Future<RegisterEntity?> build() async {
    return null;
  }

  Future<bool> updateProfile({
    required String firstName,
    required String lastName,
    String? imagePath,
  }) async {
    try {
      state = const AsyncLoading();

      final result = await ref.read(updateProfileUseCaseProvider).call(
        firstName: firstName,
        lastName: lastName,
        imagePath: imagePath,
      );

      await PrefHelper.setString(
        PrefHelper.tokenKey,
        result.auth.token,
      );

      await PrefHelper.saveUser(
        result.user as UserModel,
      );

      ref.read(userProvider.notifier).refresh();

      ref.read(imagePickerProvider.notifier).removeImage();

      state = AsyncData(result);

      return true;
    } catch (e, stack) {
      state = AsyncError(e, stack);
      return false;
    }
  }
}
final updateProfileUseCaseProvider =
Provider<UpdateProfileUseCase>((ref) {
  return UpdateProfileUseCase(
    ref.read(authRepoProvider),
  );
});