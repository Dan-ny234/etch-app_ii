import 'package:flutter/material.dart';
import '../app_state.dart';
import '../models.dart';
import '../theme.dart';
import 'chat_detail_screen.dart';

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key, required this.state});
  final AppState state;
  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  final _search = TextEditingController();
  bool _searching = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = _search.text.trim().toLowerCase();
    final threads = widget.state.threads.where((t) {
      if (q.isEmpty) return true;
      return t.name.toLowerCase().contains(q) ||
          t.lastMessage.toLowerCase().contains(q) ||
          t.roleLabel.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        titleSpacing: 20,
        title: const Text(
          'etch',
          style: TextStyle(
            color: EtchColors.blue,
            fontSize: 28,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(_searching ? Icons.close : Icons.search, color: EtchColors.ink),
            onPressed: () => setState(() {
              _searching = !_searching;
              if (!_searching) _search.clear();
            }),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: EtchColors.ink),
            onPressed: () => _openMenu(context),
          ),
          const SizedBox(width: 4),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(_searching ? 64 : 1),
          child: Column(
            children: [
              if (_searching)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: TextField(
                    controller: _search,
                    autofocus: true,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Search chats or names...',
                      prefixIcon: const Icon(Icons.search, size: 20, color: EtchColors.muted),
                      filled: true,
                      fillColor: const Color(0xFFF3F5F8),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: const BorderSide(color: EtchColors.blue, width: 1)),
                    ),
                  ),
                ),
              const Divider(height: 1, thickness: 1, color: Color(0xFFECEFF3)),
            ],
          ),
        ),
      ),
      body: threads.isEmpty
          ? _EmptyChats(searching: q.isNotEmpty)
          : ListView.builder(
              itemCount: threads.length,
              itemBuilder: (context, i) {
                final t = threads[i];
                return _ChatTile(
                  thread: t,
                  onTap: () async {
                    await Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => ChatDetailScreen(state: widget.state, threadId: t.id)),
                    );
                    setState(() {});
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openNewChat(context),
        backgroundColor: EtchColors.blue,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        child: const Icon(Icons.chat_bubble_rounded),
      ),
    );
  }

  void _openMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 36, height: 4, margin: const EdgeInsets.only(bottom: 8), decoration: BoxDecoration(color: const Color(0xFFD9DEE6), borderRadius: BorderRadius.circular(99))),
              ListTile(leading: const Icon(Icons.person_add_alt_1, color: EtchColors.blue), title: const Text('New chat'), onTap: () { Navigator.pop(ctx); _openNewChat(context); }),
              ListTile(leading: const Icon(Icons.group_add_outlined, color: EtchColors.blue), title: const Text('New class (coming soon)'), onTap: () => Navigator.pop(ctx)),
              ListTile(leading: const Icon(Icons.settings_outlined, color: EtchColors.muted), title: const Text('Settings (coming soon)'), onTap: () => Navigator.pop(ctx)),
            ],
          ),
        ),
      ),
    );
  }

  void _openNewChat(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => _NewChatSheet(state: widget.state),
    );
  }
}

class _ChatTile extends StatelessWidget {
  const _ChatTile({required this.thread, required this.onTap});
  final ChatThread thread;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            _Avatar(name: thread.name, size: 54, online: thread.online),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          thread.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 16.5, fontWeight: FontWeight.w700, color: EtchColors.ink),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        thread.time,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: thread.unread > 0 ? FontWeight.w700 : FontWeight.w500,
                          color: thread.unread > 0 ? EtchColors.blue : EtchColors.muted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          thread.lastMessage.isEmpty ? 'Start a conversation' : thread.lastMessage,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 14, color: thread.unread > 0 ? EtchColors.ink.withValues(alpha: 0.75) : EtchColors.muted, height: 1.3),
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (thread.unread > 0)
                        Container(
                          constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(color: EtchColors.blue, borderRadius: BorderRadius.circular(99)),
                          alignment: Alignment.center,
                          child: Text('${thread.unread}', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800)),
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
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.name, this.size = 48, this.online = false});
  final String name;
  final double size;
  final bool online;

  @override
  Widget build(BuildContext context) {
    final initials = _initials(name);
    final color = _avatarColor(name);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(color: color.withValues(alpha: 0.16), shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Text(initials, style: TextStyle(color: color, fontWeight: FontWeight.w800, fontSize: size * 0.34)),
        ),
        if (online)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: size * 0.26,
              height: size * 0.26,
              decoration: BoxDecoration(
                color: const Color(0xFF35C46A),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
      ],
    );
  }

  static String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return (parts[0].characters.first + parts[1].characters.first).toUpperCase();
  }

  static Color _avatarColor(String name) {
    const palette = [EtchColors.blue, EtchColors.orangeDeep, Color(0xFF1AAE8A), Color(0xFF7A5AF8), Color(0xFFDB5A8C), Color(0xFF2E9AD6)];
    var hash = 0;
    for (final c in name.codeUnits) { hash = (hash + c) & 0xFFFF; }
    return palette[hash % palette.length];
  }
}

class _EmptyChats extends StatelessWidget {
  const _EmptyChats({required this.searching});
  final bool searching;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72, height: 72,
              decoration: BoxDecoration(color: EtchColors.blue.withValues(alpha: 0.08), shape: BoxShape.circle),
              child: const Icon(Icons.chat_bubble_outline_rounded, color: EtchColors.blue, size: 34),
            ),
            const SizedBox(height: 16),
            Text(searching ? 'No chats found' : 'No chats yet', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: EtchColors.ink)),
            const SizedBox(height: 8),
            Text(
              searching ? 'Try a different name or message.' : 'Tap the message button to start a personal tutorial chat.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: EtchColors.muted, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}

class _NewChatSheet extends StatefulWidget {
  const _NewChatSheet({required this.state});
  final AppState state;
  @override
  State<_NewChatSheet> createState() => _NewChatSheetState();
}

class _NewChatSheetState extends State<_NewChatSheet> {
  final _name = TextEditingController();
  bool asTutor = false;
  @override
  void dispose() { _name.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 20 + bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: const Color(0xFFD9DEE6), borderRadius: BorderRadius.circular(99)))),
          const SizedBox(height: 18),
          const Text('New chat', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: EtchColors.ink)),
          const SizedBox(height: 6),
          const Text('Start a personal tutorial by searching a name or username.', style: TextStyle(color: EtchColors.muted, height: 1.45)),
          const SizedBox(height: 16),
          TextField(
            controller: _name,
            autofocus: true,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(hintText: 'Name or username', prefixIcon: Icon(Icons.person_search_outlined)),
          ),
          const SizedBox(height: 12),
          Row(children: [
            ChoiceChip(
              label: const Text('Tutor'),
              selected: asTutor,
              onSelected: (_) => setState(() => asTutor = true),
              selectedColor: EtchColors.blue.withValues(alpha: 0.12),
              labelStyle: TextStyle(color: asTutor ? EtchColors.blue : EtchColors.muted, fontWeight: FontWeight.w700),
              side: BorderSide(color: asTutor ? EtchColors.blue : EtchColors.line),
            ),
            const SizedBox(width: 8),
            ChoiceChip(
              label: const Text('Student'),
              selected: !asTutor,
              onSelected: (_) => setState(() => asTutor = false),
              selectedColor: EtchColors.orange.withValues(alpha: 0.14),
              labelStyle: TextStyle(color: !asTutor ? EtchColors.orangeDeep : EtchColors.muted, fontWeight: FontWeight.w700),
              side: BorderSide(color: !asTutor ? EtchColors.orangeDeep : EtchColors.line),
            ),
          ]),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              onPressed: () {
                final name = _name.text.trim();
                if (name.isEmpty) return;
                final thread = widget.state.startChat(name, asTutor: asTutor);
                Navigator.pop(context);
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => ChatDetailScreen(state: widget.state, threadId: thread.id)));
              },
              style: FilledButton.styleFrom(
                backgroundColor: EtchColors.blue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
              ),
              child: const Text('Start chat'),
            ),
          ),
        ],
      ),
    );
  }
}
