import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../data/flashcard_data.dart';
import '../models/flashcard.dart';
import '../widgets/responsive_body.dart';

/// Interactive flip flashcards for ATM Safety, Fraud Awareness, PIN Protection,
/// and Emergency response with Next, Previous, Shuffle and progress tracking.
class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen>
    with SingleTickerProviderStateMixin {
  FlashcardCategory? _selectedCategory;
  late List<SafetyFlashcard> _deck;
  int _index = 0;
  bool _isFlipped = false;
  final Set<String> _reviewedIds = <String>{};

  late final AnimationController _flipController;
  late final Animation<double> _flipAnimation;

  @override
  void initState() {
    super.initState();
    _deck = List<SafetyFlashcard>.from(FlashcardData.cards);
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
    _flipAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _flipController, curve: Curves.easeInOutCubic),
    );
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  void _applyCategory(FlashcardCategory? category) {
    setState(() {
      _selectedCategory = category;
      _deck = category == null
          ? List<SafetyFlashcard>.from(FlashcardData.cards)
          : FlashcardData.cards.where((c) => c.category == category).toList();
      _index = 0;
      _resetFlip();
    });
  }

  void _resetFlip() {
    _isFlipped = false;
    _flipController.value = 0;
  }

  void _flipCard() {
    final current = _deck[_index];
    setState(() {
      _isFlipped = !_isFlipped;
      if (_isFlipped) {
        _reviewedIds.add(current.id);
        _flipController.forward();
      } else {
        _flipController.reverse();
      }
    });
  }

  void _next() {
    if (_index >= _deck.length - 1) return;
    setState(() {
      _index++;
      _resetFlip();
    });
  }

  void _previous() {
    if (_index <= 0) return;
    setState(() {
      _index--;
      _resetFlip();
    });
  }

  void _shuffle() {
    setState(() {
      _deck = List<SafetyFlashcard>.from(_deck)..shuffle(Random());
      _index = 0;
      _resetFlip();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Flashcards shuffled')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final card = _deck[_index];
    final reviewedInDeck =
        _deck.where((c) => _reviewedIds.contains(c.id)).length;
    final progress = _deck.isEmpty ? 0.0 : (_index + 1) / _deck.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Flashcards'),
        actions: [
          IconButton(
            tooltip: 'Shuffle deck',
            onPressed: _shuffle,
            icon: const Icon(Icons.shuffle_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveBody(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category filter chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: const Text('All'),
                          selected: _selectedCategory == null,
                          onSelected: (_) => _applyCategory(null),
                        ),
                      ),
                      ...FlashcardCategory.values.map(
                        (cat) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(cat.label),
                            selected: _selectedCategory == cat,
                            onSelected: (_) => _applyCategory(
                              _selectedCategory == cat ? null : cat,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Progress indicator
                Row(
                  children: [
                    Text(
                      'Card ${_index + 1} of ${_deck.length}',
                      style: textTheme.labelLarge?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Reviewed: $reviewedInDeck/${_deck.length}',
                      style: textTheme.labelLarge?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    backgroundColor: colorScheme.primaryContainer,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      colorScheme.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 22),

                // 3D flipping card
                GestureDetector(
                  key: const ValueKey<String>('flashcard-flip-area'),
                  onTap: _flipCard,
                  child: AnimatedBuilder(
                    animation: _flipAnimation,
                    builder: (context, _) {
                      final angle = _flipAnimation.value * pi;
                      final showBack = angle >= pi / 2;
                      return Transform(
                        alignment: Alignment.center,
                        transform: Matrix4.identity()
                          ..setEntry(3, 2, 0.0012)
                          ..rotateY(angle),
                        child: showBack
                            ? Transform(
                                alignment: Alignment.center,
                                transform: Matrix4.identity()..rotateY(pi),
                                child: _FlashcardFace(
                                  card: card,
                                  isBack: true,
                                ),
                              )
                            : _FlashcardFace(
                                card: card,
                                isBack: false,
                              ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                Center(
                  child: Text(
                    'Tap the card to flip',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: 22),

                // Controls: Previous / Flip / Next
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _index > 0 ? _previous : null,
                        icon: const Icon(Icons.arrow_back_rounded, size: 18),
                        label: const Text('Previous'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _index < _deck.length - 1 ? _next : null,
                        icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                        label: const Text('Next'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: TextButton.icon(
                    onPressed: _shuffle,
                    icon: const Icon(Icons.shuffle_rounded, size: 18),
                    label: const Text('Shuffle'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FlashcardFace extends StatelessWidget {
  const _FlashcardFace({
    required this.card,
    required this.isBack,
  });

  final SafetyFlashcard card;
  final bool isBack;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 240),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isBack ? colorScheme.primaryContainer : colorScheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isBack
              ? colorScheme.primary.withValues(alpha: 0.35)
              : colorScheme.outline,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isBack
                  ? colorScheme.surface
                  : colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  card.category.icon,
                  size: 14,
                  color: colorScheme.primary,
                ),
                const SizedBox(width: 6),
                Text(
                  '${card.category.label.toUpperCase()} • ${isBack ? 'ANSWER' : 'QUESTION'}',
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppConstants.sectionSpacing),
          Text(
            isBack ? card.back : card.front,
            textAlign: TextAlign.center,
            style: textTheme.titleMedium?.copyWith(
              fontWeight: isBack ? FontWeight.w600 : FontWeight.w700,
              color: isBack
                  ? colorScheme.onPrimaryContainer
                  : colorScheme.onSurface,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}
