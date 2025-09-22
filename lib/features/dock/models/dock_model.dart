class DockModel {
  final String? hoverName;
  DockModel({this.hoverName});

  DockModel copyWith({String? hoverName}) {
    return DockModel(hoverName: hoverName ?? this.hoverName);
  }
}
