import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ViewProfileWidget extends StatelessWidget {
  const ViewProfileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final margin = 2.h;
    final state = BlocProvider.of<ProfileBloc>(context).state;
    return state is ProfileLoaded
        ? Container(
            color: const Color.fromARGB(255, 192, 176, 164),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(height: 6.h),
                  Image.network(
                    state.user.profilePicture!.isEmpty
                        ? "http:/https://avatars.githubusercontent.com/u/13423041?s=400&v=4"
                        : state.user.profilePicture!,
                    height: 40.h,
                    width: 100.w,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    "${state.user.name}, ${state.user.age}",
                    // TODO: fontSize should be proportional to screen size
                    style:
                        TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 4.h),
                  Text.rich(
                    textAlign: TextAlign.left,
                    TextSpan(
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      children: [
                        const WidgetSpan(
                          child: Icon(Icons.home, color: Colors.grey),
                        ),
                        TextSpan(
                            text:
                                '    ${(state.user.hometown != null && (state.user.hometown)!.replaceAll(' ', '') != '') ? state.user.hometown : 'Hometown'}'),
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
                        TextSpan(
                            text:
                                '    ${state.user.occupation ?? 'Occupation'}'),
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
                        TextSpan(text: '    ${state.user.school ?? 'School'}'),
                      ],
                    ),
                  ),
                  SizedBox(height: 7 * margin / 3),
                  const SizedBox(
                    height: 20,
                    width: 300,
                  )
                ],
              ),
            ),
          )
        : const CircularProgressIndicator();
  }
}
