import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/player_repository.dart';

/// Bottom sheet form to add a player to a team.
class AddPlayerBottomSheet extends ConsumerStatefulWidget {
  const AddPlayerBottomSheet({super.key, required this.teamId});

  final String teamId;

  @override
  ConsumerState<AddPlayerBottomSheet> createState() =>
      _AddPlayerBottomSheetState();
}

class _AddPlayerBottomSheetState extends ConsumerState<AddPlayerBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _numberController = TextEditingController();
  final _positionController = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _nameController.dispose();
    _numberController.dispose();
    _positionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Add Player', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Player Name *'),
              validator: (v) =>
                  v == null || v.trim().isEmpty ? 'Name required' : null,
            ),
            TextFormField(
              controller: _numberController,
              decoration: const InputDecoration(labelText: 'Jersey Number *'),
              keyboardType: TextInputType.number,
              validator: (v) {
                final n = int.tryParse(v ?? '');
                if (n == null || n < 1 || n > 99) {
                  return 'Enter 1–99';
                }
                return null;
              },
            ),
            TextFormField(
              controller: _positionController,
              decoration: const InputDecoration(labelText: 'Position (optional)'),
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _save,
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final repo = ref.read(playerRepositoryProvider);
    final number = int.parse(_numberController.text);
    final duplicate = await repo.hasJerseyNumber(widget.teamId, number);
    if (duplicate) {
      setState(() => _error = 'Jersey number already used on this team');
      return;
    }
    await repo.create(
      teamId: widget.teamId,
      name: _nameController.text.trim(),
      jerseyNumber: number,
      position: _positionController.text.trim().isEmpty
          ? null
          : _positionController.text.trim(),
    );
    if (mounted) Navigator.pop(context);
  }
}
