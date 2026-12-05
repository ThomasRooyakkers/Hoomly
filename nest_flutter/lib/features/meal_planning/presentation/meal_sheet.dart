import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:nest_client/nest_client.dart';
import 'package:nest_shared/nest_shared.dart';

import '../../../core/backend/error_messages.dart';
import '../../../core/backend/server_health_repository.dart';
import '../../../core/server/server_compatibility.dart';
import '../../../l10n/app_localizations.dart';
import '../../calendar/presentation/add_to_calendar.dart';
import '../../recipes/presentation/recipe_providers.dart';
import '../../recipes/presentation/recipe_screen.dart';
import '../../tasks/domain/task_logic.dart';
import '../../tasks/presentation/task_providers.dart';
import '../data/meal_plan_repository.dart';
import '../domain/meal_plan_logic.dart';
import 'meal_plan_style.dart';

/// Bottom sheet to plan a meal for [slot] on [day], or to change, move or
/// remove [entry]. One box: typing suggests recipes from the library;
/// picking one plans that recipe, otherwise the text is the meal.
Future<void> showMealSheet(
  BuildContext context, {
  required int householdId,
  required DateTime day,
  required MealSlot slot,
  MealPlanEntry? entry,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  useRootNavigator: true,
  backgroundColor: NestColors.of(context).surface,
  builder: (context) => _MealSheet(
    householdId: householdId,
    day: day,
    slot: slot,
    entry: entry,
  ),
);

class _MealSheet extends ConsumerStatefulWidget {
  const _MealSheet({
    required this.householdId,
    required this.day,
    required this.slot,
    this.entry,
  });

  final int householdId;
  final DateTime day;
  final MealSlot slot;
  final MealPlanEntry? entry;

  @override
  ConsumerState<_MealSheet> createState() => _MealSheetState();
}

class _MealSheetState extends ConsumerState<_MealSheet> {
  late final _text = TextEditingController(
    text: widget.entry?.recipeId == null ? widget.entry?.freeText : null,
  );
  late final _note = TextEditingController(text: widget.entry?.prepAheadNote);
  late DateTime _day = widget.day;
  late int? _recipeId = widget.entry?.recipeId;
  late int? _servings = widget.entry?.servings;
  var _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _text.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _text.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickDay() async {
    final today = localDay(ref.read(clockProvider)());
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(_day.year, _day.month, _day.day),
      firstDate: DateTime(today.year - 1),
      lastDate: DateTime(today.year + 2),
    );
    if (picked != null) {
      setState(
        () => _day = DateTime.utc(picked.year, picked.month, picked.day),
      );
    }
  }

  /// Saves the meal: [recipe] when the meal is a recipe, else the text.
  Future<void> _save(Recipe? recipe) async {
    final l10n = AppLocalizations.of(context);
    final entry = widget.entry;
    // Servings equal to the recipe's follow the recipe when it changes.
    final servings = recipe != null && _servings != recipe.servings
        ? _servings
        : null;
    final fields = (
      date: _day,
      recipeId: recipe?.id,
      freeText: recipe?.title ?? _text.text.trim(),
      servings: servings,
      prepAheadNote: _note.text.trim(),
    );
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref
          .read(mealPlanRepositoryProvider)
          .save(
            widget.householdId,
            entry == null
                ? MealPlanEntry(
                    householdId: widget.householdId,
                    date: fields.date,
                    slot: widget.slot,
                    recipeId: fields.recipeId,
                    freeText: fields.freeText,
                    servings: fields.servings,
                    prepAheadNote: fields.prepAheadNote,
                  )
                : entry.copyWith(
                    date: fields.date,
                    recipeId: fields.recipeId,
                    freeText: fields.freeText,
                    servings: fields.servings,
                    prepAheadNote: fields.prepAheadNote,
                  ),
          );
      if (mounted) Navigator.pop(context);
    } on Exception catch (e) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = errorMessage(l10n, e);
        });
      }
    }
  }

  /// Asks for a day and swaps the planned meal with that day's meal (or
  /// moves it there when nothing is planned).
  Future<void> _swap() async {
    final l10n = AppLocalizations.of(context);
    final entry = widget.entry!;
    final today = localDay(ref.read(clockProvider)());
    final picked = await showDatePicker(
      context: context,
      helpText: l10n.mealSwapPick,
      initialDate: DateTime(
        entry.date.year,
        entry.date.month,
        entry.date.day + 1,
      ),
      firstDate: DateTime(today.year - 1),
      lastDate: DateTime(today.year + 2),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref
          .read(mealPlanRepositoryProvider)
          .swap(
            widget.householdId,
            entry,
            DateTime.utc(picked.year, picked.month, picked.day),
            serverHasSwap: ref.read(serverSupportsProvider(mealSwapApiVersion)),
          );
      if (mounted) Navigator.pop(context);
    } on Exception catch (e) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = errorMessage(l10n, e);
        });
      }
    }
  }

  Future<void> _remove() async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await ref
          .read(mealPlanRepositoryProvider)
          .remove(widget.householdId, widget.entry!);
      if (mounted) Navigator.pop(context);
    } on Exception catch (e) {
      if (mounted) {
        setState(() {
          _saving = false;
          _error = errorMessage(l10n, e);
        });
      }
    }
  }

  /// Opens the phone's new-event screen for this meal: the meal's day at the
  /// usual time of its slot, one hour, with the prep-ahead note.
  Future<void> _addToCalendar(AppLocalizations l10n, Recipe? recipe) {
    final entry = widget.entry!;
    final hour = switch (entry.slot) {
      MealSlot.breakfast => 8.0,
      MealSlot.lunch => 12.5,
      MealSlot.dinner => 18.0,
    };
    final start = DateTime(
      entry.date.year,
      entry.date.month,
      entry.date.day,
      hour.floor(),
      ((hour - hour.floor()) * 60).round(),
    );
    final note = _note.text.trim();
    return addToCalendar(
      context,
      ref,
      title: l10n.calendarMealEventTitle(
        slotLabel(l10n, entry.slot),
        mealTitle(entry, recipe),
      ),
      start: start,
      end: start.add(const Duration(hours: 1)),
      description: note.isEmpty ? null : note,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = NestColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final recipesOn = ref.watch(recipesAvailableProvider);
    final recipes = recipesOn
        ? ref.watch(recipesProvider(widget.householdId)).value ??
              const <Recipe>[]
        : const <Recipe>[];
    // A picked recipe, else the typed text is the meal.
    final recipe = recipes.where((r) => r.id == _recipeId).firstOrNull;
    final suggestions = recipe == null
        ? mealRecipeSuggestions(recipes, _text.text)
        : const <Recipe>[];
    final canSave =
        !_saving && (recipe != null || _text.text.trim().isNotEmpty);

    Widget section(String label) => Padding(
      padding: const EdgeInsets.only(top: NestSpacing.gap, bottom: 8),
      child: Text(label, style: textTheme.labelMedium),
    );

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          NestSpacing.screen,
          0,
          NestSpacing.screen,
          NestSpacing.screen + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              '${slotLabel(l10n, widget.slot)} · ${fullDayLabel(context, _day)}',
              style: textTheme.titleLarge,
            ),
            const SizedBox(height: NestSpacing.gap),
            if (recipe != null) ...[
              Text(l10n.mealFromRecipe, style: textTheme.labelMedium),
              const SizedBox(height: 8),
              _PickedRecipe(
                recipe: recipe,
                onClear: () => setState(() {
                  // Back to plain text, ready to edit.
                  _text.text = recipe.title;
                  _recipeId = null;
                  _servings = null;
                }),
              ),
              section(l10n.mealServingsLabel),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: ServingsStepper(
                  servings: _servings ?? recipe.servings,
                  onChanged: (value) => setState(() => _servings = value),
                ),
              ),
            ] else ...[
              TextField(
                controller: _text,
                autofocus: widget.entry == null,
                maxLength: 120,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: l10n.mealTextLabel,
                  hintText: recipesOn ? l10n.mealTextHint : null,
                  counterText: '',
                ),
              ),
              if (suggestions.isNotEmpty) ...[
                section(l10n.mealRecipeSuggestions),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: colors.border),
                    borderRadius: BorderRadius.circular(NestRadii.tile),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      for (final (index, r) in suggestions.indexed) ...[
                        if (index > 0) const Divider(height: 1),
                        _RecipeOption(
                          recipe: r,
                          onTap: () => setState(() {
                            _recipeId = r.id;
                            _servings = r.servings;
                          }),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ],
            section(l10n.mealDayLabel),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: ActionChip(
                avatar: const Icon(LucideIcons.calendar, size: 18),
                label: Text(fullDayLabel(context, _day)),
                onPressed: _pickDay,
              ),
            ),
            section(l10n.mealPrepAheadLabel),
            TextField(
              controller: _note,
              maxLength: 500,
              minLines: 1,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                hintText: l10n.mealPrepAheadHint,
                counterText: '',
              ),
            ),
            if (_error case final error?) ...[
              const SizedBox(height: NestSpacing.gapSmall),
              NestNotice(error, tone: NestNoticeTone.warning),
            ],
            const SizedBox(height: NestSpacing.screen),
            FilledButton(
              onPressed: canSave ? () => _save(recipe) : null,
              child: Text(l10n.saveButton),
            ),
            if (widget.entry != null) ...[
              const SizedBox(height: 8),
              TextButton.icon(
                icon: const Icon(LucideIcons.calendarPlus, size: 18),
                label: Text(l10n.calendarAddToCalendar),
                onPressed: _saving ? null : () => _addToCalendar(l10n, recipe),
              ),
              TextButton.icon(
                icon: const Icon(LucideIcons.arrowLeftRight, size: 18),
                label: Text(l10n.mealSwap),
                onPressed: _saving ? null : _swap,
              ),
              TextButton.icon(
                icon: const Icon(LucideIcons.trash2, size: 18),
                style: TextButton.styleFrom(foregroundColor: colors.warningInk),
                label: Text(l10n.mealRemove),
                onPressed: _saving ? null : _remove,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A recipe suggested for the typed text; tapping it plans that recipe.
class _RecipeOption extends StatelessWidget {
  const _RecipeOption({required this.recipe, required this.onTap});

  final Recipe recipe;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = NestColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Semantics(
      button: true,
      child: Material(
        color: colors.surface,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                children: [
                  Icon(LucideIcons.bookOpen, size: 18, color: colors.inkMuted),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(recipe.title, style: textTheme.bodyLarge),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The recipe picked for the meal, with a button that turns it back into
/// plain text.
class _PickedRecipe extends StatelessWidget {
  const _PickedRecipe({required this.recipe, required this.onClear});

  final Recipe recipe;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = NestColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Container(
      constraints: const BoxConstraints(minHeight: 52),
      padding: const EdgeInsetsDirectional.only(start: 14, end: 4),
      decoration: BoxDecoration(
        color: colors.accentTint,
        borderRadius: BorderRadius.circular(NestRadii.tile),
      ),
      child: Row(
        children: [
          Icon(LucideIcons.bookOpen, size: 20, color: colors.accentDark),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              recipe.title,
              style: textTheme.bodyLarge?.copyWith(color: colors.accentDark),
            ),
          ),
          IconButton(
            tooltip: l10n.mealClearRecipe,
            icon: Icon(LucideIcons.x, color: colors.accentDark),
            onPressed: onClear,
          ),
        ],
      ),
    );
  }
}
