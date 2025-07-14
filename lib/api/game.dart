import '../utils/access_request.dart';

final AccessRequest apiService = AccessRequest();

///游戏列表
Future getGameList() async {
  final response = await apiService.get('game/some');
  return response!.data;
}
