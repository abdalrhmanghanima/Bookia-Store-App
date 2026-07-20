import 'package:bookia_store_app/domain/auth/entity/logout/logout_entity.dart';
import 'package:bookia_store_app/presentation/auth/provider/logout/logout_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final logoutProvider =
AsyncNotifierProvider<LogoutNotifier, LogoutEntity?>(
  LogoutNotifier.new,
);