import 'package:flutter/material.dart';
import 'package:family_tree_mobile/core/data/prototype_data.dart';
import 'package:family_tree_mobile/features/persons/repositories/person_repository.dart';
import 'package:family_tree_mobile/widgets/home_bottom_navigation.dart';

class ChatsScreen extends StatefulWidget {
  final PersonRepository? personRepository;

  const ChatsScreen({super.key, this.personRepository});

  @override
  State<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends State<ChatsScreen> {
  late final List<FamilyChatRoom> _rooms;
  final Map<String, List<ChatMessageItem>> _localMessages = {};
  String _senderName = 'Family Member';
  String _senderInitials = 'FM';

  @override
  void initState() {
    super.initState();
    _rooms = PrototypeData.chatRooms;
    for (final room in _rooms) {
      _localMessages[room.id] = List.of(room.messages);
    }
    _loadSenderProfile();
  }

  Future<void> _loadSenderProfile() async {
    try {
      final repo = widget.personRepository ?? PersonRepository();
      final profile = await repo.getLocalProfile();
      if (profile != null && mounted) {
        setState(() {
          _senderName = profile.shortName;
          _senderInitials = profile.initials;
        });
      }
    } catch (_) {}
  }

  void _openRoom(FamilyChatRoom room) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _ChatThreadScreen(
          room: room,
          messages: _localMessages[room.id]!,
          onSend: (text) {
            setState(() {
              _localMessages[room.id]!.add(
                ChatMessageItem(
                  id: 'local_${DateTime.now().millisecondsSinceEpoch}',
                  senderName: _senderName,
                  senderInitials: _senderInitials,
                  text: text,
                  time: 'Now',
                  isMe: true,
                ),
              );
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFCFA),
      appBar: AppBar(
        title: const Text(
          'Family Chats',
          style: TextStyle(
            color: Color(0xFF1B4332),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: -1),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        itemCount: _rooms.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final room = _rooms[index];
          final msgs = _localMessages[room.id] ?? const [];
          final lastMsg = msgs.isNotEmpty ? msgs.last : null;

          return Card(
            elevation: 0,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Color(0xFFEBF0EC)),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 10,
              ),
              onTap: () => _openRoom(room),
              leading: CircleAvatar(
                radius: 24,
                backgroundColor: const Color(0xFFEDF7F2),
                child: const Icon(
                  Icons.forum_outlined,
                  color: Color(0xFF2D6A4F),
                ),
              ),
              title: Row(
                children: [
                  Expanded(
                    child: Text(
                      room.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B4332),
                      ),
                    ),
                  ),
                  if (lastMsg != null)
                    Text(
                      lastMsg.time,
                      style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                    ),
                ],
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        lastMsg != null
                            ? '${lastMsg.senderName}: ${lastMsg.text}'
                            : room.description,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                      ),
                    ),
                    if (room.unreadCount > 0) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2D6A4F),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${room.unreadCount}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ChatThreadScreen extends StatefulWidget {
  final FamilyChatRoom room;
  final List<ChatMessageItem> messages;
  final ValueChanged<String> onSend;

  const _ChatThreadScreen({
    required this.room,
    required this.messages,
    required this.onSend,
  });

  @override
  State<_ChatThreadScreen> createState() => _ChatThreadScreenState();
}

class _ChatThreadScreenState extends State<_ChatThreadScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    widget.onSend(text);
    _controller.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFCFA),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.room.name,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B4332),
              ),
            ),
            Text(
              '${widget.room.memberCount} family members • Local prototype',
              style: TextStyle(fontSize: 11, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: widget.messages.length,
              itemBuilder: (context, index) {
                final msg = widget.messages[index];
                return Align(
                  alignment:
                      msg.isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    constraints: const BoxConstraints(maxWidth: 290),
                    decoration: BoxDecoration(
                      color: msg.isMe ? const Color(0xFF2D6A4F) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: msg.isMe
                          ? null
                          : Border.all(color: const Color(0xFFEBF0EC)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!msg.isMe)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 3),
                            child: Text(
                              msg.senderName,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2D6A4F),
                              ),
                            ),
                          ),
                        Text(
                          msg.text,
                          style: TextStyle(
                            fontSize: 14,
                            color:
                                msg.isMe ? Colors.white : const Color(0xFF1B4332),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          msg.time,
                          style: TextStyle(
                            fontSize: 10,
                            color:
                                msg.isMe ? Colors.white70 : Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Color(0xFFEEF2EF))),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      onSubmitted: (_) => _send(),
                      decoration: InputDecoration(
                        hintText: 'Write a message (prototype)...',
                        filled: true,
                        fillColor: const Color(0xFFF4F7F5),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    onPressed: _send,
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(0xFF2D6A4F),
                    ),
                    icon: const Icon(Icons.send_rounded, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const HomeBottomNavigation(selectedIndex: -1),
    );
  }
}
