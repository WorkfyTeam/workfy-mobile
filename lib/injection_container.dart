import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workbridge/core/localization/locale_cubit.dart';
import 'package:workbridge/core/network/dio_client.dart';
import 'package:workbridge/core/theme/theme_cubit.dart';
import 'package:workbridge/core/utils/secure_storage_service.dart';
import 'package:workbridge/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:workbridge/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:workbridge/features/auth/domain/repositories/auth_repository.dart';
import 'package:workbridge/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:workbridge/features/jobs/data/repositories/mock_job_repository.dart';
import 'package:workbridge/features/jobs/domain/repositories/job_repository.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Core - External & Services (Dio, SecureStorage, SharedPreferences)
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  sl.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(aOptions: AndroidOptions()),
  );

  sl.registerLazySingleton<SecureStorageService>(
    () => SecureStorageService(storage: sl()),
  );

  sl.registerLazySingleton<Dio>(() => Dio());

  sl.registerLazySingleton<DioClient>(() => DioClient(sl(), sl()));

  //! Core - Localization & Theme
  sl.registerFactory<LocaleCubit>(() => LocaleCubit(sl()));
  sl.registerFactory<ThemeCubit>(() => ThemeCubit(sl()));

  //! Features - Auth
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl(), sl()),
  );
  sl.registerFactory<AuthBloc>(() => AuthBloc(sl()));

  //! Features - Jobs
  sl.registerLazySingleton<JobRepository>(() => MockJobRepository());
  sl.registerFactory<JobsBloc>(() => JobsBloc(sl()));
}
