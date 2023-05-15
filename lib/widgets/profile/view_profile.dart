import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/group/group_bloc.dart';
import 'package:lynx/cubits/auth/auth_cubit.dart';
import 'package:lynx/screens/auth/login/splash_screen.dart';
import 'package:lynx/widgets/widgets.dart';

import '../../blocs/blocs.dart';

class ViewProfileWidget extends StatelessWidget {
  const ViewProfileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final margin = MediaQuery.of(context).size.height / 50;
    final state = context.read<ProfileBloc>().state;
    return state is ProfileLoaded
        ? SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: margin),
                SizedBox(height: margin),
                Text(
                  "${state.user.name}, ${state.user.age}",
                  // TODO: fontSize should be proportional to screen size
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w700),
                ),
                SizedBox(height: margin),
                Image.network(state.user.profilePicture!,
                    height: 300, width: 300),
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    // alignment: Alignment.bottomCenter,
                    children: [
                      SizedBox(height: margin),
                      SizedBox(height: margin),
                      Text.rich(
                        textAlign: TextAlign.left,
                        TextSpan(
                          style: const TextStyle(fontWeight: FontWeight.bold),
                          children: [
                            const WidgetSpan(
                              child: Icon(Icons.home, color: Colors.grey),
                            ),
                            TextSpan(text: '    ${state.user.hometown}'),
                          ],
                        ),
                      ),
                      SizedBox(height: margin / 3),
                      Text.rich(
                        textAlign: TextAlign.left,
                        TextSpan(
                          style: const TextStyle(fontWeight: FontWeight.bold),
                          children: [
                            const WidgetSpan(
                              child: Icon(Icons.work, color: Colors.grey),
                            ),
                            TextSpan(text: '    ${state.user.occupation}'),
                          ],
                        ),
                      ),
                      SizedBox(height: margin / 3),
                      Text.rich(
                        textAlign: TextAlign.left,
                        TextSpan(
                          style: const TextStyle(fontWeight: FontWeight.bold),
                          children: [
                            const WidgetSpan(
                              child: Icon(Icons.school, color: Colors.grey),
                            ),
                            TextSpan(text: '    ${state.user.school}'),
                          ],
                        ),
                      ),
                      Button(() {
                        context.read<GroupBloc>().add(const SignOutGroup());

                        BlocProvider.of<AuthCubit>(context).signOut().then(
                            (ctx) => Navigator.of(context)
                                .pushNamedAndRemoveUntil(
                                    SplashScreen.routeName, (route) => false));
                      }, "Sign Out"),
                      SizedBox(height: margin / 3),
                      SizedBox(height: margin),
                      SizedBox(height: margin),
                      Image.network(state.user.profilePicture!,
                          height: 300, width: 300),
                      const SizedBox(
                        height: 20,
                        width: 300,
                      )
                    ],
                  ),
                ),
              ],
            ),
          )
        : const CircularProgressIndicator();
  }
}
