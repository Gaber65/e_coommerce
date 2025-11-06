import 'package:get_it/get_it.dart';
import 'expot_path.dart';
import 'package:e_coommerce/features/auth/presentation/controller/Register/register_cubit.dart';

final sl = GetIt.instance;

class ServiceLocator {
  static Future<void> init() async {
    // *************** auth **********************
    /// 🔹 Cubit
    sl.registerLazySingleton<LoginCubit>(() => LoginCubit(sl()));
    sl.registerLazySingleton<ForgetPassCubit>(() => ForgetPassCubit(sl(),sl(),sl()));
    sl.registerLazySingleton<RegisterCubit>(() => RegisterCubit(sl(),sl(),));

    /// 🔹 DataSource
    sl.registerLazySingleton<BaseAuthDataSource>(() => AuthDataSourceImpl());

    /// 🔹 Repository
    sl.registerLazySingleton<BaseAuthRepo>(() => AuthRepo(sl()));

    /// 🔹 UseCases
    sl.registerLazySingleton(() => LoginUseCase(sl()));
    sl.registerLazySingleton(() => SignupUseCase(sl()));
    sl.registerLazySingleton(() => ForgotPasswordUseCase(sl()));
    sl.registerLazySingleton(() => ResetPasswordUseCase(sl()));
    sl.registerLazySingleton(() => VerifyResetCodeUseCase(sl()));
    sl.registerLazySingleton(() => VerifyTokenUseCase(sl()));
  }
}
