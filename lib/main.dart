import 'package:flutter/material.dart';
import 'package:lynx/config/app_router.dart';
import 'package:lynx/repositories/auth/auth_repository.dart';
import 'package:lynx/screens/auth/register/get_started_screen.dart';
import 'package:lynx/screens/auth/register/register_screen.dart';
import 'package:lynx/screens/auth/signin_screen/signin_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'cubits/signin/signin_cubit.dart';
import 'firebase_options.dart';

import 'blocs/blocs.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const LynxApp());
}

class LynxApp extends StatefulWidget {
  const LynxApp({Key? key}) : super(key: key);

  @override
  State<LynxApp> createState() => _LynxAppState();
}

class _LynxAppState extends State<LynxApp> {
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (_) => AuthRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
              create: (context) => AuthBloc(
                    authRepository: context.read<AuthRepository>(),
                  )),
          BlocProvider(
            create: (context) =>
                SigninCubit(authRepository: context.read<AuthRepository>()),
          ),
        ],
        child: MaterialApp(
          title: 'Lynx',
          theme: ThemeData(
            primarySwatch: Colors.blue,
          ),
          // home: const GetStartedScreen(),
          onGenerateRoute: AppRouter.onGenerateRoute,
          initialRoute: GetStartedScreen.routeName,
          // home: SignIn(),
        ),
      ),
    );
  }
}
