import 'package:flutter/material.dart';

import 'i_contact_cmed_base_repository.dart';
import 'i_contact_cmed_remote_data_provider.dart';

class ContactCMEDRepository implements IContactCMEDBaseRepository {
  final IContactCMEDRemoteDataProvider provider;

  ContactCMEDRepository(this.provider);

  @override
  Future receiveData(String param) async {
    final response = await provider.receiveData(param);
    if (response == null) return null;
    debugPrint("response:$response");
    return response;
    // if (response.status.hasError) {
    //   return null;
    // } else {
    //   return response.body;
    // }
  }

  @override
  Future sendData(String param, dynamic data) async {
    final response = await provider.receiveData(param);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    } else {
      return response.body;
    }
  }
}
