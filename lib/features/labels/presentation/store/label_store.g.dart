// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'label_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$LabelStore on _LabelStore, Store {
  late final _$_labelsAtom = Atom(
    name: '_LabelStore._labels',
    context: context,
  );

  ObservableList<Label> get labels {
    _$_labelsAtom.reportRead();
    return super._labels;
  }

  @override
  ObservableList<Label> get _labels => labels;

  @override
  set _labels(ObservableList<Label> value) {
    _$_labelsAtom.reportWrite(value, super._labels, () {
      super._labels = value;
    });
  }

  late final _$_LabelStoreActionController = ActionController(
    name: '_LabelStore',
    context: context,
  );

  @override
  void _onLabels(List<Label> list) {
    final _$actionInfo = _$_LabelStoreActionController.startAction(
      name: '_LabelStore._onLabels',
    );
    try {
      return super._onLabels(list);
    } finally {
      _$_LabelStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''

    ''';
  }
}
