import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:cmed_user_app_flutter/utils/color_util.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/date_utils.dart';
import '../../../../utils/text_utils.dart';
import '../../../../widget/cmed_dropdown_view.dart';
import '../../../../widget/cmed_from_to_date_picker.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../../../masterdata/domain/dto/master_data_dto.dart';
import '../controller/my_health_details_controller.dart';
import 'item_indicator.dart';

class MyHealthDetails extends GetView<MyHealthDetailsController> {
  static String PATH = '/my_health_details';

  List<Color> gradientColors = [
    const Color(0xff02eae2),
    const Color(0xff3bcb35),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CMEDHeaderWithBack(
                "${'label_my_health'.tr} (${controller.screeningReport.value.measurementTypeName})",
                onClickAction: () => {
                  debugPrint("My Health"),
                },
              ),
              const SizedBox(
                height: 8,
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
                child: CMEDFromToDatePicker(
                  selectFromDate: controller.fromDate,
                  selectToDate: controller.toDate,
                  onSelectFromDate: (data) {
                    DateTime date = data;
                    debugPrint("data: ${(date)}");
                    controller.fromDate = data;
                    controller.getScreeningReports(
                        fromDate: date.millisecondsSinceEpoch,
                        toDate: controller.toDate.millisecondsSinceEpoch,
                        timePeriod: controller.tag.value);
                  },
                  onSelectToDate: (data) {
                    DateTime date = data;
                    debugPrint("data: ${(date)}");
                    controller.toDate = data;
                    controller.getScreeningReports(
                        fromDate: controller.fromDate.millisecondsSinceEpoch,
                        toDate: CustomDateUtils.getLastTime(date)
                            .millisecondsSinceEpoch,
                        timePeriod: controller.tag.value);
                  },
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              Visibility(
                visible: controller.isGLU.isTrue,
                child: Row(
                  children: [
                    Expanded(
                        child: CMEDDropdownWidget([
                      MasterDataDTO(labelEn: 'All', labelBn: 'সকল', id: null),
                      MasterDataDTO(
                          labelEn: 'Random', labelBn: 'যেকোনো সময়', id: 9),
                      MasterDataDTO(
                          labelEn: 'Fasting', labelBn: 'খালি পেটে', id: 10),
                      MasterDataDTO(labelEn: 'OGTT', labelBn: 'ওজিটিটি', id: 11)
                    ], dropdownTitle: 'label_all'.tr, onItemSelected: (data) {
                      var d = data as MasterDataDTO;
                      controller.getScreeningReports(
                          fromDate: controller.fromDate.millisecondsSinceEpoch,
                          toDate: controller.toDate.millisecondsSinceEpoch,
                          timePeriod: d.id == null
                              ? null
                              : d.labelEn?.toString().toUpperCase());
                    })),
                  ],
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.only(
                        left: 16, top: 16, bottom: 16, right: 40),
                    height: 400,
                    child: Obx(() => Visibility(
                          visible: controller.isNoDataAvailable.isFalse,
                          child: LineChart(LineChartData(
                            lineTouchData: LineTouchData(touchTooltipData:
                                LineTouchTooltipData(
                                    getTooltipItems: (touchedSpots) {
                              return touchedSpots.map((touchedSpot) {
                                if (controller.isBP.isTrue &&
                                    touchedSpot.barIndex == 1) {
                                  return null;
                                } else {
                                  return LineTooltipItem(
                                      '${controller.getTouchData(touchedSpot)}',
                                      CMEDTextUtils.labelTextStyle
                                          .copyWith(color: Colors.amber));
                                }
                              }).toList();
                            })),
                            gridData: FlGridData(
                              show: true,
                              getDrawingHorizontalLine: (value) {
                                return FlLine(
                                  color: const Color(0xff37434d),
                                  strokeWidth: 0.1,
                                );
                              },
                              getDrawingVerticalLine: (value) {
                                return FlLine(
                                  color: const Color(0xff37434d),
                                  strokeWidth: 0.1,
                                );
                              },
                            ),
                            borderData: FlBorderData(
                                show: false,
                                border: Border.all(
                                    color: const Color(0xff37434d),
                                    width: 0.1)),
                            titlesData: titlesData1,
                            lineBarsData: [
                              LineChartBarData(
                                isCurved: true,
                                color: controller.isBP.isTrue
                                    ? CMEDColor.colorYellow
                                    : null,
                                gradient: controller.isBP.isTrue
                                    ? null
                                    : LinearGradient(
                                        colors: gradientColors,
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                      ),
                                barWidth: 2,
                                isStrokeCapRound: true,
                                dotData: FlDotData(
                                  getDotPainter:
                                      (spot, percent, barData, index) {
                                    return FlDotCirclePainter(
                                      radius: 5.5,
                                      color: controller.getDotColor(index) ??
                                          gradientColors[0],
                                      strokeWidth: 2,
                                      strokeColor: Colors.white,
                                    );
                                  },
                                  show: true,
                                ),
                                belowBarData: controller.isBP.isTrue || controller.isECG.isTrue
                                    ? BarAreaData(show: false)
                                    : BarAreaData(
                                        show: true,
                                        gradient: LinearGradient(
                                          colors: gradientColors
                                              .map((color) =>
                                                  color.withOpacity(0.3))
                                              .toList(),
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                        ),
                                      ),
                                spots: controller.spotData1,
                              ),
                              LineChartBarData(
                                isCurved: true,
                                color: const Color(0xffaa4cfc),
                                barWidth: 2,
                                isStrokeCapRound: true,
                                dotData: FlDotData(
                                  getDotPainter:
                                      (spot, percent, barData, index) {
                                    return FlDotCirclePainter(
                                      radius: 5.5,
                                      color: controller.getDotColor(index) ??
                                          gradientColors[0],
                                      strokeWidth: 2,
                                      strokeColor: Colors.white,
                                    );
                                  },
                                  show: true,
                                ),
                                belowBarData: BarAreaData(
                                  spotsLine: BarAreaSpotsLine(show: false),
                                  show: true,
                                  color: const Color(0x00aa4cfc),
                                ),
                                spots: controller.spotData2,
                              )
                            ],
                            minX: 0,
                            maxX: controller.xMaxValue.value,
                            maxY: controller.yMaxValue.value,
                            minY: 0,
                          )),
                        )),
                  ),
                  Obx(() => Visibility(
                        visible: controller.isNoDataAvailable.isTrue,
                        child: Text(
                          'No health record available within this date range.',
                          style: CMEDTextUtils.labelTextStyle,
                          textAlign: TextAlign.center,
                        ),
                      )),
                  Obx(() => Visibility(
                      visible: controller.isLoading.isTrue,
                      child: const CircularProgressIndicator(color: CMEDColor.colorGreen,)))
                ],
              ),
              Obx(
                () => Visibility(
                  visible: controller.isBP.isTrue &&
                      controller.isNoDataAvailable.isFalse,
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(left: 16),
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(40),
                            color: CMEDColor.colorSystolic),
                      ),
                      Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4, horizontal: 8),
                          child: Text(
                            BPAttribute.getDisplayName(BPAttribute.SYSTOLIC),
                            style: CMEDTextUtils.labelTextStyle,
                          ))
                    ],
                  ),
                ),
              ),
              Obx(
                () => Visibility(
                  visible: controller.isBP.isTrue &&
                      controller.isNoDataAvailable.isFalse,
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(left: 16),
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(40),
                            color: CMEDColor.colorDiastolic),
                      ),
                      Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4, horizontal: 8),
                          child: Text(
                            BPAttribute.getDisplayName(BPAttribute.DIASTOLIC),
                            style: CMEDTextUtils.labelTextStyle,
                          ))
                    ],
                  ),
                ),
              ),
              Obx(
                () => Visibility(
                  visible: controller.isBP.isFalse &&
                      controller.isNoDataAvailable.isFalse,
                  child: Row(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(left: 16),
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(40),
                            color: CMEDColor.colorDiastolic,
                            gradient: LinearGradient(colors: gradientColors)),
                      ),
                      Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4, horizontal: 8),
                          child: Text(
                            controller.screeningReport.value
                                    .measurementTypeName ??
                                "",
                            style: CMEDTextUtils.labelTextStyle,
                          ))
                    ],
                  ),
                ),
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.only(
                      top: 8.0, left: 8.0, right: 8.0, bottom: 16.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                          child: Column(
                        children: [
                          Visibility(
                              visible: controller.isSPO2.isTrue ||
                                  controller.isTEMP.isTrue,
                              child: ItemIndicator(
                                  'label_very_low'.tr, CMEDColor.colorVeryLow)),
                          Visibility(
                              visible: controller.isBP.isTrue ||
                                  controller.isGLU.isTrue ||
                                  controller.isSPO2.isTrue ||
                                  controller.isPULSE.isTrue ||
                                  controller.isTEMP.isTrue,
                              child: ItemIndicator(
                                  'label_low'.tr, CMEDColor.colorLow)),
                          Visibility(
                              visible: controller.isBMI.isTrue,
                              child: ItemIndicator(
                                  'label_underweight'.tr, CMEDColor.underweight)),
                          Visibility(
                              visible: controller.isMUAC.isFalse,
                              child: ItemIndicator(
                                  'label_normal'.tr, CMEDColor.colorNormal)),
                          Visibility(
                              visible: controller.isBP.isTrue,
                              child: ItemIndicator('label_high_normal'.tr,
                                  CMEDColor.colorHighNormal)),
                          Visibility(
                              visible: controller.isBMI.isTrue,
                              child: ItemIndicator('label_overweight'.tr,
                                  CMEDColor.colorPreCondition)),
                          Visibility(
                              visible: controller.isECG.isTrue,
                              child: ItemIndicator('label_anxiety'.tr,
                                  CMEDColor.colorEcgAnxiety)),
                          Visibility(
                              visible: controller.isECG.isTrue,
                              child: ItemIndicator('label_premature_beat'.tr,
                                  CMEDColor.colorEcgPrematureBeat)),
                          Visibility(
                              visible: controller.isECG.isTrue,
                              child: ItemIndicator('label_depression'.tr,
                                  CMEDColor.colorEcgDepression)),
                          Visibility(
                              visible: controller.isECG.isTrue,
                              child: ItemIndicator('label_tachypnea'.tr,
                                  CMEDColor.colorEcgTachypnea)),
                          Visibility(
                              visible: controller.isECG.isTrue,
                              child: ItemIndicator('label_bradypnea'.tr,
                                  CMEDColor.colorEcgBradypnea)),

                        ],
                      )),
                      Expanded(
                          child: Column(
                        children: [
                          Visibility(
                              visible: controller.isGLU.isTrue,
                              child: ItemIndicator(
                                  'label_pre_diabetic'.tr, CMEDColor.colorLow)),
                          Visibility(
                              visible: controller.isGLU.isTrue,
                              child: ItemIndicator('label_diabetic'.tr,
                                  CMEDColor.colorModerate)),
                          Visibility(
                              visible: controller.isBMI.isTrue,
                              child: ItemIndicator(
                                  'label_obese'.tr, CMEDColor.colorModerate)),
                          Visibility(
                              visible: controller.isBMI.isTrue,
                              child: ItemIndicator('label_highly_obese'.tr,
                                  CMEDColor.colorSevere)),
                          Visibility(
                              visible: controller.isTEMP.isTrue,
                              child: ItemIndicator(
                                  'label_high'.tr, CMEDColor.colorLow)),
                          Visibility(
                              visible: controller.isBP.isTrue,
                              child: ItemIndicator(
                                  'label_mild'.tr, CMEDColor.colorMild)),
                          Visibility(
                              visible: controller.isBP.isTrue,
                              child: ItemIndicator('label_moderate'.tr,
                                  CMEDColor.colorModerate)),
                          Visibility(
                              visible: controller.isPULSE.isTrue,
                              child: ItemIndicator(
                                'label_high'.tr,
                                CMEDColor.colorModerate,
                                gradient: CMEDColor.yellowRedGradient,
                              )),
                          Visibility(
                              visible: controller.isBP.isTrue,
                              child: ItemIndicator(
                                  'label_severe'.tr, CMEDColor.colorSevere)),
                          Visibility(
                              visible: controller.isTEMP.isTrue,
                              child: ItemIndicator('label_very_high'.tr,
                                  CMEDColor.colorModerate)),
                          Visibility(
                              visible: controller.isMUAC.isTrue,
                              child: ItemIndicator(
                                  'label_severe_acute_malnutrition'.tr,
                                  CMEDColor.colorModerate)),
                          Visibility(
                              visible: controller.isMUAC.isTrue,
                              child: ItemIndicator(
                                  'label_moderate_acute_malnutrition'.tr,
                                  CMEDColor.colorPreCondition)),
                          Visibility(
                              visible: controller.isECG.isTrue,
                              child: ItemIndicator('label_arrhythmia'.tr,
                                  CMEDColor.colorEcgArrhythmia)),
                          Visibility(
                              visible: controller.isECG.isTrue,
                              child: ItemIndicator('label_sinus_bradycardia'.tr,
                                  CMEDColor.colorEcgSinusBradycardia)),
                          Visibility(
                              visible: controller.isECG.isTrue,
                              child: ItemIndicator('label_atrial_fibrillation_and_flutter'.tr,
                                  CMEDColor.colorEcgAtrialFibrillationAndFlutter)),
                          Visibility(
                              visible: controller.isECG.isTrue,
                              child: ItemIndicator('label_sinus_tachycardia'.tr,
                                  CMEDColor.colorEcgSinusTachycardia)),
                          Visibility(
                              visible: controller.isECG.isTrue,
                              child: ItemIndicator('label_complete_right_bundle_branch_block'.tr,
                                  CMEDColor.colorEcgCompleteRightBundleBranchBlock)),
                        ],
                      )),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  FlTitlesData get titlesData1 => FlTitlesData(
        bottomTitles: AxisTitles(sideTitles: bottomTitles),
        rightTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        leftTitles: AxisTitles(
          sideTitles: leftTitles(),
        ),
      );

  SideTitles get bottomTitles => SideTitles(
        showTitles: true,
        reservedSize: 48,
        interval: controller.getBottomInterval(),
        getTitlesWidget: bottomTitleWidgets,
      );

  SideTitles leftTitles() => SideTitles(
        getTitlesWidget: leftTitleWidgets,
        showTitles: true,
        interval: controller.getInterval(),
        reservedSize: 40,
      );

  Widget leftTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Color(0xff67727d),
      fontWeight: FontWeight.normal,
      fontSize: 12,
    );
    String text = value.toInt().toString();
    if (controller.lastValue.value.toInt() - 4 <= value.toInt() &&
        value.toInt() <= controller.lastValue.value.toInt() + 4) {
      text = "";
    }
    controller.lastValue.value = value;
    return Text(text, style: style, textAlign: TextAlign.left);
  }

  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Color(0xff72719b),
      fontWeight: FontWeight.normal,
      fontSize: 12,
    );
    Widget text = Text(
      "${CustomDateUtils.format(controller.spotDates[value.toInt()], format: CustomDateUtils.HH_MM_A)}\n${CustomDateUtils.format(controller.spotDates[value.toInt()], format: CustomDateUtils.DD_MMM_YYYY)}",
      style: style,
      textAlign: TextAlign.center,
    );

    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 10,
      child: text,
    );
  }
}
