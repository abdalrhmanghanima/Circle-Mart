import 'package:circle_mart_app/presentation/auth/sign_up/provider/user_invitation/user_invitation_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final isInvitedProvider = NotifierProvider<UserInvitationNotifier,bool>(
  UserInvitationNotifier.new
);