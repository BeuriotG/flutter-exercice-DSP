import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:new_app/models/programme.dart';
import 'package:new_app/widgets/programme/programme_item.dart';

class FilterForm extends StatefulWidget {
  final List<Programme> data;
  final dynamic _formKey = GlobalKey<FormState>();
  FilterForm({super.key, required this.data});
  @override
  State<FilterForm> createState() => _FilterFormState();
}

class _FilterFormState extends State<FilterForm> {
  String _searchValue = "";

  List<Programme> _filterProgramme = [];

  @override
  void initState() {
    super.initState();
    _filterProgramme = widget.data;
  }

  void _onFilter() {
    if (_searchValue.isEmpty) {
      setState(() {
        _filterProgramme = widget.data;
      });
      return;
    }

    final query = _searchValue.toLowerCase();

    final filtered = widget.data
        .map((programme) {
          final matchingArtists = programme.programmeArtists!
              .where(
                (artist) => artist.artistName!.toLowerCase().contains(query),
              )
              .toList();

          return Programme(
            day: programme.day,
            programmeArtists: matchingArtists,
          );
        })
        .where((p) => p.programmeArtists!.isNotEmpty)
        .toList();

    setState(() {
      _filterProgramme = filtered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Form(
              key: widget._formKey,
              child: TextFormField(
                decoration: InputDecoration(
                  hint: Text('Rechercher'),
                  suffixIcon: Icon(Icons.search),
                ),
                onChanged: (value) {
                  setState(() {
                    _searchValue = value;
                    _onFilter();
                  });
                },
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(vertical: 10),
              height: MediaQuery.of(context).size.height - 220,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _filterProgramme.length,
                itemBuilder: (context, index) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        DateFormat(
                          'E dd/MM',
                          'fr_FR',
                        ).format(DateTime.parse(_filterProgramme[index].day!)),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount:
                            _filterProgramme[index].programmeArtists!.length,
                        itemBuilder: (context, artistIndex) {
                          return ProgrammeItem(
                            programmeArtists: _filterProgramme[index]
                                .programmeArtists![artistIndex],
                          );
                          // return Text(
                          //   _filterProgramme[index]
                          //       .programmeArtists![artistIndex]
                          //       .artistName,
                          // );
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
