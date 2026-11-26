import 'package:education_app/core/common/views/page_under_construction_screen.dart';
import 'package:education_app/core/extensions/context_extension.dart';
import 'package:education_app/core/services/injection_container_main.dart';
import 'package:education_app/core/utils/consts.dart';
import 'package:education_app/src/auth/data/models/user_model.dart';
import 'package:education_app/src/auth/presentation/bloc/auth_bloc.dart';
import 'package:education_app/src/auth/presentation/views/sign_in_screen.dart';
import 'package:education_app/src/auth/presentation/views/sign_up_screen.dart';
import 'package:education_app/src/dashboard/presentation/views/dashboard_screen.dart';
import 'package:education_app/src/on_boarding/presentation/cubit/on_boarding_cubit.dart';
import 'package:education_app/src/on_boarding/presentation/views/on_boarding_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart' hide SignInScreen;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

Route<dynamic> generalRouteRz(RouteSettings routeSettings) {
  switch (routeSettings.name) {
    case '/' :
      final sPreference = serviceLocator<SharedPreferences>();
      return _pageRouteBuilderRz(
        //Page:
          ( context ) {
            if ( sPreference.getBool(kFirstTimerKey) ?? true ) {
              return BlocProvider(
                create: (_) => serviceLocator<OnBoardingCubit>(),
                child: const OnBoardingScreen(),
              );
            } else if ( serviceLocator<FirebaseAuth>().currentUser != null ) {
              final user = serviceLocator<FirebaseAuth>().currentUser!;
              final localUser = LocalUserModel(
                  uid: user.uid,
                  email: user.email ?? '',
                  fullName: user.displayName ?? '',
                  points: 0 );

              // context.read<UserProvider>().initUser( localUser );
              //Or using our custom extension of BuildContext class from 'context_extension'.
              context.userProviderRz.initUser( localUser );
              return const DashboardScreen();
            }
            return BlocProvider(
                create: (_) => serviceLocator<AuthBloc>(),
                child: const SignInScreen(),
            );
          },
          routeSettings: routeSettings
      );

    case SignInScreen.routeName :
      return _pageRouteBuilderRz(
          (_) => BlocProvider(
            create: (_) => serviceLocator<AuthBloc>(),
            child: const SignInScreen(),
          ),
          routeSettings: routeSettings);

    case SignUpScreen.routeName :
      return _pageRouteBuilderRz(
          (_) => BlocProvider(
              create: (_) => serviceLocator<AuthBloc>(),
            child: const SignUpScreen(),
          ),
          routeSettings: routeSettings
      );

    case DashboardScreen.routeName :
      return _pageRouteBuilderRz(
          (_) => const DashboardScreen(),
          routeSettings: routeSettings
      );

    case 'forgot-password' :
      return _pageRouteBuilderRz(
          (_) => const ForgotPasswordScreen(),  //Here we use build in Firebase Auth's UI.
          routeSettings: routeSettings
      );

    // case OnBoardingScreen.routeName :
    //   // return MaterialPageRoute( builder: (context) => const OnBoardingScreen() );
    //   // return MaterialPageRoute( builder: (context) => const OnBoardingScreen() );
    //   return _pageRouteBuilderRz( (_) => BlocProvider(    /* We use BlocProvider
    //   here instead of MaterialApp widget because if we use it on there then it's
    //   'create' method 'OnBoardingCubit' here will created at that widget part and
    //   then it will holding resources at that beginning part of the widget tree
    //   which is not a good design. */
    //     create: (_) => serviceLocator<OnBoardingCubit>(),
    //     child: const OnBoardingScreen(),
    //   ),
    //     routeSettings: routeSettings
    //   );

    default :
      return _pageRouteBuilderRz( (_) => const PageUnderConstructionScreen(),
        routeSettings: routeSettings
      );
  }
}

PageRouteBuilder<dynamic> _pageRouteBuilderRz(
    Widget Function(BuildContext) page,
    {required RouteSettings routeSettings} ) {
  return PageRouteBuilder(
    pageBuilder: (context, _, __) => page(context),
    settings: routeSettings,
    transitionsBuilder: (_, animationType, __, child) => FadeTransition(
      opacity: animationType,
      child: child,
    ),
  );
}