import 'package:fintech_app_ui/constants/string_const.dart';
import 'package:fintech_app_ui/core/app_colors.dart';
import 'package:fintech_app_ui/core/asset_res.dart';
import 'package:fintech_app_ui/core/models/category_spend_model.dart';
import 'package:fintech_app_ui/core/models/contact_model.dart';
import 'package:fintech_app_ui/core/models/debit_card_model.dart';
import 'package:fintech_app_ui/core/models/statistics_filter_model.dart';
import 'package:fintech_app_ui/core/models/transaction_model.dart';
import 'package:fintech_app_ui/core/models/user_profile_model.dart';

class AppData {
  static const userProfile = UserProfileModel(
    initials: 'BO',
    name: 'Bessie Ortiz',
    avatarColor: AppColors.avatarPink,
    unreadCount: 2,
    totalBalance: '\$1,224.00',
  );

  static const selectedCardNumber = '9250';

  static const sendMoneyContact = ContactModel(
    initials: 'DC',
    name: 'Debra Castillo',
    avatarColor: AppColors.contactAvatar,
  );

  static const monthlyTotal = StringConst.monthlyTotal;

  static const statisticsFilters = [
    StatisticsFilterModel(label: StringConst.filterFebruary, isActive: true),
    StatisticsFilterModel(label: StringConst.filterAllAccounts),
    StatisticsFilterModel(label: StringConst.filterNoTranslation),
  ];

  static const categorySpends = [
    CategorySpendModel(
      name: 'Supermarkets',
      transactionCount: '8 transactions',
      amount: '\$556.97',
      icon: AssetRes.icSupermarket,
      backgroundColor: AppColors.categorySupermarket,
    ),
    CategorySpendModel(
      name: 'Restaurants',
      transactionCount: '3 transactions',
      amount: '\$522.75',
      icon: AssetRes.icRestaurant,
      backgroundColor: AppColors.categoryRestaurant,
    ),
    CategorySpendModel(
      name: 'Taxi',
      transactionCount: '14 transactions',
      amount: '\$164.59',
      icon: AssetRes.icTaxi,
      backgroundColor: AppColors.categoryTaxi,
    ),
    CategorySpendModel(
      name: 'Clothes',
      transactionCount: '2 transactions',
      amount: '\$116.66',
      icon: AssetRes.icClothes,
      backgroundColor: AppColors.categoryClothes,
    ),
    CategorySpendModel(
      name: 'Other',
      transactionCount: '8 transactions',
      amount: '\$132.75',
      icon: AssetRes.icOther,
      backgroundColor: AppColors.categoryOther,
    ),
  ];

  static const debitCards = [
    DebitCardModel(
      label: 'Debit card',
      balance: '782.00',
      holderName: 'Bessie Ortiz',
      maskedNumber: '** 9250',
      backgroundColor: AppColors.cardPurple,
    ),
    DebitCardModel(
      label: 'Debit card',
      balance: '442.00',
      holderName: 'Bessie Ortiz',
      maskedNumber: '** 1406',
      backgroundColor: AppColors.cardYellow,
    ),
  ];

  static const transactions = [
    TransactionModel(
      title: 'Starbucks',
      date: '17 Feb',
      amount: '-\$12.50',
      isIncome: false,
      avatarText: '✳',
      avatarColor: AppColors.starbucksGreen,
      avatarType: .glyph,
    ),
    TransactionModel(
      title: 'Reddit',
      date: '16 Feb',
      amount: '-\$3.90',
      isIncome: false,
      avatarText: '●',
      avatarColor: AppColors.redditOrange,
      avatarType: .glyph,
    ),
    TransactionModel(
      title: 'Ralph Collins',
      date: '15 Feb',
      amount: '+\$25.75',
      isIncome: true,
      avatarText: 'RC',
      avatarColor: AppColors.ralphBrown,
      avatarSecondaryColor: AppColors.ralphTan,
      avatarType: .initials,
    ),
    TransactionModel(
      title: 'Spotify',
      date: '13 Feb',
      amount: '-\$14.99',
      isIncome: false,
      avatarText: '≋',
      avatarColor: AppColors.spotifyGreen,
      avatarType: .glyph,
    ),
    TransactionModel(
      title: 'Uber',
      date: '13 Feb',
      amount: '-\$28.00',
      isIncome: false,
      avatarText: 'Uber',
      avatarColor: AppColors.uberBlack,
      avatarType: .label,
    ),
    TransactionModel(
      title: 'Starbucks',
      date: '17 Feb',
      amount: '-\$12.50',
      isIncome: false,
      avatarText: '✳',
      avatarColor: AppColors.starbucksGreen,
      avatarType: .glyph,
    ),
    TransactionModel(
      title: 'Reddit',
      date: '16 Feb',
      amount: '-\$3.90',
      isIncome: false,
      avatarText: '●',
      avatarColor: AppColors.redditOrange,
      avatarType: .glyph,
    ),
  ];
}
