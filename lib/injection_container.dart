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
import 'package:workbridge/features/complete_profile_details/data/datasources/profile_remote_data_source.dart';
import 'package:workbridge/features/complete_profile_details/data/repositories/profile_repository_impl.dart';
import 'package:workbridge/features/complete_profile_details/domain/repositories/profile_repository.dart';
import 'package:workbridge/features/complete_profile_details/presentation/bloc/complete_profile_bloc.dart';
import 'package:workbridge/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:workbridge/features/applications/data/datasources/applications_remote_data_source.dart';
import 'package:workbridge/features/applications/data/repositories/applications_repository_impl.dart';
import 'package:workbridge/features/applications/domain/repositories/applications_repository.dart';
import 'package:workbridge/features/applications/presentation/bloc/applications_bloc.dart';
import 'package:workbridge/features/jobs/data/datasources/job_remote_data_source.dart';
import 'package:workbridge/features/jobs/data/repositories/job_repository_impl.dart';
import 'package:workbridge/features/jobs/domain/repositories/job_repository.dart';
import 'package:workbridge/features/jobs/presentation/bloc/jobs_bloc.dart';
import 'package:workbridge/features/repairs/data/datasources/repairs_remote_data_source.dart';
import 'package:workbridge/features/repairs/data/repositories/repairs_repository_impl.dart';
import 'package:workbridge/features/repairs/domain/repositories/repairs_repository.dart';
import 'package:workbridge/features/repairs/presentation/bloc/repairs_bloc.dart';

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

  //! Core - Localization & Theme (app-wide singletons)
  sl.registerLazySingleton<LocaleCubit>(() => LocaleCubit(sl()));
  sl.registerLazySingleton<ThemeCubit>(() => ThemeCubit(sl()));

  //! Features - Auth (AuthBloc is app-wide singleton)
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl(), sl()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl(), sl()),
  );
  sl.registerLazySingleton<AuthBloc>(() => AuthBloc(sl()));

  //! Features - Profile & Onboarding
  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl()),
  );
  sl.registerFactory<CompleteProfileBloc>(() => CompleteProfileBloc(sl()));
  sl.registerFactory<ProfileBloc>(() => ProfileBloc(sl()));

  //! Features - Jobs
  sl.registerLazySingleton<JobRemoteDataSource>(
    () => JobRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<JobRepository>(() => JobRepositoryImpl(sl()));
  sl.registerFactory<JobsBloc>(() => JobsBloc(sl()));

  //! Features - Applications
  sl.registerLazySingleton<ApplicationsRemoteDataSource>(
    () => ApplicationsRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<ApplicationsRepository>(
    () => ApplicationsRepositoryImpl(sl()),
  );
  sl.registerFactory<ApplicationsBloc>(() => ApplicationsBloc(sl()));

  //! Features - Repairs
  sl.registerLazySingleton<RepairsRemoteDataSource>(
    () => RepairsRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<RepairsRepository>(
    () => RepairsRepositoryImpl(sl()),
  );
  sl.registerFactory<RepairsBloc>(() => RepairsBloc(sl()));
}
