import 'package:cmed_user_app_flutter/main/healthrecord/domain/dto/measurement_dto.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../widget/cmed_from_to_date_picker.dart';
import '../../../../widget/cmed_header_with_back.dart';
import '../controller/my_health_details_controller.dart';
import 'item_my_health_measurement.dart';

class MyHealthDetails extends GetView<MyHealthDetailsController> {
  static String PATH = '/my_health_details';

  List<Color> gradientColors = [
    const Color(0xff23b6e6),
    const Color(0xff02d39a),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CMEDHeaderWithBack(
                'label_my_health'.tr,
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
                        toDate: controller.toDate.millisecondsSinceEpoch);
                  },
                  onSelectToDate: (data) {
                    DateTime date = data;
                    debugPrint("data: ${(date)}");
                    controller.toDate = data;
                    controller.getScreeningReports(
                        fromDate: controller.fromDate.millisecondsSinceEpoch,
                        toDate: date.millisecondsSinceEpoch);
                  },
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    height: 200,
                    child: Obx(() => LineChart(mainData())),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
  LineChartData mainData() {
    return LineChartData(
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
      titlesData: FlTitlesData(
        show: false,
        rightTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
      ),
      borderData: FlBorderData(
          show: false,
          border: Border.all(color: const Color(0xff37434d), width: 0.1)),
      minX: 0,
      maxX: controller.xMaxValue.value,
      minY: 0,
      maxY: controller.yMaxValue.value,
      lineBarsData: [
        LineChartBarData(
          spots: controller.spotData.value,
          isCurved: true,
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          barWidth: 2,
          isStrokeCapRound: true,
          dotData: FlDotData(
            show: false,
          ),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: gradientColors
                  .map((color) => color.withOpacity(0.3))
                  .toList(),
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
          ),
        ),
      ],
    );
  }
}
