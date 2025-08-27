import 'package:api_call/model/user_model.dart';
import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  final List<User> users;
  final Function(User) onUpdateUser;
  final Function(User) onPatchUser;
  final Function(int) onDeleteUser;

  const ActionButtons({
    super.key,
    required this.users,
    required this.onUpdateUser,
    required this.onPatchUser,
    required this.onDeleteUser,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          ElevatedButton(
            onPressed: users.isNotEmpty
                ? () => onUpdateUser(users.first)
                : null,
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
            ),
            child: const Text('Update First (PUT)'),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: users.isNotEmpty ? () => onPatchUser(users.first) : null,
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
            ),
            child: const Text('Patch First (PATCH)'),
          ),
          SizedBox(height: 10),
          ElevatedButton(
            onPressed: users.isNotEmpty
                ? () => onDeleteUser(users.first.id!)
                : null,
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete First (DELETE)'),
          ),
        ],
      ),
    );
  }
}
