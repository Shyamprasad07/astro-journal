import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../cubit/goals_cubit.dart';

/// Opens the create-goal form in a bottom sheet.
Future<void> showCreateGoalSheet(BuildContext context) {
  final cubit = context.read<GoalsCubit>();
  return showAppSheet<void>(
    context: context,
    title: 'Create Your Goal',
    child: BlocProvider.value(value: cubit, child: const _CreateGoalForm()),
  );
}

class _CreateGoalForm extends StatefulWidget {
  const _CreateGoalForm();

  @override
  State<_CreateGoalForm> createState() => _CreateGoalFormState();
}

class _CreateGoalFormState extends State<_CreateGoalForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final saved = await context.read<GoalsCubit>().addGoal(
      title: _titleController.text,
      note: _noteController.text,
    );
    if (saved && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<GoalsCubit, GoalsState>(
      listenWhen: (previous, current) =>
          current.errorMessage != null &&
          previous.errorMessage != current.errorMessage,
      listener: (context, state) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(state.errorMessage!)));
      },
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Let your intentions guide your journey.',
              style: AppTextStyles.body,
            ),
            const SizedBox(height: AppSpacing.lg),
            TextFormField(
              controller: _titleController,
              autofocus: true,
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.sentences,
              style: AppTextStyles.bodyLarge,
              decoration: const InputDecoration(hintText: 'Name your goal'),
              validator: (value) => (value ?? '').trim().isEmpty
                  ? 'Give your goal a name.'
                  : null,
              onFieldSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _noteController,
              textInputAction: TextInputAction.done,
              textCapitalization: TextCapitalization.sentences,
              maxLines: 2,
              style: AppTextStyles.bodyLarge,
              decoration: const InputDecoration(
                hintText: 'Why does it matter? (optional)',
              ),
              onFieldSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: AppSpacing.xl),
            BlocSelector<GoalsCubit, GoalsState, bool>(
              selector: (state) => state.isSaving,
              builder: (context, saving) => AppButton(
                label: saving ? 'Saving…' : 'Save Goal',
                onPressed: saving ? null : _submit,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
