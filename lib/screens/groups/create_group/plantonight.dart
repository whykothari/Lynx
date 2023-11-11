import 'package:flutter/material.dart';
import 'package:lynx/widgets/widgets.dart';

class PlanTonight extends StatefulWidget {
  const PlanTonight({super.key});

  static const String routeName = '/tonights_plan';

  static Route route() {
    return MaterialPageRoute(
        settings: const RouteSettings(name: routeName),
        builder: (context) {
          return const PlanTonight();
        });
  }

  @override
  State<PlanTonight> createState() => _PlanTonightState();
}

class _PlanTonightState extends State<PlanTonight> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFA89686),
        title: const Text(
          "Tonight's Plan?",
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: 30,
            ),
            const Text(
              "Whats the plan tonight?",
              style: TextStyle(fontWeight: FontWeight.w300, fontSize: 13),
            ),
            const Text(
              "Type the names of the places you plan to go tonight!",
              style: TextStyle(fontWeight: FontWeight.w300, fontSize: 13),
            ),
            const SizedBox(
              height: 30,
            ),
            const TextInput(inputLabel: "Tonight's Plan"),
            const SizedBox(height: 30),
            Button(() {
              Navigator.of(context).pop();
            }, "Done"),
          ],
        ),
      ),
    );
  }

  Container _buildDivider() {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 8.0,
      ),
      width: double.infinity,
      height: 1.0,
      color: Colors.grey.shade300,
    );
  }
}
