import 'package:flutter/material.dart';
import 'package:new_app/services/programme_api.dart';
import 'package:new_app/widgets/programme/filter_form.dart';

class ProgrammationPage extends StatelessWidget {
  const ProgrammationPage({super.key});
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: ProgrammeApi().getAll(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return FilterForm(data: snapshot.requireData);
        } else if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        } else {
          return CircularProgressIndicator();
        }
      },
    );
  }
}
