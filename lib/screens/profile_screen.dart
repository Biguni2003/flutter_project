import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:battery_plus/battery_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../main.dart';
import '../services/location_service.dart';
import '../services/camera_service.dart';
import 'splash_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const SplashScreen()),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.red.shade800,
        title: const Text('Profile'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const _ProfileHeader(),
            const SizedBox(height: 24),

            // ⚙️ SETTINGS
            _settingsCard(
              title: 'Settings',
              children: [
                ListTile(
                  leading: Icon(Icons.dark_mode, color: Colors.red.shade800),
                  title: const Text(
                    'Theme',
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                  subtitle: const Text('Tap to switch Light / Dark'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    FoodoraApp.of(context).toggleTheme();
                  },
                ),

                // 🌐 NETWORK STATUS
                StreamBuilder<ConnectivityResult>(
                  stream: Connectivity().onConnectivityChanged,
                  builder: (context, snapshot) {
                    String status = 'Checking...';
                    Color color = Colors.grey;

                    if (snapshot.hasData) {
                      if (snapshot.data == ConnectivityResult.none) {
                        status = 'Offline';
                        color = Colors.red;
                      } else {
                        status = 'Online';
                        color = Colors.green;
                      }
                    }

                    return ListTile(
                      leading: Icon(Icons.wifi, color: color),
                      title: const Text(
                        'Network Status',
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                      subtitle: Text(status),
                    );
                  },
                ),

                // 🔋 BATTERY STATUS
                FutureBuilder<BatteryState>(
                  future: Battery().batteryState,
                  builder: (context, snapshot) {
                    return FutureBuilder<int>(
                      future: Battery().batteryLevel,
                      builder: (context, levelSnap) {
                        String status = 'Checking...';
                        IconData icon = Icons.battery_unknown;
                        Color color = Colors.grey;

                        if (snapshot.hasData && levelSnap.hasData) {
                          final charging =
                              snapshot.data == BatteryState.charging;
                          final level = levelSnap.data!;

                          status = charging
                              ? 'Charging • $level%'
                              : 'Not Charging • $level%';

                          icon = charging
                              ? Icons.battery_charging_full
                              : Icons.battery_full;

                          color = charging
                              ? Colors.green
                              : Colors.red.shade800;
                        }

                        return ListTile(
                          leading: Icon(icon, color: color),
                          title: const Text(
                            'Battery',
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                          subtitle: Text(status),
                        );
                      },
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            // 📱 DEVICE FEATURES
            _settingsCard(
              title: 'Device Features',
              children: [
                _settingsTile(
                  icon: Icons.location_on,
                  title: 'Location',
                  subtitle: 'Tap to request permission',
                  onTap: () async {
                    bool granted =
                    await LocationService.requestPermission();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          granted
                              ? 'Location permission granted'
                              : 'Permission denied',
                        ),
                      ),
                    );
                  },
                ),
                _settingsTile(
                  icon: Icons.camera_alt,
                  title: 'Camera',
                  subtitle: 'Tap to open',
                  onTap: () async {
                    final image = await CameraService.openCamera();
                    if (image != null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Photo captured')),
                      );
                    }
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            // 🚪 ACCOUNT
            _settingsCard(
              title: 'Account',
              children: [
                _settingsTile(
                  icon: Icons.logout,
                  title: 'Logout',
                  subtitle: 'Sign out from account',
                  isDanger: true,
                  onTap: () => _logout(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🔧 SETTINGS CARD
  Widget _settingsCard({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }

  // 🔧 SETTINGS TILE
  Widget _settingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    bool isDanger = false,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isDanger ? Colors.red : Colors.red.shade800,
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: isDanger ? Colors.red : Colors.black,
        ),
      ),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

// 👤 PROFILE HEADER
class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Column(
      children: [
        const CircleAvatar(
          radius: 45,
          backgroundImage:
          AssetImage('assets/images/profile_avatar.png'),
        ),
        const SizedBox(height: 12),
        Text(
          user?.email ?? 'User',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          user?.email ?? '',
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}
