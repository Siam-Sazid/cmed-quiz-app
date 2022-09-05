class ImageUploadResponseDTO {
  String? imageUrl;
  String? thumbUrl;

  ImageUploadResponseDTO({this.imageUrl, this.thumbUrl});

  ImageUploadResponseDTO.fromJson(Map<String, dynamic> json) {
    imageUrl = json['image_url'];
    thumbUrl = json['thumb_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['image_url'] = imageUrl;
    data['thumb_url'] = thumbUrl;
    return data;
  }
}