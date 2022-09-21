import 'package:flutter/cupertino.dart';


import '../base/base_controller.dart';

abstract class BasePaginationController extends IBaseController {

  final scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(scrollListener);

  }

  bool isLoadMore(){
    return scrollController.offset >= scrollController.position.maxScrollExtent && !scrollController.position.outOfRange;
  }

  scrollListener(){

  }

}