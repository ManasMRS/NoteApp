
class NoteModel {
  String? id;
  String? title;
  String? content;
  String? createdAt;

  NoteModel({this.id, this.title, this.content, this.createdAt});

  NoteModel.fromJson(Map<String, dynamic> json) {
    if(json["id"] is String) {
      id = json["id"];
    }
    if(json["title"] is String) {
      title = json["title"];
    }
    if(json["content"] is String) {
      content = json["content"];
    }
    if(json["CreatedAt"] is String) {
      createdAt = json["CreatedAt"];
    }
  }

  static List<NoteModel> fromList(List<Map<String, dynamic>> list) {
    return list.map(NoteModel.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["id"] = id;
    _data["title"] = title;
    _data["content"] = content;
    _data["CreatedAt"] = createdAt;
    return _data;
  }
}