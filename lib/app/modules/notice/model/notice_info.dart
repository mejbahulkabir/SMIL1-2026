class NoticeInfo {
  final String id;
  final String className;
  final String section;
  final String noticeDate;
  final String notice;
  final String noticeSubject;
  final String? noticeVideo;
  final String noticePdf;
  final String createdDate;
  final String modifiedDate;
  final String teacherId;
  final String noticeType;
  final String noticeForm;
  final String session;
  final String studentId;
  final String refNu;
  final String publishFor;

  NoticeInfo({
    required this.id,
    required this.className,
    required this.section,
    required this.noticeDate,
    required this.notice,
    required this.noticeSubject,
    this.noticeVideo,
    required this.noticePdf,
    required this.createdDate,
    required this.modifiedDate,
    required this.teacherId,
    required this.noticeType,
    required this.noticeForm,
    required this.session,
    required this.studentId,
    required this.refNu,
    required this.publishFor,
  });

  factory NoticeInfo.fromJson(Map<String, dynamic> json) {
    return NoticeInfo(
      id: json['id'] ?? '',
      className: json['class_name'] ?? '',
      section: json['section'] ?? '',
      noticeDate: json['notice_date'] ?? '',
      notice: json['notice'] ?? '',
      noticeSubject: json['notice_subject'] ?? '',
      noticeVideo: json['notice_video'],
      noticePdf: json['notice_pdf'] ?? '',
      createdDate: json['created_date'] ?? '',
      modifiedDate: json['modified_date'] ?? '',
      teacherId: json['teacher_id'] ?? '',
      noticeType: json['notice_type'] ?? '',
      noticeForm: json['notice_form']??'',
      session: json['session'] ?? '',
      studentId: json['student_id'] ?? '',
      refNu: json['ref_nu'] ?? '',
      publishFor: json['publish_for'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'class_name': className,
      'section': section,
      'notice_date': noticeDate,
      'notice': notice,
      'notice_subject': noticeSubject,
      'notice_video': noticeVideo,
      'notice_pdf': noticePdf,
      'created_date': createdDate,
      'modified_date': modifiedDate,
      'teacher_id': teacherId,
      'notice_type': noticeType,
      'notice_form': noticeForm,
      'session': session,
      'student_id': studentId,
      'ref_nu': refNu,
      'publish_for': publishFor,
    };
  }
}
