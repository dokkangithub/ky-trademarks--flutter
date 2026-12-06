import 'package:http/http.dart' as http;
import 'package:kyuser/network/SuccessResponse.dart';
import '../../../core/Constant/Api_Constant.dart';
import 'package:easy_localization/easy_localization.dart';

abstract class BaseSendResevationRemotoData {
  Future<SuccessResponse> sendReservationToRemote(
      {required Map<String,String> json});
}

class SendReservationToRemoteData extends BaseSendResevationRemotoData {
  @override
  Future<SuccessResponse> sendReservationToRemote(
      {required Map<String,String> json}) async {
    print(json);
    final result = await http.post(Uri.parse(
        "${ApiConstant.baseUrl}${ApiConstant.slug}${ApiConstant.contacts}",),body: json);

    if (result.statusCode == 200) {
      return SuccessResponse(message:'your_request_was_completed_successfully'.tr());
    } else {

      return SuccessResponse(message:'request_failed_2'.tr());

    }
  }

}
