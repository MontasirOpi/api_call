import 'package:api_call/model/user_model.dart';
import 'package:api_call/widgets/user_list_item.dart';
import 'package:flutter/material.dart';
import '../services/api_service.dart';

class ApiExampleScreen extends StatefulWidget {
  const ApiExampleScreen({super.key});

  @override
  State<ApiExampleScreen> createState() => _ApiExampleScreenState();
}

class _ApiExampleScreenState extends State<ApiExampleScreen> {
  List<User> users = [];
  bool isLoading = false;
  String result = '';
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fetchUsers();
  }

  Future<void> _fetchUsers() async {
    setState(() {
      isLoading = true;
      result = '';
    });

    try {
      final fetchedUsers = await ApiService.getUsers();
      setState(() => users = fetchedUsers);
    } catch (e) {
      _showResult('Error fetching users: $e', isError: true);
    }

    setState(() => isLoading = false);
  }

  void _showResult(String message, {bool isError = false}) {
    setState(() => result = message);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
  }

  Future<void> _createUser() async {
    if (_nameController.text.isEmpty || _emailController.text.isEmpty) {
      _showResult('Please enter name and email', isError: true);
      return;
    }

    final newUser = User(
      name: _nameController.text,
      email: _emailController.text,
      username: _nameController.text.toLowerCase().replaceAll(' ', ''),
    );

    try {
      final createdUser = await ApiService.createUser(newUser);
      _showResult('Created user: ${createdUser.name}');
      _nameController.clear();
      _emailController.clear();
      _fetchUsers();
    } catch (e) {
      _showResult('Error creating user: $e', isError: true);
    }
  }

  Future<void> _updateUser(User user) async {
    final updatedUser = user.copyWith(name: '${user.name} (Updated)');

    try {
      final resultUser = await ApiService.updateUser(user.id!, updatedUser);
      _showResult('Updated user: ${resultUser.name}');
      _fetchUsers();
    } catch (e) {
      _showResult('Error updating user: $e', isError: true);
    }
  }

  Future<void> _patchUser(User user) async {
    try {
      final resultUser = await ApiService.patchUser(user.id!, {
        'name': '${user.name} (Patched)',
        'email': 'patched_${user.email}',
      });
      _showResult('Patched user: ${resultUser.name}');
      _fetchUsers();
    } catch (e) {
      _showResult('Error patching user: $e', isError: true);
    }
  }

  Future<void> _deleteUser(int id) async {
    try {
      await ApiService.deleteUser(id);
      _showResult('User deleted successfully');
      _fetchUsers();
    } catch (e) {
      _showResult('Error deleting user: $e', isError: true);
    }
  }

  void _showUserDialog(User user) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(user.name),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Email: ${user.email}'),
            if (user.username != null) Text('Username: ${user.username}'),
            if (user.phone != null) Text('Phone: ${user.phone}'),
            if (user.website != null) Text('Website: ${user.website}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HTTP Methods Demo'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _fetchUsers),
        ],
      ),
      body: Column(
        children: [
          // Create User Form
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _createUser,
                  child: const Text('Create User (POST)'),
                ),
              ],
            ),
          ),

          // Action Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: [
                ElevatedButton(
                  onPressed: users.isNotEmpty
                      ? () => _updateUser(users.first)
                      : null,
                  child: const Text('Update First (PUT)'),
                ),
                ElevatedButton(
                  onPressed: users.isNotEmpty
                      ? () => _patchUser(users.first)
                      : null,
                  child: const Text('Patch First (PATCH)'),
                ),
                ElevatedButton(
                  onPressed: users.isNotEmpty
                      ? () => _deleteUser(users.first.id!)
                      : null,
                  child: const Text('Delete First (DELETE)'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Result Message
          if (result.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                result,
                style: TextStyle(
                  color: result.contains('Error') ? Colors.red : Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

          const SizedBox(height: 16),

          // Users List
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : users.isEmpty
                ? const Center(child: Text('No users found'))
                : ListView.builder(
                    itemCount: users.length,
                    itemBuilder: (context, index) {
                      final user = users[index];
                      return UserListItem(
                        user: user,
                        onTap: () => _showUserDialog(user),
                        onDelete: () => _deleteUser(user.id!),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }
}
