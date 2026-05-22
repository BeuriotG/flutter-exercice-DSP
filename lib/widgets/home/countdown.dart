import 'package:flutter/material.dart';
import 'package:slide_countdown/slide_countdown.dart';

class Countdown extends StatelessWidget {
  const Countdown({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Rendez vous du 8 au 12 juillet 2026 !'),
          SlideCountdownSeparated(
            duration: Duration(days: 2),
            durationTitle: DurationTitle(
              days: "Jours",
              hours: "Heures",
              minutes: "Minutes",
              seconds: "Secondes",
            ),
            separatorType: SeparatorType.title,
          ),
        ],
      ),
    );
  }
}
