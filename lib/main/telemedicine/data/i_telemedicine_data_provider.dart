import '../../../data/api_data_provider.dart';

abstract class ITelemedicineDataProvider extends IRemoteDataProvider{
  Future getCompanies(String path);
  Future getPaymentAgreementDetails(String path);
  Future cancelBkashAgreement(String path);
  Future makeBkashPayment(String path);
  Future getReferStatus(String path);
}