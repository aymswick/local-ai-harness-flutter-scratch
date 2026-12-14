/// Content data encoded from .md files.
///
/// The LLM reads the .md source and creates this file.
/// Eventually the .md files become "barely relevant" and this is the source.

library;

import 'models.dart';

/// All sessions, encoded from SESSIONS.md.
final List<Session> sessions = [
  Session(
    id: '2026-12-13',
    start: DateTime.utc(2026, 12, 13, 17, 0),
    end: DateTime.utc(2026, 12, 13, 18, 0),
    notes: 'Vision/roadmap capture, journal architecture discussion, timing layer requirements',
    decisions: [
      'Journal is for this project only (not genericized yet)',
      'Journal creation must be human-in-the-loop process',
      '"Dead timer" / Trello aging concept for timing MVP',
      'Shareable links deferred (compromise for now)',
      'Mobile delivery: needs to reach phone without new computer→android workflow',
    ],
    openQuestions: [
      'What\'s the simplest way to get the journal artifact to the phone?',
      'How do we track "days since last entry" to create decay visual?',
      'What\'s the minimum viable "reminder" that doesn\'t demand immediate work?',
    ],
  ),
];

/// Current project state, encoded from workspace context.
final ProjectState currentState = ProjectState(
  currentPhase: 'P0: Workspace freeze',
  currentFocus: 'Tooling: Jaspr site scaffolding',
  activeWorkstreams: [
    'Journal site',
    'Timing layer',
    'Mobile delivery',
  ],
  nextAction: 'Next: build journal page structure',
  nextActionDetail: 'Jaspr framework won\'t compile for web (build_web_compilers incompatible with Dart 3.12.2). May need to use server-side rendering only.',
  lastUpdate: DateTime.utc(2026, 12, 13, 18, 0),
);

/// Stats derived from sessions.
class Stats {
  final int totalSessions;
  final int totalDecisions;
  final int totalQuestions;
  final DateTime? lastActivity;

  const Stats({
    required this.totalSessions,
    required this.totalDecisions,
    required this.totalQuestions,
    this.lastActivity,
  });
}

/// Compute stats from sessions.
Stats computeStats() {
  if (sessions.isEmpty) {
    return const Stats(totalSessions: 0, totalDecisions: 0, totalQuestions: 0);
  }
  return Stats(
    totalSessions: sessions.length,
    totalDecisions: sessions.fold(0, (sum, s) => sum + s.decisions.length),
    totalQuestions: sessions.fold(0, (sum, s) => sum + s.openQuestions.length),
    lastActivity: sessions.last.end ?? sessions.last.start,
  );
}