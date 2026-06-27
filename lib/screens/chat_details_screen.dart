import 'package:flutter/material.dart';
import 'package:whats_app_clone/models/chat_data_model.dart';

class ChatDetailsScreen extends StatefulWidget {
  const ChatDetailsScreen(
      {super.key, required this.chatData});
  final ChatDataModel chatData;

  @override
  State<ChatDetailsScreen> createState() =>
      _ChatDetailsScreenState();
}

class _ChatDetailsScreenState
    extends State<ChatDetailsScreen> {
  final TextEditingController _messageController =
      TextEditingController();
  final List<Map<String, String>> _messages = [];
  bool _isWriting = false;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_messageController.text
        .trim()
        .isNotEmpty) {
      setState(() {
        final now = DateTime.now();
        final timeString =
            "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";

        _messages.add({
          'text': _messageController.text.trim(),
          'time': timeString,
        });
        _messageController.clear();
        _isWriting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F2C34),
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back,
              color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage(
                  widget.chatData.imagePath),
            ),
            const SizedBox(width: 10),
            Text(
              widget.chatData.name,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18),
            ),
          ],
        ),
        actions: const [
          Icon(Icons.video_call,
              color: Colors.white),
          SizedBox(width: 15),
          Icon(Icons.call, color: Colors.white),
          SizedBox(width: 15),
          Icon(Icons.more_vert,
              color: Colors.white),
          SizedBox(width: 20),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? Center(
                    child: Text(
                      "محادثة ${widget.chatData.name}",
                      style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 18),
                    ),
                  )
                : ListView.builder(
                    padding:
                        const EdgeInsets.all(16),
                    itemCount: _messages.length,
                    itemBuilder:
                        (context, index) {
                      return Align(
                        alignment:
                            Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets
                              .symmetric(
                              vertical: 4),
                          padding:
                              const EdgeInsets
                                  .symmetric(
                                  horizontal: 14,
                                  vertical: 10),
                          decoration:
                              BoxDecoration(
                            color: const Color(
                                0xFF00A884),
                            borderRadius:
                                BorderRadius
                                    .circular(12),
                          ),
                          child: Row(
                            mainAxisSize:
                                MainAxisSize.min,
                            textDirection:
                                TextDirection
                                    .rtl, // ترتيب من اليمين لليسار
                            children: [
                              // نص الرسالة
                              Text(
                                _messages[index]
                                    ['text']!,
                                style: const TextStyle(
                                    color: Colors
                                        .black,
                                    fontSize: 16),
                              ),
                              const SizedBox(
                                  width: 8),
                              // الوقت
                              Text(
                                _messages[index]
                                    ['time']!,
                                style: const TextStyle(
                                    color: Colors
                                        .black54,
                                    fontSize: 10),
                              ),
                              const SizedBox(
                                  width: 4),
                              // علامة الصح (تكون أول شي من اليسار)
                              const Icon(
                                Icons.done,
                                size: 12,
                                color: Colors
                                    .black54,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              textDirection: TextDirection.rtl,
              children: [
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color:
                          const Color(0xFF1F2C34),
                      borderRadius:
                          BorderRadius.circular(
                              25),
                    ),
                    child: Row(
                      textDirection:
                          TextDirection.rtl,
                      children: [
                        const SizedBox(width: 12),
                        const Icon(
                            Icons
                                .emoji_emotions_outlined,
                            color:
                                Colors.white60),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller:
                                _messageController,
                            textDirection:
                                TextDirection.rtl,
                            style:
                                const TextStyle(
                                    color: Colors
                                        .white),
                            onChanged: (text) {
                              setState(() {
                                _isWriting = text
                                    .trim()
                                    .isNotEmpty;
                              });
                            },
                            decoration:
                                const InputDecoration(
                              hintText: "مراسلة",
                              hintStyle: TextStyle(
                                  color: Colors
                                      .white60),
                              border: InputBorder
                                  .none,
                              hintTextDirection:
                                  TextDirection
                                      .rtl,
                            ),
                          ),
                        ),
                        const Icon(
                            Icons.attach_file,
                            color:
                                Colors.white60),
                        const SizedBox(width: 15),
                        const Icon(
                            Icons.camera_alt,
                            color:
                                Colors.white60),
                        const SizedBox(width: 15),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _isWriting
                      ? _sendMessage
                      : null,
                  child: CircleAvatar(
                    radius: 24,
                    backgroundColor:
                        const Color(0xFF00A884),
                    child: _isWriting
                        ? Transform.flip(
                            flipX: true,
                            child: const Icon(
                                Icons.send,
                                color:
                                    Colors.black,
                                size: 22),
                          )
                        : const Icon(Icons.mic,
                            color: Colors.black,
                            size: 22),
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
