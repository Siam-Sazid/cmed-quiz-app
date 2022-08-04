class DisabilityDTO{
  String? name;

  DisabilityDTO.fromJson(Map<String, dynamic> json) {
    name = json['name'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    return data;
  }

  static List<DisabilityDTO> listFromJson(list) =>
      List<DisabilityDTO>.from(list.map((x) => DisabilityDTO.fromJson(x)));
}