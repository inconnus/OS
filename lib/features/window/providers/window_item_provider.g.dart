// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'window_item_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WindowItem)
const windowItemProvider = WindowItemFamily._();

final class WindowItemProvider
    extends $NotifierProvider<WindowItem, WindowItemData> {
  const WindowItemProvider._({
    required WindowItemFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'windowItemProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$windowItemHash();

  @override
  String toString() {
    return r'windowItemProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  WindowItem create() => WindowItem();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WindowItemData value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WindowItemData>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is WindowItemProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$windowItemHash() => r'08c8e762432da4f9b2ab91bb2708714ed544e0c3';

final class WindowItemFamily extends $Family
    with
        $ClassFamilyOverride<
          WindowItem,
          WindowItemData,
          WindowItemData,
          WindowItemData,
          String
        > {
  const WindowItemFamily._()
    : super(
        retry: null,
        name: r'windowItemProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WindowItemProvider call(String id) =>
      WindowItemProvider._(argument: id, from: this);

  @override
  String toString() => r'windowItemProvider';
}

abstract class _$WindowItem extends $Notifier<WindowItemData> {
  late final _$args = ref.$arg as String;
  String get id => _$args;

  WindowItemData build(String id);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args);
    final ref = this.ref as $Ref<WindowItemData, WindowItemData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<WindowItemData, WindowItemData>,
              WindowItemData,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
