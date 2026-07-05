import 'package:circle_mart_app/presentation/home/tabs/settings/provider/logout/logout_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final logoutProvider =
AsyncNotifierProvider<LogoutNotifier, void>(
  LogoutNotifier.new,
);