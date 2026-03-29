// ============================================================
//  Flutter UI Lab — Launcher
//  Roll No : 20k-1069
//  Name    : Abdul Hadi Arbi
//  Tasks   : 1) ToDo List  2) Gmail UI  3) WhatsApp UI
// ============================================================

import 'package:flutter/material.dart';
import 'screens/todo_list.dart';
import 'screens/gmail_home.dart';
import 'screens/whatsapp_home.dart';

void main() {
  runApp(const FlutterLabApp());
}

class FlutterLabApp extends StatelessWidget {
  const FlutterLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Lab — 20k-1069',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6C4AB6)),
      ),
      home: const LauncherPage(),
    );
  }
}

// ── Launcher / Home Screen ────────────────────────────────────
class LauncherPage extends StatelessWidget {
  const LauncherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F0FF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6C4AB6), Color(0xFF8D72E1)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6C4AB6).withOpacity(0.35),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Flutter UI Lab',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Abdul Hadi Arbi',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                    const Text(
                      'Roll No: 20k-1069',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        '3 UI Projects',
                        style: TextStyle(color: Colors.white, fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
              const Text(
                'Select a Project',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3D2C8D),
                ),
              ),
              const SizedBox(height: 16),

              // App Cards
              Expanded(
                child: ListView(
                  children: [
                    _AppCard(
                      number: '01',
                      title: 'To-Do List',
                      subtitle: 'Task manager with categories & priorities',
                      icon: Icons.task_alt_rounded,
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6C4AB6), Color(0xFF9B72CF)],
                      ),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const TodoHomePage()),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _AppCard(
                      number: '02',
                      title: 'Gmail',
                      subtitle: 'Email inbox UI with tabs & compose',
                      icon: Icons.mail_rounded,
                      gradient: const LinearGradient(
                        colors: [Color(0xFFDB4437), Color(0xFFEA6D62)],
                      ),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const GmailHomePage()),
                      ),
                    ),
                    const SizedBox(height: 16),
                    _AppCard(
                      number: '03',
                      title: 'WhatsApp',
                      subtitle: 'Chat, Status & Calls UI replica',
                      icon: Icons.chat_rounded,
                      gradient: const LinearGradient(
                        colors: [Color(0xFF075E54), Color(0xFF25D366)],
                      ),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const WhatsAppHomePage()),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AppCard extends StatelessWidget {
  final String number;
  final String title;
  final String subtitle;
  final IconData icon;
  final LinearGradient gradient;
  final VoidCallback onTap;

  const _AppCard({
    required this.number,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradient,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: gradient.colors.first.withOpacity(0.3),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            // Number badge
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Text(
                  number,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 13)),
                ],
              ),
            ),
            // Arrow + icon
            Column(
              children: [
                Icon(icon, color: Colors.white.withOpacity(0.8), size: 28),
                const SizedBox(height: 8),
                const Icon(Icons.arrow_forward_ios,
                    color: Colors.white70, size: 14),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
