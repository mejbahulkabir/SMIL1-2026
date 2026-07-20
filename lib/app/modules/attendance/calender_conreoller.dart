import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class CalendarController extends GetxController {
  var currentMonth = DateTime.now().obs;
}