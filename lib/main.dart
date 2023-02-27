import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'config/app_router.dart';
import 'repositories/repositories.dart';
import 'cubits/auth/auth_cubit.dart';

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
        RepositoryProvider(
          create: (_) => DatabaseRepository(),
        ),
        RepositoryProvider(
          create: (_) => StorageRepository(),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          // BlocProvider(
          //     create: (context) => AuthBloc(
          //           authRepository: context.read<AuthRepository>(),
          //         )),
          BlocProvider(
            create: (context) => AuthCubit(
              authRepository: context.read<AuthRepository>(),
              databaseRepository: context.read<DatabaseRepository>(),
            ),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Lynx',
          theme: ThemeData(
            primarySwatch: Colors.blue,
          ),
          // home: const GetStartedScreen(),
          onGenerateRoute: AppRouter.onGenerateRoute,
          // initialRoute: GetStartedScreen.routeName,
          // home: SignIn(),
        ),
      ),
    );
  }
}
