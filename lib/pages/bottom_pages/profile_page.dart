import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../constants/app_colors.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  static const _notificationsEnabledKey = 'notifications_enabled';

  bool _notificationsEnabled = true;
  bool _isLoadingPreference = true;

  @override
  void initState() {
    super.initState();
    _loadNotificationPreference();
  }

  Future<void> _loadNotificationPreference() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      final enabled = preferences.getBool(_notificationsEnabledKey) ?? true;
      if (!mounted) return;

      setState(() {
        _notificationsEnabled = enabled;
        _isLoadingPreference = false;
      });
    } catch (error, stackTrace) {
      _reportPreferenceError('load', error, stackTrace);
      if (!mounted) return;
      setState(() {
        _isLoadingPreference = false;
      });
      _showPreferenceError();
    }
  }

  Future<void> _setNotificationPreference(bool enabled) async {
    final previousValue = _notificationsEnabled;
    setState(() {
      _notificationsEnabled = enabled;
    });

    try {
      final preferences = await SharedPreferences.getInstance();
      final saved = await preferences.setBool(
        _notificationsEnabledKey,
        enabled,
      );
      if (!saved) {
        throw StateError('The notification preference was not saved.');
      }
    } catch (error, stackTrace) {
      _reportPreferenceError('save', error, stackTrace);
      if (!mounted) return;
      setState(() {
        _notificationsEnabled = previousValue;
      });
      _showPreferenceError();
    }
  }

  void _reportPreferenceError(
    String action,
    Object error,
    StackTrace stackTrace,
  ) {
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stackTrace,
        library: 'profile preferences',
        context: ErrorDescription(
          'while trying to $action notification settings',
        ),
      ),
    );
  }

  void _showPreferenceError() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Could not access notification settings. Please try again.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(color: AppColors.text, fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 15),

            // Profile picture
            Container(
              height: 100,
              width: 100,
              decoration: const BoxDecoration(
                color: AppColors.lightGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person,
                color: AppColors.primary,
                size: 55,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Aarya Thapa',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.text,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'aarya@example.com',
              style: TextStyle(color: AppColors.grey, fontSize: 12),
            ),

            const SizedBox(height: 30),

            _ProfileMenuItem(
              icon: Icons.person_outline,
              title: 'Personal Information',
            ),

            _ProfileMenuItem(
              icon: Icons.location_on_outlined,
              title: 'My Address',
            ),

            _ProfileMenuItem(
              icon: Icons.favorite_border,
              title: 'Favourite Providers',
            ),

            Padding(
              padding: const EdgeInsets.only(bottom: 11),
              child: Material(
                color: AppColors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: AppColors.border),
                ),
                clipBehavior: Clip.antiAlias,
                child: SwitchListTile(
                  secondary: const Icon(
                    Icons.notifications_none,
                    color: AppColors.primary,
                  ),
                  title: const Text(
                    'Notifications',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.text,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  subtitle: const Text(
                    'Receive service and booking updates',
                    style: TextStyle(fontSize: 11, color: AppColors.grey),
                  ),
                  value: _notificationsEnabled,
                  onChanged: _isLoadingPreference
                      ? null
                      : _setNotificationPreference,
                  activeThumbColor: AppColors.primary,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                ),
              ),
            ),

            _ProfileMenuItem(
              icon: Icons.help_outline,
              title: 'Help and Support',
            ),

            _ProfileMenuItem(icon: Icons.settings_outlined, title: 'Settings'),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Logout functionality will be added later.',
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.logout),
                label: const Text('Log Out'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;

  const _ProfileMenuItem({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Material(
        color: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AppColors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          leading: Icon(icon, color: AppColors.primary),
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.text,
              fontWeight: FontWeight.w500,
            ),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            size: 14,
            color: AppColors.grey,
          ),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('$title will be available soon.')),
            );
          },
        ),
      ),
    );
  }
}
