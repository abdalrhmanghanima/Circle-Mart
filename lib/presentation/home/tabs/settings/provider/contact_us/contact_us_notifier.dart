import 'package:circle_mart_app/core/app_provider.dart';
import 'package:circle_mart_app/data/contact_us/data_source/contact_us_remote_data_source.dart';
import 'package:circle_mart_app/data/contact_us/data_source/contact_us_remote_data_source_impl.dart';
import 'package:circle_mart_app/data/contact_us/repository/contact_us_repo_impl.dart';
import 'package:circle_mart_app/domain/contact_us/entity/contact_us_response_entity.dart';
import 'package:circle_mart_app/domain/contact_us/repository/contact_us_repo.dart';
import 'package:circle_mart_app/domain/contact_us/use_case/contact_us_use_case.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ContactUsNotifier
    extends AsyncNotifier<ContactUsResponseEntity?> {

  @override
  Future<ContactUsResponseEntity?> build() async {
    return null;
  }

  Future<bool> contactUs({
    required String name,
    required String email,
    required String subject,
    required String message,
    required String phone,
  }) async {
    state = const AsyncLoading();

    final result = await AsyncValue.guard(
          () => ref.read(contactUsUseCaseProvider).call(
        name: name,
        email: email,
        subject: subject,
        message: message,
        phone: phone,
      ),
    );

    state = result;

    return result.value?.code == 200;
  }
}
final contactUsRemoteDataSourceProvider =
Provider<ContactUsRemoteDataSource>((ref) {
  return ContactUsRemoteDataSourceImpl(
    ref.read(dioProvider),
  );
});
final contactUsRepoProvider =
Provider<ContactUsRepo>((ref) {
  return ContactUsRepoImpl(
    ref.read(contactUsRemoteDataSourceProvider),
  );
});
final contactUsUseCaseProvider =
Provider<ContactUsUseCase>((ref) {
  return ContactUsUseCase(
    ref.read(contactUsRepoProvider),
  );
});