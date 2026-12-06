import 'dart:typed_data';

import 'package:excel/excel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:kyuser/domain/Issues/Entities/IssuesEntity.dart';
import 'package:easy_localization/easy_localization.dart';

class RemindersExcelExporter {
  static Future<bool> export({
    required IssueDetailsEntity issue,
  }) async {
    final workbook = Excel.createExcel();
    final sheet = workbook['reminders'.tr()];
    workbook.delete('Sheet1');

    sheet.appendRow([
      TextCellValue('address_2'.tr()),
      TextCellValue('details'.tr()),
      TextCellValue('reminder_date'.tr()),
      TextCellValue('status'.tr()),
      TextCellValue('email_4'.tr()),
      TextCellValue('app_notification'.tr()),
    ]);

    for (final reminder in issue.reminders) {
      sheet.appendRow([
        TextCellValue(reminder.title),
        TextCellValue(reminder.description),
        TextCellValue(reminder.reminderAt),
        TextCellValue(reminder.status),
        TextCellValue(reminder.emailEnabled ? 'yes'.tr() : 'no'.tr()),
        TextCellValue(reminder.notificationEnabled ? 'yes'.tr() : 'no'.tr()),
      ]);
    }

    for (var column = 0; column < 6; column++) {
      sheet.setColumnWidth(column, column == 1 ? 35 : 20);
    }

    final encoded = workbook.encode();
    if (encoded == null) return false;

    final path = await FilePicker.saveFile(
      dialogTitle: 'save_reminders_file'.tr(),
      fileName: 'reminders_issue_${issue.id}.xlsx',
      type: FileType.custom,
      allowedExtensions: const ['xlsx'],
      bytes: Uint8List.fromList(encoded),
    );
    return path != null;
  }
}
