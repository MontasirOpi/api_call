import 'package:api_call/model/user_model.dart';
import 'package:flutter/material.dart';

import '../services/api_service.dart';
import 'widgets/user_form.dart';
import 'widgets/action_buttons.dart';
import 'widgets/result_display.dart';
import 'widgets/users_list.dart';
import 'user_dialog.dart';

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
      builder: (context) => UserDialog(user: user),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HTTP Methods Demo'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _fetchUsers,
            tooltip: 'Refresh users',
          ),
        ],
      ),
      body: Column(
        children: [
          UserForm(
            nameController: _nameController,
            emailController: _emailController,
            onCreateUser: _createUser,
          ),

          ActionButtons(
            users: users,
            onUpdateUser: _updateUser,
            onPatchUser: _patchUser,
            onDeleteUser: _deleteUser,
          ),

          ResultDisplay(result: result),

          UsersList(
            users: users,
            isLoading: isLoading,
            onUserTap: _showUserDialog,
            onDeleteUser: _deleteUser,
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
