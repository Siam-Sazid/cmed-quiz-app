import '../../../base/base_repositroy.dart';
abstract class ITelemedicineRepository extends IBaseRepository{
  Future getCompanies(String path);
  Future getPaymentAgreementDetails(String path);
  Future cancelBkashAgreement(String path);
  Future makeBkashPayment(String path);
}
