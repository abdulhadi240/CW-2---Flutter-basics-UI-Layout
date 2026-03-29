// ============================================================
//  Flutter UI Lab — Task 3: WhatsApp Home Page UI Replica
//  Roll No : 20k-1069
//  Name    : Abdul Hadi Arbi
//  Widgets : Scaffold, AppBar, TabBar, TabBarView, ListView,
//            ListTile, CircleAvatar, Stack, PopupMenuButton,
//            FloatingActionButton, SweepGradient, Positioned,
//            AnimatedBuilder, Divider, Row, Column, Container
// ============================================================

import 'package:flutter/material.dart';

// ── Models ───────────────────────────────────────────────────
enum MsgStatus { none, sent, delivered, read }

class ChatItem {
  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final bool isOnline;
  final bool isMuted;
  final bool isGroup;
  final Color avatarColor;
  final bool isTyping;
  final MsgStatus status;

  const ChatItem({
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    required this.isOnline,
    required this.isMuted,
    required this.isGroup,
    required this.avatarColor,
    this.isTyping = false,
    this.status = MsgStatus.none,
  });
}

class StatusItem {
  final String name;
  final String time;
  final Color avatarColor;
  final bool isViewed;
  const StatusItem({required this.name, required this.time, required this.avatarColor, required this.isViewed});
}

class CallItem {
  final String name;
  final String time;
  final bool isIncoming;
  final bool isMissed;
  final bool isVideo;
  final Color avatarColor;
  const CallItem({required this.name, required this.time, required this.isIncoming, required this.isMissed, required this.isVideo, required this.avatarColor});
}

// ── Sample Data ──────────────────────────────────────────────
const _chats = [
  ChatItem(name: 'FAST CS Batch 22 🎓', lastMessage: 'Huzaifa: Bhai assignment submit kar di?', time: '10:45 AM', unreadCount: 5, isOnline: false, isMuted: false, isGroup: true, avatarColor: Color(0xFF25D366)),
  ChatItem(name: 'Amna Siddiqui', lastMessage: 'typing...', time: '10:30 AM', unreadCount: 0, isOnline: true, isMuted: false, isGroup: false, avatarColor: Color(0xFFE91E63), isTyping: true, status: MsgStatus.read),
  ChatItem(name: 'Dr. Zeeshan', lastMessage: 'Quiz next Monday — be prepared.', time: '9:58 AM', unreadCount: 1, isOnline: false, isMuted: false, isGroup: false, avatarColor: Color(0xFF3F51B5)),
  ChatItem(name: 'Mom 💖', lastMessage: 'Ghar kab aa raha hai beta?', time: '9:12 AM', unreadCount: 2, isOnline: true, isMuted: false, isGroup: false, avatarColor: Color(0xFFFF5722)),
  ChatItem(name: 'Flutter Dev Group', lastMessage: 'You: Check this widget, it\'s awesome!', time: 'Yesterday', unreadCount: 0, isOnline: false, isMuted: true, isGroup: true, avatarColor: Color(0xFF00BCD4), status: MsgStatus.delivered),
  ChatItem(name: 'Bilal Ahmed', lastMessage: 'Chal bhai kal milte hain lab mein', time: 'Yesterday', unreadCount: 0, isOnline: false, isMuted: false, isGroup: false, avatarColor: Color(0xFF9C27B0), status: MsgStatus.read),
  ChatItem(name: 'Usman Tariq', lastMessage: '😂😂😂 bhai ye banda pagal hai', time: 'Yesterday', unreadCount: 0, isOnline: true, isMuted: false, isGroup: false, avatarColor: Color(0xFF009688)),
  ChatItem(name: 'Study Group — OOP', lastMessage: 'Zain: Sir ne notes upload kar diye', time: 'Mon', unreadCount: 12, isOnline: false, isMuted: false, isGroup: true, avatarColor: Color(0xFFFF9800)),
  ChatItem(name: 'Sadia Malik', lastMessage: 'Theek hai, kal dekh lena 👍', time: 'Mon', unreadCount: 0, isOnline: false, isMuted: false, isGroup: false, avatarColor: Color(0xFF607D8B), status: MsgStatus.sent),
  ChatItem(name: 'Ahmed Raza', lastMessage: 'Bhai slides bhej do please', time: 'Sun', unreadCount: 0, isOnline: false, isMuted: false, isGroup: false, avatarColor: Color(0xFF795548), status: MsgStatus.delivered),
];

const _statuses = [
  StatusItem(name: 'Amna Siddiqui', time: '2 minutes ago', avatarColor: Color(0xFFE91E63), isViewed: false),
  StatusItem(name: 'Bilal Ahmed', time: '15 minutes ago', avatarColor: Color(0xFF9C27B0), isViewed: false),
  StatusItem(name: 'Usman Tariq', time: '1 hour ago', avatarColor: Color(0xFF009688), isViewed: true),
  StatusItem(name: 'Mom 💖', time: '2 hours ago', avatarColor: Color(0xFFFF5722), isViewed: true),
  StatusItem(name: 'Dr. Zeeshan', time: '5 hours ago', avatarColor: Color(0xFF3F51B5), isViewed: true),
];

const _calls = [
  CallItem(name: 'Amna Siddiqui', time: 'Today, 9:30 AM', isIncoming: true, isMissed: false, isVideo: false, avatarColor: Color(0xFFE91E63)),
  CallItem(name: 'Bilal Ahmed', time: 'Today, 8:10 AM', isIncoming: false, isMissed: false, isVideo: true, avatarColor: Color(0xFF9C27B0)),
  CallItem(name: 'Unknown Number', time: 'Yesterday, 11:45 PM', isIncoming: true, isMissed: true, isVideo: false, avatarColor: Color(0xFF607D8B)),
  CallItem(name: 'Mom 💖', time: 'Yesterday, 6:00 PM', isIncoming: true, isMissed: false, isVideo: false, avatarColor: Color(0xFFFF5722)),
  CallItem(name: 'Usman Tariq', time: 'Monday, 3:15 PM', isIncoming: false, isMissed: false, isVideo: false, avatarColor: Color(0xFF009688)),
  CallItem(name: 'Ahmed Raza', time: 'Sunday, 12:00 PM', isIncoming: true, isMissed: true, isVideo: true, avatarColor: Color(0xFF795548)),
];

// ── Screen ───────────────────────────────────────────────────
class WhatsAppHomePage extends StatefulWidget {
  const WhatsAppHomePage({super.key});

  @override
  State<WhatsAppHomePage> createState() => _WhatsAppHomePageState();
}

class _WhatsAppHomePageState extends State<WhatsAppHomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabs;
  bool _searching = false;
  final _searchCtrl = TextEditingController();

  static const _green = Color(0xFF25D366);
  static const _darkGreen = Color(0xFF128C7E);
  static const _headerGreen = Color(0xFF075E54);

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: _headerGreen,
        elevation: 0,
        title: _searching
            ? TextField(
                controller: _searchCtrl,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                cursorColor: Colors.white,
                decoration: const InputDecoration(
                    hintText: 'Search...',
                    hintStyle: TextStyle(color: Colors.white60),
                    border: InputBorder.none),
              )
            : const Text('WhatsApp',
                style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20)),
        actions: _searching
            ? [
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white),
                  onPressed: () => setState(() {
                    _searching = false;
                    _searchCtrl.clear();
                  }),
                ),
              ]
            : [
                IconButton(
                    icon: const Icon(Icons.camera_alt_outlined,
                        color: Colors.white),
                    onPressed: () {}),
                IconButton(
                    icon: const Icon(Icons.search, color: Colors.white),
                    onPressed: () =>
                        setState(() => _searching = true)),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, color: Colors.white),
                  onSelected: (_) {},
                  itemBuilder: (_) => const [
                    PopupMenuItem(
                        value: 'group', child: Text('New group')),
                    PopupMenuItem(
                        value: 'broadcast',
                        child: Text('New broadcast')),
                    PopupMenuItem(
                        value: 'linked',
                        child: Text('Linked devices')),
                    PopupMenuItem(
                        value: 'starred',
                        child: Text('Starred messages')),
                    PopupMenuItem(
                        value: 'settings', child: Text('Settings')),
                  ],
                ),
              ],
        bottom: TabBar(
          controller: _tabs,
          indicatorColor: _green,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          tabs: [
            _buildTab('CHATS', _chats.where((c) => c.unreadCount > 0).length),
            const Tab(text: 'STATUS'),
            const Tab(text: 'CALLS'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabs,
        children: [
          _chatsTab(),
          _statusTab(),
          _callsTab(),
        ],
      ),
      floatingActionButton: AnimatedBuilder(
        animation: _tabs,
        builder: (_, __) => FloatingActionButton(
          onPressed: () {},
          backgroundColor: _darkGreen,
          foregroundColor: Colors.white,
          child: Icon(_tabs.index == 0
              ? Icons.chat
              : _tabs.index == 1
                  ? Icons.edit
                  : Icons.add_call),
        ),
      ),
    );
  }

  Tab _buildTab(String label, int unread) {
    return Tab(
      child: unread == 0
          ? Text(label)
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(label),
                const SizedBox(width: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(
                      color: _green,
                      borderRadius: BorderRadius.circular(10)),
                  child: Text('$unread',
                      style: const TextStyle(
                          fontSize: 10, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
    );
  }

  // ── Chats ────────────────────────────────────────────────
  Widget _chatsTab() {
    return Column(
      children: [
        InkWell(
          onTap: () {},
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Colors.white,
            child: Row(
              children: [
                const Icon(Icons.archive_outlined,
                    color: Color(0xFF25D366), size: 24),
                const SizedBox(width: 16),
                const Expanded(
                  child: Text('Archived',
                      style: TextStyle(
                          fontWeight: FontWeight.w500, fontSize: 15)),
                ),
                Text('3',
                    style: TextStyle(
                        color: Colors.grey.shade600, fontSize: 13)),
              ],
            ),
          ),
        ),
        Divider(height: 1, color: Colors.grey.shade200),
        Expanded(
          child: ListView.separated(
            itemCount: _chats.length,
            separatorBuilder: (_, __) => Divider(
                height: 1,
                indent: 72,
                color: Colors.grey.shade200),
            itemBuilder: (_, i) => _chatTile(_chats[i]),
          ),
        ),
      ],
    );
  }

  Widget _chatTile(ChatItem chat) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 27,
                  backgroundColor: chat.avatarColor,
                  child: chat.isGroup
                      ? const Icon(Icons.group,
                          color: Colors.white, size: 26)
                      : Text(chat.name[0].toUpperCase(),
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold)),
                ),
                if (chat.isOnline && !chat.isGroup)
                  Positioned(
                    bottom: 1,
                    right: 1,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                          color: const Color(0xFF25D366),
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: Colors.white, width: 2)),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(chat.name,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                color: Colors.black87)),
                      ),
                      if (chat.isMuted)
                        const Icon(Icons.volume_off,
                            size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(chat.time,
                          style: TextStyle(
                              fontSize: 11,
                              color: chat.unreadCount > 0
                                  ? const Color(0xFF25D366)
                                  : Colors.grey.shade500)),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      if (chat.status == MsgStatus.sent)
                        const Icon(Icons.check,
                            size: 14, color: Colors.grey)
                      else if (chat.status == MsgStatus.delivered)
                        const Icon(Icons.done_all,
                            size: 14, color: Colors.grey)
                      else if (chat.status == MsgStatus.read)
                        const Icon(Icons.done_all,
                            size: 14, color: Color(0xFF34B7F1)),
                      if (chat.status != MsgStatus.none)
                        const SizedBox(width: 2),
                      Expanded(
                        child: Text(
                          chat.isTyping ? 'typing...' : chat.lastMessage,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 13,
                              color: chat.isTyping
                                  ? const Color(0xFF25D366)
                                  : Colors.grey.shade600,
                              fontStyle: chat.isTyping
                                  ? FontStyle.italic
                                  : FontStyle.normal),
                        ),
                      ),
                      if (chat.unreadCount > 0)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                              color: const Color(0xFF25D366),
                              borderRadius: BorderRadius.circular(12)),
                          child: Text('${chat.unreadCount}',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold)),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Status ───────────────────────────────────────────────
  Widget _statusTab() {
    return ListView(
      children: [
        ListTile(
          leading: Stack(
            children: [
              const CircleAvatar(
                radius: 27,
                backgroundColor: Color(0xFF128C7E),
                child: Text('AH',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: const BoxDecoration(
                      color: Color(0xFF25D366),
                      shape: BoxShape.circle),
                  child: const Icon(Icons.add,
                      color: Colors.white, size: 14),
                ),
              ),
            ],
          ),
          title: const Text('My Status',
              style: TextStyle(fontWeight: FontWeight.w600)),
          subtitle: const Text('Tap to add status update',
              style: TextStyle(fontSize: 12)),
          onTap: () {},
        ),
        Divider(color: Colors.grey.shade200),
        Padding(
          padding: const EdgeInsets.only(left: 16, top: 8, bottom: 4),
          child: Text('RECENT UPDATES',
              style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
        ),
        ..._statuses.where((s) => !s.isViewed).map(_statusTile),
        Divider(color: Colors.grey.shade200),
        Padding(
          padding: const EdgeInsets.only(left: 16, top: 8, bottom: 4),
          child: Text('VIEWED UPDATES',
              style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                  fontWeight: FontWeight.w600)),
        ),
        ..._statuses.where((s) => s.isViewed).map(_statusTile),
      ],
    );
  }

  Widget _statusTile(StatusItem s) {
    return ListTile(
      leading: Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: s.isViewed
              ? null
              : const SweepGradient(
                  colors: [Color(0xFF25D366), Color(0xFF128C7E)]),
          color: s.isViewed ? Colors.grey.shade300 : null,
        ),
        padding: const EdgeInsets.all(3),
        child: CircleAvatar(
          backgroundColor: s.avatarColor,
          child: Text(s.name[0],
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
      title: Text(s.name,
          style: const TextStyle(
              fontWeight: FontWeight.w500, fontSize: 15)),
      subtitle: Text(s.time,
          style: const TextStyle(fontSize: 12)),
      onTap: () {},
    );
  }

  // ── Calls ────────────────────────────────────────────────
  Widget _callsTab() {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.all(12),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
              color: const Color(0xFFDCF8C6),
              borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: const Color(0xFF25D366),
                    borderRadius: BorderRadius.circular(50)),
                child: const Icon(Icons.link,
                    color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Create call link',
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 14)),
                    Text('Share a link for your WhatsApp call',
                        style: TextStyle(
                            color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 16, bottom: 8),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text('RECENT',
                style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 12,
                    fontWeight: FontWeight.w600)),
          ),
        ),
        Expanded(
          child: ListView.separated(
            itemCount: _calls.length,
            separatorBuilder: (_, __) => Divider(
                height: 1, indent: 72, color: Colors.grey.shade200),
            itemBuilder: (_, i) => _callTile(_calls[i]),
          ),
        ),
      ],
    );
  }

  Widget _callTile(CallItem call) {
    return ListTile(
      leading: CircleAvatar(
        radius: 25,
        backgroundColor: call.avatarColor,
        child: Text(call.name[0].toUpperCase(),
            style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18)),
      ),
      title: Text(call.name,
          style: TextStyle(
              fontWeight: FontWeight.w500,
              color: call.isMissed ? Colors.red : Colors.black87)),
      subtitle: Row(
        children: [
          Icon(
            call.isIncoming ? Icons.call_received : Icons.call_made,
            size: 14,
            color: call.isMissed ? Colors.red : Colors.grey,
          ),
          const SizedBox(width: 4),
          Text(call.time,
              style: TextStyle(
                  fontSize: 12,
                  color: call.isMissed ? Colors.red : Colors.grey)),
        ],
      ),
      trailing: Icon(
        call.isVideo ? Icons.videocam_outlined : Icons.call_outlined,
        color: const Color(0xFF128C7E),
        size: 24,
      ),
      onTap: () {},
    );
  }
}
