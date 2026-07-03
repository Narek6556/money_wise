import 'package:freezed_annotation/freezed_annotation.dart';

part 'label.freezed.dart';

@freezed
abstract class Label with _$Label {
  const factory Label({
    required int id,
    required String name,
    required String color,
    String? icon,
    required DateTime createdAt,
  }) = _Label;
}
