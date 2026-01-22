import 'package:learnify_project03/core/common/app/providers/user_provider.dart';
import 'package:learnify_project03/core/res/media_res.dart';
import 'package:learnify_project03/src/home/presentation/widgets/notification_bell.dart';
import 'package:flutter/material.dart';
//import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('My Classes', style: TextStyle(fontSize: 30)),
      centerTitle: false,

      actions: [
        // IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
        const NotificationBell(),
        Consumer<UserProvider>(
          builder: (_, provider, __) {
            return Padding(
              padding: const EdgeInsets.only(right: 16),
              child: CircleAvatar(
                radius: 24,
                backgroundImage:
                    provider.user!.profilePic != null
                        ? NetworkImage(provider.user!.profilePic!)
                        : const AssetImage(MediaRes.user) as ImageProvider,
              ),
            );
          },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
