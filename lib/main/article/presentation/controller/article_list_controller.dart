import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../../base/base_controller.dart';
import '../../domain/dto/article_dto.dart';

class ArticleListController extends IBaseController {
  var list = <ArticleDTO>[].obs;

  @override
  void onInit() {
    super.onInit();
    getArticleList();
  }

  getArticleList() {
    _loadJsonData().then((value) => {
          list.clear(),
          list.value = ArticleDTO.listFromJson(jsonDecode(value)),
        });
  }

  Future<String> _loadJsonData() async {
    return await rootBundle.loadString('assets/json/article_provider.json');
  }
}
