class ArticleDTO {
  int? id;
  String? localImage;
  String? name;
  String? nameBn;
  String? webUrl;

  ArticleDTO({this.id, this.localImage, this.name, this.nameBn, this.webUrl});

  ArticleDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    localImage = json['local_image'];
    name = json['name'];
    nameBn = json['name_bn'];
    webUrl = json['web_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['local_image'] = localImage;
    data['name'] = name;
    data['name_bn'] = nameBn;
    data['web_url'] = webUrl;
    return data;
  }

  static List<ArticleDTO> listFromJson(list) => List<ArticleDTO>.from(list.map((x) => ArticleDTO.fromJson(x)));
}
