import 'package:flutter/material.dart';
import '../app_state.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/brand.dart';
import 'chat_detail_screen.dart';

class ChatsScreen extends StatefulWidget {
  const ChatsScreen({super.key, required this.state});
  final AppState state;
  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  final _search = TextEditingController();
  String query = '';

  @override
  void dispose() { _search.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final user = widget.state.currentUser!;
    final q = query.trim().toLowerCase();
    final threads = widget.state.threads.where((t) {
      if (q.isEmpty) return true;
      return t.name.toLowerCase().contains(q) || t.lastMessage.toLowerCase().contains(q) || t.roleLabel.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: EtchColors.bg,
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
            decoration: const BoxDecoration(
              gradient: EtchGradients.sunset,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
            ),
            child: SafeArea(
              bottom: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const EtchLogoMark(size: 38, light: true),
                      const SizedBox(width: 10),
                      const EtchWordmark(light: true, size: 28),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(999)),
                        child: Text(user.roleLabel, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)),
                      ),
                      const SizedBox(width: 8),
                      CircleAvatar(radius: 18, backgroundColor: Colors.white, child: Text(user.initials, style: const TextStyle(color: EtchColors.blueDeep, fontWeight: FontWeight.w800, fontSize: 12))),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text('Messages', style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 14, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  const Text('Your personal tutorials', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _search,
                    onChanged: (v) => setState(() => query = v),
                    style: const TextStyle(color: EtchColors.ink),
                    decoration: InputDecoration(
                      hintText: 'Search chats or username...',
                      prefixIcon: const Icon(Icons.search_rounded, color: EtchColors.muted),
                      suffixIcon: query.isNotEmpty ? IconButton(icon: const Icon(Icons.close_rounded), onPressed: () { _search.clear(); setState(() => query = ''); }) : null,
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.white, width: 1)),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: threads.isEmpty
                ? _EmptyState(query: query)
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                    itemCount: threads.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, i) {
                      final t = threads[i];
                      return _ChatTile(
                        thread: t,
                        onTap: () async {
                          widget.state.markRead(t.id);
                          await Navigator.of(context).push(MaterialPageRoute(builder: (_) => ChatDetailScreen(state: widget.state, threadId: t.id)));
                          setState(() {});
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showNewChat(context),
        backgroundColor: EtchColors.blue,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.chat_rounded),
        label: const Text('New chat', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
    );
  }

  void _showNewChat(BuildContext context) {
    final nameCtrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(24, 20, 24, 24 + MediaQuery.of(context).viewInsets.bottom),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Center(child: Container(width: 44, height: 5, decoration: BoxDecoration(color: EtchColors.line, borderRadius: BorderRadius.circular(99)))),
            const SizedBox(height: 20),
            const Text('Start a personal chat', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: EtchColors.ink)),
            const SizedBox(height: 6),
            const Text('Search by username or name to start a tutorial conversation.', style: TextStyle(color: EtchColors.muted, height: 1.5)),
            const SizedBox(height: 16),
            TextField(controller: nameCtrl, decoration: const InputDecoration(hintText: 'Search username or name...', prefixIcon: Icon(Icons.alternate_email_rounded))),
            const SizedBox(height: 14),
            PrimaryBtn(label: 'Start chat', onPressed: () {
              final name = nameCtrl.text.trim();
              Navigator.pop(context);
              if (name.isEmpty) return;
              final id = 'new_${DateTime.now().millisecondsSinceEpoch}';
              widget.state.threads.insert(0, ChatThread(
                id: id,
                name: name,
                roleLabel: 'Personal tutorial',
                lastMessage: 'Say hi and start learning.',
                time: 'Now',
                unread: 0,
                online: false,
                messages: const [],
              ));
              setState(() {});
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => ChatDetailScreen(state: widget.state, threadId: id)));
            }),
          ]),
        );
      },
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
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: EtchColors.line)),
        child: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: thread.isClass ? const Color(0xFFFFF0E6) : EtchColors.bubbleOwn,
                  child: thread.isClass
                      ? const Icon(Icons.groups_rounded, color: EtchColors.orangeDeep)
                      : Text(_initials(thread.name), style: const TextStyle(color: EtchColors.blueDeep, fontWeight: FontWeight.w800)),
                ),
                if (thread.online)
                  Positioned(
                    right: 1, bottom: 1,
                    child: Container(width: 14, height: 14, decoration: BoxDecoration(color: EtchColors.green, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2))),
                  ),
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Expanded(child: Text(thread.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: EtchColors.ink))),
                  Text(thread.time, style: TextStyle(fontSize: 12, color: thread.unread > 0 ? EtchColors.blue : EtchColors.muted, fontWeight: thread.unread > 0 ? FontWeight.w700 : FontWeight.w500)),
                ]),
                const SizedBox(height: 4),
                Text(thread.roleLabel, style: const TextStyle(fontSize: 12, color: EtchColors.blueDeep, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Row(children: [
                  Expanded(child: Text(thread.lastMessage, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: EtchColors.muted, fontSize: 13))),
                  if (thread.unread > 0)
                    Container(
                      margin: const EdgeInsets.only(left: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(color: EtchColors.blue, borderRadius: BorderRadius.circular(999)),
                      child: Text('${thread.unread}', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800)),
                    ),
                ]),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  static String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty).toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.query});
  final String query;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 80, height: 80, decoration: BoxDecoration(color: EtchColors.bubbleOwn, borderRadius: BorderRadius.circular(24)), child: const Icon(Icons.chat_bubble_outline_rounded, color: EtchColors.blueDeep, size: 38)),
          const SizedBox(height: 16),
          Text(query.isEmpty ? 'No chats yet' : 'No results for "$query"', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: EtchColors.ink)),
          const SizedBox(height: 8),
          Text(query.isEmpty ? 'Start a personal tutorial chat with a student or tutor.' : 'Try a different name or username.', textAlign: TextAlign.center, style: const TextStyle(color: EtchColors.muted, height: 1.6)),
        ]),
      ),
    );
  }
}
