import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:money_wise_design_system/design_system.dart';

typedef SnapStripItemBuilder =
    Widget Function(BuildContext context, int index, bool selected);

/// Horizontal strip of fixed-width cells that always settles with one cell
/// centred — the centred cell *is* the selection. Scrolling picks; tapping a
/// neighbour glides it to centre; each cell passed ticks a selection haptic,
/// the way a native picker detent does.
///
/// Shared by the Dashboard/Analytics month picker and the Expenses period
/// picker so the snapping, haptics and commit rules stay identical.
///
/// [itemExtent] and [itemCount] are assumed stable for the life of one strip.
/// When they change (the Expenses strip switching between day/week/month
/// cells), give the strip a new `key` so it rebuilds against the new geometry
/// rather than keeping a scroll offset measured in the old one.
class SnapStrip extends HookWidget {
  const SnapStrip({
    super.key,
    required this.itemExtent,
    required this.itemCount,
    required this.selectedIndex,
    required this.height,
    required this.onSelected,
    required this.itemBuilder,
    this.onSelectedTapped,
  });

  final double itemExtent;
  final int itemCount;
  final int selectedIndex;
  final double height;

  /// Reports the newly centred cell. Fires once the strip settles, so a fling
  /// across many cells reports one change rather than every cell passed over.
  final ValueChanged<int> onSelected;

  final SnapStripItemBuilder itemBuilder;

  /// Tapping the cell that is already selected. Both pickers use this to open
  /// a fuller picker for the range the strip itself can't reach.
  final VoidCallback? onSelectedTapped;

  @override
  Widget build(BuildContext context) {
    final controller = useScrollController(
      initialScrollOffset: selectedIndex * itemExtent,
    );
    final centeredIndex = useState(selectedIndex);

    /// Whether the in-flight scroll came from the user's finger, as opposed to
    /// this widget centring the strip itself.
    final userDriven = useRef(false);

    /// Set while the strip is gliding to a cell that has already been picked.
    /// The scroll listener stands down for the duration, so the selection
    /// stays on the destination instead of lighting up every cell swept past
    /// on the way there.
    final settling = useRef(false);

    /// Bumped on every glide. An `animateTo` that a newer glide interrupts
    /// still completes its future, so without this the *older* glide would
    /// clear [settling] while the newer one is still running — and the scroll
    /// listener would wake up and tick a haptic for every cell swept past.
    final glideId = useRef(0);

    // Read during build, never inside the effects below: a useEffect body runs
    // inside HookState.initHook, where looking up an inherited widget throws.
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    int indexAtCentre() =>
        (controller.offset / itemExtent).round().clamp(0, itemCount - 1);

    void showAsCentred(int index) {
      if (centeredIndex.value == index) return;
      centeredIndex.value = index;
      HapticFeedback.selectionClick();
    }

    void glideTo(int index) {
      final id = ++glideId.value;
      final target = index * itemExtent;
      if (reduceMotion) {
        controller.jumpTo(target);
        if (glideId.value == id) settling.value = false;
      } else {
        controller
            .animateTo(
              target,
              duration: AppAnim.monthChange,
              curve: AppAnim.ease,
            )
            .whenComplete(() {
              if (glideId.value == id) settling.value = false;
            });
      }
    }

    void pick(int index) {
      if (index == selectedIndex) {
        onSelectedTapped?.call();
        return;
      }
      showAsCentred(index);
      settling.value = true;
      glideTo(index);
      onSelected(index);
    }

    useEffect(() {
      void onScroll() {
        if (settling.value || !controller.hasClients) return;
        showAsCentred(indexAtCentre());
      }

      controller.addListener(onScroll);
      return () => controller.removeListener(onScroll);
    }, [controller]);

    // The first layout pass can settle a pixel or two off the intended cell
    // (content dimensions aren't known when initialScrollOffset is applied),
    // so re-align once the strip has actually been laid out.
    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!controller.hasClients) return;
        final target = (selectedIndex * itemExtent).clamp(
          controller.position.minScrollExtent,
          controller.position.maxScrollExtent,
        );
        if ((controller.offset - target).abs() > 0.5) {
          settling.value = true;
          controller.jumpTo(target);
          settling.value = false;
        }
      });
      return null;
    }, []);

    // If the selection changes from elsewhere, bring the strip back in sync.
    // The move is deferred to after this frame: moving a scroll position
    // mid-build would notify listeners, and those set state.
    useEffect(() {
      if (!controller.hasClients || indexAtCentre() == selectedIndex) {
        return null;
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!controller.hasClients) return;
        // A tap already has us gliding there — restarting the glide would
        // only fight the one in flight.
        if (settling.value && centeredIndex.value == selectedIndex) return;
        if (indexAtCentre() != selectedIndex) {
          settling.value = true;
          showAsCentred(selectedIndex);
          glideTo(selectedIndex);
        }
      });
      return null;
    }, [selectedIndex]);

    return SizedBox(
      height: height,
      child: NotificationListener<ScrollNotification>(
        // Only scrolls the user actually drove count. The very first layout
        // settles the strip onto the selection programmatically, and that
        // correction ends with a scroll-end too — treating it as a pick would
        // report whatever cell the half-measured viewport happened to be
        // showing and drag the whole page onto it.
        onNotification: (notification) {
          if (notification.depth != 0) return false;
          if (notification is ScrollStartNotification) {
            userDriven.value = notification.dragDetails != null;
          } else if (notification is ScrollEndNotification &&
              userDriven.value) {
            userDriven.value = false;
            final index = indexAtCentre();
            if (index != selectedIndex) onSelected(index);
          }
          return false;
        },
        child: LayoutBuilder(
          builder: (context, constraints) {
            return ListView.builder(
              controller: controller,
              scrollDirection: Axis.horizontal,
              physics: _SnapPhysics(itemExtent: itemExtent),
              itemExtent: itemExtent,
              padding: EdgeInsets.symmetric(
                horizontal: (constraints.maxWidth - itemExtent) / 2,
              ),
              itemCount: itemCount,
              itemBuilder: (context, index) => GestureDetector(
                onTap: () => pick(index),
                behavior: HitTestBehavior.opaque,
                child: itemBuilder(context, index, index == centeredIndex.value),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Free-scrolling physics that settles on a whole cell: the underlying
/// platform fling decides where the strip would naturally come to rest, and
/// that resting point is then snapped to the nearest cell. Snapping the
/// *landing* point (rather than springing straight to a neighbour) keeps long
/// flings able to travel far, matching the design's
/// `scroll-snap-type: x mandatory` on an otherwise normal scroller.
class _SnapPhysics extends ScrollPhysics {
  const _SnapPhysics({required this.itemExtent, super.parent});

  final double itemExtent;

  @override
  _SnapPhysics applyTo(ScrollPhysics? ancestor) =>
      _SnapPhysics(itemExtent: itemExtent, parent: buildParent(ancestor));

  @override
  Simulation? createBallisticSimulation(
    ScrollMetrics position,
    double velocity,
  ) {
    final tolerance = toleranceFor(position);
    final natural = super.createBallisticSimulation(position, velocity);
    final restingPoint = natural?.x(double.infinity) ?? position.pixels;
    final target =
        ((restingPoint.isFinite ? restingPoint : position.pixels) / itemExtent)
            .roundToDouble() *
        itemExtent;
    final clamped = target.clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );

    if ((clamped - position.pixels).abs() < tolerance.distance) return null;
    return ScrollSpringSimulation(
      spring,
      position.pixels,
      clamped,
      velocity,
      tolerance: tolerance,
    );
  }

  @override
  bool get allowImplicitScrolling => false;
}
