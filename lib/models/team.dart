class TeamModel {
  final dynamic teamNum;
  final dynamic sonNum;
  final dynamic grandsonNum;
  final dynamic myGmv;
  final dynamic gmv;
  final dynamic sonGmv;
  final dynamic teamGmv;
  final List<TeamMemberModel> list;

  TeamModel({
    required this.teamNum,
    required this.sonNum,
    required this.grandsonNum,
    required this.myGmv,
    required this.gmv,
    required this.sonGmv,
    required this.teamGmv,
    required this.list,
  });

  factory TeamModel.fromJson(Map<String, dynamic> json) {
    return TeamModel(
      teamNum: json['teamNum'].toString(),
      sonNum: json['sonNum'].toString(),
      grandsonNum: json['grandsonNum'].toString(),
      myGmv: json['myGmv'].toString(),
      gmv: json['gmv'].toString(),
      sonGmv: json['sonGmv'].toString(),
      teamGmv: json['teamGmv'].toString(),
      list: List<TeamMemberModel>.from(
        json['list'].map((e) => TeamMemberModel.fromJson(e)),
      ),
    );
  }
}

class TeamMemberModel {
  final dynamic uuid;
  final dynamic nickname;
  final dynamic avatar;
  final dynamic myGmv;
  final dynamic sonNum;
  final dynamic createdAt;

  TeamMemberModel({
    required this.uuid,
    required this.nickname,
    required this.avatar,
    required this.myGmv,
    required this.sonNum,
    required this.createdAt,
  });

  factory TeamMemberModel.fromJson(Map<String, dynamic> json) {
    return TeamMemberModel(
      uuid: json['uuid'],
      nickname: json['nickname'].toString(),
      avatar: json['avatar'],
      myGmv: json['myGmv'].toString(),
      sonNum: json['sonNum'].toString(),
      createdAt: json['createdAt'],
    );
  }
}
