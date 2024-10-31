import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'package:quotability/di/di.config.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init', // default
  preferRelativeImports: false,
  asExtension: true, // default
)
void configureDependencies() => getIt.init();
