enum MatchStatus {
  scheduled('scheduled', 0),
  live('live', 1),
  halftime('halftime', 2),
  finished('finished', 3),
  postponed('postponed', 4),
  cancelled('cancelled', 5);

  const MatchStatus(this.label, this.code);
  
  final String label;
  final int code;
  
  static MatchStatus fromCode(int code) {
    return MatchStatus.values.firstWhere(
      (status) => status.code == code,
      orElse: () => MatchStatus.scheduled,
    );
  }
  
  static MatchStatus fromString(String? label) {
    if (label == null) return MatchStatus.scheduled;
    return MatchStatus.values.firstWhere(
      (status) => status.label == label.toLowerCase(),
      orElse: () => MatchStatus.scheduled,
    );
  }
}

