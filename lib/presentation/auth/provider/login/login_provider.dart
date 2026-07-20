import 'package:bookia_store_app/domain/auth/entity/login/login_response_entity.dart';
import 'package:bookia_store_app/presentation/auth/provider/login/login_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final loginProvider = AsyncNotifierProvider<LoginNotifier,LoginResponseEntity?>(
  LoginNotifier.new
);