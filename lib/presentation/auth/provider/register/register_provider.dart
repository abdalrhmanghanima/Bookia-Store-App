import 'package:bookia_store_app/domain/auth/entity/register/register_response_entity.dart';
import 'package:bookia_store_app/presentation/auth/provider/register/register_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final registerProvider =
    AsyncNotifierProvider<RegisterNotifier, RegisterResponseEntity?>(
      RegisterNotifier.new,
    );
