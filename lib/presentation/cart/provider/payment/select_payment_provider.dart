import 'package:circle_mart_app/data/cart/model/payment_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectPaymentProvider = StateProvider<PaymentMethodModel?>((ref)=>null);