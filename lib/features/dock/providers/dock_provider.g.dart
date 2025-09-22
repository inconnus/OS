// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dock_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(Dock)
const dockProvider = DockProvider._();

final class DockProvider extends $NotifierProvider<Dock, DockModel> {
  const DockProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dockProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dockHash();

  @$internal
  @override
  Dock create() => Dock();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DockModel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DockModel>(value),
    );
  }
}

String _$dockHash() => r'a433f39188c89a7d27213143e48db42dd925ce8f';

abstract class _$Dock extends $Notifier<DockModel> {
  DockModel build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<DockModel, DockModel>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DockModel, DockModel>,
              DockModel,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
