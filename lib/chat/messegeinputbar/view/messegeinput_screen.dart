import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class MessageInputBar extends StatefulWidget {
  final Function(String message)? onSend;

  const MessageInputBar({super.key, this.onSend});

  @override
  State<MessageInputBar> createState() => _MessageInputBarState();
}

class _MessageInputBarState extends State<MessageInputBar> {
  final TextEditingController _controller = TextEditingController();

  void _handleSend() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    widget.onSend?.call(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          children: [
            /// TEXT FIELD
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xffF2F3F5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: _controller,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    hintText: 'Type a message',
                    fillColor: Colors.transparent,
                    border: InputBorder.none,
                  ),
                  minLines: 1,
                  maxLines: 4,
                ),
              ),
            ),

            const SizedBox(width: 10),

            /// SEND BUTTON
            // GestureDetector(
            //   onTap: _handleSend,
            //   child: Container(
            //     height: 44,
            //     width: 44,
            //     decoration: BoxDecoration(
            //       color: Colors.green,
            //       shape: BoxShape.circle,
            //     ),
            //     child: const Icon(
            //       Iconsax.send_2,
            //       color: Colors.white,
            //       size: 20,
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
