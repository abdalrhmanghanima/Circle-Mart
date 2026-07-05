import 'package:circle_mart_app/domain/contact_us/entity/contact_us_response_entity.dart';
import 'package:circle_mart_app/presentation/home/tabs/settings/provider/contact_us/contact_us_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final contactUsProvider = AsyncNotifierProvider<
    ContactUsNotifier,
    ContactUsResponseEntity?>(
  ContactUsNotifier.new,
);