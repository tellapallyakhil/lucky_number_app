import 'package:flutter/material.dart';
import 'numerology_screen.dart';
import 'vehicle_lucky_screen.dart';
import 'mobile_lucky_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  void _open(BuildContext context, Widget screen) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF050509), Color(0xFF10111F), Color(0xFF050509)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'DOB-Driven Lucky Numbers',
                          style: textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Vehicle & mobile suggestions from your DOB.',
                          style: TextStyle(fontSize: 12, color: Colors.white60),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFFC857), Color(0xFFFFA62B)],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.amber.withOpacity(0.4),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child:
                          const Icon(Icons.auto_awesome, color: Colors.black),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                // TAG CHIPS
                Row(
                  children: const [
                    _TagChip(label: 'No login required'),
                    SizedBox(width: 8),
                    _TagChip(label: 'Works offline'),
                    SizedBox(width: 8),
                    _TagChip(label: 'DOB based'),
                  ],
                ),

                const SizedBox(height: 20),

                // ABOUT CARD
                const _InfoCard(
                  title: 'About this app',
                  description:
                      'This app suggests personalised options for vehicle and mobile numbers '
                      'by using your Date of Birth (DOB) as a reference.\n\n'
                      'You can explore numbers that feel more meaningful, memorable and suitable for you.',
                ),

                const SizedBox(height: 22),

                // HOW IT WORKS
                Text(
                  'How it works',
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFFFFE9A7),
                  ),
                ),
                const SizedBox(height: 10),

                const _StepTile(
                  step: '1',
                  title: 'Enter your Date of Birth',
                  subtitle:
                      'Your DOB is used to generate a single key number.',
                ),
                const _StepTile(
                  step: '2',
                  title: 'Pattern-based analysis',
                  subtitle:
                      'The system checks number patterns matching your key number.',
                ),
                const _StepTile(
                  step: '3',
                  title: 'Pick options you like',
                  subtitle:
                      'Choose vehicle or mobile numbers from the suggestions.',
                ),

                const SizedBox(height: 24),

                // QUICK ACTIONS
                Text(
                  'Quick actions',
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFFFFE9A7),
                  ),
                ),
                const SizedBox(height: 14),

                _DashboardCard(
                  title: 'Lucky vehicle numbers (DOB based)',
                  subtitle:
                      'Get car & bike number suggestions according to your Date of Birth.',
                  gradient: const [Color(0xFF4CAF50), Color(0xFF8BC34A)],
                  leading: const _VehicleIcons(),
                  onTap: () => _open(context, const VehicleLuckyScreen()),
                ),

                const SizedBox(height: 14),

                _DashboardCard(
                  title: 'Lucky mobile numbers (DOB based)',
                  subtitle: 'Find mobile numbers that match your DOB pattern.',
                  gradient: const [Color(0xFF29B6F6), Color(0xFF00E5FF)],
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: Colors.black.withOpacity(0.08),
                    ),
                    child: const Icon(Icons.phone_android,
                        size: 22, color: Colors.black),
                  ),
                  onTap: () => _open(context, const MobileLuckyScreen()),
                ),

                const SizedBox(height: 22),

                // OPTIONAL VIEW
                Text(
                  'Optional detailed view',
                  style: textTheme.titleMedium?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),

                _DashboardCard(
                  title: 'Detailed DOB insights (optional)',
                  subtitle:
                      'View colours, special days and extra DOB details if you are curious.',
                  gradient: const [Color(0xFF7C4DFF), Color(0xFFE040FB)],
                  leading: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      color: Colors.black.withOpacity(0.08),
                    ),
                    child: const Icon(Icons.auto_awesome,
                        size: 22, color: Colors.black),
                  ),
                  onTap: () => _open(context, const NumerologyScreen()),
                ),

                const SizedBox(height: 26),

                const Text(
                  'Note',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'All results are suggestion-based and meant for personal preference only.',
                  style: TextStyle(fontSize: 12, color: Colors.white60),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/* ---------- Small reusable widgets ---------- */

class _TagChip extends StatelessWidget {
  final String label;
  const _TagChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white.withOpacity(0.06),
        border: Border.all(color: Colors.white24),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 11, color: Colors.white70),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String description;
  const _InfoCard({
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [Color(0xFF1F1F2B), Color(0xFF181824)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Icon(Icons.info_outline, color: Colors.amber, size: 28),
          SizedBox(height: 8),
          Text(
            'About this app',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'This app suggests personalised options for vehicle and mobile numbers '
            'by using your Date of Birth (DOB) as a reference.\n\n'
            'You can explore numbers that feel more meaningful, memorable and suitable for you.',
            style: TextStyle(
              fontSize: 13,
              color: Colors.white70,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _StepTile extends StatelessWidget {
  final String step;
  final String title;
  final String subtitle;
  const _StepTile({
    required this.step,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xFFFFC857), Color(0xFFFFA62B)],
              ),
            ),
            child: Center(
              child: Text(
                step,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white60,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VehicleIcons extends StatelessWidget {
  const _VehicleIcons();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.black.withOpacity(0.08),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.directions_car, size: 22, color: Colors.black),
          SizedBox(width: 6),
          Icon(Icons.two_wheeler, size: 22, color: Colors.black),
        ],
      ),
    );
  }
}

/* ---------- 3D Animated Dashboard Card ---------- */

class _DashboardCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final List<Color> gradient;
  final Widget leading;
  final VoidCallback onTap;

  const _DashboardCard({
    required this.title,
    required this.subtitle,
    required this.gradient,
    required this.leading,
    required this.onTap,
  });

  @override
  State<_DashboardCard> createState() => _DashboardCardState();
}

class _DashboardCardState extends State<_DashboardCard> {
  bool _isPressed = false;

  void _setPressed(bool value) {
    setState(() {
      _isPressed = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final shadowColor =
        widget.gradient.last.withOpacity(_isPressed ? 0.15 : 0.35);

    return GestureDetector(
      onTapDown: (_) => _setPressed(true),
      onTapUp: (_) {
        _setPressed(false);
        widget.onTap();
      },
      onTapCancel: () => _setPressed(false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        height: 110,
        transformAlignment: Alignment.center,
        transform: Matrix4.identity()
          ..translate(0.0, _isPressed ? 4.0 : 0.0)
          ..scale(_isPressed ? 0.97 : 1.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: LinearGradient(colors: widget.gradient),
          boxShadow: [
            BoxShadow(
              color: shadowColor,
              blurRadius: _isPressed ? 8 : 18,
              offset: Offset(0, _isPressed ? 4 : 10),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              widget.leading,
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.black, size: 26),
            ],
          ),
        ),
      ),
    );
  }
}
