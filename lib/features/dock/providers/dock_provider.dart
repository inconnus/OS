import 'package:os/features/dock/models/dock_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'dock_provider.g.dart';

@riverpod
class Dock extends _$Dock {
  @override
  DockModel build() {
    return DockModel();
  }

  void setHoverName(String? name) {
    state = state.copyWith(hoverName: name);
  }

  void clearHoverName() {
    state = DockModel();
  }
}
