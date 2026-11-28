import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flux_store/core/helper/shared_prefs_helper.dart';
import 'package:flux_store/core/networking/dio_factory.dart';
import 'package:flux_store/core/routing/app_router.dart';
import 'package:flux_store/core/routing/route_names.dart';
import 'package:flux_store/core/theming/app_colors.dart';
import 'package:flux_store/features/auth/data/repo/auth_repo.dart';
import 'package:flux_store/features/auth/data/web_services/auth_api_service.dart';
import 'package:flux_store/features/auth/logic/auth_cubit.dart';
import 'package:flux_store/features/cart/logic/cart_cubit.dart';
import 'package:flux_store/features/wishlist/logic/wishlist_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPrefsHelper.init();
  final isLoggedIn = SharedPrefsHelper.isLoggedIn();
  runApp(VibrantStoreApp(appRouter: AppRouter(), isLoggedIn: isLoggedIn));
}

class VibrantStoreApp extends StatelessWidget {
  const VibrantStoreApp({
    super.key,
    required this.appRouter,
    required this.isLoggedIn,
  });

  final AppRouter appRouter;
  final bool isLoggedIn;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (context) =>
              AuthCubit(authRepo: AuthRepo(AuthApiService(DioFactory.getDio())))
                ..checkSession(),
        ),
        BlocProvider<CartCubit>(
          create: (context) => CartCubit(),
        ),
        BlocProvider<WishlistCubit>(
          create: (context) => WishlistCubit(),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        ensureScreenSize: true,
        builder: (_, child) {
          return MaterialApp(
            title: 'Flux Store',
            theme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(seedColor: AppColors.blue),
              scaffoldBackgroundColor: AppColors.white,
            ),
            initialRoute: isLoggedIn ? RouteNames.home : RouteNames.signIn,
            onGenerateRoute: appRouter.generateRoute,
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
