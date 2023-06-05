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

  @override
  Future makeVideoCall(UserProfile? loggedUserProfile) async{
    final featureFlags = {
      FeatureFlagEnum.ADD_PEOPLE_ENABLED: false,
      FeatureFlagEnum.ANDROID_SCREENSHARING_ENABLED: false,
      FeatureFlagEnum.AUDIO_FOCUS_DISABLED: false,
      FeatureFlagEnum.AUDIO_MUTE_BUTTON_ENABLED: true,
      FeatureFlagEnum.AUDIO_ONLY_BUTTON_ENABLED: false,
      FeatureFlagEnum.CALENDAR_ENABLED: false,
      FeatureFlagEnum.CAR_MODE_ENABLED: false,
      FeatureFlagEnum.CLOSE_CAPTIONS_ENABLED: false,
      FeatureFlagEnum.CONFERENCE_TIMER_ENABLED: true,
      FeatureFlagEnum.CHAT_ENABLED: false,
      FeatureFlagEnum.FILMSTRIP_ENABLED: true,
      FeatureFlagEnum.FULLSCREEN_ENABLED: true,
      FeatureFlagEnum.HELP_BUTTON_ENABLED: false,
      FeatureFlagEnum.INVITE_ENABLED: false,
      FeatureFlagEnum.IOS_RECORDING_ENABLED: false,
      FeatureFlagEnum.IOS_SCREENSHARING_ENABLED: false,
      FeatureFlagEnum.SPEAKERSTATS_ENABLED: false,
      FeatureFlagEnum.KICK_OUT_ENABLED: false,
      FeatureFlagEnum.LIVE_STREAMING_ENABLED: false,
      FeatureFlagEnum.LOBBY_MODE_ENABLED: false,
      FeatureFlagEnum.MEETING_NAME_ENABLED: false,
      FeatureFlagEnum.MEETING_PASSWORD_ENABLED: false,
      FeatureFlagEnum.NOTIFICATIONS_ENABLED: false,
      FeatureFlagEnum.OVERFLOW_MENU_ENABLED: false,
      FeatureFlagEnum.PIP_ENABLED: false,
      FeatureFlagEnum.PREJOIN_PAGE_ENABLED: false,
      FeatureFlagEnum.RAISE_HAND_ENABLED: false,
      FeatureFlagEnum.REACTIONS_ENABLED: false,
      FeatureFlagEnum.RECORDING_ENABLED: false,
      FeatureFlagEnum.REPLACE_PARTICIPANT: false,
      FeatureFlagEnum.RESOLUTION: FeatureFlagVideoResolution.MD_RESOLUTION,
      FeatureFlagEnum.SECURITY_OPTIONS_ENABLED: false,
      FeatureFlagEnum.SERVER_URL_CHANGE_ENABLED: false,
      FeatureFlagEnum.SETTINGS_ENABLED: false,
      FeatureFlagEnum.TILE_VIEW_ENABLED: true,
      FeatureFlagEnum.TOOLBOX_ALWAYS_VISIBLE: false,
      FeatureFlagEnum.TOOLBOX_ENABLED: true,
      FeatureFlagEnum.VIDEO_MUTE_BUTTON_ENABLED: true,
      FeatureFlagEnum.VIDEO_SHARE_BUTTON_ENABLED: false,
      FeatureFlagEnum.WELCOME_PAGE_ENABLED: false,
    };

    if (Platform.isAndroid) {
      featureFlags[FeatureFlagEnum.CALL_INTEGRATION_ENABLED] = false;
    }
    // Define meetings options here
    final options = JitsiMeetingOptions(
        room: loggedUserProfile?.uuid??"8809677221222",
        serverURL: null,
        subject: "Patient: ${loggedUserProfile?.firstName??"Unknown"}",
        userAvatarURL: loggedUserProfile?.photo,
        userDisplayName: loggedUserProfile?.firstName,
        userEmail: loggedUserProfile?.phone,
        audioOnly: false,
        audioMuted: false,
        videoMuted: false,
        featureFlags: featureFlags,
        token: null,
        configOverrides: {
          "hideParticipantsStats":  false,
          "participantsPane":  false,
          "enable-auto-owner":  false
        }
    );

    await JitsiMeet.joinMeeting(
      options,
      listener: JitsiMeetingListener(
          onClosed: () {
            debugPrint("JitsiMeetingListener - onClosed");
          },
          onConferenceJoined: (url) {
            debugPrint("JitsiMeetingListener - onConferenceJoined: url:$url");
          },
          onConferenceTerminated: (url, error) {
            debugPrint("JitsiMeetingListener - onConferenceTerminated: url: $url, error: $error");
          }
      ),
    );
  }



}