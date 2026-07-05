import 'package:circle_mart_app/domain/auth/entity/register_entity.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/edit_profile/edit_profile_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final updateProfileProvider =
AsyncNotifierProvider<UpdateProfileNotifier, RegisterEntity?>(
  UpdateProfileNotifier.new,
);