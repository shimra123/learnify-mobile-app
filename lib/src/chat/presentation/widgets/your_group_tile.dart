import 'package:learnify_project03/core/common/widgets/time_text.dart';
import 'package:learnify_project03/core/extensions/context_extension.dart';
import 'package:learnify_project03/core/services/injection_container.dart';
import 'package:learnify_project03/src/chat/domain/entities/group.dart';
import 'package:learnify_project03/src/chat/presentation/cubit/chat_cubit.dart';
import 'package:learnify_project03/src/chat/presentation/views/chat_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class YourGroupTile extends StatelessWidget {
  const YourGroupTile(this.group, {super.key});

  final Group group;

  @override
  Widget build(BuildContext context) {
    final isAdmin = context.currentUser?.isAdmin ?? false;

    return ListTile(
      title: Text(group.name),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(360),
        child: CircleAvatar(
          backgroundColor: Colors.transparent,
          child: Image.network(group.groupImageUrl!),
        ),
      ),
      subtitle:
          group.lastMessage != null
              ? RichText(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                text: TextSpan(
                  text: '~ ${group.lastMessageSenderName}: ',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  children: [
                    TextSpan(
                      text: '${group.lastMessage}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              )
              : null,
      trailing:
          isAdmin
              ? IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () async {
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder:
                        (ctx) => AlertDialog(
                          title: const Text('Delete Group'),
                          content: Text(
                            'Are you sure you want to delete "${group.name}"?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx, false),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(ctx, true),
                              child: const Text('Delete'),
                            ),
                          ],
                        ),
                  );
                  if (confirm == true) {
                    context.read<ChatCubit>().deleteGroup(group.id);
                  }
                },
              )
              : (group.lastMessage != null
                  ? TimeText(
                    group.lastMessageTimestamp!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  )
                  : null),
      onTap: () {
        context.push(
          BlocProvider(
            create: (_) => sl<ChatCubit>(),
            child: ChatView(group: group),
          ),
        );
      },
    );
  }
}
