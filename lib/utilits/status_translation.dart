import 'package:easy_localization/easy_localization.dart';

/// Brand statuses come from the API as fixed Arabic names (e.g. in the
/// brand status history). Map each known name to its translation key so it
/// shows in the app language. Anything else (text typed by the office) is
/// returned as it is.
const Map<String, String> _statusKeys = {
  'تحت الفحص الفني': 'under_technical_examination',
  'تحت الفحص': 'under_examination',
  'قبول': 'accept',
  'مقبولة': 'accepted',
  'رفض': 'reject',
  'الرفض': 'reject',
  'مرفوضة': 'rejected',
  'تظلم': 'grievance',
  'التظلم': 'grievance',
  'قرار لجنه التظلمات': 'grievance_committee_decision',
  'قرار لجنه التظلم': 'grievance_committee_decision',
  'مجددة': 'renewed',
  'التجديدات': 'renewals',
  'تجديدات': 'renewals',
  'الطعن ضد التظلم': 'appeal_against_grievance',
  'قبول مشترط': 'conditional_acceptance',
  'تنازل': 'waiver',
  'طعن في تسجيل العلامة': 'appeal_against_trademark_registration',
  'الطعن في تسجيل العلامة': 'appeal_against_trademark_registration',
  'الطعن في تسجيل العلامه': 'appeal_against_trademark_registration',
  'تقرير': 'report',
  'معارضات': 'oppositions',
  'غير محدد': 'not_specified',
};

String trStatus(dynamic value) {
  final text = (value ?? '').toString();
  final key = _statusKeys[text.trim()];
  return key == null ? text : key.tr();
}
