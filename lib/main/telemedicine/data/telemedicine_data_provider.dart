import 'package:cmed_user_app_flutter/main/telemedicine/data/i_telemedicine_data_provider.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/get_facility_response_dto.dart';
import 'package:get/get.dart';
import '../domain/dto/AgentDetailsDto.dart';
import '../domain/dto/refer_status_dto.dart';
import '../domain/dto/post_refer_request_dto.dart';
import '../domain/dto/refer_dto.dart';
import '../domain/dto/bkash_make_payment_response_dto.dart';
import '../domain/dto/cancel_agreement_dto.dart';
import '../domain/dto/company_dto.dart';
import '../domain/dto/post_refer_response_dto.dart';

class TelemedicineDataProvider extends ITelemedicineDataProvider {
  @override
  void onInit() {
    initDecoder((data) => GetFacilityResponseDTO.fromJson(data));
    super.onInit();
  }

  @override
  Future<Response<List<CompanyDTO>?>> getCompanies(String path) async {
    initDecoder((data) => CompanyDTO.listFromJson(data));
    return await getDataWithAuthorization<List<CompanyDTO>?>(path);
  }

  @override
  Future<Response<AgentDetailsDto>> getPaymentAgreementDetails(String path) async {
    initDecoder((data) => AgentDetailsDto.fromJson(data));
    return await getDataWithAuthorization<AgentDetailsDto>(path);
  }

  @override
  Future<Response<CancelAgreementDto>> cancelBkashAgreement(String path) async {
    initDecoder((data) => CancelAgreementDto.fromJson(data));
    return await postDataWithAuthorization<CancelAgreementDto>(path, {});
  }

  @override
  Future<Response<BkashMakePaymentResponseDto>> makeBkashPayment(String path) async {
    initDecoder((data) => BkashMakePaymentResponseDto.fromJson(data));
    return await postDataWithAuthorization<BkashMakePaymentResponseDto>(path, {});
  }

  @override
  Future<Response<ReferStatusDto?>> getReferStatus(String path) async {
    initDecoder((data) => ReferStatusDto.fromJson(data));
    return await getDataWithAuthorization<ReferStatusDto?>(path);
  }


  @override
  Future<Response<GetFacilityResponseDTO?>?> receiveData(String path) async {
    initDecoder((data) => GetFacilityResponseDTO.fromJson(data));
    return await getDataWithAuthorization<GetFacilityResponseDTO?>(path);
  }

  @override
  Future<Response<PostReferResponseDTO?>?> sendData(String param, data) async {
    initDecoder((data) => PostReferResponseDTO.fromJson(data));
    return await postDataWithAuthorization<PostReferResponseDTO?>(param, data);
  }

}
