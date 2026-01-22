import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LeaderboardUser {
  final String name;
  final int points;
  final String photoUrl;

  LeaderboardUser({
    required this.name,
    required this.points,
    required this.photoUrl,
  });

  factory LeaderboardUser.fromMap(Map<String, dynamic> data) {
    return LeaderboardUser(
      name: data['fullName'] ?? 'Unnamed',
      points: ((data['points'] ?? 0) as num).toInt(),
      photoUrl: data['profilePic'] ?? '',
    );
  }
}

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});
  //----------------------------
  Future<List<LeaderboardUser>> fetchUsers() async {
    try {
      final querySnapshot =
          await FirebaseFirestore.instance
              .collection('users')
              .orderBy('points', descending: true)
              .get();

      print('DEBUG: Docs count = ${querySnapshot.docs.length}');
      for (var doc in querySnapshot.docs) {
        print('DEBUG USER: ${doc.data()}');
      }

      return querySnapshot.docs
          .where((doc) => doc.data()['points'] != null)
          .map((doc) => LeaderboardUser.fromMap(doc.data()))
          .toList();
    } catch (e) {
      print('ERROR fetching users: $e');
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(''), centerTitle: true),
      body: FutureBuilder<List<LeaderboardUser>>(
        future: fetchUsers(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final users = snapshot.data ?? [];

          if (users.isEmpty) {
            return const Center(
              child: Text("Leaderboard will show once users have scores."),
            );
          }

          final topUsers = users.take(3).toList();
          final otherUsers = users.length > 3 ? users.sublist(3) : [];

          return Column(
            children: [
              const SizedBox(height: 16),
              Text(
                "Leader Board",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (topUsers.length > 1)
                    _TopUserCard(user: topUsers[1], rank: 2),
                  if (topUsers.isNotEmpty)
                    _TopUserCard(user: topUsers[0], rank: 1, isWinner: true),
                  if (topUsers.length > 2)
                    _TopUserCard(user: topUsers[2], rank: 3),
                ],
              ),
              const SizedBox(height: 20),
              const Divider(),
              Expanded(
                child: ListView.builder(
                  itemCount: otherUsers.length,
                  itemBuilder: (context, index) {
                    final user = otherUsers[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundImage:
                                user.photoUrl.isNotEmpty
                                    ? NetworkImage(user.photoUrl)
                                    : const AssetImage(
                                          "assets/default_avatar.png",
                                        )
                                        as ImageProvider,
                            onBackgroundImageError: (_, __) {},
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              user.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Text(
                            "${user.points}P",
                            style: const TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _TopUserCard extends StatelessWidget {
  final LeaderboardUser user;
  final int rank;
  final bool isWinner;

  const _TopUserCard({
    required this.user,
    required this.rank,
    this.isWinner = false,
  });

  @override
  Widget build(BuildContext context) {
    IconData? rankIcon;
    Color iconColor = Colors.amber;

    if (rank == 1) {
      rankIcon = Icons.emoji_events;
      iconColor = Colors.amber;
    } else if (rank == 2) {
      rankIcon = Icons.emoji_events;
      iconColor = Colors.grey;
    } else if (rank == 3) {
      rankIcon = Icons.emoji_events;
      iconColor = Colors.brown;
    }

    return Column(
      children: [
        if (rankIcon != null) Icon(rankIcon, size: 30, color: iconColor),
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.grey[300], // ✅ Gray background around avatar
            shape: BoxShape.circle,
          ),
          child: CircleAvatar(
            radius: 36,
            backgroundColor: Colors.white,
            backgroundImage:
                user.photoUrl.isNotEmpty
                    ? NetworkImage(user.photoUrl)
                    : const AssetImage("assets/default_avatar.png")
                        as ImageProvider,
            onBackgroundImageError: (_, __) {},
          ),
        ),
        const SizedBox(height: 8),
        Text(
          user.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(
          "${user.points} points",
          style: const TextStyle(color: Colors.red, fontSize: 14),
        ),
      ],
    );
  }
}
