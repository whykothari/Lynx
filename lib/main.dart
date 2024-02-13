import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lynx/screens/auth/login/splash_screen.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import 'blocs/blocs.dart';
import 'config/app_router.dart';
import 'cubits/auth/auth_cubit.dart';
import 'firebase_options.dart';
import 'repositories/repositories.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const LynxApp());
}

class LynxApp extends StatelessWidget {
  const LynxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (_) => AuthRepository(),
        ),
        RepositoryProvider(
          create: (_) => UserRepository(),
        ),
        RepositoryProvider(
          create: (_) => GroupRepository(),
        ),
        RepositoryProvider(
          create: (_) => ChatRepository(),
        ),
        RepositoryProvider(
          create: (_) => SwipeRepository(),
        ),
        RepositoryProvider(
          create: (_) => MatchRepository(),
        ),
        RepositoryProvider(
          create: (_) => NotificationRepository(),
        ),
        RepositoryProvider(
          create: (_) => ExploreRepository(),
        ),
        RepositoryProvider(
          create: (_) => StorageRepository(),
        ),
        // RepositoryProvider(
        //   create: (_) => LocationRepository(),
        // ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthBloc(
              authRepository: context.read<AuthRepository>(),
              userRepository: context.read<UserRepository>(),
            ),
          ),
          BlocProvider(
            create: (context) => AuthCubit(
              authRepository: context.read<AuthRepository>(),
              userRepository: context.read<UserRepository>(),
            ),
          ),
          BlocProvider(
            create: (context) => ProfileBloc(
              authBloc: context.read<AuthBloc>(),
              userRepository: context.read<UserRepository>(),
              storageRepository: context.read<StorageRepository>(),
            ),
          ),
          BlocProvider(
            create: (context) => GroupBloc(
              authBloc: context.read<AuthBloc>(),
              userRepository: context.read<UserRepository>(),
              groupRepository: context.read<GroupRepository>(),
              notificationRepository: context.read<NotificationRepository>(),
            ),
          ),
        ],
        child: ResponsiveSizer(
          builder: (context, orientation, screenType) => MaterialApp(
            title: 'Lynx',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
                // primarySwatch: Colors.brown,
                ),
            onGenerateRoute: AppRouter.onGenerateRoute,
            initialRoute: SplashScreen.routeName,
          ),
        ),
      ),
    );
  }
}
