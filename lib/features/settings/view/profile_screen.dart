import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_flutter_app/bloc/auth/auth_bloc.dart';
import 'package:my_flutter_app/i18n/strings.g.dart';
import 'package:my_flutter_app/locator/di.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _authBloc = getIt<AuthBloc>();
  final _displayNameController = TextEditingController();
  bool _isEditing = false;

  @override
  void dispose() {
    _displayNameController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    // Initialize controller with current display name
    final currentState = _authBloc.state;
    if (currentState is Authenticated) {
      _displayNameController.text = currentState.displayName ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = TranslationProvider.of(context).translations;

    return BlocConsumer<AuthBloc, AuthState>(
      bloc: _authBloc,
      listener: (context, state) {
        if (state is Authenticated) {
          // Update controller when profile is updated
          final newDisplayName = state.displayName ?? '';
          // Always update controller if value changed (even if editing)
          if (_displayNameController.text != newDisplayName) {
            _displayNameController.text = newDisplayName;
          }
        } else if (state is AuthError) {
          // Show error and re-enable editing
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
          if (!_isEditing) {
            setState(() {
              _isEditing = true;
            });
          }
        }
      },
      builder: (context, state) {
        if (state is Authenticated) {
          return Scaffold(
            appBar: AppBar(
              title: Text(t.profile),
              actions: [
                if (!_isEditing)
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {
                      setState(() {
                        _isEditing = true;
                      });
                    },
                  ),
              ],
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  Center(
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      backgroundImage: state.photoUrl != null
                          ? NetworkImage(state.photoUrl!)
                          : null,
                      child: state.photoUrl == null
                          ? Text(
                              (state.displayName ?? state.email)
                                  .substring(0, 1)
                                  .toUpperCase(),
                              style: const TextStyle(fontSize: 32),
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    t.email,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    state.email,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    t.display_name,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  const SizedBox(height: 8),
                  _isEditing
                      ? TextField(
                          controller: _displayNameController,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        )
                      : Text(
                          state.displayName?.isNotEmpty == true 
                              ? state.displayName! 
                              : '',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                  const SizedBox(height: 30),
                  if (_isEditing)
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          // Hide button immediately and exit editing mode
                          setState(() {
                            _isEditing = false;
                          });
                          
                          // Update profile
                          _authBloc.add(
                            UpdateProfileRequested(
                              displayName: _displayNameController.text.trim(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(t.update_profile),
                      ),
                    ),
                  if (_isEditing) const SizedBox(height: 10),
                  if (_isEditing)
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            _isEditing = false;
                            _displayNameController.text = state.displayName ?? '';
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(t.cancel),
                      ),
                    ),
                ],
              ),
            ),
          );
        }
        return Scaffold(
          appBar: AppBar(
            title: Text(t.profile),
          ),
          body: const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }
}
