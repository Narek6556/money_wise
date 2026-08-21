import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:money_wise/shared/widgets/top_toast.dart';
import 'package:money_wise/shared/widgets/undo_action_toast.dart';
import 'package:money_wise/config/router/app_router.dart';
import 'package:money_wise_design_system/design_system.dart';

/// Imperative navigation + messaging helper, injected directly into stores.
/// Stores call its small single-purpose methods (push/showModal/etc.)
/// instead of emitting NavEvents for a page to interpret.
@singleton
class AppNavigator {
  AppNavigator(this._router);

  final AppRouter _router;

  TabsRouter? _shellTabs;

  BuildContext? get _context => _router.navigatorKey.currentContext;

  /// The root navigator's own [Overlay]. Resolved from the navigator *state*
  /// rather than [_context]: `navigatorKey.currentContext` is the Navigator
  /// element itself, and a Navigator's Overlay is its descendant — so an
  /// ancestor lookup (`Overlay.of`) from that context throws "No Overlay
  /// widget found".
  OverlayState? get _overlay => _router.navigatorKey.currentState?.overlay;

  /// Registered by [AppBottomNav] so stores can switch shell tabs without
  /// holding a BuildContext themselves.
  void registerShellTabs(TabsRouter router) => _shellTabs = router;

  void unregisterShellTabs(TabsRouter router) {
    if (identical(_shellTabs, router)) _shellTabs = null;
  }

  void selectShellTab(int index) => _shellTabs?.setActiveIndex(index);

  Future<bool> pop<T extends Object?>({T? result}) {
    return _router.maybePop(result);
  }

  Future<T?> push<T extends Object?>(
    PageRouteInfo route, {
    OnNavigationFailure? onFailure,
  }) {
    return _router.push(route, onFailure: onFailure);
  }

  Future<T?> showModal<T>({
    required WidgetBuilder builder,
    Color? backgroundColor,
    bool isScrollControlled = true,
    bool isDismissible = true,
    bool enableDrag = true,
    bool useRootNavigator = true,
    bool useSafeArea = true,
  }) {
    final context = _context;
    if (context == null) {
      return Future.error(Exception('Context is null'));
    }

    return showModalBottomSheet<T?>(
      context: context,
      isScrollControlled: isScrollControlled,
      useRootNavigator: useRootNavigator,
      useSafeArea: useSafeArea,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      backgroundColor: backgroundColor ?? AppColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: AppRadius.sheetBr),
      clipBehavior: Clip.antiAlias,
      builder: builder,
    );
  }

  void showSuccessToast(String message) {
    final overlay = _overlay;
    if (overlay == null) return;
    showTopToastIn(overlay, message, background: AppColors.success);
  }

  void showErrorToast(String message) {
    final overlay = _overlay;
    if (overlay == null) return;
    showTopToastIn(overlay, message, background: AppColors.error);
  }

  /// Shows a 3-second approve/decline confirmation toast for a destructive
  /// action already applied optimistically. Resolves `true` if approved
  /// (tapped or timed out) — the caller should then persist the action —
  /// or `false` if declined, meaning the caller should roll it back.
  /// [messageKey] is a raw locale key, translated internally.
  Future<bool> showUndoDeleteToast(String messageKey) {
    final overlay = _overlay;
    if (overlay == null) return Future.value(true);
    return showUndoActionToast(overlay, messageKey.tr());
  }
}
