class PackingItem {
  PackingItem({
    required this.id,
    required this.group,
    required this.label,
    this.checked = false,
  });

  final String id;
  final String group;
  final String label;
  bool checked;

  Map<String, Object> toJson() =>
      {'id': id, 'group': group, 'label': label, 'checked': checked};

  factory PackingItem.fromJson(Map<String, dynamic> json) => PackingItem(
        id: json['id'] as String,
        group: json['group'] as String,
        label: json['label'] as String,
        checked: json['checked'] as bool? ?? false,
      );
}
