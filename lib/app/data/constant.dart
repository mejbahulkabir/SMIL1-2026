import 'package:flutter/material.dart';

class Constants {
  static const String BASE_URL = "http://www.primers.co.in/snrmemorialtrust/webservices/websvc_smil/";


  //End Points
  static const String worksheet_list = "worksheet_list";
  // App Colors (you can convert them to Color objects if needed)
  static const String colorAbsent = "#e1444f";
  static const String colorHoliday = "#564dca";
  static const String colorLeave = "#e79e24";
  static const String colorPresent = "#12baa9";
  static const String colorAccent = "#f58220";
  static const String colorRed = "#ff0000";

  // Shared runtime variables
  static String pageLocation = "";
  static String userRole = "";
  static String payOnlineUrl = "";
  static String profileName = "";
  static int galleryFlag = -1;
  static String userId = "";
  static String busId = "";
  static int busFlag = 0;
  static String busLat = "";
  static String busLong = "";
  static String fetchedDate = "";
  static String pathologySrvsId = "";
  static String chamberId = "";
  static String chamberType = "";
  static String departmentId = "";
  static String medicalStoreId = "";
  static String firebaseToken = "";
  static String phoneNo = "";
  static String classs = "";
  static String section = "";
  static String userRating = "";
  static String communicationId = "";
  static String greetingInvitationType = "";
  static String greetingUrl = "";
  static String greetingStatus = "";
  static bool flag = true;
  static int updateFlag = 0;
  static String deviceImei = "";
  static String pageDirection = "";

  // Live video
  static String daysId = "";
  static String daysName = "";
  static String periodId = "";
  static String periodName = "";

  // Worksheet section
  static String subjectName = "";
  static String subjectId = "";
  static String chapterName = "";
  static String chapterId = "";
  static String pdfName = "";
  static String pdfDate = "";
  static String pdfUrl = "";

  // Online test / Quiz test
  static String quizId = "";
  static String endTime = "";
  static String totalQues = "";
  static String chooseQuestionId = "";
  static String answerId = "";
  static String studentId = "";
  static int quesNo = 0;

  static Map<String, String> answerStoreHash = {};
  static Map<String, List<dynamic>> testQuestionAnswerStoreHash = {}; // replace dynamic with AnswerTable
  static Map<String, String> answerQuestionStoreHash = {};
  static Map<String, List<dynamic>> questionAnswerStoreHash = {}; // replace dynamic with FreeTestAnswer
  static Map<String, String> answerCheckHash = {};

  // Assignment section
  static String fromScreenToSubject = "";
  static String topicId = "";
  static String assignmentTopicStatus = "";
  static String fromScreen = "";

  // Zoom
  static String jwtTokenZoom = "";
  static String folderName = "";

  // Copyright
  static const String copyright = "© SNR Memorial Trust. All Rights Reserved.";

  // Prevent instantiation
  const Constants._();
}
