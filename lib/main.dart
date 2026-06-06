import 'package:flutter/material.dart';
import 'package:liquid_glass_widgets/liquid_glass_widgets.dart';
import 'package:window_manager/window_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await windowManager.ensureInitialized();

  WindowOptions windowOptions = const WindowOptions(
    size: Size(460, 620),
    center: true,
    backgroundColor: Colors.transparent,
    skipTaskbar: false,
    titleBarStyle: TitleBarStyle.hidden,
    windowButtonVisibility: false,
  );

  windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.focus();
  });

  await LiquidGlassWidgets.initialize();

  runApp(
    LiquidGlassWidgets.wrap(
      child: const LiquidQuickPanelApp(),
    ),
  );
}

class LiquidQuickPanelApp extends StatelessWidget {
  const LiquidQuickPanelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Liquid Quick Panel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF4A9EFF),
          surface: Colors.transparent,
        ),
      ),
      home: const QuickPanelScreen(),
    );
  }
}

class QuickPanelScreen extends StatefulWidget {
  const QuickPanelScreen({super.key});

  @override
  State<QuickPanelScreen> createState() => _QuickPanelScreenState();
}

class _QuickPanelScreenState extends State<QuickPanelScreen> {
  bool wifiEnabled = true;
  bool bluetoothEnabled = false;
  bool focusEnabled = true;
  bool nightLightEnabled = false;
  bool airplaneMode = false;

  double volume = 0.65;
  double brightness = 0.8;

  bool isPlaying = false;
  double progress = 0.42;

  @override
  Widget build(BuildContext context) {
    return GlassPage(
      background: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0A0A1F),
              Color(0xFF12122E),
              Color(0xFF0D1B2A),
            ],
          ),
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            _buildTitleBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Quick Panel',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Liquid Glass • Windows',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.6),
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 24),

                    GlassCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Connectivity',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildToggleRow(
                            icon: Icons.wifi,
                            label: 'Wi-Fi',
                            value: wifiEnabled,
                            onChanged: (val) => setState(() => wifiEnabled = val),
                          ),
                          const SizedBox(height: 12),
                          _buildToggleRow(
                            icon: Icons.bluetooth,
                            label: 'Bluetooth',
                            value: bluetoothEnabled,
                            onChanged: (val) => setState(() => bluetoothEnabled = val),
                          ),
                          const SizedBox(height: 12),
                          _buildToggleRow(
                            icon: Icons.airplanemode_active,
                            label: 'Airplane Mode',
                            value: airplaneMode,
                            onChanged: (val) => setState(() => airplaneMode = val),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    GlassCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Display & Focus',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildToggleRow(
                            icon: Icons.do_not_disturb_on,
                            label: 'Focus Mode',
                            value: focusEnabled,
                            onChanged: (val) => setState(() => focusEnabled = val),
                          ),
                          const SizedBox(height: 12),
                          _buildToggleRow(
                            icon: Icons.nightlight_round,
                            label: 'Night Light',
                            value: nightLightEnabled,
                            onChanged: (val) => setState(() => nightLightEnabled = val),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    GlassCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Audio & Display',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 20),
                          _buildSliderRow(
                            icon: Icons.volume_up,
                            label: 'Volume',
                            value: volume,
                            onChanged: (val) => setState(() => volume = val),
                          ),
                          const SizedBox(height: 24),
                          _buildSliderRow(
                            icon: Icons.brightness_6,
                            label: 'Brightness',
                            value: brightness,
                            onChanged: (val) => setState(() => brightness = val),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    GlassCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Now Playing',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.white70,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              const Icon(Icons.music_note, color: Colors.white70, size: 32),
                              const SizedBox(width: 12),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Midnight City',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      'M83 • Hurry Up, We\'re Dreaming',
                                      style: TextStyle(
                                        color: Colors.white54,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
                                  size: 36,
                                  color: Colors.white,
                                ),
                                onPressed: () {
                                  setState(() {
                                    isPlaying = !isPlaying;
                                  });
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Container(
                            height: 4,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(2),
                            ),
                            child: FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: progress,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xFF4A9EFF),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'Quick Actions',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Expanded(
                          child: GlassButton(
                            label: 'Lock Screen',
                            icon: const Icon(Icons.lock_outline),
                            onTap: () => _showActionFeedback('Screen locked'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GlassButton(
                            label: 'Sign Out',
                            icon: const Icon(Icons.logout),
                            onTap: () => _showActionFeedback('Signed out'),
                            style: GlassButtonStyle.prominent,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    GlassButton(
                      label: 'Open Full Settings',
                      icon: const Icon(Icons.settings),
                      onTap: () => _showActionFeedback('Would open Windows Settings'),
                      width: double.infinity,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitleBar() {
    return GestureDetector(
      onPanStart: (details) {
        windowManager.startDragging();
      },
      child: Container(
        height: 52,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.2),
          border: Border(
            bottom: BorderSide(
              color: Colors.white.withValues(alpha: 0.08),
              width: 1,
            ),
          ),
        ),
        child: Row(
          children: [
            const Icon(Icons.blur_on, color: Colors.white70, size: 18),
            const SizedBox(width: 8),
            const Text(
              'Liquid Quick Panel',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.close, size: 18, color: Colors.white54),
              onPressed: () => windowManager.close(),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleRow({
    required IconData icon,
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 22),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 15),
          ),
        ),
        GlassSwitch(
          value: value,
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildSliderRow({
    required IconData icon,
    required String label,
    required double value,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.white70, size: 20),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
            const Spacer(),
            Text(
              '${(value * 100).round()}%',
              style: const TextStyle(color: Colors.white54, fontSize: 13),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 4,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
            activeTrackColor: const Color(0xFF4A9EFF),
            inactiveTrackColor: Colors.white.withValues(alpha: 0.15),
            thumbColor: Colors.white,
          ),
          child: Slider(
            value: value,
            onChanged: onChanged,
            min: 0,
            max: 1,
          ),
        ),
      ],
    );
  }

  void _showActionFeedback(String message) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: GlassCard(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle_outline, size: 48, color: Colors.white70),
              const SizedBox(height: 20),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.white),
              ),
              const SizedBox(height: 28),
              GlassButton(
                label: 'Got it',
                onTap: () => Navigator.of(ctx).pop(),
                width: double.infinity,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
