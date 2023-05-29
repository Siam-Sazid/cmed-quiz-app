import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';
import 'package:get/get.dart';

import '../../../../../base/base_controller.dart';
import '../../../../../base/base_repositroy.dart';



class BloodGlucoseAutoSelectTimePeriodController extends IBaseController {

  final IBaseRepository repository;

  var selectedItem = MasterDataDTO().obs;

  BloodGlucoseAutoSelectTimePeriodController({required this.repository});
}