import 'package:flutter/material.dart';
import 'package:sislimoda_admin_dashboard/cubits/chat_cubit/chat_cubit.dart';
import 'package:sislimoda_admin_dashboard/models/chat/chat_model.dart';

class MessageItem extends StatefulWidget {
  const MessageItem({super.key, required this.message});
  final ChatModelUserMessages message;
  @override
  State<MessageItem> createState() => _MessageItemState();
}

class _MessageItemState extends State<MessageItem> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: widget.message.fromAdmin ?? false
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        children: [
          SizedBox(
            width: 10,
          ),
          Material(
            elevation: 5,
            clipBehavior: Clip.antiAlias,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15),
              topRight: Radius.circular(15),
              bottomLeft:
                  Radius.circular((widget.message.fromAdmin ?? false) ? 0 : 15),
              bottomRight:
                  Radius.circular((widget.message.fromAdmin ?? false) ? 15 : 0),
            ),
            child: Container(
              constraints: BoxConstraints(maxWidth: 800),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: (widget.message.fromAdmin ?? false)
                    ? Colors.white
                    : Colors.red,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        constraints: BoxConstraints(maxWidth: 500),
                        child: Text(
                          widget.message.message.toString(),
                          style: TextStyle(
                              color: widget.message.fromAdmin ?? false
                                  ? Colors.black
                                  : Colors.white,
                              fontWeight: FontWeight.w500,
                              fontSize: 16),
                        ),
                      ),
                      Text(
                        getSinceTime(dateTime: widget.message.created ?? ''),
                        style: TextStyle(
                            color: widget.message.fromAdmin ?? false
                                ? Colors.black
                                : Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
