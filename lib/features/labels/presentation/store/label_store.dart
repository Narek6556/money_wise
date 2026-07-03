import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';
import 'package:money_wise/features/labels/domain/label_service.dart';
import 'package:money_wise/shared/domain/models/label.dart';

part 'label_store.g.dart';

@injectable
// ignore: library_private_types_in_public_api
class LabelStore = _LabelStore with _$LabelStore;

abstract class _LabelStore with Store {
  _LabelStore(this._service) {
    _sub = _service.labels$.listen(_onLabels);
  }

  final LabelService _service;
  late final StreamSubscription<List<Label>> _sub;

  @readonly
  ObservableList<Label> _labels = ObservableList();

  @action
  void _onLabels(List<Label> list) => _labels = ObservableList.of(list);

  void dispose() => _sub.cancel();
}
