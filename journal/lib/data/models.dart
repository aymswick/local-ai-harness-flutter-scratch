/// Data models for the journal site.
///
/// The .md files are the source of truth; the LLM reads them and creates
/// .dart content files that encode that data. These models are the schema.

library;

/// A work session with its metadata.
class Session {
  final String id;
  final DateTime start;
  final DateTime? end;
  final String? notes;
  final List<String> decisions;
  final List<String> openQuestions;

  const Session({
    required this.id,
    required this.start,
    this.end,
    this.notes,
    this.decisions = const [],
    this.openQuestions = const [],
  });

  /// Duration in minutes, or null if still active.
  int? get durationMinutes {
    if (end == null) return null;
    return end!.difference(start).inMinutes;
  }

  /// Formatted duration string.
  String get durationLabel {
    final mins = durationMinutes;
    if (mins == null) return 'active';
    if (mins < 60) return '${mins}m';
    final hours = mins ~/ 60;
    final remaining = mins % 60;
    if (remaining == 0) return '${hours}h';
    return '${hours}h ${remaining}m';
  }

  /// Formatted date string (e.g., "Dec 13, 2026").
  String get dateLabel {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[start.month - 1]} ${start.day}, ${start.year}';
  }
}

/// A project state snapshot (what's currently happening).
class ProjectState {
  final String currentPhase;
  final String currentFocus;
  final List<String> activeWorkstreams;
  final String? nextAction;
  final String? nextActionDetail;
  final DateTime lastUpdate;

  const ProjectState({
    required this.currentPhase,
    required this.currentFocus,
    required this.activeWorkstreams,
    this.nextAction,
    this.nextActionDetail,
    required this.lastUpdate,
  });
}