import 'package:cmed_user_app_flutter/base/base_stateful_widget.dart';
import 'package:cmed_user_app_flutter/widget/bottomsheet/bottom_sheet_navigator.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../utils/color_util.dart';

class CMEDFilteringAndSortOption extends BaseStatefulWidget {
  Function? onClickSortButton;
  Function? onClickFilterButton;
  Widget filteringOptionUI;
  int? selectedItemPosition;

  CMEDFilteringAndSortOption(this.filteringOptionUI,
      {Key? key, this.onClickSortButton,this.selectedItemPosition})
      : super(key: key);

  @override
  State<CMEDFilteringAndSortOption> createState() =>
      _CMEDFilteringAndSortOptionState();
}

class _CMEDFilteringAndSortOptionState
    extends State<CMEDFilteringAndSortOption> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0.0),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                  flex: 1,
                  child: Card(
                    margin: const EdgeInsets.symmetric(horizontal: 0),
                    shadowColor: CMEDColor.cardShadowColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(2.0),
                    ),
                    elevation: 2,
                    child: InkWell(
                      splashColor: CMEDColor.accentBackgroundColor,
                      onTap: () {
                        CMEDBottomSheetNavigator.openSortBottomSheet(widget.onClickSortButton??(data){},selectedItemPosition:widget.selectedItemPosition);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.sort,
                              color: CMEDColor.primaryColor,
                              size: 18,
                            ),
                            const SizedBox(
                              width: 4,
                            ),
                            Text('label_sort'.tr,
                                style: const TextStyle(
                                    color: CMEDColor.primaryColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                  )),
              const SizedBox(
                width: 8,
              ),
              Expanded(
                  flex: 1,
                  child: Card(
                    margin: const EdgeInsets.symmetric(horizontal: 0),
                    shadowColor: CMEDColor.cardShadowColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(2.0),
                    ),
                    elevation: 2,
                    child: InkWell(
                      splashColor: CMEDColor.accentBackgroundColor,
                      onTap: () {
                        CMEDBottomSheetNavigator.openFilteringBottomSheet(
                            widget.filteringOptionUI);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.filter_list_alt,
                              color: CMEDColor.primaryColor,
                              size: 18,
                            ),
                            const SizedBox(
                              width: 4,
                            ),
                            Text('label_filter'.tr,
                                style: const TextStyle(
                                    color: CMEDColor.primaryColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ),
                  )),
            ],
          ),
        ],
      ),
    );
  }
}
