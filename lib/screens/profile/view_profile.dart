import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lynx/blocs/blocs.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ViewProfileWidget extends StatelessWidget {
  const ViewProfileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final state = BlocProvider.of<ProfileBloc>(context).state;
    return state is ProfileLoaded
        ? Container(
            color: const Color.fromARGB(255, 192, 176, 164),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 6.h),
                  Image.network(
                    state.user.profilePicture!.isEmpty
                        ? "https://firebasestorage.googleapis.com/v0/b/lynx-f3169.appspot.com/o/placeholder_pfp.png?alt=media&token=5b8f7fb2-df2f-4b60-b88c-ca537c22d179&_gl=1*1ag2n86*_ga*MjE3OTQxMzMyLjE2ODgzMzA4ODY.*_ga_CW55HF8NVT*MTY5NzkzNDE2Mi4xMTIuMS4xNjk3OTM0MjI2LjYwLjAuMA.."
                        : state.user.profilePicture!,
                    width: 100.w,
                    height: 40.h,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    "${state.user.name}, ${state.user.age}",
                    style:
                        TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 2.h),
                  Container(
                    padding: EdgeInsets.only(left: 35.w, right: 35.w),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.home, color: Colors.grey),
                            SizedBox(width: 2.w),
                            Text.rich(
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                              TextSpan(
                                  text: (state.user.hometown != null &&
                                          state.user.hometown!.isNotEmpty)
                                      ? state.user.hometown
                                      : 'Hometown'),
                            ),
                          ],
                        ),
                        SizedBox(height: 2.h),
                        Row(
                          children: [
                            const Icon(Icons.work, color: Colors.grey),
                            SizedBox(width: 2.w),
                            Text.rich(
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                              TextSpan(
                                  text: (state.user.occupation != null &&
                                          state.user.occupation!.isNotEmpty)
                                      ? state.user.occupation
                                      : 'Occupation'),
                            ),
                          ],
                        ),
                        SizedBox(height: 2.h),
                        Row(
                          children: [
                            const Icon(Icons.school, color: Colors.grey),
                            SizedBox(width: 2.w),
                            Text.rich(
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                              TextSpan(
                                  text: (state.user.school != null &&
                                          state.user.school!.isNotEmpty)
                                      ? state.user.school
                                      : 'School'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )
        : const CircularProgressIndicator();
  }
}
