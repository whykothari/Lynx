import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/cubits/auth/auth_state.dart';
import 'package:lynx/repositories/database_repository.dart';
import 'package:lynx/screens/screens.dart';
import 'package:lynx/widgets/flip_squares.dart';
import 'package:lynx/widgets/widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const String routeName = '/home';

  static Route route() {
    return MaterialPageRoute(
      settings: const RouteSettings(name: routeName),
      builder: (context) {
        print(BlocProvider.of<AuthCubit>(context).state);

        return BlocProvider.of<AuthCubit>(context).state is AuthLoggedOutState
            ? const SplashScreen()
            : const HomeScreen();
      },
    );
  }

  static Widget homeScreen() {
    return BlocBuilder<SwipeBloc, SwipeState>(builder: (context, state) => HomeScreen())
  }

  @override
  Widget build(BuildContext context) {
    final state = BlocProvider.of<SwipeBloc>(context).state;
    if (state is SwipeLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
    if (state is SwipeLoaded) {
      return SwipeLoadedHomeScreen(state: state);
    }
    if (state is SwipeMatched) {
      return SwipeMatchedHomeScreen(state: state);
    }
    if (state is SwipeError) {
      return const Scaffold(
        body: Center(
          child: Text(
            'There aren\'t any groups to swipe on.',
            style: TextStyle(color: Colors.red),
          ),
        ),
      );
    } else {
      return const Scaffold(
        body: Center(
          child: Text(
            'Something went wrong.',
            style: TextStyle(color: Colors.red),
          ),
        ),
      );
    }
  }
}

class SwipeMatchedHomeScreen extends StatelessWidget {
  const SwipeMatchedHomeScreen({
    Key? key,
    required this.state,
  }) : super(key: key);

  final SwipeMatched state;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Congrats, it\'s a match!',
              style: Theme.of(context).textTheme.headline2,
            ),
            const SizedBox(height: 20),
            Text(
              'You and ${state.group.name} have liked each other!',
              style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                    fontWeight: FontWeight.normal,
                  ),
            ),
            const SizedBox(height: 20),
            Button(
              () {},
              'SEND A MESSAGE',
            ),
            const SizedBox(height: 10),
            Button(
              () => context.read<SwipeBloc>().add(LoadGroups()),
              'BACK TO SWIPING',
            ),
          ],
        ),
      ),
    );
  }
}

class SwipeLoadedHomeScreen extends StatelessWidget {
  const SwipeLoadedHomeScreen({
    Key? key,
    required this.state,
  }) : super(key: key);

  final SwipeLoaded state;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        centerTitle: true,
        title: SizedBox(
          height: screenHeight / 15,
          child: Image.asset(
            'assets/images/logo_black.png',
            fit: BoxFit.fitHeight,
          ),
        ),
        backgroundColor: const Color(0xFFA89686),
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: const [
                FlippableSquare(frontColor: Colors.blue, backColor: Colors.red),
                FlippableSquare(frontColor: Colors.blue, backColor: Colors.red),
              ],
            ),
            Row(
              children: const [
                FlippableSquare(frontColor: Colors.blue, backColor: Colors.red),
                FlippableSquare(frontColor: Colors.blue, backColor: Colors.red),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward, color: Colors.black),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
            // const Text("LYNX creates in person connections between groups."),
            // Button(
            //     () => {
            //           Navigator.push(
            //             context,
            //             MaterialPageRoute(
            //               builder: (context) =>
            //                   BlocProvider.of<AuthCubit>(context).state
            //                           is AuthLoggedOutState
            //                       ? const SplashScreen()
            //                       : const BottomNav(),
            //               // StreamBuilder(
            //               //   stream: FirebaseAuth.instance.authStateChanges(),
            //               //   builder: (context, snapshot) {
            //               //     if (snapshot.hasData) {
            //               //       return const CreateProfile();
            //               //     } else {
            //               //       return const RegisterScreen();
            //               //     }
            //               //   },
            //               // ),
            //             ),
            //           ),
            //         },
            //     "Home"),
            // Button(() => BlocProvider.of<AuthCubit>(context).signOut(),
            // Button(() => FirebaseAuth.instance.signOut(), "Sign Out"),
            // Button(
            //     () => Navigator.of(context)
            //         .pushNamed(NotificationsScreen.routeName),
            //     "Next"),
            // Button(
            //     () =>
            //         Navigator.of(context).pop(),
            //     "Back"),
            // Expanded(
            //   child: Align(
            //     alignment: Alignment.bottomCenter,
            //     child: OutlinedButton(
            //       onPressed: () {
            //         Navigator.push(
            //           context,
            //           MaterialPageRoute(
            //               builder: (context) => const RegisterScreen()),
            //         );
            //       },
            //       child: const Text("Get Started"),
            //     ),
            //   ),
            // ),
            // const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
