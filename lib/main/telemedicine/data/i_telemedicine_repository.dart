import '../../../base/base_repositroy.dart';
import '../../auth/login/domain/dto/user_profile_dto.dart';
abstract class ITelemedicineRepository extends IBaseRepository{
  Future getCompanies(String path);
  Future getPaymentAgreementDetails(String path);
  Future cancelBkashAgreement(String path);
  Future makeBkashPayment(String path);
  Future getReferStatus(String path);
  Future makeVideoCall(UserProfile? loggedUserProfile);
}
