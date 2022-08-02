import 'package:cmed_user_app_flutter/main/search/domain/dto/search_dto.dart';
import 'package:flutter/cupertino.dart';

import '../../auth/login/domain/dto/user_dto.dart';
import 'i_search_base_repository.dart';
import 'i_search_remote_data_provider.dart';

class SearchRepository implements ISearchBaseRepository {
  final ISearchRemoteDataProvider provider;

  SearchRepository(this.provider);

  @override
  Future<List<SearchDTO>?> receiveData(String param) async {
    final response = await provider.receiveData(param);
    if (response == null) return null;
    print("response:$response");
    return response;
  }

  @override
  Future<LoggedUserDTO> sendData(String param, dynamic data) async {
    final response = await provider.receiveData(param);
    if (response.status.hasError) {
      return Future.error(response.statusText!);
    } else {
      return response.body;
    }
  }
  @override
  Future receivePrescriptionFile(String param) async {
    final response = await provider.receivePrescriptionFile(param);
    if (response == null) return null;
    debugPrint("response:$response");
    if (response.status.hasError) {
      return null;
    } else {
      return response.body;
    }
  }
}
