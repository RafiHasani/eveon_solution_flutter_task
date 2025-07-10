// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Banner {
  String title;
  String subTitle;
  Banner({required this.title, required this.subTitle});

  Banner copyWith({String? title, String? subTitle}) {
    return Banner(
      title: title ?? this.title,
      subTitle: subTitle ?? this.subTitle,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'title': title, 'subtitle': subTitle};
  }

  factory Banner.fromMap(Map<String, dynamic> map) {
    return Banner(
      title: map['title'] as String,
      subTitle: map['subtitle'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory Banner.fromJson(String source) =>
      Banner.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Banner(title: $title, subtitle: $subTitle)';

  @override
  bool operator ==(covariant Banner other) {
    if (identical(this, other)) return true;

    return other.title == title && other.subTitle == subTitle;
  }

  @override
  int get hashCode => title.hashCode ^ subTitle.hashCode;
}
