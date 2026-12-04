import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/models/user_settings.dart';
import 'package:southsea_cinema/widgets/primary_button.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String prefName = 'user_name';
const String prefAddress = 'user_address';
const String prefEmail = 'user_email';
const String prefNewsletter = 'user_newsletter';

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

    _loadSettings();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _loadSettings() async {
    final SharedPreferencesAsync prefs = SharedPreferencesAsync();

    final String? savedName = await prefs.getString(prefName);
    final String? savedAddress = await prefs.getString(prefAddress);
    final String? savedEmail = await prefs.getString(prefEmail);
    final bool? savedNewsletter = await prefs.getBool(prefNewsletter);

    String name = '';
    if (savedName != null) {
      name = savedName;
    }

    String address = '';
    if (savedAddress != null) {
      address = savedAddress;
    }

    String email = '';
    if (savedEmail != null) {
      email = savedEmail;
    }

    bool newsletter = false;
    if (savedNewsletter != null) {
      newsletter = savedNewsletter;
    }

    if (!mounted) {
      return;
    }

    setState(() {
      _nameController.text = name;
      _addressController.text = address;
      _emailController.text = email;
      _receiveNewsletter = newsletter;
    });
  }

  void _saveSettings() {
    final UserSettings settings = UserSettings(
      name: _nameController.text,
      address: _addressController.text,
      email: _emailController.text,
      receiveNewsletter: _receiveNewsletter,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Settings saved for ${settings.name}'),
      ),
    );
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
            const SizedBox(height: 16.0),
            PrimaryButton(
              label: 'Save Settings',
              onPressed: _saveSettings,
            ),
          ],
        ),
      ),
    );
  }
}
