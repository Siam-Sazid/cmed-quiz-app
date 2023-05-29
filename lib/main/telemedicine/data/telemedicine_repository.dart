import 'dart:io';

import 'package:cmed_jitsi/jitsi_meet.dart';
import 'package:cmed_user_app_flutter/main/auth/login/domain/dto/user_profile_dto.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/data/i_telemedicine_repository.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/company_dto.dart';
import 'package:cmed_user_app_flutter/main/telemedicine/domain/dto/facility_dto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../domain/dto/AgentDetailsDto.dart';
import '../domain/dto/refer_status_dto.dart';
import '../domain/dto/post_refer_request_dto.dart';
import '../domain/dto/refer_dto.dart';
import '../domain/dto/bkash_make_payment_response_dto.dart';
import '../domain/dto/cancel_agreement_dto.dart';
import '../domain/dto/get_facility_response_dto.dart';
import '../domain/dto/post_refer_response_dto.dart';
import 'i_telemedicine_data_provider.dart';

class TelemedicineRepository extends ITelemedicineRepository{
  final ITelemedicineDataProvider provider;

  TelemedicineRepository(this.provider);

  @override
  Future <List<CompanyDTO>?>getCompanies(String path) async {
    try {
      Response<List<CompanyDTO>?>? response = await provider.getCompanies(path);
      if(response == null || response.status.hasError)return null;
      return response.body;
    }catch(e){
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future <AgentDetailsDto?>getPaymentAgreementDetails(String path) async {
    try {
      Response<AgentDetailsDto>? response = await provider.getPaymentAgreementDetails(path);
      if(response == null || response.status.hasError)return null;
      return response.body;
    }catch(e){
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future <CancelAgreementDto?>cancelBkashAgreement(String path) async {
    try {
      Response<CancelAgreementDto>? response = await provider.cancelBkashAgreement(path);
      if(response == null || response.status.hasError)return null;
      return response.body;
    }catch(e){
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future <BkashMakePaymentResponseDto?>makeBkashPayment(String path) async {
    try {
      Response<BkashMakePaymentResponseDto>? response = await provider.makeBkashPayment(path);
      if(response == null || response.status.hasError)return null;
      return response.body;
    }catch(e){
      debugPrint("$e");
      return null;
    }

  }

  @override
  Future <ReferStatusDto?>getReferStatus(String path) async {
    try {
      Response<ReferStatusDto?>? response = await provider.getReferStatus(path);
      if(response == null || response.status.hasError)return null;
      return response.body;
    }catch(e){
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<List<FacilityDTO>?> receiveData(String path) async {
    try{
      Response<GetFacilityResponseDTO?>? response = await provider.receiveData(path);
      if(response == null)return null;
      if (response.status.hasError) {
        return null;
      }else {
        return response.body?.content;
      }
    }catch (e){
      debugPrint("$e");
      return null;
    }
  }

  @override
  Future<PostReferResponseDTO?> sendData(String path, data) async {
    try {
      Response<PostReferResponseDTO?>? response = await provider.sendData(path,data);
      if(response == null || response.status.hasError)return null;
      return response.body;
    }catch(e){
      debugPrint("$e");
      return null;
    }
  }



}