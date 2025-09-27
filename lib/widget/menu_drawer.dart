import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ActivityDrawer extends StatefulWidget {
  final String username;
  final ImageProvider? childPhoto;

  const ActivityDrawer({Key? key, required this.username, this.childPhoto})
    : super(key: key);

  @override
  State<ActivityDrawer> createState() => _ActivityDrawerState();
}

class _ActivityDrawerState extends State<ActivityDrawer> {
  bool _isSoundOn = true;
  bool _isDarkTheme = false;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isSoundOn = prefs.getBool('soundOn') ?? true;
      _isDarkTheme = prefs.getBool('darkTheme') ?? false;
    });
  }

  Future<void> _updateSound(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('soundOn', value);
    setState(() => _isSoundOn = value);
  }

  Future<void> _updateTheme(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkTheme', value);
    setState(() => _isDarkTheme = value);
  }

  void _confirmLogout() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // cancel
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.popUntil(
                context,
                (route) => route.isFirst,
              ); // go back to login
            },
            child: const Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(widget.username),
            accountEmail: null,
            currentAccountPicture: CircleAvatar(
              backgroundImage:
                  widget.childPhoto ?? AssetImage('assets/images/image 1.png'),
            ),
            decoration: BoxDecoration(color: Colors.purple),
          ),
          SwitchListTile(
            title: const Text('Sound'),
            secondary: const Icon(Icons.volume_up),
            value: _isSoundOn,
            onChanged: _updateSound,
          ),
          SwitchListTile(
            title: const Text('Dark Theme'),
            secondary: const Icon(Icons.brightness_6),
            value: _isDarkTheme,
            onChanged: _updateTheme,
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text('Help'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: _confirmLogout,
          ),
        ],
      ),
    );
  }
}
