// ============================================================
//  Flutter UI Lab — Task 2: Gmail Home Page UI Replica
//  Roll No : 20k-1069
//  Name    : Abdul Hadi Arbi
//  Widgets : Scaffold, AppBar, Drawer, TabBar, TabBarView,
//            ListView, ListTile, CircleAvatar, SearchBar,
//            FloatingActionButton, NavigationBar, PopupMenuButton,
//            Divider, Badge, Icon, Row, Column, Container
// ============================================================

import 'package:flutter/material.dart';

// ── Data Model ───────────────────────────────────────────────
class EmailItem {
  final String sender;
  final String subject;
  final String preview;
  final String time;
  final bool isRead;
  final bool isStarred;
  final bool hasAttachment;
  final Color avatarColor;

  const EmailItem({
    required this.sender,
    required this.subject,
    required this.preview,
    required this.time,
    required this.isRead,
    required this.isStarred,
    required this.hasAttachment,
    required this.avatarColor,
  });
}

// ── Sample Data ──────────────────────────────────────────────
const _primary = [
  EmailItem(sender: 'Google', subject: 'Security alert for your account', preview: 'A new sign-in was detected on your Google account.', time: '9:41 AM', isRead: false, isStarred: false, hasAttachment: false, avatarColor: Color(0xFF4285F4)),
  EmailItem(sender: 'Dr. Sarah Khan', subject: 'Re: Project Proposal Review', preview: 'Thanks for the updated draft. I have reviewed it and have some comments...', time: '8:15 AM', isRead: false, isStarred: true, hasAttachment: true, avatarColor: Color(0xFF0F9D58)),
  EmailItem(sender: 'GitHub', subject: '[flutter/flutter] New comment on Issue #134', preview: 'Hadi commented: "This seems to be a rendering issue on Android 13..."', time: 'Yesterday', isRead: true, isStarred: false, hasAttachment: false, avatarColor: Color(0xFF333333)),
  EmailItem(sender: 'LinkedIn', subject: '5 new connections this week', preview: 'See who\'s been viewing your profile and grow your network on LinkedIn.', time: 'Yesterday', isRead: true, isStarred: false, hasAttachment: false, avatarColor: Color(0xFF0A66C2)),
  EmailItem(sender: 'FAST-NUCES', subject: 'Semester Final Exam Schedule', preview: 'Dear Students, The final examination schedule for Spring 2025 is now available.', time: 'Mon', isRead: false, isStarred: true, hasAttachment: true, avatarColor: Color(0xFFDB4437)),
  EmailItem(sender: 'Netflix', subject: 'New arrivals this week 🎬', preview: 'Check out what\'s new on Netflix this weekend — top picks curated for you.', time: 'Mon', isRead: true, isStarred: false, hasAttachment: false, avatarColor: Color(0xFFE50914)),
  EmailItem(sender: 'Huzaifa Siddiqui', subject: 'Meeting notes from today', preview: 'Hey Hadi, attaching the notes from our standup today. Let me know if...', time: 'Sun', isRead: true, isStarred: false, hasAttachment: true, avatarColor: Color(0xFF9C27B0)),
  EmailItem(sender: 'Stack Overflow', subject: 'Your question has a new answer', preview: '"How to use setState in Flutter with Provider?" — 2 new answers posted.', time: 'Sun', isRead: true, isStarred: false, hasAttachment: false, avatarColor: Color(0xFFF48024)),
];

const _promotions = [
  EmailItem(sender: 'Daraz.pk', subject: '🔥 Flash Sale — Up to 70% off!', preview: 'Hurry! Deals ending in 3 hours. Shop now and save big on electronics.', time: '10:00 AM', isRead: false, isStarred: false, hasAttachment: false, avatarColor: Color(0xFFFF6900)),
  EmailItem(sender: 'Amazon', subject: 'Your order has shipped 📦', preview: 'Your order #402-1234567 has been shipped and will arrive by Thursday.', time: '7:30 AM', isRead: true, isStarred: false, hasAttachment: false, avatarColor: Color(0xFFFF9900)),
  EmailItem(sender: 'Coursera', subject: 'New: Flutter for Beginners', preview: '5-star rated course. Enroll now with 40% discount. Limited seats available.', time: 'Yesterday', isRead: true, isStarred: true, hasAttachment: false, avatarColor: Color(0xFF0056D2)),
  EmailItem(sender: 'Udemy', subject: 'Your wishlist items are on sale', preview: 'Flutter & Dart — The Complete Guide is now discounted. Grab it today!', time: 'Mon', isRead: true, isStarred: false, hasAttachment: false, avatarColor: Color(0xFFA435F0)),
];

const _social = [
  EmailItem(sender: 'Facebook', subject: 'Zain liked your photo', preview: 'Your friend Zain Ahmed liked the photo you posted yesterday evening.', time: '11:22 AM', isRead: false, isStarred: false, hasAttachment: false, avatarColor: Color(0xFF1877F2)),
  EmailItem(sender: 'Instagram', subject: '3 new followers this week', preview: 'See who started following you — @hadi_codes and 2 more.', time: '9:00 AM', isRead: true, isStarred: false, hasAttachment: false, avatarColor: Color(0xFFE1306C)),
  EmailItem(sender: 'Twitter / X', subject: 'Your tweet got 42 likes', preview: '"Just shipped my first Flutter app 🚀" — your tweet is getting attention!', time: 'Yesterday', isRead: true, isStarred: true, hasAttachment: false, avatarColor: Color(0xFF1DA1F2)),
];

// ── Screen ───────────────────────────────────────────────────
class GmailHomePage extends StatefulWidget {
  const GmailHomePage({super.key});

  @override
  State<GmailHomePage> createState() => _GmailHomePageState();
}

class _GmailHomePageState extends State<GmailHomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabs;
  int _navIndex = 0;
  bool _searching = false;
  final _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  int _unread(List<EmailItem> emails) =>
      emails.where((e) => !e.isRead).length;

  Widget _tabLabel(String label, List<EmailItem> emails) {
    final count = _unread(emails);
    return Tab(
      child: count == 0
          ? Text(label)
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(label),
                const SizedBox(width: 4),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(10)),
                  child: Text('$count',
                      style: const TextStyle(
                          fontSize: 10,
                          color: Colors.blue,
                          fontWeight: FontWeight.bold)),
                ),
              ],
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      drawer: _buildDrawer(),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(116),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          automaticallyImplyLeading: false,
          flexibleSpace: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Container(
                    height: 52,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F3F4),
                      borderRadius: BorderRadius.circular(26),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 4,
                            offset: const Offset(0, 2)),
                      ],
                    ),
                    child: Row(
                      children: [
                        Builder(
                          builder: (ctx) => IconButton(
                            icon: const Icon(Icons.menu, color: Colors.grey),
                            onPressed: () => Scaffold.of(ctx).openDrawer(),
                          ),
                        ),
                        Expanded(
                          child: _searching
                              ? TextField(
                                  controller: _searchCtrl,
                                  autofocus: true,
                                  decoration: const InputDecoration(
                                      hintText: 'Search in mail',
                                      border: InputBorder.none),
                                )
                              : GestureDetector(
                                  onTap: () =>
                                      setState(() => _searching = true),
                                  child: const Text('Search in mail',
                                      style: TextStyle(
                                          color: Colors.grey, fontSize: 16)),
                                ),
                        ),
                        _searching
                            ? IconButton(
                                icon: const Icon(Icons.close,
                                    color: Colors.grey),
                                onPressed: () => setState(() {
                                  _searching = false;
                                  _searchCtrl.clear();
                                }),
                              )
                            : Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: CircleAvatar(
                                  radius: 18,
                                  backgroundColor: const Color(0xFF4285F4),
                                  child: const Text('AH',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ),
                      ],
                    ),
                  ),
                ),
                TabBar(
                  controller: _tabs,
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  labelColor: const Color(0xFF1A73E8),
                  unselectedLabelColor: Colors.grey,
                  indicatorColor: const Color(0xFF1A73E8),
                  indicatorWeight: 3,
                  onTap: (_) => setState(() {}),
                  tabs: [
                    _tabLabel('Primary', _primary),
                    _tabLabel('Promotions', _promotions),
                    _tabLabel('Social', _social),
                    _tabLabel('Updates', []),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabs,
        children: [
          _buildList(_primary),
          _buildList(_promotions),
          _buildList(_social),
          _emptyTab('No updates', Icons.update),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _navIndex,
        onDestinationSelected: (i) => setState(() => _navIndex = i),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFD2E3FC),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.mail_outline),
              selectedIcon: Icon(Icons.mail),
              label: 'Mail'),
          NavigationDestination(
              icon: Icon(Icons.video_call_outlined),
              selectedIcon: Icon(Icons.video_call),
              label: 'Meet'),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: const Color(0xFFC2E7FF),
        foregroundColor: const Color(0xFF001D35),
        icon: const Icon(Icons.edit_outlined),
        label: const Text('Compose',
            style: TextStyle(fontWeight: FontWeight.w600)),
        elevation: 3,
      ),
    );
  }

  Widget _buildList(List<EmailItem> emails) {
    if (emails.isEmpty) return const Center(child: Text('No emails'));
    return ListView.separated(
      itemCount: emails.length,
      separatorBuilder: (_, __) => Divider(
          height: 1, color: Colors.grey.shade100, indent: 72),
      itemBuilder: (_, i) {
        final e = emails[i];
        return InkWell(
          onTap: () {},
          child: Container(
            color: e.isRead ? Colors.white : const Color(0xFFE8F0FE),
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: e.avatarColor,
                  child: Text(e.sender[0].toUpperCase(),
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(e.sender,
                                style: TextStyle(
                                    fontWeight: e.isRead
                                        ? FontWeight.normal
                                        : FontWeight.bold,
                                    fontSize: 14,
                                    color: Colors.black87)),
                          ),
                          if (e.hasAttachment)
                            const Icon(Icons.attachment,
                                size: 14, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(e.time,
                              style: TextStyle(
                                  fontSize: 12,
                                  color: e.isRead
                                      ? Colors.grey
                                      : Colors.black87,
                                  fontWeight: e.isRead
                                      ? FontWeight.normal
                                      : FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(e.subject,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: e.isRead
                                  ? FontWeight.normal
                                  : FontWeight.w600,
                              color: Colors.black87)),
                      const SizedBox(height: 2),
                      Text(e.preview,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 12, color: Colors.grey.shade500)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  e.isStarred ? Icons.star : Icons.star_border,
                  color: e.isStarred ? Colors.amber : Colors.grey.shade300,
                  size: 20,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _emptyTab(String msg, IconData icon) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 72, color: Colors.grey.shade200),
          const SizedBox(height: 16),
          Text(msg,
              style: TextStyle(color: Colors.grey.shade400, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFFF1F3F4)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.mail, color: Color(0xFFDB4437), size: 36),
                const SizedBox(height: 12),
                const Text('Abdul Hadi Arbi',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15)),
                const Text('ah912425@gmail.com',
                    style: TextStyle(color: Colors.grey, fontSize: 13)),
                Text('20k-1069',
                    style: TextStyle(
                        color: Colors.grey.shade600, fontSize: 11)),
              ],
            ),
          ),
          _dItem(Icons.inbox, 'Inbox', '8', selected: true),
          _dItem(Icons.star_border, 'Starred', null),
          _dItem(Icons.access_time, 'Snoozed', null),
          _dItem(Icons.send, 'Sent', null),
          _dItem(Icons.drafts, 'Drafts', '3'),
          const Divider(),
          _dItem(Icons.label_outline, 'Personal', null),
          _dItem(Icons.label_outline, 'Work', null),
          const Divider(),
          _dItem(Icons.settings, 'Settings', null),
          _dItem(Icons.help_outline, 'Help & feedback', null),
        ],
      ),
    );
  }

  Widget _dItem(IconData icon, String label, String? badge,
      {bool selected = false}) {
    return ListTile(
      leading: Icon(icon,
          color: selected ? const Color(0xFFDB4437) : Colors.grey.shade700),
      title: Text(label,
          style: TextStyle(
              fontWeight:
                  selected ? FontWeight.bold : FontWeight.normal)),
      trailing: badge != null
          ? Text(badge,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 12))
          : null,
      tileColor: selected ? const Color(0xFFFCE8E6) : null,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30)),
      onTap: () {},
    );
  }
}
