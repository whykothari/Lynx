import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:lynx/blocs/group/group_bloc.dart';
import 'package:lynx/blocs/register/register_bloc.dart';

import 'config/app_router.dart';
import 'firebase_options.dart';
import 'repositories/repositories.dart';
import 'cubits/auth/auth_cubit.dart';
import 'cubits/register/signup_cubit.dart';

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
        RepositoryProvider(
          create: (_) => LocationRepository(),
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
            )..checkIfUserRegistered(),
          ),
          // TODO: Possibly put further down in the tree.
          BlocProvider(
              create: (context) => RegisterBloc(
                  databaseRepository: context.read<DatabaseRepository>(),
                  storageRepository: context.read<StorageRepository>())),
          BlocProvider(
              create: (context) => GroupBloc(
                    databaseRepository: context.read<DatabaseRepository>(),
                  ))
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Lynx',
          theme: ThemeData(
            primarySwatch: Colors.blue,
          ),
          onGenerateRoute: AppRouter.onGenerateRoute,
        ),
      ),
    );
  }
}
