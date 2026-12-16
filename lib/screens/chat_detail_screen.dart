import 'package:flutter/material.dart';
import '../app_state.dart';
import '../models.dart';
import '../theme.dart';

class ChatDetailScreen extends StatefulWidget {
  const ChatDetailScreen({super.key, required this.state, required this.threadId});
  final AppState state;
  final String threadId;
  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final _controller = TextEditingController();
  final _scroll = ScrollController();
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    widget.state.markRead(widget.threadId);
    widget.state.watchMessages(widget.threadId);
  }

  @override
  void dispose() {
    widget.state.stopWatchingMessages(widget.threadId);
    _controller.dispose();
    _scroll.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    widget.state.sendMessage(widget.threadId, text);
    _controller.clear();
    setState(() {});
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent + 120,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.state,
      builder: (context, _) {
        final t = widget.state.threads.firstWhere(
          (e) => e.id == widget.threadId,
          orElse: () => widget.state.threads.first,
        );
        final messages = widget.state.messagesFor(t.id);
        return Scaffold(
          backgroundColor: const Color(0xFFF7F8FA),
          appBar: AppBar(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            elevation: 0,
            scrolledUnderElevation: 0.5,
            leadingWidth: 44,
            titleSpacing: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: EtchColors.ink),
              onPressed: () => Navigator.pop(context),
            ),
            title: Row(
              children: [
                _Avatar(name: t.name, size: 40, online: t.online),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 16.5, fontWeight: FontWeight.w700, color: EtchColors.ink),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        t.online ? 'online' : t.roleLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: t.online ? const Color(0xFF1FAF63) : EtchColors.muted,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              IconButton(icon: const Icon(Icons.videocam_outlined, color: EtchColors.ink), onPressed: () => _comingSoon(context, 'Calls')),
              IconButton(icon: const Icon(Icons.call_outlined, color: EtchColors.ink), onPressed: () => _comingSoon(context, 'Calls')),
              IconButton(icon: const Icon(Icons.more_vert, color: EtchColors.ink), onPressed: () => _comingSoon(context, 'More options')),
              const SizedBox(width: 2),
            ],
            bottom: const PreferredSize(
              preferredSize: Size.fromHeight(1),
              child: Divider(height: 1, thickness: 1, color: Color(0xFFECEFF3)),
            ),
          ),
          body: Column(
            children: [
              Expanded(
                child: messages.isEmpty
                    ? _EmptyThread(name: t.name)
                    : ListView.builder(
                        controller: _scroll,
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                        itemCount: messages.length + 1,
                        itemBuilder: (context, i) {
                          if (i == 0) return const _DayPill(label: 'Today');
                          final m = messages[i - 1];
                          final showTail = i == messages.length || messages[i].fromMe != m.fromMe;
                          return _Bubble(message: m, showTail: showTail);
                        },
                      ),
              ),
              _Composer(
                controller: _controller,
                focusNode: _focus,
                onSend: _send,
                onChanged: () => setState(() {}),
              ),
            ],
          ),
        );
      },
    );
  }

  void _comingSoon(BuildContext context, String what) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$what coming soon')));
  }
}

class _DayPill extends StatelessWidget {
  const _DayPill({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE7EAF0)),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 4, offset: const Offset(0, 1))],
        ),
        child: Text(label, style: const TextStyle(fontSize: 12, color: EtchColors.muted, fontWeight: FontWeight.w600)),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.message, required this.showTail});
  final ChatMessage message;
  final bool showTail;

  @override
  Widget build(BuildContext context) {
    final mine = message.fromMe;
    final bg = mine ? EtchColors.blue : Colors.white;
    final fg = mine ? Colors.white : EtchColors.ink;
    final meta = mine ? Colors.white.withValues(alpha: 0.82) : EtchColors.muted;
    final radius = BorderRadius.only(
      topLeft: const Radius.circular(18),
      topRight: const Radius.circular(18),
      bottomLeft: Radius.circular(mine ? 18 : (showTail ? 4 : 18)),
      bottomRight: Radius.circular(mine ? (showTail ? 4 : 18) : 18),
    );

    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.76),
        margin: EdgeInsets.only(top: 2, bottom: showTail ? 10 : 2, left: mine ? 48 : 0, right: mine ? 0 : 48),
        padding: const EdgeInsets.fromLTRB(12, 9, 10, 7),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: radius,
          border: mine ? null : Border.all(color: const Color(0xFFEAECEF)),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.035), blurRadius: 6, offset: const Offset(0, 1))],
        ),
        child: Wrap(
          alignment: WrapAlignment.end,
          crossAxisAlignment: WrapCrossAlignment.end,
          spacing: 8,
          runSpacing: 2,
          children: [
            Text(message.text, style: TextStyle(color: fg, fontSize: 15, height: 1.38)),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(message.time, style: TextStyle(color: meta, fontSize: 11, fontWeight: FontWeight.w500)),
                if (mine) ...[
                  const SizedBox(width: 4),
                  Icon(
                    message.status == MessageStatus.read ? Icons.done_all_rounded : Icons.done_rounded,
                    size: 16,
                    color: message.status == MessageStatus.read ? const Color(0xFFBFE3FF) : meta,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Composer extends StatelessWidget {
  const _Composer({required this.controller, required this.focusNode, required this.onSend, required this.onChanged});
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onSend;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final hasText = controller.text.trim().isNotEmpty;
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFECEFF3))),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF4F6F9),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFFE7EAEF)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.add_rounded, color: EtchColors.muted),
                      tooltip: 'Attach',
                    ),
                    Expanded(
                      child: TextField(
                        controller: controller,
                        focusNode: focusNode,
                        onChanged: (_) => onChanged(),
                        minLines: 1,
                        maxLines: 5,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: const InputDecoration(
                          hintText: 'Message',
                          filled: false,
                          fillColor: Colors.transparent,
                          contentPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 12),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.camera_alt_outlined, color: EtchColors.muted),
                      tooltip: 'Camera',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 48,
              height: 48,
              child: FilledButton(
                onPressed: hasText ? onSend : () {},
                style: FilledButton.styleFrom(
                  backgroundColor: EtchColors.blue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.zero,
                  shape: const CircleBorder(),
                ),
                child: Icon(hasText ? Icons.send_rounded : Icons.mic_none_rounded, size: 22),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.name, this.size = 40, this.online = false});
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
          width: size, height: size,
          decoration: BoxDecoration(color: color.withValues(alpha: 0.16), shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Text(initials, style: TextStyle(color: color, fontWeight: FontWeight.w800, fontSize: size * 0.34)),
        ),
        if (online)
          Positioned(
            right: -1, bottom: -1,
            child: Container(
              width: size * 0.28, height: size * 0.28,
              decoration: BoxDecoration(color: const Color(0xFF35C46A), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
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

class _EmptyThread extends StatelessWidget {
  const _EmptyThread({required this.name});
  final String name;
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
              child: const Icon(Icons.waving_hand_outlined, color: EtchColors.blue, size: 32),
            ),
            const SizedBox(height: 16),
            Text('Say hi to $name', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: EtchColors.ink), textAlign: TextAlign.center),
            const SizedBox(height: 8),
            const Text('This is the start of your personal tutorial chat.', style: TextStyle(color: EtchColors.muted, height: 1.5), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
