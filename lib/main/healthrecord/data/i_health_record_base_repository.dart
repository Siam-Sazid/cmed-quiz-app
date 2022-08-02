import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/prescription_dto.dart';

import '../../../base/base_repositroy.dart';
import '../../../data/data_provider.dart';
import '../../auth/login/domain/dto/user_dto.dart';

abstract class  IHealthRecordBaseRepository extends IBaseRepository{
  Future receiveCmedAdds(String path);
}
