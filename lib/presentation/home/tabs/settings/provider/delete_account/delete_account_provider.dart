import 'package:circle_mart_app/presentation/home/tabs/settings/provider/delete_account/delete_account_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final deleteAccountProvider =
AsyncNotifierProvider<DeleteAccountNotifier, void>(
  DeleteAccountNotifier.new,
);