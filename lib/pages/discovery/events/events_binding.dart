import 'events_logic.dart';
import 'package:get/get.dart';

class EventsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EventsLogic());
  }
}
