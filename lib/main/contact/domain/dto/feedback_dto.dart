class FeedbackDTO {
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  String? title;
  String? message;
  String? email;
  String? responseMessage;
  bool? responded;
  int? feedbackFrom;
  int? respondedBy;

  FeedbackDTO(
      {this.id,
        this.uuid,
        this.createdAt,
        this.lastUpdated,
        this.title,
        this.message,
        this.email,
        this.responseMessage,
        this.responded,
        this.feedbackFrom,
        this.respondedBy});

  FeedbackDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    title = json['title'];
    message = json['message'];
    email = json['email'];
    responseMessage = json['response_message'];
    responded = json['responded'];
    feedbackFrom = json['feedback_from'];
    respondedBy = json['responded_by'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['title'] = title;
    data['message'] = message;
    data['email'] = email;
    data['response_message'] = responseMessage;
    data['responded'] = responded;
    data['feedback_from'] = feedbackFrom;
    data['responded_by'] = respondedBy;
    return data;
  }

  static List<FeedbackDTO> listFromJson(list) =>
      List<FeedbackDTO>.from(list.map((x) => FeedbackDTO.fromJson(x)));
}