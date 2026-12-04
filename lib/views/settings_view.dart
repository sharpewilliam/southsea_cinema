import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  late TextEditingController _nameController;
  late TextEditingController _addressController;
  late TextEditingController _emailController;

  bool _receiveNewsletter = false;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController();
    _addressController = TextEditingController();
    _emailController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: Text(
        'My Settings',
        style: cinemaHeaderStyle,
      ),
    ),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _nameController,
            style: TextStyle(
              color: cinemaFontWhite,
            ),
            decoration: InputDecoration(
              labelText: 'Name',
              labelStyle: TextStyle(
                color: cinemaFontMuted,
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: cinemaBrand,
                ),
              ),
            ),
          ),
          TextField(
            controller: _addressController,
            style: TextStyle(
              color: cinemaFontWhite,
            ),
            decoration: InputDecoration(
              labelText: 'Address',
              labelStyle: TextStyle(
                color: cinemaFontMuted,
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: cinemaBrand,
                ),
              ),
            ),
          ),
          TextField(
            controller: _emailController,
            style: TextStyle(
              color: cinemaFontWhite,
            ),
            decoration: InputDecoration(
              labelText: 'Email',
              labelStyle: TextStyle(
                color: cinemaFontMuted,
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                  color: cinemaBrand,
                ),
              ),
            ),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              'Receive Newsletter',
              style: TextStyle(
                color: cinemaFontWhite,
              ),
            ),
            activeTrackColor: cinemaBrand,
            value: _receiveNewsletter,
            onChanged: (bool value) {
              setState(() {
                _receiveNewsletter = value;
              });
            },
          ),
        ],
      ),
    ),
  );
}
}