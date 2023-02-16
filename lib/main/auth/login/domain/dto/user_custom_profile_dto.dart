import 'package:cmed_user_app_flutter/env/environment.dart';
import 'package:cmed_user_app_flutter/main/masterdata/domain/dto/master_data_dto.dart';

import 'Comorbidities.dart';
import 'DrugHistoryList.dart';
import 'Injuries.dart';
import 'PatientAllergicHistory.dart';
import 'PatientPersonalHistory.dart';
import 'Surgeries.dart';

class UserCustomProfile {
  PatientAllergicHistory? patientAllergicHistory;
  PatientPersonalHistory? patientPersonalHistory;
  List<DrugHistoryList>? drugHistoryList;
  List<Comorbidities>? comorbidities;
  List<Injuries>? injuries;
  List<Surgeries>? surgeries;

  UserCustomProfile(
      {
      this.patientAllergicHistory,
      this.patientPersonalHistory,
      this.drugHistoryList,
      this.comorbidities,
      this.injuries,
      this.surgeries});

  UserCustomProfile.fromJson(Map<String, dynamic> json) {
    patientAllergicHistory = json['patientAllergicHistory'] != null ? PatientAllergicHistory.fromJson(json['patientAllergicHistory']) : null;
    patientPersonalHistory = json['patientPersonalHistory'] != null ? PatientPersonalHistory.fromJson(json['patientPersonalHistory']) : null;
    if (json['drugHistoryList'] != null) {
      drugHistoryList = [];
      json['drugHistoryList'].forEach((v) {
        drugHistoryList?.add(DrugHistoryList.fromJson(v));
      });
    }
    if (json['comorbidity'] != null) {
      comorbidities = [];
      json['comorbidity'].forEach((v) {
        comorbidities?.add(Comorbidities.fromJson(v));
      });
    }
    if (json['injuries'] != null) {
      injuries = [];
      json['injuries'].forEach((v) {
        injuries?.add(Injuries.fromJson(v));
      });
    }
    if (json['surgeries'] != null) {
      surgeries = [];
      json['surgeries'].forEach((v) {
        surgeries?.add(Surgeries.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (patientAllergicHistory != null) {
      data['patientAllergicHistory'] = patientAllergicHistory?.toJson();
    }
    if (patientPersonalHistory != null) {
      data['patientPersonalHistory'] = patientPersonalHistory?.toJson();
    }
    if (drugHistoryList != null) {
      data['drugHistoryList'] = drugHistoryList?.map((v) => v.toJson()).toList();
    }
    if (comorbidities != null) {
      data['comorbidities'] = comorbidities?.map((v) => v.toJson()).toList();
    }
    if (injuries != null) {
      data['injuries'] = injuries?.map((v) => v.toJson()).toList();
    }
    if (surgeries != null) {
      data['surgeries'] = surgeries?.map((v) => v.toJson()).toList();
    }

    return data;
  }
}
