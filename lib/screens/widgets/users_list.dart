import 'package:api_call/model/user_model.dart';
import 'package:flutter/material.dart';

import '../../widgets/user_list_item.dart';

class UsersList extends StatelessWidget {
  final List<User> users;
  final bool isLoading;
  final Function(User) onUserTap;
  final Function(int) onDeleteUser;

  const UsersList({
    super.key,
    required this.users,
    required this.isLoading,
    required this.onUserTap,
    required this.onDeleteUser,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: isLoading
          ? const Center(child: CircularProgressIndicator())
          : users.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.people_outline, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('No users found', style: TextStyle(color: Colors.grey)),
                ],
              ),
            )
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return UserListItem(
                  user: user,
                  onTap: () => onUserTap(user),
                  onDelete: () => onDeleteUser(user.id!),
                );
              },
            ),
    );
  }
}
