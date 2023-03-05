import 'package:cmed_user_app_flutter/main/address/domain/dto/district_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/division_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/union_dto.dart';
import 'package:cmed_user_app_flutter/main/address/domain/dto/upazila_dto.dart';

import '../../../../prefkey/pref_key.dart';
import '../../../sidemenu/menu_dashboard_page.dart';

class Address {
  int? id;
  String? uuid;
  int? createdAt;
  int? lastUpdated;
  int? createdById;
  int? updatedById;
  String? address;
  AddressDetails? addressDetails;
  int? divisionId;
  int? districtId;
  int? upazilaId;
  int? unionId;
  int? villageId;
  double? lat;
  double? lng;

  Address(
      {this.id,
      this.uuid,
      this.createdAt,
      this.lastUpdated,
      this.createdById,
      this.updatedById,
      this.address,
      this.addressDetails,
      this.divisionId,
      this.districtId,
      this.upazilaId,
      this.unionId,
      this.villageId,
      this.lat,
      this.lng});

  Address.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uuid = json['uuid'];
    createdAt = json['created_at'];
    lastUpdated = json['last_updated'];
    createdById = json['created_by_id'];
    updatedById = json['updated_by_id'];
    address = json['address'];
    addressDetails = json['address_details'] != null
        ? AddressDetails.fromJson(json['address_details'])
        : null;
    divisionId = json['division_id'];
    districtId = json['district_id'];
    upazilaId = json['upazila_id'];
    unionId = json['union_id'];
    villageId = json['village_id'];
    lat = json['lat'];
    lng = json['lng'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['uuid'] = uuid;
    data['created_at'] = createdAt;
    data['last_updated'] = lastUpdated;
    data['created_by_id'] = createdById;
    data['updated_by_id'] = updatedById;
    data['address'] = address;
    data['address_details'] = addressDetails?.toJson();
    data['division_id'] = divisionId;
    data['district_id'] = districtId;
    data['upazila_id'] = upazilaId;
    data['union_id'] = unionId;
    data['village_id'] = villageId;
    data['lat'] = lat;
    data['lng'] = lng;
    return data;
  }
}

class AddressDetails {
  Division? division;
  District? district;
  Upazila? upazila;
  Union? union;

  AddressDetails({this.division, this.district, this.upazila, this.union});

  AddressDetails.fromJson(Map<String, dynamic> json) {
    division =
        json['division'] != null ? Division.fromJson(json['division']) : null;
    district =
        json['district'] != null ? District.fromJson(json['district']) : null;
    upazila =
        json['upazila'] != null ? Upazila.fromJson(json['upazila']) : null;
    union = json['union'] != null ? Union.fromJson(json['union']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['division'] = division?.toJson();
    data['district'] = district?.toJson();
    data['upazila'] = upazila?.toJson();
    data['union'] = union?.toJson();
    return data;
  }

  String? getShowAbleAddress() {
    String? unionName = '${getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ?? true ? union?.nameEn : union?.nameBn},';

    String? thanaName = '${getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ?? true ? upazila?.nameEn : upazila?.nameBn},';

    String? districtName = '${getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ?? true ? district?.nameEn : district?.nameBn},';

    String? divisionName = '${getStorage.read(PrefKey.keyIsEnglishLanguageSelected) ?? true ? division?.nameEn : division?.nameBn}';

    String? address = "$unionName $thanaName $districtName $divisionName".replaceAll("null,", "").replaceAll(", ,", ",").trim();

    return address.trim();
  }
}
