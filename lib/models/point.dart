class SignModel {
  final int bt;
  final String date;
  final int isSign;
  final int isOut;

  SignModel({
    required this.bt,
    required this.date,
    required this.isSign,
    required this.isOut,
  });

  factory SignModel.fromJson(Map<String, dynamic> json) {
    return SignModel(
      bt: json['bt'],
      date: json['date'],
      isSign: json['isSign'],
      isOut: json['isOut'],
    );
  }
}

class TaskModel {
  final int uuid;
  final String title;
  final String desc;
  final String icon;
  final String url;
  final dynamic count;
  final dynamic num;
  final int status;
  final int canDo;
  final String buttonText;
  final String createdAt;
  final String updatedAt;

  TaskModel({
    required this.uuid,
    required this.title,
    required this.desc,
    required this.icon,
    required this.url,
    required this.count,
    required this.num,
    required this.status,
    required this.canDo,
    required this.buttonText,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      uuid: json['uuid'],
      title: json['title'],
      desc: json['desc'],
      icon: json['icon'],
      url: json['url'],
      count: json['count'].toString(),
      num: json['num'].toString(),
      status: json['status'],
      canDo: json['can_do'],
      buttonText: json['button_text'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}
