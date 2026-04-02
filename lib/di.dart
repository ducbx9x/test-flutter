import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:test/bloc/counter_bloc.dart';
import 'package:test/di.config.dart';
import 'package:test/di.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init', // default
  preferRelativeImports: true, // default
  asExtension: true, // default
)
Future<void> configureDependencies() async => getIt.init();
