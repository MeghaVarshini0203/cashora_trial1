/// Interactive item on the pre-withdrawal ATM safety checklist.
class AtmChecklistItem {
  const AtmChecklistItem({
    required this.id,
    required this.title,
    required this.subtitle,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String subtitle;
  final bool isCompleted;

  AtmChecklistItem copyWith({bool? isCompleted}) {
    return AtmChecklistItem(
      id: id,
      title: title,
      subtitle: subtitle,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
