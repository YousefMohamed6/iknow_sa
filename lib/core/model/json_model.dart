abstract interface class JsonModel {
  Map<String, dynamic> toJson() => {};
  final String id;
  JsonModel(this.id);
}
