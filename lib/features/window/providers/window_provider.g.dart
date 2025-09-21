// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'window_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Window)
const windowProvider = WindowProvider._();

final class WindowProvider extends $NotifierProvider<Window, List<WindowData>> {
  const WindowProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'windowProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$windowHash();

  @$internal
  @override
  Window create() => Window();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<WindowData> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<WindowData>>(value),
    );
  }
}

String _$windowHash() => r'8c81f725149784b978ffad30c58f34fea1b2c4b6';

abstract class _$Window extends $Notifier<List<WindowData>> {
  List<WindowData> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<WindowData>, List<WindowData>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<WindowData>, List<WindowData>>,
              List<WindowData>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
