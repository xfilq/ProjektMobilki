class Task {
  final int? id;
  final String title;
  final String subtitle;
  final int iconCode;     // zapisujemy IconData jako int
  final int accentColor;  // zapisujemy Color jako int
  final int finished;     // 0/1

  const Task({
    this.id,
    required this.title,
    required this.subtitle,
    required this.iconCode,
    required this.accentColor,
    this.finished = 0,
  });

  Task copyWith({
    int? id,
    String? title,
    String? subtitle,
    int? iconCode,
    int? accentColor,
    int? finished,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      iconCode: iconCode ?? this.iconCode,
      accentColor: accentColor ?? this.accentColor,
      finished: finished ?? this.finished,
    );
  }

  Map<String, Object?> toMap() => {
    'id': id,
    'title': title,
    'subtitle': subtitle,
    'icon_code': iconCode,
    'accent_color': accentColor,
    'finished': finished,
  };

  static Task fromMap(Map<String, Object?> map) => Task(
    id: map['id'] as int?,
    title: map['title'] as String,
    subtitle: map['subtitle'] as String,
    iconCode: map['icon_code'] as int,
    accentColor: map['accent_color'] as int,
    finished: map['finished'] as int,
  );
}