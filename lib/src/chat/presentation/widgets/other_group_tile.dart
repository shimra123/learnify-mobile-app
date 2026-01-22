import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learnify_project03/core/extensions/context_extension.dart';
import 'package:learnify_project03/core/res/colours.dart';
import 'package:learnify_project03/core/services/injection_container.dart';
import 'package:learnify_project03/src/chat/domain/entities/group.dart';
import 'package:learnify_project03/src/chat/presentation/cubit/chat_cubit.dart';

class OtherGroupTile extends StatelessWidget {
  const OtherGroupTile(this.group, {super.key});

  final Group group;

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text('Delete Group'),
            content: const Text('Are you sure you want to delete this group?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  context.read<ChatCubit>().deleteGroup(group.id);
                },
                child: const Text(
                  'Delete',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
    );
  }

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
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colours.primaryColour,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              context.read<ChatCubit>().joinGroup(
                groupId: group.id,
                userId: context.currentUser!.uid,
              );
            },
            child: const Text('Join'),
          ),
          if (isAdmin)
            IconButton(
              icon: const Icon(
                Icons.delete,
                color: Color.fromARGB(255, 64, 63, 63),
              ),
              onPressed: () => _confirmDelete(context),
            ),
        ],
      ),
    );
  }
}
