import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/app_layout.dart';
import '../../../../core/widgets/app_button.dart';
import '../cubit/journal_cubit.dart';
import '../widgets/journal_page_bar.dart';

/// Form for writing a new journal entry.
class AddJournalEntryPage extends StatefulWidget {
  const AddJournalEntryPage({super.key});

  @override
  State<AddJournalEntryPage> createState() => _AddJournalEntryPageState();
}

class _AddJournalEntryPageState extends State<AddJournalEntryPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    final entry = await context.read<JournalCubit>().addEntry(
      title: _titleController.text,
      body: _bodyController.text,
    );
    if (entry != null && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: BlocListener<JournalCubit, JournalState>(
          listenWhen: (previous, current) =>
              current.errorMessage != null &&
              previous.errorMessage != current.errorMessage,
          listener: (context, state) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.errorMessage!)));
          },
          child: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppLayout.readingMaxWidth,
                ),
                child: Column(
                  children: [
                    JournalPageBar(title: 'New Entry', onBack: context.pop),
                    Expanded(
                      child: Form(
                        key: _formKey,
                        child: ListView(
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.pageHorizontal,
                            AppSpacing.md,
                            AppSpacing.pageHorizontal,
                            AppSpacing.xxl,
                          ),
                          children: [
                            TextFormField(
                              controller: _titleController,
                              autofocus: true,
                              textInputAction: TextInputAction.next,
                              textCapitalization: TextCapitalization.sentences,
                              style: AppTextStyles.bodyLargeBold,
                              decoration: const InputDecoration(
                                hintText: 'Title',
                              ),
                              validator: (value) => (value ?? '').trim().isEmpty
                                  ? 'A journal entry needs a title.'
                                  : null,
                            ),
                            const SizedBox(height: AppSpacing.md),
                            TextFormField(
                              controller: _bodyController,
                              minLines: 8,
                              maxLines: null,
                              keyboardType: TextInputType.multiline,
                              textCapitalization: TextCapitalization.sentences,
                              style: AppTextStyles.bodyLarge,
                              decoration: const InputDecoration(
                                hintText: 'What is on your mind today?',
                                alignLabelWithHint: true,
                              ),
                              validator: (value) => (value ?? '').trim().isEmpty
                                  ? 'Write a few words before saving.'
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.pageHorizontal,
                        AppSpacing.sm,
                        AppSpacing.pageHorizontal,
                        AppSpacing.lg,
                      ),
                      child: BlocSelector<JournalCubit, JournalState, bool>(
                        selector: (state) => state.isSaving,
                        builder: (context, saving) => AppButton(
                          label: saving ? 'Saving…' : 'Save Entry',
                          onPressed: saving ? null : _save,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
