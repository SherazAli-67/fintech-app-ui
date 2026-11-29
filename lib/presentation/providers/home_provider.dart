import 'package:fintech_app_ui/core/app_data.dart';
import 'package:fintech_app_ui/core/models/debit_card_model.dart';
import 'package:fintech_app_ui/core/models/transaction_model.dart';
import 'package:fintech_app_ui/core/models/user_profile_model.dart';
import 'package:flutter/foundation.dart';

class HomeProvider extends ChangeNotifier {
  UserProfileModel get userProfile => AppData.userProfile;
  List<DebitCardModel> get debitCards => AppData.debitCards;
  List<TransactionModel> get transactions => AppData.transactions;
  int get unreadCount => userProfile.unreadCount;
}
