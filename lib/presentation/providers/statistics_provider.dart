import 'package:fintech_app_ui/core/app_data.dart';
import 'package:fintech_app_ui/core/models/category_spend_model.dart';
import 'package:fintech_app_ui/core/models/statistics_filter_model.dart';
import 'package:flutter/foundation.dart';

class StatisticsProvider extends ChangeNotifier {
  String get monthlyTotal => AppData.monthlyTotal;
  List<StatisticsFilterModel> get filters => AppData.statisticsFilters;
  List<CategorySpendModel> get categories => AppData.categorySpends;
}
