import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:money_wise/features/labels/data/label_repository.dart';
import 'package:money_wise/shared/domain/models/label.dart';
import 'package:rxdart/rxdart.dart';

/// Owns the global label stream. CRUD beyond create is left for the Labels feature.
@singleton
class LabelService {
  LabelService(this._repo) {
    _sub = _repo.watchAll().listen(_labels.add);
  }

  final LabelRepository _repo;
  late final StreamSubscription<List<Label>> _sub;

  final BehaviorSubject<List<Label>> _labels = BehaviorSubject.seeded([]);

  Stream<List<Label>> get labels$ => _labels.stream;

  List<Label> get current => _labels.valueOrNull ?? const [];

  Future<Label> createLabel(String name, String color, [String? icon]) async {
    final id = await _repo.create(name: name, color: color, icon: icon);
    return Label(id: id, name: name, color: color, icon: icon, createdAt: DateTime.now());
  }

  // Kept for symmetry with the architecture; the subscription lives for the
  // app's lifetime since the service is a singleton.
  void dispose() => _sub.cancel();
}
