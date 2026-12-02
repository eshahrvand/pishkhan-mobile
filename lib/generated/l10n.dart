// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `پیشخوان مجازی رسالت`
  String get appTitle {
    return Intl.message(
      'پیشخوان مجازی رسالت',
      name: 'appTitle',
      desc: '',
      args: [],
    );
  }

  /// `تغییر شماره همراه`
  String get changeMobileTitle {
    return Intl.message(
      'تغییر شماره همراه',
      name: 'changeMobileTitle',
      desc: '',
      args: [],
    );
  }

  /// `بازگشت`
  String get backLabel {
    return Intl.message(
      'بازگشت',
      name: 'backLabel',
      desc: '',
      args: [],
    );
  }

  /// `بستن`
  String get closeLabel {
    return Intl.message(
      'بستن',
      name: 'closeLabel',
      desc: '',
      args: [],
    );
  }

  /// `فهرست خدمات`
  String get servicesMenuLabel {
    return Intl.message(
      'فهرست خدمات',
      name: 'servicesMenuLabel',
      desc: '',
      args: [],
    );
  }

  /// `برای تغییر شماره همراه ورود به پیشخوان اطلاعات زیر را وارد کنید`
  String get changeMobileDescription {
    return Intl.message(
      'برای تغییر شماره همراه ورود به پیشخوان اطلاعات زیر را وارد کنید',
      name: 'changeMobileDescription',
      desc: '',
      args: [],
    );
  }

  /// `ورود با کد ملی`
  String get loginTitle {
    return Intl.message(
      'ورود با کد ملی',
      name: 'loginTitle',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی | شماره ملی | کد اتباع`
  String get loginNationalIdHint {
    return Intl.message(
      'کد ملی | شماره ملی | کد اتباع',
      name: 'loginNationalIdHint',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی | شماره ملی خود را وارد کنید`
  String get changeNationalIdHint {
    return Intl.message(
      'کد ملی | شماره ملی خود را وارد کنید',
      name: 'changeNationalIdHint',
      desc: '',
      args: [],
    );
  }

  /// `شماره همراه خود را وارد کنید`
  String get loginPhoneHint {
    return Intl.message(
      'شماره همراه خود را وارد کنید',
      name: 'loginPhoneHint',
      desc: '',
      args: [],
    );
  }

  /// `شماره همراه جدید خود را وارد کنید`
  String get changePhoneHint {
    return Intl.message(
      'شماره همراه جدید خود را وارد کنید',
      name: 'changePhoneHint',
      desc: '',
      args: [],
    );
  }

  /// `تغییر شماره همراه`
  String get changePhoneAction {
    return Intl.message(
      'تغییر شماره همراه',
      name: 'changePhoneAction',
      desc: '',
      args: [],
    );
  }

  /// `درخواست کد دو عاملی`
  String get requestTwoFactorCode {
    return Intl.message(
      'درخواست کد دو عاملی',
      name: 'requestTwoFactorCode',
      desc: '',
      args: [],
    );
  }

  /// `درخواست ارسال رمز`
  String get requestOtp {
    return Intl.message(
      'درخواست ارسال رمز',
      name: 'requestOtp',
      desc: '',
      args: [],
    );
  }

  /// `شماره باید با کد ملی دارنده حساب مطابقت داشته باشد`
  String get phoneOwnershipNotice {
    return Intl.message(
      'شماره باید با کد ملی دارنده حساب مطابقت داشته باشد',
      name: 'phoneOwnershipNotice',
      desc: '',
      args: [],
    );
  }

  /// `کد روبرو را وارد کنید`
  String get captchaHint {
    return Intl.message(
      'کد روبرو را وارد کنید',
      name: 'captchaHint',
      desc: '',
      args: [],
    );
  }

  /// `رمز پویای ارسال شده به شماره {phone} را وارد کنید.`
  String otpSentMessage(String phone) {
    return Intl.message(
      'رمز پویای ارسال شده به شماره $phone را وارد کنید.',
      name: 'otpSentMessage',
      desc: '',
      args: [phone],
    );
  }

  /// `وارد کردن رمز`
  String get otpHint {
    return Intl.message(
      'وارد کردن رمز',
      name: 'otpHint',
      desc: '',
      args: [],
    );
  }

  /// `ثبت درخواست`
  String get submitRequest {
    return Intl.message(
      'ثبت درخواست',
      name: 'submitRequest',
      desc: '',
      args: [],
    );
  }

  /// `ورود به پیشخوان`
  String get enterDashboard {
    return Intl.message(
      'ورود به پیشخوان',
      name: 'enterDashboard',
      desc: '',
      args: [],
    );
  }

  /// `ارسال مجدد`
  String get resendOtp {
    return Intl.message(
      'ارسال مجدد',
      name: 'resendOtp',
      desc: '',
      args: [],
    );
  }

  /// `لیست خدمات`
  String get servicesList {
    return Intl.message(
      'لیست خدمات',
      name: 'servicesList',
      desc: '',
      args: [],
    );
  }

  /// `خدمات بدون نیاز به لاگین`
  String get guestServices {
    return Intl.message(
      'خدمات بدون نیاز به لاگین',
      name: 'guestServices',
      desc: '',
      args: [],
    );
  }

  /// `گزارش تمکن`
  String get assetReport {
    return Intl.message(
      'گزارش تمکن',
      name: 'assetReport',
      desc: '',
      args: [],
    );
  }

  /// `تغییر تلفن همراه`
  String get changeMobileService {
    return Intl.message(
      'تغییر تلفن همراه',
      name: 'changeMobileService',
      desc: '',
      args: [],
    );
  }

  /// `وضعیت درخواست`
  String get requestStatus {
    return Intl.message(
      'وضعیت درخواست',
      name: 'requestStatus',
      desc: '',
      args: [],
    );
  }

  /// `انحصار وراثت`
  String get inheritance {
    return Intl.message(
      'انحصار وراثت',
      name: 'inheritance',
      desc: '',
      args: [],
    );
  }

  /// `لینک‌های مرتبط`
  String get relatedLinks {
    return Intl.message(
      'لینک‌های مرتبط',
      name: 'relatedLinks',
      desc: '',
      args: [],
    );
  }

  /// `همراه بانک`
  String get mobileBank {
    return Intl.message(
      'همراه بانک',
      name: 'mobileBank',
      desc: '',
      args: [],
    );
  }

  /// `اینترنت بانک`
  String get internetBank {
    return Intl.message(
      'اینترنت بانک',
      name: 'internetBank',
      desc: '',
      args: [],
    );
  }

  /// `مرکز ارتباط با اعضاء`
  String get memberContactCenter {
    return Intl.message(
      'مرکز ارتباط با اعضاء',
      name: 'memberContactCenter',
      desc: '',
      args: [],
    );
  }

  /// `ام رسالت`
  String get resalatApp {
    return Intl.message(
      'ام رسالت',
      name: 'resalatApp',
      desc: '',
      args: [],
    );
  }

  /// `نکات امنیتی`
  String get securityTips {
    return Intl.message(
      'نکات امنیتی',
      name: 'securityTips',
      desc: '',
      args: [],
    );
  }

  /// `راهنمای بروزرسانی`
  String get updateGuide {
    return Intl.message(
      'راهنمای بروزرسانی',
      name: 'updateGuide',
      desc: '',
      args: [],
    );
  }

  /// `مانی عزیز، صبح بخیر`
  String get dashboardGreeting {
    return Intl.message(
      'مانی عزیز، صبح بخیر',
      name: 'dashboardGreeting',
      desc: '',
      args: [],
    );
  }

  /// `به پیشخوان مجازی رسالت خوش آمدید`
  String get dashboardWelcomeMessage {
    return Intl.message(
      'به پیشخوان مجازی رسالت خوش آمدید',
      name: 'dashboardWelcomeMessage',
      desc: '',
      args: [],
    );
  }

  /// `موجودی کیف پول`
  String get walletBalanceTitle {
    return Intl.message(
      'موجودی کیف پول',
      name: 'walletBalanceTitle',
      desc: '',
      args: [],
    );
  }

  /// `ریال`
  String get rialCurrency {
    return Intl.message(
      'ریال',
      name: 'rialCurrency',
      desc: '',
      args: [],
    );
  }

  /// `۱٬۲۰۰٬۰۰۰`
  String get dashboardWalletBalance {
    return Intl.message(
      '۱٬۲۰۰٬۰۰۰',
      name: 'dashboardWalletBalance',
      desc: '',
      args: [],
    );
  }

  /// `خدمات سپرده`
  String get depositServices {
    return Intl.message(
      'خدمات سپرده',
      name: 'depositServices',
      desc: '',
      args: [],
    );
  }

  /// `تنظیمات ارسال پیامک`
  String get smsSettings {
    return Intl.message(
      'تنظیمات ارسال پیامک',
      name: 'smsSettings',
      desc: '',
      args: [],
    );
  }

  /// `معرفی نماینده`
  String get introduceAgent {
    return Intl.message(
      'معرفی نماینده',
      name: 'introduceAgent',
      desc: '',
      args: [],
    );
  }

  /// `گواهی تمکن مالی`
  String get financialCertificate {
    return Intl.message(
      'گواهی تمکن مالی',
      name: 'financialCertificate',
      desc: '',
      args: [],
    );
  }

  /// `صورتحساب، معدل موجودی`
  String get balanceAverageStatement {
    return Intl.message(
      'صورتحساب، معدل موجودی',
      name: 'balanceAverageStatement',
      desc: '',
      args: [],
    );
  }

  /// `خدمات کارت`
  String get cardServices {
    return Intl.message(
      'خدمات کارت',
      name: 'cardServices',
      desc: '',
      args: [],
    );
  }

  /// `مسدودی کارت`
  String get blockCard {
    return Intl.message(
      'مسدودی کارت',
      name: 'blockCard',
      desc: '',
      args: [],
    );
  }

  /// `تغییر سپرده متصل به کارت`
  String get changeCardDeposit {
    return Intl.message(
      'تغییر سپرده متصل به کارت',
      name: 'changeCardDeposit',
      desc: '',
      args: [],
    );
  }

  /// `صدور رمز اول /دوم کارت`
  String get cardPasswordIssue {
    return Intl.message(
      'صدور رمز اول /دوم کارت',
      name: 'cardPasswordIssue',
      desc: '',
      args: [],
    );
  }

  /// `صدور رسالت کارت`
  String get issueResalatCard {
    return Intl.message(
      'صدور رسالت کارت',
      name: 'issueResalatCard',
      desc: '',
      args: [],
    );
  }

  /// `خدمات وام`
  String get loanServices {
    return Intl.message(
      'خدمات وام',
      name: 'loanServices',
      desc: '',
      args: [],
    );
  }

  /// `تغییر سپرده جهت کسر اقساط`
  String get changeInstallmentDeposit {
    return Intl.message(
      'تغییر سپرده جهت کسر اقساط',
      name: 'changeInstallmentDeposit',
      desc: '',
      args: [],
    );
  }

  /// `تجمیع اعتبار سپرده`
  String get consolidateDepositCredit {
    return Intl.message(
      'تجمیع اعتبار سپرده',
      name: 'consolidateDepositCredit',
      desc: '',
      args: [],
    );
  }

  /// `معرفی وام`
  String get introduceLoan {
    return Intl.message(
      'معرفی وام',
      name: 'introduceLoan',
      desc: '',
      args: [],
    );
  }

  /// `برآورد وام`
  String get loanEstimate {
    return Intl.message(
      'برآورد وام',
      name: 'loanEstimate',
      desc: '',
      args: [],
    );
  }

  /// `خدمات منتخب`
  String get selectedServices {
    return Intl.message(
      'خدمات منتخب',
      name: 'selectedServices',
      desc: '',
      args: [],
    );
  }

  /// `سپرده وکالتی`
  String get depositMandate {
    return Intl.message(
      'سپرده وکالتی',
      name: 'depositMandate',
      desc: '',
      args: [],
    );
  }

  /// `صدور دسته چک`
  String get issueChequeBook {
    return Intl.message(
      'صدور دسته چک',
      name: 'issueChequeBook',
      desc: '',
      args: [],
    );
  }

  /// `تنظیمات اینترنت بانک`
  String get internetBankSettings {
    return Intl.message(
      'تنظیمات اینترنت بانک',
      name: 'internetBankSettings',
      desc: '',
      args: [],
    );
  }

  /// `تنظیمات موبایل بانک`
  String get mobileBankSettings {
    return Intl.message(
      'تنظیمات موبایل بانک',
      name: 'mobileBankSettings',
      desc: '',
      args: [],
    );
  }

  /// `آخرین درخواست‌های بروز شده`
  String get latestUpdatedRequests {
    return Intl.message(
      'آخرین درخواست‌های بروز شده',
      name: 'latestUpdatedRequests',
      desc: '',
      args: [],
    );
  }

  /// `درخواست تغییر سپرده جهت کسر اقساط`
  String get dashboardRequestTitle {
    return Intl.message(
      'درخواست تغییر سپرده جهت کسر اقساط',
      name: 'dashboardRequestTitle',
      desc: '',
      args: [],
    );
  }

  /// `شناسه درخواست`
  String get requestIdentifier {
    return Intl.message(
      'شناسه درخواست',
      name: 'requestIdentifier',
      desc: '',
      args: [],
    );
  }

  /// `انجام شده خودکار`
  String get automaticCompleted {
    return Intl.message(
      'انجام شده خودکار',
      name: 'automaticCompleted',
      desc: '',
      args: [],
    );
  }

  /// `۱۳۷/۴۸۷۵۶۷`
  String get dashboardRequestNumber {
    return Intl.message(
      '۱۳۷/۴۸۷۵۶۷',
      name: 'dashboardRequestNumber',
      desc: '',
      args: [],
    );
  }

  /// `2024/09/16 | ۱۲:۴۵`
  String get dashboardRequestDate {
    return Intl.message(
      '2024/09/16 | ۱۲:۴۵',
      name: 'dashboardRequestDate',
      desc: '',
      args: [],
    );
  }

  /// `پروفایل`
  String get profileLabel {
    return Intl.message(
      'پروفایل',
      name: 'profileLabel',
      desc: '',
      args: [],
    );
  }

  /// `اعلان‌ها`
  String get notificationsLabel {
    return Intl.message(
      'اعلان‌ها',
      name: 'notificationsLabel',
      desc: '',
      args: [],
    );
  }

  /// `دستیار هوشمند`
  String get dashboardAssistant {
    return Intl.message(
      'دستیار هوشمند',
      name: 'dashboardAssistant',
      desc: '',
      args: [],
    );
  }

  /// `به رِسو بسپار!`
  String get dashboardResoTitle {
    return Intl.message(
      'به رِسو بسپار!',
      name: 'dashboardResoTitle',
      desc: '',
      args: [],
    );
  }

  /// `رِسو فقط جواب نمی‌ده؛ خودش دست‌به‌کار می‌شه.`
  String get dashboardResoDescription {
    return Intl.message(
      'رِسو فقط جواب نمی‌ده؛ خودش دست‌به‌کار می‌شه.',
      name: 'dashboardResoDescription',
      desc: '',
      args: [],
    );
  }

  /// `سوالت رو بنویس...`
  String get dashboardPromptHint {
    return Intl.message(
      'سوالت رو بنویس...',
      name: 'dashboardPromptHint',
      desc: '',
      args: [],
    );
  }

  /// `ارسال سوال`
  String get dashboardSendPrompt {
    return Intl.message(
      'ارسال سوال',
      name: 'dashboardSendPrompt',
      desc: '',
      args: [],
    );
  }

  /// `خدمات بانک رسالت`
  String get dashboardBankServices {
    return Intl.message(
      'خدمات بانک رسالت',
      name: 'dashboardBankServices',
      desc: '',
      args: [],
    );
  }

  /// `تنظیم خدمات منتخب`
  String get dashboardCustomize {
    return Intl.message(
      'تنظیم خدمات منتخب',
      name: 'dashboardCustomize',
      desc: '',
      args: [],
    );
  }

  /// `منتخب شما`
  String get dashboardYourFavorites {
    return Intl.message(
      'منتخب شما',
      name: 'dashboardYourFavorites',
      desc: '',
      args: [],
    );
  }

  /// `حداکثر ۸ تا مورد رو می‌تونی انتخاب کنی.`
  String get dashboardFavoritesLimit {
    return Intl.message(
      'حداکثر ۸ تا مورد رو می‌تونی انتخاب کنی.',
      name: 'dashboardFavoritesLimit',
      desc: '',
      args: [],
    );
  }

  /// `افزودن مورد جدید`
  String get dashboardAddService {
    return Intl.message(
      'افزودن مورد جدید',
      name: 'dashboardAddService',
      desc: '',
      args: [],
    );
  }

  /// `حذف`
  String get dashboardRemoveService {
    return Intl.message(
      'حذف',
      name: 'dashboardRemoveService',
      desc: '',
      args: [],
    );
  }

  /// `تایید`
  String get dashboardConfirm {
    return Intl.message(
      'تایید',
      name: 'dashboardConfirm',
      desc: '',
      args: [],
    );
  }

  /// `انصراف`
  String get dashboardCancel {
    return Intl.message(
      'انصراف',
      name: 'dashboardCancel',
      desc: '',
      args: [],
    );
  }

  /// `بازنشانی تنظیمات`
  String get dashboardResetTitle {
    return Intl.message(
      'بازنشانی تنظیمات',
      name: 'dashboardResetTitle',
      desc: '',
      args: [],
    );
  }

  /// `با بازنشانی تنظیمات، همه تغییراتت از بین می‌ره و به حالت اولیه برمی‌گرده.\nمطمئنی می‌خوای به تنظیمات اولیه برگردی؟`
  String get dashboardResetDescription {
    return Intl.message(
      'با بازنشانی تنظیمات، همه تغییراتت از بین می‌ره و به حالت اولیه برمی‌گرده.\nمطمئنی می‌خوای به تنظیمات اولیه برگردی؟',
      name: 'dashboardResetDescription',
      desc: '',
      args: [],
    );
  }

  /// `بازنشانی تنظیمات`
  String get dashboardResetConfirm {
    return Intl.message(
      'بازنشانی تنظیمات',
      name: 'dashboardResetConfirm',
      desc: '',
      args: [],
    );
  }

  /// `جستجو`
  String get dashboardSearchHint {
    return Intl.message(
      'جستجو',
      name: 'dashboardSearchHint',
      desc: '',
      args: [],
    );
  }

  /// `خدمتی پیدا نشد`
  String get dashboardNoServices {
    return Intl.message(
      'خدمتی پیدا نشد',
      name: 'dashboardNoServices',
      desc: '',
      args: [],
    );
  }

  /// `داشبورد`
  String get dashboardTab {
    return Intl.message(
      'داشبورد',
      name: 'dashboardTab',
      desc: '',
      args: [],
    );
  }

  /// `کارت`
  String get dashboardCardsTab {
    return Intl.message(
      'کارت',
      name: 'dashboardCardsTab',
      desc: '',
      args: [],
    );
  }

  /// `سپرده`
  String get dashboardDepositsTab {
    return Intl.message(
      'سپرده',
      name: 'dashboardDepositsTab',
      desc: '',
      args: [],
    );
  }

  /// `وام`
  String get dashboardLoansTab {
    return Intl.message(
      'وام',
      name: 'dashboardLoansTab',
      desc: '',
      args: [],
    );
  }

  /// `اعلانات`
  String get notificationTitle {
    return Intl.message(
      'اعلانات',
      name: 'notificationTitle',
      desc: '',
      args: [],
    );
  }

  /// `خواندن همه`
  String get notificationReadAll {
    return Intl.message(
      'خواندن همه',
      name: 'notificationReadAll',
      desc: '',
      args: [],
    );
  }

  /// `پیام‌های جدید`
  String get notificationNew {
    return Intl.message(
      'پیام‌های جدید',
      name: 'notificationNew',
      desc: '',
      args: [],
    );
  }

  /// `پیام‌های خوانده شده`
  String get notificationRead {
    return Intl.message(
      'پیام‌های خوانده شده',
      name: 'notificationRead',
      desc: '',
      args: [],
    );
  }

  /// `عنوان`
  String get notificationSubject {
    return Intl.message(
      'عنوان',
      name: 'notificationSubject',
      desc: '',
      args: [],
    );
  }

  /// `پیامی ندارید`
  String get notificationEmpty {
    return Intl.message(
      'پیامی ندارید',
      name: 'notificationEmpty',
      desc: '',
      args: [],
    );
  }

  /// `امروز`
  String get notificationToday {
    return Intl.message(
      'امروز',
      name: 'notificationToday',
      desc: '',
      args: [],
    );
  }

  /// `دیروز`
  String get notificationYesterday {
    return Intl.message(
      'دیروز',
      name: 'notificationYesterday',
      desc: '',
      args: [],
    );
  }

  /// `۵ روز پیش`
  String get notificationFiveDays {
    return Intl.message(
      '۵ روز پیش',
      name: 'notificationFiveDays',
      desc: '',
      args: [],
    );
  }

  /// `۷ روز پیش`
  String get notificationSevenDays {
    return Intl.message(
      '۷ روز پیش',
      name: 'notificationSevenDays',
      desc: '',
      args: [],
    );
  }

  /// `۱۶ شهريور ۱۴۰۵`
  String get notificationSampleDate {
    return Intl.message(
      '۱۶ شهريور ۱۴۰۵',
      name: 'notificationSampleDate',
      desc: '',
      args: [],
    );
  }

  /// `با سرمایه خودت وام بگیر`
  String get notificationLoanTitle {
    return Intl.message(
      'با سرمایه خودت وام بگیر',
      name: 'notificationLoanTitle',
      desc: '',
      args: [],
    );
  }

  /// `وام با وثیقه`
  String get notificationLoanSubtitle {
    return Intl.message(
      'وام با وثیقه',
      name: 'notificationLoanSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `سرمایه گداری تمام عیار`
  String get notificationInvestmentTitle {
    return Intl.message(
      'سرمایه گداری تمام عیار',
      name: 'notificationInvestmentTitle',
      desc: '',
      args: [],
    );
  }

  /// `معامله راحت و سریع طلا با تسویه آنی`
  String get notificationInvestmentSubtitle {
    return Intl.message(
      'معامله راحت و سریع طلا با تسویه آنی',
      name: 'notificationInvestmentSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `مراقب کلاهبرداران باشید⚠️`
  String get notificationSecurityTitle {
    return Intl.message(
      'مراقب کلاهبرداران باشید⚠️',
      name: 'notificationSecurityTitle',
      desc: '',
      args: [],
    );
  }

  /// `نکاتی برای افزایش امنیت حساب`
  String get notificationSecuritySubtitle {
    return Intl.message(
      'نکاتی برای افزایش امنیت حساب',
      name: 'notificationSecuritySubtitle',
      desc: '',
      args: [],
    );
  }

  /// `سلام! این روزا ممکنه پیام‌هایی از طرف آدمای سودجو به دستتون برسه که خودشون رو جای تیم پشتیبانی جا می‌زنن. برای اینکه حسابتون همیشه امن بمونه، حواستون به این چند تا نکته باشه:`
  String get notificationSecurityIntro {
    return Intl.message(
      'سلام! این روزا ممکنه پیام‌هایی از طرف آدمای سودجو به دستتون برسه که خودشون رو جای تیم پشتیبانی جا می‌زنن. برای اینکه حسابتون همیشه امن بمونه، حواستون به این چند تا نکته باشه:',
      name: 'notificationSecurityIntro',
      desc: '',
      args: [],
    );
  }

  /// `برای اینکه گیر کلاهبردارها نیفتی و حسابت همیشه امن بمونه، حواست به این چند تا مورد باشه:`
  String get notificationSecurityAdvice {
    return Intl.message(
      'برای اینکه گیر کلاهبردارها نیفتی و حسابت همیشه امن بمونه، حواست به این چند تا مورد باشه:',
      name: 'notificationSecurityAdvice',
      desc: '',
      args: [],
    );
  }

  /// `کد ورودت رو به کسی نده: ما تو تیم پشتیبانی هیچ‌وقت رمز یا کد تاییدی که برات پیامک می‌شه رو ازت نمی‌خوایم.`
  String get notificationSecurityCode {
    return Intl.message(
      'کد ورودت رو به کسی نده: ما تو تیم پشتیبانی هیچ‌وقت رمز یا کد تاییدی که برات پیامک می‌شه رو ازت نمی‌خوایم.',
      name: 'notificationSecurityCode',
      desc: '',
      args: [],
    );
  }

  /// `لینک‌های مشکوک رو باز نکن: اگه پیامی با یه لینک ناشناس برات اومد که می‌گفت «حسابت مسدود شده» یا «برنده شدی»، اصلاً روش کلیک نکن.`
  String get notificationSecurityLinks {
    return Intl.message(
      'لینک‌های مشکوک رو باز نکن: اگه پیامی با یه لینک ناشناس برات اومد که می‌گفت «حسابت مسدود شده» یا «برنده شدی»، اصلاً روش کلیک نکن.',
      name: 'notificationSecurityLinks',
      desc: '',
      args: [],
    );
  }

  /// `فقط از راه‌های رسمی در ارتباط باش: همیشه مطمئن شو پیامی که می‌گیری از طرف شماره‌ها یا اکانت‌های رسمی خودمون باشه.`
  String get notificationSecurityOfficial {
    return Intl.message(
      'فقط از راه‌های رسمی در ارتباط باش: همیشه مطمئن شو پیامی که می‌گیری از طرف شماره‌ها یا اکانت‌های رسمی خودمون باشه.',
      name: 'notificationSecurityOfficial',
      desc: '',
      args: [],
    );
  }

  /// `اگه با مورد مشکوکی برخورد کردی، همون لحظه به ما خبر بده تا سریع چکش کنیم.`
  String get notificationSecurityClosing {
    return Intl.message(
      'اگه با مورد مشکوکی برخورد کردی، همون لحظه به ما خبر بده تا سریع چکش کنیم.',
      name: 'notificationSecurityClosing',
      desc: '',
      args: [],
    );
  }

  /// `برای ورود به حساب کاربری اطلاعات زیر را وارد کنید`
  String get loginDescription {
    return Intl.message(
      'برای ورود به حساب کاربری اطلاعات زیر را وارد کنید',
      name: 'loginDescription',
      desc: '',
      args: [],
    );
  }

  /// `کد ارسال شد.`
  String get otpSentTitle {
    return Intl.message(
      'کد ارسال شد.',
      name: 'otpSentTitle',
      desc: '',
      args: [],
    );
  }

  /// `تازه‌سازی کد امنیتی`
  String get refreshCaptcha {
    return Intl.message(
      'تازه‌سازی کد امنیتی',
      name: 'refreshCaptcha',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی ۱۰ رقمی را وارد کنید`
  String get authInvalidNationalId {
    return Intl.message(
      'کد ملی ۱۰ رقمی را وارد کنید',
      name: 'authInvalidNationalId',
      desc: '',
      args: [],
    );
  }

  /// `شماره همراه ۱۱ رقمی با ۰۹ را وارد کنید`
  String get authInvalidPhone {
    return Intl.message(
      'شماره همراه ۱۱ رقمی با ۰۹ را وارد کنید',
      name: 'authInvalidPhone',
      desc: '',
      args: [],
    );
  }

  /// `کد امنیتی ۶ رقمی را وارد کنید`
  String get authInvalidCaptcha {
    return Intl.message(
      'کد امنیتی ۶ رقمی را وارد کنید',
      name: 'authInvalidCaptcha',
      desc: '',
      args: [],
    );
  }

  /// `بانکداری مدرن`
  String get dashboardModernBanking {
    return Intl.message(
      'بانکداری مدرن',
      name: 'dashboardModernBanking',
      desc: '',
      args: [],
    );
  }

  /// `چک`
  String get dashboardChequeServices {
    return Intl.message(
      'چک',
      name: 'dashboardChequeServices',
      desc: '',
      args: [],
    );
  }

  /// `انتقال وجه`
  String get dashboardTransferServices {
    return Intl.message(
      'انتقال وجه',
      name: 'dashboardTransferServices',
      desc: '',
      args: [],
    );
  }

  /// `کیف پول`
  String get dashboardWalletServices {
    return Intl.message(
      'کیف پول',
      name: 'dashboardWalletServices',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات فردی`
  String get dashboardIdentityServices {
    return Intl.message(
      'اطلاعات فردی',
      name: 'dashboardIdentityServices',
      desc: '',
      args: [],
    );
  }

  /// `درخواست‌های من`
  String get dashboardRequestServices {
    return Intl.message(
      'درخواست‌های من',
      name: 'dashboardRequestServices',
      desc: '',
      args: [],
    );
  }

  /// `همه خدمات`
  String get dashboardAllServices {
    return Intl.message(
      'همه خدمات',
      name: 'dashboardAllServices',
      desc: '',
      args: [],
    );
  }

  /// `مشاهده همه`
  String get dashboardViewAll {
    return Intl.message(
      'مشاهده همه',
      name: 'dashboardViewAll',
      desc: '',
      args: [],
    );
  }

  /// `ویرایش`
  String get dashboardEdit {
    return Intl.message(
      'ویرایش',
      name: 'dashboardEdit',
      desc: '',
      args: [],
    );
  }

  /// `افزودن خدمات منتخب`
  String get dashboardAddFavorites {
    return Intl.message(
      'افزودن خدمات منتخب',
      name: 'dashboardAddFavorites',
      desc: '',
      args: [],
    );
  }

  /// `مدیریت کسر اقساط`
  String get dashboardManageInstallments {
    return Intl.message(
      'مدیریت کسر اقساط',
      name: 'dashboardManageInstallments',
      desc: '',
      args: [],
    );
  }

  /// `برآورد اعتبار وام`
  String get dashboardEstimateCredit {
    return Intl.message(
      'برآورد اعتبار وام',
      name: 'dashboardEstimateCredit',
      desc: '',
      args: [],
    );
  }

  /// `گواهی تمکن مالی می‌خوام...`
  String get dashboardPromptCertificate {
    return Intl.message(
      'گواهی تمکن مالی می‌خوام...',
      name: 'dashboardPromptCertificate',
      desc: '',
      args: [],
    );
  }

  /// `چطور کارت رسالت بگیرم؟`
  String get dashboardPromptCard {
    return Intl.message(
      'چطور کارت رسالت بگیرم؟',
      name: 'dashboardPromptCard',
      desc: '',
      args: [],
    );
  }

  /// `تلفن بانک`
  String get dashboardPhoneBank {
    return Intl.message(
      'تلفن بانک',
      name: 'dashboardPhoneBank',
      desc: '',
      args: [],
    );
  }

  /// `لیست کارت‌ها`
  String get dashboardCardsList {
    return Intl.message(
      'لیست کارت‌ها',
      name: 'dashboardCardsList',
      desc: '',
      args: [],
    );
  }

  /// `درخواست کارت مجازی`
  String get dashboardVirtualCard {
    return Intl.message(
      'درخواست کارت مجازی',
      name: 'dashboardVirtualCard',
      desc: '',
      args: [],
    );
  }

  /// `رفع مسدودی کارت`
  String get dashboardUnblockCard {
    return Intl.message(
      'رفع مسدودی کارت',
      name: 'dashboardUnblockCard',
      desc: '',
      args: [],
    );
  }

  /// `واریز مانده کارت هدیه منقضی`
  String get dashboardExpiredGift {
    return Intl.message(
      'واریز مانده کارت هدیه منقضی',
      name: 'dashboardExpiredGift',
      desc: '',
      args: [],
    );
  }

  /// `رفع سوء اثر چک`
  String get dashboardClearCheque {
    return Intl.message(
      'رفع سوء اثر چک',
      name: 'dashboardClearCheque',
      desc: '',
      args: [],
    );
  }

  /// `ابطال چک`
  String get dashboardCancelCheque {
    return Intl.message(
      'ابطال چک',
      name: 'dashboardCancelCheque',
      desc: '',
      args: [],
    );
  }

  /// `انتقال وجه خدمت در محل`
  String get dashboardLocalTransfer {
    return Intl.message(
      'انتقال وجه خدمت در محل',
      name: 'dashboardLocalTransfer',
      desc: '',
      args: [],
    );
  }

  /// `وام‌های من`
  String get dashboardMyLoans {
    return Intl.message(
      'وام‌های من',
      name: 'dashboardMyLoans',
      desc: '',
      args: [],
    );
  }

  /// `گزارش معرفی وام`
  String get dashboardLoanReport {
    return Intl.message(
      'گزارش معرفی وام',
      name: 'dashboardLoanReport',
      desc: '',
      args: [],
    );
  }

  /// `اصلاح اقساط پرداختی`
  String get dashboardCorrectInstallments {
    return Intl.message(
      'اصلاح اقساط پرداختی',
      name: 'dashboardCorrectInstallments',
      desc: '',
      args: [],
    );
  }

  /// `امهال وام`
  String get dashboardDeferLoan {
    return Intl.message(
      'امهال وام',
      name: 'dashboardDeferLoan',
      desc: '',
      args: [],
    );
  }

  /// `لیست سپرده‌ها`
  String get dashboardDepositsList {
    return Intl.message(
      'لیست سپرده‌ها',
      name: 'dashboardDepositsList',
      desc: '',
      args: [],
    );
  }

  /// `افتتاح سپرده جاری`
  String get dashboardOpenCurrent {
    return Intl.message(
      'افتتاح سپرده جاری',
      name: 'dashboardOpenCurrent',
      desc: '',
      args: [],
    );
  }

  /// `بستن سپرده‌های مازاد`
  String get dashboardCloseExtras {
    return Intl.message(
      'بستن سپرده‌های مازاد',
      name: 'dashboardCloseExtras',
      desc: '',
      args: [],
    );
  }

  /// `تنظیمات نمایندگی`
  String get dashboardAgentSettings {
    return Intl.message(
      'تنظیمات نمایندگی',
      name: 'dashboardAgentSettings',
      desc: '',
      args: [],
    );
  }

  /// `رفع مسدودی سپرده`
  String get dashboardUnblockDeposit {
    return Intl.message(
      'رفع مسدودی سپرده',
      name: 'dashboardUnblockDeposit',
      desc: '',
      args: [],
    );
  }

  /// `مسدودی سپرده`
  String get dashboardBlockDeposit {
    return Intl.message(
      'مسدودی سپرده',
      name: 'dashboardBlockDeposit',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات کیف پول`
  String get dashboardWalletInfo {
    return Intl.message(
      'اطلاعات کیف پول',
      name: 'dashboardWalletInfo',
      desc: '',
      args: [],
    );
  }

  /// `افزایش موجودی`
  String get dashboardWalletCharge {
    return Intl.message(
      'افزایش موجودی',
      name: 'dashboardWalletCharge',
      desc: '',
      args: [],
    );
  }

  /// `برداشت موجودی`
  String get dashboardWalletWithdraw {
    return Intl.message(
      'برداشت موجودی',
      name: 'dashboardWalletWithdraw',
      desc: '',
      args: [],
    );
  }

  /// `واریز کیف به کیف`
  String get dashboardWalletTransfer {
    return Intl.message(
      'واریز کیف به کیف',
      name: 'dashboardWalletTransfer',
      desc: '',
      args: [],
    );
  }

  /// `گردش کیف پول`
  String get dashboardWalletHistory {
    return Intl.message(
      'گردش کیف پول',
      name: 'dashboardWalletHistory',
      desc: '',
      args: [],
    );
  }

  /// `تغییر سپرده متصل به کیف`
  String get dashboardWalletDeposit {
    return Intl.message(
      'تغییر سپرده متصل به کیف',
      name: 'dashboardWalletDeposit',
      desc: '',
      args: [],
    );
  }

  /// `تغییر مشخصات هویتی`
  String get dashboardChangeIdentity {
    return Intl.message(
      'تغییر مشخصات هویتی',
      name: 'dashboardChangeIdentity',
      desc: '',
      args: [],
    );
  }

  /// `مدیریت شغل`
  String get dashboardJobInformation {
    return Intl.message(
      'مدیریت شغل',
      name: 'dashboardJobInformation',
      desc: '',
      args: [],
    );
  }

  /// `مدیریت آدرس`
  String get dashboardAddresses {
    return Intl.message(
      'مدیریت آدرس',
      name: 'dashboardAddresses',
      desc: '',
      args: [],
    );
  }

  /// `تغییر شماره تلفن همراه`
  String get dashboardChangePhone {
    return Intl.message(
      'تغییر شماره تلفن همراه',
      name: 'dashboardChangePhone',
      desc: '',
      args: [],
    );
  }

  /// `درخواست‌های من`
  String get dashboardRequests {
    return Intl.message(
      'درخواست‌های من',
      name: 'dashboardRequests',
      desc: '',
      args: [],
    );
  }

  /// `کارت‌های من`
  String get cardsMyTitle {
    return Intl.message(
      'کارت‌های من',
      name: 'cardsMyTitle',
      desc: '',
      args: [],
    );
  }

  /// `عملیات کارت`
  String get cardsOperations {
    return Intl.message(
      'عملیات کارت',
      name: 'cardsOperations',
      desc: '',
      args: [],
    );
  }

  /// `عملیات رمز`
  String get cardsPinOperations {
    return Intl.message(
      'عملیات رمز',
      name: 'cardsPinOperations',
      desc: '',
      args: [],
    );
  }

  /// `دسترسی سریع`
  String get cardsQuickAccess {
    return Intl.message(
      'دسترسی سریع',
      name: 'cardsQuickAccess',
      desc: '',
      args: [],
    );
  }

  /// `صدور مجدد کارت`
  String get cardsReissue {
    return Intl.message(
      'صدور مجدد کارت',
      name: 'cardsReissue',
      desc: '',
      args: [],
    );
  }

  /// `فراموشی رمز اول`
  String get cardsForgotFirst {
    return Intl.message(
      'فراموشی رمز اول',
      name: 'cardsForgotFirst',
      desc: '',
      args: [],
    );
  }

  /// `تعیین رمز دوم`
  String get cardsSetSecond {
    return Intl.message(
      'تعیین رمز دوم',
      name: 'cardsSetSecond',
      desc: '',
      args: [],
    );
  }

  /// `فراموشی رمز دوم`
  String get cardsForgotSecond {
    return Intl.message(
      'فراموشی رمز دوم',
      name: 'cardsForgotSecond',
      desc: '',
      args: [],
    );
  }

  /// `تغییر رمز اول`
  String get cardsChangeFirst {
    return Intl.message(
      'تغییر رمز اول',
      name: 'cardsChangeFirst',
      desc: '',
      args: [],
    );
  }

  /// `واریز مانده کارت هدیه`
  String get cardsGiftBalance {
    return Intl.message(
      'واریز مانده کارت هدیه',
      name: 'cardsGiftBalance',
      desc: '',
      args: [],
    );
  }

  /// `خرید کارت هدیه`
  String get cardsBuyGift {
    return Intl.message(
      'خرید کارت هدیه',
      name: 'cardsBuyGift',
      desc: '',
      args: [],
    );
  }

  /// `کارت مجازی`
  String get cardsVirtual {
    return Intl.message(
      'کارت مجازی',
      name: 'cardsVirtual',
      desc: '',
      args: [],
    );
  }

  /// `رسالت کارت (جاری)`
  String get cardsCurrent {
    return Intl.message(
      'رسالت کارت (جاری)',
      name: 'cardsCurrent',
      desc: '',
      args: [],
    );
  }

  /// `رسالت کارت (قرض الحسنه)`
  String get cardsQarz {
    return Intl.message(
      'رسالت کارت (قرض الحسنه)',
      name: 'cardsQarz',
      desc: '',
      args: [],
    );
  }

  /// `: انقضا`
  String get cardsExpiry {
    return Intl.message(
      ': انقضا',
      name: 'cardsExpiry',
      desc: '',
      args: [],
    );
  }

  /// `کپی شماره کارت`
  String get cardsCopyNumber {
    return Intl.message(
      'کپی شماره کارت',
      name: 'cardsCopyNumber',
      desc: '',
      args: [],
    );
  }

  /// `کپی شماره شبا`
  String get cardsCopyIban {
    return Intl.message(
      'کپی شماره شبا',
      name: 'cardsCopyIban',
      desc: '',
      args: [],
    );
  }

  /// `نمایش اطلاعات کارت`
  String get cardsShowDetails {
    return Intl.message(
      'نمایش اطلاعات کارت',
      name: 'cardsShowDetails',
      desc: '',
      args: [],
    );
  }

  /// `پنهان کردن اطلاعات کارت`
  String get cardsHideDetails {
    return Intl.message(
      'پنهان کردن اطلاعات کارت',
      name: 'cardsHideDetails',
      desc: '',
      args: [],
    );
  }

  /// `گزینه‌های کارت`
  String get cardsMore {
    return Intl.message(
      'گزینه‌های کارت',
      name: 'cardsMore',
      desc: '',
      args: [],
    );
  }

  /// `هنوز کارتی ندارید`
  String get cardsEmpty {
    return Intl.message(
      'هنوز کارتی ندارید',
      name: 'cardsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `سپرده‌های من`
  String get depositsMyTitle {
    return Intl.message(
      'سپرده‌های من',
      name: 'depositsMyTitle',
      desc: '',
      args: [],
    );
  }

  /// `عملیات سپرده`
  String get depositsOperations {
    return Intl.message(
      'عملیات سپرده',
      name: 'depositsOperations',
      desc: '',
      args: [],
    );
  }

  /// `عملیات چک`
  String get depositsChequeOperations {
    return Intl.message(
      'عملیات چک',
      name: 'depositsChequeOperations',
      desc: '',
      args: [],
    );
  }

  /// `هنوز سپرده‌ای ندارید`
  String get depositsEmpty {
    return Intl.message(
      'هنوز سپرده‌ای ندارید',
      name: 'depositsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `تنظیمات نماینده`
  String get depositsAgent {
    return Intl.message(
      'تنظیمات نماینده',
      name: 'depositsAgent',
      desc: '',
      args: [],
    );
  }

  /// `کارت‌های متصل به سپرده`
  String get depositsLinkedCards {
    return Intl.message(
      'کارت‌های متصل به سپرده',
      name: 'depositsLinkedCards',
      desc: '',
      args: [],
    );
  }

  /// `وضعیت وام‌های متصل`
  String get depositsLinkedLoans {
    return Intl.message(
      'وضعیت وام‌های متصل',
      name: 'depositsLinkedLoans',
      desc: '',
      args: [],
    );
  }

  /// `انتقال وجه خدمت در محل`
  String get depositsLocalTransfer {
    return Intl.message(
      'انتقال وجه خدمت در محل',
      name: 'depositsLocalTransfer',
      desc: '',
      args: [],
    );
  }

  /// `موبایل بانک`
  String get depositsMobileBank {
    return Intl.message(
      'موبایل بانک',
      name: 'depositsMobileBank',
      desc: '',
      args: [],
    );
  }

  /// `کپی شماره سپرده`
  String get depositsCopyNumber {
    return Intl.message(
      'کپی شماره سپرده',
      name: 'depositsCopyNumber',
      desc: '',
      args: [],
    );
  }

  /// `عملیات وام`
  String get loansOperations {
    return Intl.message(
      'عملیات وام',
      name: 'loansOperations',
      desc: '',
      args: [],
    );
  }

  /// `هنوز وامی ندارید`
  String get loansEmpty {
    return Intl.message(
      'هنوز وامی ندارید',
      name: 'loansEmpty',
      desc: '',
      args: [],
    );
  }

  /// `پرداخت اقساط`
  String get loansPayInstallments {
    return Intl.message(
      'پرداخت اقساط',
      name: 'loansPayInstallments',
      desc: '',
      args: [],
    );
  }

  /// `روابط سببی نسبی`
  String get loansRelationships {
    return Intl.message(
      'روابط سببی نسبی',
      name: 'loansRelationships',
      desc: '',
      args: [],
    );
  }

  /// `تسهیلات قرض الحسنه عادی (بدون کارمزد)`
  String get loansDefaultName {
    return Intl.message(
      'تسهیلات قرض الحسنه عادی (بدون کارمزد)',
      name: 'loansDefaultName',
      desc: '',
      args: [],
    );
  }

  /// `تغییر سپرده کسر اقساط`
  String get loansChangeDeposit {
    return Intl.message(
      'تغییر سپرده کسر اقساط',
      name: 'loansChangeDeposit',
      desc: '',
      args: [],
    );
  }

  /// `در حال دریافت اطلاعات…`
  String get dashboardLoading {
    return Intl.message(
      'در حال دریافت اطلاعات…',
      name: 'dashboardLoading',
      desc: '',
      args: [],
    );
  }

  /// `دریافت اطلاعات انجام نشد`
  String get dashboardLoadError {
    return Intl.message(
      'دریافت اطلاعات انجام نشد',
      name: 'dashboardLoadError',
      desc: '',
      args: [],
    );
  }

  /// `تلاش دوباره`
  String get dashboardRetry {
    return Intl.message(
      'تلاش دوباره',
      name: 'dashboardRetry',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعاتی برای نمایش وجود ندارد`
  String get dashboardEmpty {
    return Intl.message(
      'اطلاعاتی برای نمایش وجود ندارد',
      name: 'dashboardEmpty',
      desc: '',
      args: [],
    );
  }

  /// `رسالت کارت`
  String get cardFeatureResalat {
    return Intl.message(
      'رسالت کارت',
      name: 'cardFeatureResalat',
      desc: '',
      args: [],
    );
  }

  /// `کارت هدیه`
  String get cardFeatureGift {
    return Intl.message(
      'کارت هدیه',
      name: 'cardFeatureGift',
      desc: '',
      args: [],
    );
  }

  /// `بن کارت`
  String get cardFeatureCoupon {
    return Intl.message(
      'بن کارت',
      name: 'cardFeatureCoupon',
      desc: '',
      args: [],
    );
  }

  /// `کارت خانواده`
  String get cardFeatureFamily {
    return Intl.message(
      'کارت خانواده',
      name: 'cardFeatureFamily',
      desc: '',
      args: [],
    );
  }

  /// `جزئیات کارت`
  String get cardFeatureDetails {
    return Intl.message(
      'جزئیات کارت',
      name: 'cardFeatureDetails',
      desc: '',
      args: [],
    );
  }

  /// `شماره کارت`
  String get cardFeatureNumber {
    return Intl.message(
      'شماره کارت',
      name: 'cardFeatureNumber',
      desc: '',
      args: [],
    );
  }

  /// `سپرده متصل`
  String get cardFeatureDeposit {
    return Intl.message(
      'سپرده متصل',
      name: 'cardFeatureDeposit',
      desc: '',
      args: [],
    );
  }

  /// `شماره شبا`
  String get cardFeatureIban {
    return Intl.message(
      'شماره شبا',
      name: 'cardFeatureIban',
      desc: '',
      args: [],
    );
  }

  /// `نوع سپرده`
  String get cardFeatureDepositType {
    return Intl.message(
      'نوع سپرده',
      name: 'cardFeatureDepositType',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ انقضا`
  String get cardFeatureExpiry {
    return Intl.message(
      'تاریخ انقضا',
      name: 'cardFeatureExpiry',
      desc: '',
      args: [],
    );
  }

  /// `وضعیت`
  String get cardFeatureStatus {
    return Intl.message(
      'وضعیت',
      name: 'cardFeatureStatus',
      desc: '',
      args: [],
    );
  }

  /// `فعال`
  String get cardFeatureActive {
    return Intl.message(
      'فعال',
      name: 'cardFeatureActive',
      desc: '',
      args: [],
    );
  }

  /// `مسدود`
  String get cardFeatureBlocked {
    return Intl.message(
      'مسدود',
      name: 'cardFeatureBlocked',
      desc: '',
      args: [],
    );
  }

  /// `منقضی`
  String get cardFeatureExpired {
    return Intl.message(
      'منقضی',
      name: 'cardFeatureExpired',
      desc: '',
      args: [],
    );
  }

  /// `قرض الحسنه`
  String get cardFeatureQarz {
    return Intl.message(
      'قرض الحسنه',
      name: 'cardFeatureQarz',
      desc: '',
      args: [],
    );
  }

  /// `فیلتر`
  String get cardFeatureFilter {
    return Intl.message(
      'فیلتر',
      name: 'cardFeatureFilter',
      desc: '',
      args: [],
    );
  }

  /// `حذف فیلتر`
  String get cardFeatureRemoveFilter {
    return Intl.message(
      'حذف فیلتر',
      name: 'cardFeatureRemoveFilter',
      desc: '',
      args: [],
    );
  }

  /// `اعمال فیلتر`
  String get cardFeatureApplyFilter {
    return Intl.message(
      'اعمال فیلتر',
      name: 'cardFeatureApplyFilter',
      desc: '',
      args: [],
    );
  }

  /// `همه`
  String get cardFeatureAll {
    return Intl.message(
      'همه',
      name: 'cardFeatureAll',
      desc: '',
      args: [],
    );
  }

  /// `کارتی با این مشخصات پیدا نشد`
  String get cardFeatureNoResults {
    return Intl.message(
      'کارتی با این مشخصات پیدا نشد',
      name: 'cardFeatureNoResults',
      desc: '',
      args: [],
    );
  }

  /// `وضعیت کارت`
  String get cardFeatureCardStatus {
    return Intl.message(
      'وضعیت کارت',
      name: 'cardFeatureCardStatus',
      desc: '',
      args: [],
    );
  }

  /// `واریز مانده کارت هدیه منقضی`
  String get cardFeatureGiftTransfer {
    return Intl.message(
      'واریز مانده کارت هدیه منقضی',
      name: 'cardFeatureGiftTransfer',
      desc: '',
      args: [],
    );
  }

  /// `درخواست کارت مجازی`
  String get cardFeatureVirtualRequest {
    return Intl.message(
      'درخواست کارت مجازی',
      name: 'cardFeatureVirtualRequest',
      desc: '',
      args: [],
    );
  }

  /// `این خدمت در حال حاضر در دسترس نیست.`
  String get cardFeatureUnavailable {
    return Intl.message(
      'این خدمت در حال حاضر در دسترس نیست.',
      name: 'cardFeatureUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `صدور رسالت کارت`
  String get issuanceTitle {
    return Intl.message(
      'صدور رسالت کارت',
      name: 'issuanceTitle',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب سپرده و نوع صدور کارت`
  String get issuanceSelectionTitle {
    return Intl.message(
      'انتخاب سپرده و نوع صدور کارت',
      name: 'issuanceSelectionTitle',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات دریافت کارت`
  String get issuanceDeliveryTitle {
    return Intl.message(
      'اطلاعات دریافت کارت',
      name: 'issuanceDeliveryTitle',
      desc: '',
      args: [],
    );
  }

  /// `تایید اطلاعات و پرداخت کارمزد`
  String get issuanceConfirmTitle {
    return Intl.message(
      'تایید اطلاعات و پرداخت کارمزد',
      name: 'issuanceConfirmTitle',
      desc: '',
      args: [],
    );
  }

  /// `بعدی: اطلاعات دریافت کارت`
  String get issuanceNextDelivery {
    return Intl.message(
      'بعدی: اطلاعات دریافت کارت',
      name: 'issuanceNextDelivery',
      desc: '',
      args: [],
    );
  }

  /// `بعدی: تایید اطلاعات و پرداخت کارمزد`
  String get issuanceNextConfirm {
    return Intl.message(
      'بعدی: تایید اطلاعات و پرداخت کارمزد',
      name: 'issuanceNextConfirm',
      desc: '',
      args: [],
    );
  }

  /// `پایان`
  String get issuanceEnd {
    return Intl.message(
      'پایان',
      name: 'issuanceEnd',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب سپرده`
  String get issuanceDeposit {
    return Intl.message(
      'انتخاب سپرده',
      name: 'issuanceDeposit',
      desc: '',
      args: [],
    );
  }

  /// `سپرده مورد نظر خود را انتخاب کنید`
  String get issuanceDepositHint {
    return Intl.message(
      'سپرده مورد نظر خود را انتخاب کنید',
      name: 'issuanceDepositHint',
      desc: '',
      args: [],
    );
  }

  /// `نوع صدور کارت`
  String get issuanceType {
    return Intl.message(
      'نوع صدور کارت',
      name: 'issuanceType',
      desc: '',
      args: [],
    );
  }

  /// `نوع صدور کارت را مشخص کنید`
  String get issuanceTypeHint {
    return Intl.message(
      'نوع صدور کارت را مشخص کنید',
      name: 'issuanceTypeHint',
      desc: '',
      args: [],
    );
  }

  /// `صدور کارت با شماره جدید`
  String get issuanceNewNumber {
    return Intl.message(
      'صدور کارت با شماره جدید',
      name: 'issuanceNewNumber',
      desc: '',
      args: [],
    );
  }

  /// `صدور کارت با شماره فعلی`
  String get issuanceExistingNumber {
    return Intl.message(
      'صدور کارت با شماره فعلی',
      name: 'issuanceExistingNumber',
      desc: '',
      args: [],
    );
  }

  /// `شماره کارت فعلی`
  String get issuanceCurrentCard {
    return Intl.message(
      'شماره کارت فعلی',
      name: 'issuanceCurrentCard',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ انقضا`
  String get issuanceExpiry {
    return Intl.message(
      'تاریخ انقضا',
      name: 'issuanceExpiry',
      desc: '',
      args: [],
    );
  }

  /// `نیازی به دریافت کارت فیزیکی ندارم`
  String get issuanceNoPhysical {
    return Intl.message(
      'نیازی به دریافت کارت فیزیکی ندارم',
      name: 'issuanceNoPhysical',
      desc: '',
      args: [],
    );
  }

  /// `مرحله بعد`
  String get issuanceNext {
    return Intl.message(
      'مرحله بعد',
      name: 'issuanceNext',
      desc: '',
      args: [],
    );
  }

  /// `آدرس`
  String get issuanceAddress {
    return Intl.message(
      'آدرس',
      name: 'issuanceAddress',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب آدرس`
  String get issuanceSelectAddress {
    return Intl.message(
      'انتخاب آدرس',
      name: 'issuanceSelectAddress',
      desc: '',
      args: [],
    );
  }

  /// `آدرس دریافت کارت را انتخاب کنید`
  String get issuanceAddressHint {
    return Intl.message(
      'آدرس دریافت کارت را انتخاب کنید',
      name: 'issuanceAddressHint',
      desc: '',
      args: [],
    );
  }

  /// `افزودن آدرس جدید`
  String get issuanceAddAddress {
    return Intl.message(
      'افزودن آدرس جدید',
      name: 'issuanceAddAddress',
      desc: '',
      args: [],
    );
  }

  /// `حذف آدرس`
  String get issuanceDeleteAddress {
    return Intl.message(
      'حذف آدرس',
      name: 'issuanceDeleteAddress',
      desc: '',
      args: [],
    );
  }

  /// `دریافت توسط شخص دیگر`
  String get issuanceOtherRecipient {
    return Intl.message(
      'دریافت توسط شخص دیگر',
      name: 'issuanceOtherRecipient',
      desc: '',
      args: [],
    );
  }

  /// `وارد کردن مشخصات کارشناس بانکی`
  String get issuanceIncludeAgent {
    return Intl.message(
      'وارد کردن مشخصات کارشناس بانکی',
      name: 'issuanceIncludeAgent',
      desc: '',
      args: [],
    );
  }

  /// `نام و نام خانوادگی گیرنده`
  String get issuanceRecipientName {
    return Intl.message(
      'نام و نام خانوادگی گیرنده',
      name: 'issuanceRecipientName',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی گیرنده`
  String get issuanceNationalId {
    return Intl.message(
      'کد ملی گیرنده',
      name: 'issuanceNationalId',
      desc: '',
      args: [],
    );
  }

  /// `شماره همراه گیرنده`
  String get issuanceRecipientMobile {
    return Intl.message(
      'شماره همراه گیرنده',
      name: 'issuanceRecipientMobile',
      desc: '',
      args: [],
    );
  }

  /// `نام و نام خانوادگی کارشناس`
  String get issuanceAgentName {
    return Intl.message(
      'نام و نام خانوادگی کارشناس',
      name: 'issuanceAgentName',
      desc: '',
      args: [],
    );
  }

  /// `کد کارشناس`
  String get issuanceAgentCode {
    return Intl.message(
      'کد کارشناس',
      name: 'issuanceAgentCode',
      desc: '',
      args: [],
    );
  }

  /// `عنوان آدرس`
  String get issuanceAddressTitle {
    return Intl.message(
      'عنوان آدرس',
      name: 'issuanceAddressTitle',
      desc: '',
      args: [],
    );
  }

  /// `نشانی کامل`
  String get issuanceAddressDetail {
    return Intl.message(
      'نشانی کامل',
      name: 'issuanceAddressDetail',
      desc: '',
      args: [],
    );
  }

  /// `کد پستی`
  String get issuancePostalCode {
    return Intl.message(
      'کد پستی',
      name: 'issuancePostalCode',
      desc: '',
      args: [],
    );
  }

  /// `ثبت آدرس`
  String get issuanceSaveAddress {
    return Intl.message(
      'ثبت آدرس',
      name: 'issuanceSaveAddress',
      desc: '',
      args: [],
    );
  }

  /// `عنوان، نشانی کامل و کد پستی ۱۰ رقمی را وارد کنید.`
  String get issuanceAddressInvalid {
    return Intl.message(
      'عنوان، نشانی کامل و کد پستی ۱۰ رقمی را وارد کنید.',
      name: 'issuanceAddressInvalid',
      desc: '',
      args: [],
    );
  }

  /// `خلاصه اطلاعات`
  String get issuanceSummary {
    return Intl.message(
      'خلاصه اطلاعات',
      name: 'issuanceSummary',
      desc: '',
      args: [],
    );
  }

  /// `شماره سپرده`
  String get issuanceDepositNumber {
    return Intl.message(
      'شماره سپرده',
      name: 'issuanceDepositNumber',
      desc: '',
      args: [],
    );
  }

  /// `نوع عملیات`
  String get issuanceOperation {
    return Intl.message(
      'نوع عملیات',
      name: 'issuanceOperation',
      desc: '',
      args: [],
    );
  }

  /// `هزینه قابل پرداخت`
  String get issuancePayable {
    return Intl.message(
      'هزینه قابل پرداخت',
      name: 'issuancePayable',
      desc: '',
      args: [],
    );
  }

  /// `موجودی کیف پول`
  String get issuanceWallet {
    return Intl.message(
      'موجودی کیف پول',
      name: 'issuanceWallet',
      desc: '',
      args: [],
    );
  }

  /// `هزینه چاپ گزارش`
  String get issuancePrintFee {
    return Intl.message(
      'هزینه چاپ گزارش',
      name: 'issuancePrintFee',
      desc: '',
      args: [],
    );
  }

  /// `کارمزد احراز هویت`
  String get issuanceIdentityFee {
    return Intl.message(
      'کارمزد احراز هویت',
      name: 'issuanceIdentityFee',
      desc: '',
      args: [],
    );
  }

  /// `هزینه ارسال`
  String get issuanceDeliveryFee {
    return Intl.message(
      'هزینه ارسال',
      name: 'issuanceDeliveryFee',
      desc: '',
      args: [],
    );
  }

  /// `قوانین و مقررات`
  String get issuanceTerms {
    return Intl.message(
      'قوانین و مقررات',
      name: 'issuanceTerms',
      desc: '',
      args: [],
    );
  }

  /// `درخواست را مطالعه و تایید می‌نمایم.`
  String get issuanceTermsPrompt {
    return Intl.message(
      'درخواست را مطالعه و تایید می‌نمایم.',
      name: 'issuanceTermsPrompt',
      desc: '',
      args: [],
    );
  }

  /// `متن رسمی قوانین پس از اتصال به سرویس نمایش داده می‌شود.`
  String get issuanceTermsUnavailable {
    return Intl.message(
      'متن رسمی قوانین پس از اتصال به سرویس نمایش داده می‌شود.',
      name: 'issuanceTermsUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `تایید و ثبت درخواست`
  String get issuanceSubmit {
    return Intl.message(
      'تایید و ثبت درخواست',
      name: 'issuanceSubmit',
      desc: '',
      args: [],
    );
  }

  /// `ثبت درخواست انجام نشد. دوباره تلاش کنید.`
  String get issuanceSubmitError {
    return Intl.message(
      'ثبت درخواست انجام نشد. دوباره تلاش کنید.',
      name: 'issuanceSubmitError',
      desc: '',
      args: [],
    );
  }

  /// `سپرده‌ای برای صدور کارت در دسترس نیست.`
  String get issuanceEmpty {
    return Intl.message(
      'سپرده‌ای برای صدور کارت در دسترس نیست.',
      name: 'issuanceEmpty',
      desc: '',
      args: [],
    );
  }

  /// `پیش‌نمایش درخواست تکمیل شد؛ پرداخت یا صدور واقعی انجام نشده است.`
  String get issuanceMockComplete {
    return Intl.message(
      'پیش‌نمایش درخواست تکمیل شد؛ پرداخت یا صدور واقعی انجام نشده است.',
      name: 'issuanceMockComplete',
      desc: '',
      args: [],
    );
  }

  /// `درخواست ثبت شد.`
  String get issuanceComplete {
    return Intl.message(
      'درخواست ثبت شد.',
      name: 'issuanceComplete',
      desc: '',
      args: [],
    );
  }

  /// `بازگشت`
  String get issuanceDone {
    return Intl.message(
      'بازگشت',
      name: 'issuanceDone',
      desc: '',
      args: [],
    );
  }

  /// `موجودی کیف پول کافی است`
  String get issuanceWalletSufficient {
    return Intl.message(
      'موجودی کیف پول کافی است',
      name: 'issuanceWalletSufficient',
      desc: '',
      args: [],
    );
  }

  /// `موجودی کیف پول کافی نیست`
  String get issuanceWalletInsufficient {
    return Intl.message(
      'موجودی کیف پول کافی نیست',
      name: 'issuanceWalletInsufficient',
      desc: '',
      args: [],
    );
  }

  /// `مرحله {current} از {total}، {title}`
  String issuanceStepSemantic(int current, int total, String title) {
    return Intl.message(
      'مرحله $current از $total، $title',
      name: 'issuanceStepSemantic',
      desc: '',
      args: [current, total, title],
    );
  }

  /// `عملیات رمز`
  String get passwordTitle {
    return Intl.message(
      'عملیات رمز',
      name: 'passwordTitle',
      desc: '',
      args: [],
    );
  }

  /// `کارت مورد نظر و نوع رمز را انتخاب کنید`
  String get passwordSelectionPrompt {
    return Intl.message(
      'کارت مورد نظر و نوع رمز را انتخاب کنید',
      name: 'passwordSelectionPrompt',
      desc: '',
      args: [],
    );
  }

  /// `نوع کارت`
  String get passwordCardType {
    return Intl.message(
      'نوع کارت',
      name: 'passwordCardType',
      desc: '',
      args: [],
    );
  }

  /// `نوع کارت خود را انتخاب کنید`
  String get passwordCardTypeHint {
    return Intl.message(
      'نوع کارت خود را انتخاب کنید',
      name: 'passwordCardTypeHint',
      desc: '',
      args: [],
    );
  }

  /// `شماره کارت`
  String get passwordCardNumber {
    return Intl.message(
      'شماره کارت',
      name: 'passwordCardNumber',
      desc: '',
      args: [],
    );
  }

  /// `شماره کارت مورد نظر خود را انتخاب کنید`
  String get passwordCardNumberHint {
    return Intl.message(
      'شماره کارت مورد نظر خود را انتخاب کنید',
      name: 'passwordCardNumberHint',
      desc: '',
      args: [],
    );
  }

  /// `نوع رمز`
  String get passwordType {
    return Intl.message(
      'نوع رمز',
      name: 'passwordType',
      desc: '',
      args: [],
    );
  }

  /// `نوع رمز را انتخاب کنید`
  String get passwordTypeHint {
    return Intl.message(
      'نوع رمز را انتخاب کنید',
      name: 'passwordTypeHint',
      desc: '',
      args: [],
    );
  }

  /// `رمز اول`
  String get passwordFirst {
    return Intl.message(
      'رمز اول',
      name: 'passwordFirst',
      desc: '',
      args: [],
    );
  }

  /// `رمز دوم`
  String get passwordSecond {
    return Intl.message(
      'رمز دوم',
      name: 'passwordSecond',
      desc: '',
      args: [],
    );
  }

  /// `این رمز برای انجام تراکنش‌های حضوری مانند برداشت وجه از خودپرداز و خرید از فروشگاه‌ها با دستگاه پوز استفاده می‌شود.`
  String get passwordFirstDescription {
    return Intl.message(
      'این رمز برای انجام تراکنش‌های حضوری مانند برداشت وجه از خودپرداز و خرید از فروشگاه‌ها با دستگاه پوز استفاده می‌شود.',
      name: 'passwordFirstDescription',
      desc: '',
      args: [],
    );
  }

  /// `این رمز برای انجام تراکنش‌های آنلاین و اینترنتی زیر ۱۰۰ هزار تومان به کار می‌رود.`
  String get passwordSecondDescription {
    return Intl.message(
      'این رمز برای انجام تراکنش‌های آنلاین و اینترنتی زیر ۱۰۰ هزار تومان به کار می‌رود.',
      name: 'passwordSecondDescription',
      desc: '',
      args: [],
    );
  }

  /// `نوع عملیات`
  String get passwordOperation {
    return Intl.message(
      'نوع عملیات',
      name: 'passwordOperation',
      desc: '',
      args: [],
    );
  }

  /// `درخواست کارت مجازی`
  String get virtualRequestTitle {
    return Intl.message(
      'درخواست کارت مجازی',
      name: 'virtualRequestTitle',
      desc: '',
      args: [],
    );
  }

  /// `سپرده‌ی موردنظر برای صدور کارت مجازی و تعداد کارت مجازی را انتخاب کنید و مراحل را ادامه دهید.`
  String get virtualRequestPrompt {
    return Intl.message(
      'سپرده‌ی موردنظر برای صدور کارت مجازی و تعداد کارت مجازی را انتخاب کنید و مراحل را ادامه دهید.',
      name: 'virtualRequestPrompt',
      desc: '',
      args: [],
    );
  }

  /// `کارت مجازی فاقد فیزیک بوده و تنها یک شماره می باشد که می توان به آن شماره فقط واریز وجه انجام داد و برداشت یا خرید با این کارت امکان پذیر نمیباشد.`
  String get virtualRequestNotice {
    return Intl.message(
      'کارت مجازی فاقد فیزیک بوده و تنها یک شماره می باشد که می توان به آن شماره فقط واریز وجه انجام داد و برداشت یا خرید با این کارت امکان پذیر نمیباشد.',
      name: 'virtualRequestNotice',
      desc: '',
      args: [],
    );
  }

  /// `سپرده`
  String get virtualRequestDepositLabel {
    return Intl.message(
      'سپرده',
      name: 'virtualRequestDepositLabel',
      desc: '',
      args: [],
    );
  }

  /// `سپرده مورد نظر خود را انتخاب کنید`
  String get virtualRequestDepositHint {
    return Intl.message(
      'سپرده مورد نظر خود را انتخاب کنید',
      name: 'virtualRequestDepositHint',
      desc: '',
      args: [],
    );
  }

  /// `تعداد کارت مجازی`
  String get virtualRequestCount {
    return Intl.message(
      'تعداد کارت مجازی',
      name: 'virtualRequestCount',
      desc: '',
      args: [],
    );
  }

  /// `تعداد کارت مجازی مورد نیاز خود را وارد کنید`
  String get virtualRequestCountHint {
    return Intl.message(
      'تعداد کارت مجازی مورد نیاز خود را وارد کنید',
      name: 'virtualRequestCountHint',
      desc: '',
      args: [],
    );
  }

  /// `کارمزد صدور هر کارت {amount} است`
  String virtualRequestFeeNotice(String amount) {
    return Intl.message(
      'کارمزد صدور هر کارت $amount است',
      name: 'virtualRequestFeeNotice',
      desc: '',
      args: [amount],
    );
  }

  /// `کارمزد صدور هر کارت`
  String get virtualRequestUnitFee {
    return Intl.message(
      'کارمزد صدور هر کارت',
      name: 'virtualRequestUnitFee',
      desc: '',
      args: [],
    );
  }

  /// `تایید و ثبت درخواست`
  String get virtualRequestSubmit {
    return Intl.message(
      'تایید و ثبت درخواست',
      name: 'virtualRequestSubmit',
      desc: '',
      args: [],
    );
  }

  /// `هیچ سپرده‌ای برای صدور کارت مجازی موجود نیست.`
  String get virtualRequestEmpty {
    return Intl.message(
      'هیچ سپرده‌ای برای صدور کارت مجازی موجود نیست.',
      name: 'virtualRequestEmpty',
      desc: '',
      args: [],
    );
  }

  /// `تعداد کارت باید بین ۱ و {max} باشد.`
  String virtualRequestCountError(int max) {
    return Intl.message(
      'تعداد کارت باید بین ۱ و $max باشد.',
      name: 'virtualRequestCountError',
      desc: '',
      args: [max],
    );
  }

  /// `در حال دریافت هزینه درخواست…`
  String get virtualRequestQuoting {
    return Intl.message(
      'در حال دریافت هزینه درخواست…',
      name: 'virtualRequestQuoting',
      desc: '',
      args: [],
    );
  }

  /// `درخواست ثبت شد`
  String get virtualRequestSubmitted {
    return Intl.message(
      'درخواست ثبت شد',
      name: 'virtualRequestSubmitted',
      desc: '',
      args: [],
    );
  }

  /// `درخواست آزمایشی ثبت شد؛ کارت مجازی ایجاد نشده و مبلغی پرداخت نمی‌شود.`
  String get virtualRequestMockReceipt {
    return Intl.message(
      'درخواست آزمایشی ثبت شد؛ کارت مجازی ایجاد نشده و مبلغی پرداخت نمی‌شود.',
      name: 'virtualRequestMockReceipt',
      desc: '',
      args: [],
    );
  }

  /// `کد پیگیری درخواست:`
  String get virtualRequestReceipt {
    return Intl.message(
      'کد پیگیری درخواست:',
      name: 'virtualRequestReceipt',
      desc: '',
      args: [],
    );
  }

  /// `رمز عبور فعلی و رمز جدید دلخواه خود را وارد کنید.`
  String get passwordChangePrompt {
    return Intl.message(
      'رمز عبور فعلی و رمز جدید دلخواه خود را وارد کنید.',
      name: 'passwordChangePrompt',
      desc: '',
      args: [],
    );
  }

  /// `رمز عبور فعلی`
  String get passwordCurrentHint {
    return Intl.message(
      'رمز عبور فعلی',
      name: 'passwordCurrentHint',
      desc: '',
      args: [],
    );
  }

  /// `رمز عبور جدید`
  String get passwordNewHint {
    return Intl.message(
      'رمز عبور جدید',
      name: 'passwordNewHint',
      desc: '',
      args: [],
    );
  }

  /// `تکرار رمز عبور جدید`
  String get passwordNewConfirmationHint {
    return Intl.message(
      'تکرار رمز عبور جدید',
      name: 'passwordNewConfirmationHint',
      desc: '',
      args: [],
    );
  }

  /// `ثبت درخواست`
  String get passwordChangeSubmit {
    return Intl.message(
      'ثبت درخواست',
      name: 'passwordChangeSubmit',
      desc: '',
      args: [],
    );
  }

  /// `تغییر رمز شما با موفقیت انجام شد.`
  String get passwordChangeSuccessBody {
    return Intl.message(
      'تغییر رمز شما با موفقیت انجام شد.',
      name: 'passwordChangeSuccessBody',
      desc: '',
      args: [],
    );
  }

  /// `درخواست شما با موفقیت ثبت شد.`
  String get passwordStatusRegisteredTitle {
    return Intl.message(
      'درخواست شما با موفقیت ثبت شد.',
      name: 'passwordStatusRegisteredTitle',
      desc: '',
      args: [],
    );
  }

  /// `نوع عملیات را مشخص کنید`
  String get passwordOperationHint {
    return Intl.message(
      'نوع عملیات را مشخص کنید',
      name: 'passwordOperationHint',
      desc: '',
      args: [],
    );
  }

  /// `تغییر رمز عبور`
  String get passwordChange {
    return Intl.message(
      'تغییر رمز عبور',
      name: 'passwordChange',
      desc: '',
      args: [],
    );
  }

  /// `فراموشی رمز عبور`
  String get passwordForgot {
    return Intl.message(
      'فراموشی رمز عبور',
      name: 'passwordForgot',
      desc: '',
      args: [],
    );
  }

  /// `تعیین رمز دوم`
  String get passwordSetSecond {
    return Intl.message(
      'تعیین رمز دوم',
      name: 'passwordSetSecond',
      desc: '',
      args: [],
    );
  }

  /// `رمز دوم دلخواه خود را وارد کنید.`
  String get passwordPrompt {
    return Intl.message(
      'رمز دوم دلخواه خود را وارد کنید.',
      name: 'passwordPrompt',
      desc: '',
      args: [],
    );
  }

  /// `رمز عبور`
  String get passwordValueHint {
    return Intl.message(
      'رمز عبور',
      name: 'passwordValueHint',
      desc: '',
      args: [],
    );
  }

  /// `تکرار رمز عبور`
  String get passwordConfirmationHint {
    return Intl.message(
      'تکرار رمز عبور',
      name: 'passwordConfirmationHint',
      desc: '',
      args: [],
    );
  }

  /// `شامل ۴ تا ۶ عدد باشد`
  String get passwordLengthRule {
    return Intl.message(
      'شامل ۴ تا ۶ عدد باشد',
      name: 'passwordLengthRule',
      desc: '',
      args: [],
    );
  }

  /// `شامل اعداد متوالی یا تکراری نباشد`
  String get passwordPatternRule {
    return Intl.message(
      'شامل اعداد متوالی یا تکراری نباشد',
      name: 'passwordPatternRule',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ معنادار نباشد (تاریخ تولد، تاریخ انقضای کارت)`
  String get passwordDateRule {
    return Intl.message(
      'تاریخ معنادار نباشد (تاریخ تولد، تاریخ انقضای کارت)',
      name: 'passwordDateRule',
      desc: '',
      args: [],
    );
  }

  /// `رمز عبور و تکرار آن یکسان نیست.`
  String get passwordMismatch {
    return Intl.message(
      'رمز عبور و تکرار آن یکسان نیست.',
      name: 'passwordMismatch',
      desc: '',
      args: [],
    );
  }

  /// `نمایش رمز`
  String get passwordShow {
    return Intl.message(
      'نمایش رمز',
      name: 'passwordShow',
      desc: '',
      args: [],
    );
  }

  /// `پنهان کردن رمز`
  String get passwordHide {
    return Intl.message(
      'پنهان کردن رمز',
      name: 'passwordHide',
      desc: '',
      args: [],
    );
  }

  /// `سریال درج شده پشت کارت ملی یا کد پیگیری رسید کارت ملی خود را وارد کنید.`
  String get passwordSerialPrompt {
    return Intl.message(
      'سریال درج شده پشت کارت ملی یا کد پیگیری رسید کارت ملی خود را وارد کنید.',
      name: 'passwordSerialPrompt',
      desc: '',
      args: [],
    );
  }

  /// `سریال پشت کارت ملی | کد پیگیری رسید کارت ملی`
  String get passwordSerialHint {
    return Intl.message(
      'سریال پشت کارت ملی | کد پیگیری رسید کارت ملی',
      name: 'passwordSerialHint',
      desc: '',
      args: [],
    );
  }

  /// `شامل عدد و یک حرف لاتین می‌باشد`
  String get passwordSerialHelper {
    return Intl.message(
      'شامل عدد و یک حرف لاتین می‌باشد',
      name: 'passwordSerialHelper',
      desc: '',
      args: [],
    );
  }

  /// `سریال معتبر شامل عدد و یک حرف لاتین وارد کنید.`
  String get passwordSerialError {
    return Intl.message(
      'سریال معتبر شامل عدد و یک حرف لاتین وارد کنید.',
      name: 'passwordSerialError',
      desc: '',
      args: [],
    );
  }

  /// `پس از دیدن ویدئو آموزشی مراحل احراز هویت شما شروع می‌شود.`
  String get passwordInstructionPrompt {
    return Intl.message(
      'پس از دیدن ویدئو آموزشی مراحل احراز هویت شما شروع می‌شود.',
      name: 'passwordInstructionPrompt',
      desc: '',
      args: [],
    );
  }

  /// `این مرحله نیازمند دوربین و میکروفون است.`
  String get passwordCameraNotice {
    return Intl.message(
      'این مرحله نیازمند دوربین و میکروفون است.',
      name: 'passwordCameraNotice',
      desc: '',
      args: [],
    );
  }

  /// `شروع احراز هویت`
  String get passwordStartKyc {
    return Intl.message(
      'شروع احراز هویت',
      name: 'passwordStartKyc',
      desc: '',
      args: [],
    );
  }

  /// `در صورت تایید ویدئو درخواست خود را ثبت کنید.`
  String get passwordRecordingPrompt {
    return Intl.message(
      'در صورت تایید ویدئو درخواست خود را ثبت کنید.',
      name: 'passwordRecordingPrompt',
      desc: '',
      args: [],
    );
  }

  /// `ضبط مجدد`
  String get passwordRecordAgain {
    return Intl.message(
      'ضبط مجدد',
      name: 'passwordRecordAgain',
      desc: '',
      args: [],
    );
  }

  /// `ارسال و ثبت درخواست`
  String get passwordSubmit {
    return Intl.message(
      'ارسال و ثبت درخواست',
      name: 'passwordSubmit',
      desc: '',
      args: [],
    );
  }

  /// `ضبط و احراز هویت آزمایشی است؛ هیچ ویدئویی از شما ثبت نمی‌شود.`
  String get passwordMockKyc {
    return Intl.message(
      'ضبط و احراز هویت آزمایشی است؛ هیچ ویدئویی از شما ثبت نمی‌شود.',
      name: 'passwordMockKyc',
      desc: '',
      args: [],
    );
  }

  /// `تایید نمونه آزمایشی`
  String get passwordConfirmMock {
    return Intl.message(
      'تایید نمونه آزمایشی',
      name: 'passwordConfirmMock',
      desc: '',
      args: [],
    );
  }

  /// `شما یک درخواست اعتبارسنجی باز دارید`
  String get passwordPendingTitle {
    return Intl.message(
      'شما یک درخواست اعتبارسنجی باز دارید',
      name: 'passwordPendingTitle',
      desc: '',
      args: [],
    );
  }

  /// `• پس از مشخص شدن نتیجه اعتبارسنجی، در صورت تایید هویت پیامک حاوی اطلاعات رمز برای شما ارسال می‌شود.\n• در صورت تایید اعتبارسنجی شما می‌توانید در همین مدت، از سایر خدمات پیشخوان که مستلزم احراز هویت هستند بدون پرداخت مجدد استفاده کنید.`
  String get passwordPendingBody {
    return Intl.message(
      '• پس از مشخص شدن نتیجه اعتبارسنجی، در صورت تایید هویت پیامک حاوی اطلاعات رمز برای شما ارسال می‌شود.\n• در صورت تایید اعتبارسنجی شما می‌توانید در همین مدت، از سایر خدمات پیشخوان که مستلزم احراز هویت هستند بدون پرداخت مجدد استفاده کنید.',
      name: 'passwordPendingBody',
      desc: '',
      args: [],
    );
  }

  /// `درخواست شما ارسال شد`
  String get passwordSubmittedTitle {
    return Intl.message(
      'درخواست شما ارسال شد',
      name: 'passwordSubmittedTitle',
      desc: '',
      args: [],
    );
  }

  /// `پس از مشخص شدن نتیجه اعتبارسنجی، در صورت تایید هویت پیامک حاوی نام کاربری و رمز ورود به موبایل بانک برای شما ارسال می‌شود. پس از دریافت پیامک شما قادر خواهید بود با نام کاربری و رمزی دریافتی در پیامک به موبایل بانک خود وارد شوید.`
  String get passwordSubmittedBody {
    return Intl.message(
      'پس از مشخص شدن نتیجه اعتبارسنجی، در صورت تایید هویت پیامک حاوی نام کاربری و رمز ورود به موبایل بانک برای شما ارسال می‌شود. پس از دریافت پیامک شما قادر خواهید بود با نام کاربری و رمزی دریافتی در پیامک به موبایل بانک خود وارد شوید.',
      name: 'passwordSubmittedBody',
      desc: '',
      args: [],
    );
  }

  /// `درخواست شما با موفقیت انجام شد`
  String get passwordApprovedTitle {
    return Intl.message(
      'درخواست شما با موفقیت انجام شد',
      name: 'passwordApprovedTitle',
      desc: '',
      args: [],
    );
  }

  /// `پیامک حاوی نام کاربری و رمز ورود به موبایل بانک برای شما ارسال می‌شود. پس از دریافت پیامک شما قادر خواهید بود با نام کاربری و رمزی دریافتی در پیامک به موبایل بانک خود وارد شوید.`
  String get passwordApprovedBody {
    return Intl.message(
      'پیامک حاوی نام کاربری و رمز ورود به موبایل بانک برای شما ارسال می‌شود. پس از دریافت پیامک شما قادر خواهید بود با نام کاربری و رمزی دریافتی در پیامک به موبایل بانک خود وارد شوید.',
      name: 'passwordApprovedBody',
      desc: '',
      args: [],
    );
  }

  /// `کد پیگیری`
  String get passwordTracking {
    return Intl.message(
      'کد پیگیری',
      name: 'passwordTracking',
      desc: '',
      args: [],
    );
  }

  /// `متوجه شدم`
  String get passwordUnderstood {
    return Intl.message(
      'متوجه شدم',
      name: 'passwordUnderstood',
      desc: '',
      args: [],
    );
  }

  /// `این نتیجه آزمایشی است؛ رمز بانکی تنظیم نشده و پیامکی ارسال نمی‌شود.`
  String get passwordMockReceipt {
    return Intl.message(
      'این نتیجه آزمایشی است؛ رمز بانکی تنظیم نشده و پیامکی ارسال نمی‌شود.',
      name: 'passwordMockReceipt',
      desc: '',
      args: [],
    );
  }

  /// `ویدئوی نمونه: Big Buck Bunny — Blender Foundation (CC BY 3.0)`
  String get passwordDemoVideo {
    return Intl.message(
      'ویدئوی نمونه: Big Buck Bunny — Blender Foundation (CC BY 3.0)',
      name: 'passwordDemoVideo',
      desc: '',
      args: [],
    );
  }

  /// `پخش ویدئو`
  String get passwordPlay {
    return Intl.message(
      'پخش ویدئو',
      name: 'passwordPlay',
      desc: '',
      args: [],
    );
  }

  /// `توقف ویدئو`
  String get passwordPause {
    return Intl.message(
      'توقف ویدئو',
      name: 'passwordPause',
      desc: '',
      args: [],
    );
  }

  /// `موقعیت پخش`
  String get passwordSeek {
    return Intl.message(
      'موقعیت پخش',
      name: 'passwordSeek',
      desc: '',
      args: [],
    );
  }

  /// `ویدئو در دسترس نیست`
  String get passwordVideoUnavailable {
    return Intl.message(
      'ویدئو در دسترس نیست',
      name: 'passwordVideoUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `این عملیات برای کارت انتخاب‌شده در دسترس نیست.`
  String get passwordUnsupported {
    return Intl.message(
      'این عملیات برای کارت انتخاب‌شده در دسترس نیست.',
      name: 'passwordUnsupported',
      desc: '',
      args: [],
    );
  }

  /// `خروج از عملیات رمز؟`
  String get passwordExitTitle {
    return Intl.message(
      'خروج از عملیات رمز؟',
      name: 'passwordExitTitle',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات واردشده پاک می‌شود.`
  String get passwordExitBody {
    return Intl.message(
      'اطلاعات واردشده پاک می‌شود.',
      name: 'passwordExitBody',
      desc: '',
      args: [],
    );
  }

  /// `خروج`
  String get passwordExit {
    return Intl.message(
      'خروج',
      name: 'passwordExit',
      desc: '',
      args: [],
    );
  }

  /// `ادامه عملیات`
  String get passwordStay {
    return Intl.message(
      'ادامه عملیات',
      name: 'passwordStay',
      desc: '',
      args: [],
    );
  }

  /// `تغییر سپرده متصل به کارت`
  String get changeCardDepositTitle {
    return Intl.message(
      'تغییر سپرده متصل به کارت',
      name: 'changeCardDepositTitle',
      desc: '',
      args: [],
    );
  }

  /// `ابتدا کارت را انتخاب کنید، سپس سپرده‌ای که می‌خواهید به آن وصل شود را انتخاب کنید.`
  String get changeCardDepositIntro {
    return Intl.message(
      'ابتدا کارت را انتخاب کنید، سپس سپرده‌ای که می‌خواهید به آن وصل شود را انتخاب کنید.',
      name: 'changeCardDepositIntro',
      desc: '',
      args: [],
    );
  }

  /// `کارت`
  String get cardServiceCard {
    return Intl.message(
      'کارت',
      name: 'cardServiceCard',
      desc: '',
      args: [],
    );
  }

  /// `کارت مورد نظر خود را انتخاب کنید`
  String get cardServiceCardHint {
    return Intl.message(
      'کارت مورد نظر خود را انتخاب کنید',
      name: 'cardServiceCardHint',
      desc: '',
      args: [],
    );
  }

  /// `از سپرده`
  String get cardServiceFromDeposit {
    return Intl.message(
      'از سپرده',
      name: 'cardServiceFromDeposit',
      desc: '',
      args: [],
    );
  }

  /// `به سپرده`
  String get cardServiceToDeposit {
    return Intl.message(
      'به سپرده',
      name: 'cardServiceToDeposit',
      desc: '',
      args: [],
    );
  }

  /// `سپرده‌ای که مایل هستید متصل به کارت باشد`
  String get cardServiceToDepositHint {
    return Intl.message(
      'سپرده‌ای که مایل هستید متصل به کارت باشد',
      name: 'cardServiceToDepositHint',
      desc: '',
      args: [],
    );
  }

  /// `سپرده قرض الحسنه`
  String get cardServiceQarzDeposit {
    return Intl.message(
      'سپرده قرض الحسنه',
      name: 'cardServiceQarzDeposit',
      desc: '',
      args: [],
    );
  }

  /// `سپرده جاری`
  String get cardServiceCurrentDeposit {
    return Intl.message(
      'سپرده جاری',
      name: 'cardServiceCurrentDeposit',
      desc: '',
      args: [],
    );
  }

  /// `موردی برای نمایش وجود ندارد.`
  String get cardServiceEmpty {
    return Intl.message(
      'موردی برای نمایش وجود ندارد.',
      name: 'cardServiceEmpty',
      desc: '',
      args: [],
    );
  }

  /// `تایید و ثبت درخواست`
  String get cardServiceSubmit {
    return Intl.message(
      'تایید و ثبت درخواست',
      name: 'cardServiceSubmit',
      desc: '',
      args: [],
    );
  }

  /// `ثبت درخواست انجام نشد. دوباره تلاش کنید.`
  String get cardServiceSubmitError {
    return Intl.message(
      'ثبت درخواست انجام نشد. دوباره تلاش کنید.',
      name: 'cardServiceSubmitError',
      desc: '',
      args: [],
    );
  }

  /// `درخواست آزمایشی ثبت شد؛ عملیات بانکی انجام نشده است.`
  String get cardServiceMockComplete {
    return Intl.message(
      'درخواست آزمایشی ثبت شد؛ عملیات بانکی انجام نشده است.',
      name: 'cardServiceMockComplete',
      desc: '',
      args: [],
    );
  }

  /// `درخواست با موفقیت ثبت شد.`
  String get cardServiceComplete {
    return Intl.message(
      'درخواست با موفقیت ثبت شد.',
      name: 'cardServiceComplete',
      desc: '',
      args: [],
    );
  }

  /// `واریز مانده کارت هدیه منقضی`
  String get giftBalanceTitle {
    return Intl.message(
      'واریز مانده کارت هدیه منقضی',
      name: 'giftBalanceTitle',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب کارت‌ها`
  String get giftBalanceSelection {
    return Intl.message(
      'انتخاب کارت‌ها',
      name: 'giftBalanceSelection',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب سپرده جهت واریز`
  String get giftBalanceDestination {
    return Intl.message(
      'انتخاب سپرده جهت واریز',
      name: 'giftBalanceDestination',
      desc: '',
      args: [],
    );
  }

  /// `بعدی: انتخاب سپرده جهت واریز`
  String get giftBalanceNextDestination {
    return Intl.message(
      'بعدی: انتخاب سپرده جهت واریز',
      name: 'giftBalanceNextDestination',
      desc: '',
      args: [],
    );
  }

  /// `کارت‌های هدیه منقضی شده را انتخاب کنید`
  String get giftBalanceIntro {
    return Intl.message(
      'کارت‌های هدیه منقضی شده را انتخاب کنید',
      name: 'giftBalanceIntro',
      desc: '',
      args: [],
    );
  }

  /// `جستجو بر اساس شماره کارت`
  String get giftBalanceSearch {
    return Intl.message(
      'جستجو بر اساس شماره کارت',
      name: 'giftBalanceSearch',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب همه`
  String get giftBalanceSelectAll {
    return Intl.message(
      'انتخاب همه',
      name: 'giftBalanceSelectAll',
      desc: '',
      args: [],
    );
  }

  /// `مانده موجودی (ریال)`
  String get giftBalanceRemaining {
    return Intl.message(
      'مانده موجودی (ریال)',
      name: 'giftBalanceRemaining',
      desc: '',
      args: [],
    );
  }

  /// `تعداد کارت هدیه منقضی`
  String get giftBalanceCount {
    return Intl.message(
      'تعداد کارت هدیه منقضی',
      name: 'giftBalanceCount',
      desc: '',
      args: [],
    );
  }

  /// `مجموع مبلغ (ریال)`
  String get giftBalanceTotal {
    return Intl.message(
      'مجموع مبلغ (ریال)',
      name: 'giftBalanceTotal',
      desc: '',
      args: [],
    );
  }

  /// `انتقال به`
  String get giftBalanceTransferTo {
    return Intl.message(
      'انتقال به',
      name: 'giftBalanceTransferTo',
      desc: '',
      args: [],
    );
  }

  /// `سپرده مورد نظر خود را انتخاب کنید`
  String get giftBalanceDepositHint {
    return Intl.message(
      'سپرده مورد نظر خود را انتخاب کنید',
      name: 'giftBalanceDepositHint',
      desc: '',
      args: [],
    );
  }

  /// `مرحله بعد`
  String get giftBalanceNext {
    return Intl.message(
      'مرحله بعد',
      name: 'giftBalanceNext',
      desc: '',
      args: [],
    );
  }

  /// `ثبت درخواست`
  String get giftBalanceSubmit {
    return Intl.message(
      'ثبت درخواست',
      name: 'giftBalanceSubmit',
      desc: '',
      args: [],
    );
  }

  /// `پایان`
  String get giftBalanceEnd {
    return Intl.message(
      'پایان',
      name: 'giftBalanceEnd',
      desc: '',
      args: [],
    );
  }

  /// `لیست کارت‌های انتخاب شده ({count})`
  String giftBalanceSelectedList(int count) {
    return Intl.message(
      'لیست کارت‌های انتخاب شده ($count)',
      name: 'giftBalanceSelectedList',
      desc: '',
      args: [count],
    );
  }

  /// `حذف کارت {number}`
  String giftBalanceRemoveCard(String number) {
    return Intl.message(
      'حذف کارت $number',
      name: 'giftBalanceRemoveCard',
      desc: '',
      args: [number],
    );
  }

  /// `جزئیات حساب`
  String get depositListAccountDetails {
    return Intl.message(
      'جزئیات حساب',
      name: 'depositListAccountDetails',
      desc: '',
      args: [],
    );
  }

  /// `نوع حساب`
  String get depositListAccountType {
    return Intl.message(
      'نوع حساب',
      name: 'depositListAccountType',
      desc: '',
      args: [],
    );
  }

  /// `مسدودی سپرده`
  String get depositListBlock {
    return Intl.message(
      'مسدودی سپرده',
      name: 'depositListBlock',
      desc: '',
      args: [],
    );
  }

  /// `مسدود`
  String get depositListBlocked {
    return Intl.message(
      'مسدود',
      name: 'depositListBlocked',
      desc: '',
      args: [],
    );
  }

  /// `بسته`
  String get depositListClosed {
    return Intl.message(
      'بسته',
      name: 'depositListClosed',
      desc: '',
      args: [],
    );
  }

  /// `جاری حقیقی`
  String get depositListCurrent {
    return Intl.message(
      'جاری حقیقی',
      name: 'depositListCurrent',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات مشتری`
  String get depositListCustomerInformation {
    return Intl.message(
      'اطلاعات مشتری',
      name: 'depositListCustomerInformation',
      desc: '',
      args: [],
    );
  }

  /// `کارت‌های متصل به حساب`
  String get depositListLinkedCards {
    return Intl.message(
      'کارت‌های متصل به حساب',
      name: 'depositListLinkedCards',
      desc: '',
      args: [],
    );
  }

  /// `کدملی`
  String get depositListNationalId {
    return Intl.message(
      'کدملی',
      name: 'depositListNationalId',
      desc: '',
      args: [],
    );
  }

  /// `سپرده‌ای با این فیلترها پیدا نشد.`
  String get depositListNoMatches {
    return Intl.message(
      'سپرده‌ای با این فیلترها پیدا نشد.',
      name: 'depositListNoMatches',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات صاحبان حساب در دسترس نیست.`
  String get depositListNoOwners {
    return Intl.message(
      'اطلاعات صاحبان حساب در دسترس نیست.',
      name: 'depositListNoOwners',
      desc: '',
      args: [],
    );
  }

  /// `شماره سپرده`
  String get depositListNumber {
    return Intl.message(
      'شماره سپرده',
      name: 'depositListNumber',
      desc: '',
      args: [],
    );
  }

  /// `باز`
  String get depositListOpen {
    return Intl.message(
      'باز',
      name: 'depositListOpen',
      desc: '',
      args: [],
    );
  }

  /// `صاحب سپرده`
  String get depositListOwner {
    return Intl.message(
      'صاحب سپرده',
      name: 'depositListOwner',
      desc: '',
      args: [],
    );
  }

  /// `صاحب سپرده و امضا`
  String get depositListOwnerAndSignatory {
    return Intl.message(
      'صاحب سپرده و امضا',
      name: 'depositListOwnerAndSignatory',
      desc: '',
      args: [],
    );
  }

  /// `نام`
  String get depositListOwnerName {
    return Intl.message(
      'نام',
      name: 'depositListOwnerName',
      desc: '',
      args: [],
    );
  }

  /// `درصد`
  String get depositListOwnerPercent {
    return Intl.message(
      'درصد',
      name: 'depositListOwnerPercent',
      desc: '',
      args: [],
    );
  }

  /// `نقش`
  String get depositListOwnerRole {
    return Intl.message(
      'نقش',
      name: 'depositListOwnerRole',
      desc: '',
      args: [],
    );
  }

  /// `پس انداز حقیقی`
  String get depositListSavings {
    return Intl.message(
      'پس انداز حقیقی',
      name: 'depositListSavings',
      desc: '',
      args: [],
    );
  }

  /// `این خدمت پس از اتصال به سامانه بانک در دسترس خواهد بود.`
  String get depositListServiceUnavailable {
    return Intl.message(
      'این خدمت پس از اتصال به سامانه بانک در دسترس خواهد بود.',
      name: 'depositListServiceUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `صاحب امضا`
  String get depositListSignatory {
    return Intl.message(
      'صاحب امضا',
      name: 'depositListSignatory',
      desc: '',
      args: [],
    );
  }

  /// `تنظیمات ارسال پیامک`
  String get depositListSms {
    return Intl.message(
      'تنظیمات ارسال پیامک',
      name: 'depositListSms',
      desc: '',
      args: [],
    );
  }

  /// `صورت حساب | معدل موجودی`
  String get depositListStatement {
    return Intl.message(
      'صورت حساب | معدل موجودی',
      name: 'depositListStatement',
      desc: '',
      args: [],
    );
  }

  /// `وضعیت`
  String get depositListStatus {
    return Intl.message(
      'وضعیت',
      name: 'depositListStatus',
      desc: '',
      args: [],
    );
  }

  /// `آدرس ارسال گواهی را انتخاب کنید`
  String get certificateAddressHint {
    return Intl.message(
      'آدرس ارسال گواهی را انتخاب کنید',
      name: 'certificateAddressHint',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی یا تلفن کارشناس`
  String get certificateAgentIdentifier {
    return Intl.message(
      'کد ملی یا تلفن کارشناس',
      name: 'certificateAgentIdentifier',
      desc: '',
      args: [],
    );
  }

  /// `چنانچه کارشناس بانکی جهت احراز می‌شناسید، با وارد کردن کد ملی یا شماره تلفن کارشناس مد نظر خود را انتخاب کنید.`
  String get certificateAgentNotice {
    return Intl.message(
      'چنانچه کارشناس بانکی جهت احراز می‌شناسید، با وارد کردن کد ملی یا شماره تلفن کارشناس مد نظر خود را انتخاب کنید.',
      name: 'certificateAgentNotice',
      desc: '',
      args: [],
    );
  }

  /// `استعلام کارشناس پس از اتصال به سامانه بانک فعال می‌شود.`
  String get certificateAgentUnavailable {
    return Intl.message(
      'استعلام کارشناس پس از اتصال به سامانه بانک فعال می‌شود.',
      name: 'certificateAgentUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `معدل موجودی`
  String get certificateAverageBalance {
    return Intl.message(
      'معدل موجودی',
      name: 'certificateAverageBalance',
      desc: '',
      args: [],
    );
  }

  /// `درخواست صورت‌حساب | معدل موجودی`
  String get certificateAverageTitle {
    return Intl.message(
      'درخواست صورت‌حساب | معدل موجودی',
      name: 'certificateAverageTitle',
      desc: '',
      args: [],
    );
  }

  /// `واریز | برداشت`
  String get certificateBothTurnovers {
    return Intl.message(
      'واریز | برداشت',
      name: 'certificateBothTurnovers',
      desc: '',
      args: [],
    );
  }

  /// `بررسی`
  String get certificateCheckAgent {
    return Intl.message(
      'بررسی',
      name: 'certificateCheckAgent',
      desc: '',
      args: [],
    );
  }

  /// `شرایط درخواست جهت درج روی گواهی را انتخاب کنید.`
  String get certificateConditionsPrompt {
    return Intl.message(
      'شرایط درخواست جهت درج روی گواهی را انتخاب کنید.',
      name: 'certificateConditionsPrompt',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب سپرده و شرایط درخواست`
  String get certificateConditionsStep {
    return Intl.message(
      'انتخاب سپرده و شرایط درخواست',
      name: 'certificateConditionsStep',
      desc: '',
      args: [],
    );
  }

  /// `از حذف این آدرس مطمئن هستید؟`
  String get certificateDeleteAddressPrompt {
    return Intl.message(
      'از حذف این آدرس مطمئن هستید؟',
      name: 'certificateDeleteAddressPrompt',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات نحوه دریافت گواهی`
  String get certificateDeliveryStep {
    return Intl.message(
      'اطلاعات نحوه دریافت گواهی',
      name: 'certificateDeliveryStep',
      desc: '',
      args: [],
    );
  }

  /// `واریز`
  String get certificateDepositsOnly {
    return Intl.message(
      'واریز',
      name: 'certificateDepositsOnly',
      desc: '',
      args: [],
    );
  }

  /// `انگلیسی`
  String get certificateEnglish {
    return Intl.message(
      'انگلیسی',
      name: 'certificateEnglish',
      desc: '',
      args: [],
    );
  }

  /// `از تاریخ`
  String get certificateFromDate {
    return Intl.message(
      'از تاریخ',
      name: 'certificateFromDate',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ شروع را مشخص کنید`
  String get certificateFromDateHint {
    return Intl.message(
      'تاریخ شروع را مشخص کنید',
      name: 'certificateFromDateHint',
      desc: '',
      args: [],
    );
  }

  /// `زبان`
  String get certificateLanguage {
    return Intl.message(
      'زبان',
      name: 'certificateLanguage',
      desc: '',
      args: [],
    );
  }

  /// `درخواست آزمایشی ثبت شد؛ گواهی صادر نشده و مبلغی برداشت نشده است.`
  String get certificateMockComplete {
    return Intl.message(
      'درخواست آزمایشی ثبت شد؛ گواهی صادر نشده و مبلغی برداشت نشده است.',
      name: 'certificateMockComplete',
      desc: '',
      args: [],
    );
  }

  /// `بعدی:`
  String get certificateNextPrefix {
    return Intl.message(
      'بعدی:',
      name: 'certificateNextPrefix',
      desc: '',
      args: [],
    );
  }

  /// `اختیاری`
  String get certificateOptional {
    return Intl.message(
      'اختیاری',
      name: 'certificateOptional',
      desc: '',
      args: [],
    );
  }

  /// `فارسی`
  String get certificatePersian {
    return Intl.message(
      'فارسی',
      name: 'certificatePersian',
      desc: '',
      args: [],
    );
  }

  /// `هزینه چاپ گزارش بر اساس تعداد صفحات محاسبه می‌شود.`
  String get certificatePrintingNotice {
    return Intl.message(
      'هزینه چاپ گزارش بر اساس تعداد صفحات محاسبه می‌شود.',
      name: 'certificatePrintingNotice',
      desc: '',
      args: [],
    );
  }

  /// `نام و نام خانوادگی`
  String get certificateRecipientName {
    return Intl.message(
      'نام و نام خانوادگی',
      name: 'certificateRecipientName',
      desc: '',
      args: [],
    );
  }

  /// `نام و نام خانوادگی گیرنده را وارد کنید`
  String get certificateRecipientNameHint {
    return Intl.message(
      'نام و نام خانوادگی گیرنده را وارد کنید',
      name: 'certificateRecipientNameHint',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی گیرنده را وارد کنید`
  String get certificateRecipientNationalIdHint {
    return Intl.message(
      'کد ملی گیرنده را وارد کنید',
      name: 'certificateRecipientNationalIdHint',
      desc: '',
      args: [],
    );
  }

  /// `بسته فقط به شما تحویل داده می‌شود. در صورت عدم حضور، مشخصات تحویل گیرنده دوم را وارد کنید.`
  String get certificateRecipientNotice {
    return Intl.message(
      'بسته فقط به شما تحویل داده می‌شود. در صورت عدم حضور، مشخصات تحویل گیرنده دوم را وارد کنید.',
      name: 'certificateRecipientNotice',
      desc: '',
      args: [],
    );
  }

  /// `زبان صورتحساب را انتخاب کنید`
  String get certificateStatementLanguageHint {
    return Intl.message(
      'زبان صورتحساب را انتخاب کنید',
      name: 'certificateStatementLanguageHint',
      desc: '',
      args: [],
    );
  }

  /// `تا تاریخ`
  String get certificateToDate {
    return Intl.message(
      'تا تاریخ',
      name: 'certificateToDate',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ پایان را مشخص کنید`
  String get certificateToDateHint {
    return Intl.message(
      'تاریخ پایان را مشخص کنید',
      name: 'certificateToDateHint',
      desc: '',
      args: [],
    );
  }

  /// `نوع گردش`
  String get certificateTurnover {
    return Intl.message(
      'نوع گردش',
      name: 'certificateTurnover',
      desc: '',
      args: [],
    );
  }

  /// `نوع گردش سپرده را انتخاب نمایید`
  String get certificateTurnoverHint {
    return Intl.message(
      'نوع گردش سپرده را انتخاب نمایید',
      name: 'certificateTurnoverHint',
      desc: '',
      args: [],
    );
  }

  /// `برداشت`
  String get certificateWithdrawalsOnly {
    return Intl.message(
      'برداشت',
      name: 'certificateWithdrawalsOnly',
      desc: '',
      args: [],
    );
  }

  /// `مرجع`
  String get financialAuthority {
    return Intl.message(
      'مرجع',
      name: 'financialAuthority',
      desc: '',
      args: [],
    );
  }

  /// `نام دقیق مرجع را بنویسید`
  String get financialAuthorityHint {
    return Intl.message(
      'نام دقیق مرجع را بنویسید',
      name: 'financialAuthorityHint',
      desc: '',
      args: [],
    );
  }

  /// `درج میانگین موجودی`
  String get financialAverageBalanceCondition {
    return Intl.message(
      'درج میانگین موجودی',
      name: 'financialAverageBalanceCondition',
      desc: '',
      args: [],
    );
  }

  /// `درخواست گواهی تمکن مالی`
  String get financialCertificateTitle {
    return Intl.message(
      'درخواست گواهی تمکن مالی',
      name: 'financialCertificateTitle',
      desc: '',
      args: [],
    );
  }

  /// `ارز معادل`
  String get financialCurrency {
    return Intl.message(
      'ارز معادل',
      name: 'financialCurrency',
      desc: '',
      args: [],
    );
  }

  /// `نوع ارز را جهت ارائه تمکن مالی انتخاب کنید`
  String get financialCurrencyHint {
    return Intl.message(
      'نوع ارز را جهت ارائه تمکن مالی انتخاب کنید',
      name: 'financialCurrencyHint',
      desc: '',
      args: [],
    );
  }

  /// `درج مبلغ گردش بدهکار بستانکار`
  String get financialDebitCredit {
    return Intl.message(
      'درج مبلغ گردش بدهکار بستانکار',
      name: 'financialDebitCredit',
      desc: '',
      args: [],
    );
  }

  /// `سفارت`
  String get financialEmbassy {
    return Intl.message(
      'سفارت',
      name: 'financialEmbassy',
      desc: '',
      args: [],
    );
  }

  /// `سفارت مورد نظر را انتخاب کنید`
  String get financialEmbassyHint {
    return Intl.message(
      'سفارت مورد نظر را انتخاب کنید',
      name: 'financialEmbassyHint',
      desc: '',
      args: [],
    );
  }

  /// `یورو`
  String get financialEur {
    return Intl.message(
      'یورو',
      name: 'financialEur',
      desc: '',
      args: [],
    );
  }

  /// `درج نرخ برابری روز`
  String get financialExchangeRate {
    return Intl.message(
      'درج نرخ برابری روز',
      name: 'financialExchangeRate',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ لاتین انقضای گذرنامه، درج شده در گذرنامه`
  String get financialExpiryHint {
    return Intl.message(
      'تاریخ لاتین انقضای گذرنامه، درج شده در گذرنامه',
      name: 'financialExpiryHint',
      desc: '',
      args: [],
    );
  }

  /// `نام پدر به انگلیسی مطابق گذرنامه`
  String get financialFatherHint {
    return Intl.message(
      'نام پدر به انگلیسی مطابق گذرنامه',
      name: 'financialFatherHint',
      desc: '',
      args: [],
    );
  }

  /// `آدرس محل سکونت`
  String get financialHomeAddress {
    return Intl.message(
      'آدرس محل سکونت',
      name: 'financialHomeAddress',
      desc: '',
      args: [],
    );
  }

  /// `ریال ایران`
  String get financialIrr {
    return Intl.message(
      'ریال ایران',
      name: 'financialIrr',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get financialLatinAddress {
    return Intl.message(
      'Address',
      name: 'financialLatinAddress',
      desc: '',
      args: [],
    );
  }

  /// `Unit, No, Alley, St, City, Province, Country, Postal code`
  String get financialLatinAddressHint {
    return Intl.message(
      'Unit, No, Alley, St, City, Province, Country, Postal code',
      name: 'financialLatinAddressHint',
      desc: '',
      args: [],
    );
  }

  /// `آدرس انگلیسی جهت درج در گواهی تمکن مالی را طبق فرمت نمونه وارد نمایید.`
  String get financialLatinAddressPrompt {
    return Intl.message(
      'آدرس انگلیسی جهت درج در گواهی تمکن مالی را طبق فرمت نمونه وارد نمایید.',
      name: 'financialLatinAddressPrompt',
      desc: '',
      args: [],
    );
  }

  /// `Date of Expiry`
  String get financialLatinExpiry {
    return Intl.message(
      'Date of Expiry',
      name: 'financialLatinExpiry',
      desc: '',
      args: [],
    );
  }

  /// `Father's name`
  String get financialLatinFather {
    return Intl.message(
      'Father\'s name',
      name: 'financialLatinFather',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get financialLatinName {
    return Intl.message(
      'Name',
      name: 'financialLatinName',
      desc: '',
      args: [],
    );
  }

  /// `Passport No`
  String get financialLatinPassport {
    return Intl.message(
      'Passport No',
      name: 'financialLatinPassport',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات فردی لاتین`
  String get financialLatinStep {
    return Intl.message(
      'اطلاعات فردی لاتین',
      name: 'financialLatinStep',
      desc: '',
      args: [],
    );
  }

  /// `Surname`
  String get financialLatinSurname {
    return Intl.message(
      'Surname',
      name: 'financialLatinSurname',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ سررسید سپرده`
  String get financialMaturityDate {
    return Intl.message(
      'تاریخ سررسید سپرده',
      name: 'financialMaturityDate',
      desc: '',
      args: [],
    );
  }

  /// `نام به انگلیسی مطابق گذرنامه`
  String get financialNameHint {
    return Intl.message(
      'نام به انگلیسی مطابق گذرنامه',
      name: 'financialNameHint',
      desc: '',
      args: [],
    );
  }

  /// `درج تاریخ اولیه افتتاح سپرده`
  String get financialOpenedAt {
    return Intl.message(
      'درج تاریخ اولیه افتتاح سپرده',
      name: 'financialOpenedAt',
      desc: '',
      args: [],
    );
  }

  /// `دیگر مراجع`
  String get financialOtherAuthority {
    return Intl.message(
      'دیگر مراجع',
      name: 'financialOtherAuthority',
      desc: '',
      args: [],
    );
  }

  /// `شماره گذرنامه به انگلیسی`
  String get financialPassportHint {
    return Intl.message(
      'شماره گذرنامه به انگلیسی',
      name: 'financialPassportHint',
      desc: '',
      args: [],
    );
  }

  /// `شماره گذرنامه / شماره ثبت`
  String get financialPassportNumberCondition {
    return Intl.message(
      'شماره گذرنامه / شماره ثبت',
      name: 'financialPassportNumberCondition',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات زیر را مطابق با گذرنامه خود وارد نمایید.`
  String get financialPassportPrompt {
    return Intl.message(
      'اطلاعات زیر را مطابق با گذرنامه خود وارد نمایید.',
      name: 'financialPassportPrompt',
      desc: '',
      args: [],
    );
  }

  /// `گیرنده`
  String get financialRecipient {
    return Intl.message(
      'گیرنده',
      name: 'financialRecipient',
      desc: '',
      args: [],
    );
  }

  /// `گیرنده گواهی را انتخاب کنید`
  String get financialRecipientHint {
    return Intl.message(
      'گیرنده گواهی را انتخاب کنید',
      name: 'financialRecipientHint',
      desc: '',
      args: [],
    );
  }

  /// `گیرنده گواهی و ارز معادل را انتخاب کنید`
  String get financialRecipientPrompt {
    return Intl.message(
      'گیرنده گواهی و ارز معادل را انتخاب کنید',
      name: 'financialRecipientPrompt',
      desc: '',
      args: [],
    );
  }

  /// `گیرنده گواهی و نوع ارز`
  String get financialRecipientStep {
    return Intl.message(
      'گیرنده گواهی و نوع ارز',
      name: 'financialRecipientStep',
      desc: '',
      args: [],
    );
  }

  /// `نام خانوادگی به انگلیسی مطابق گذرنامه`
  String get financialSurnameHint {
    return Intl.message(
      'نام خانوادگی به انگلیسی مطابق گذرنامه',
      name: 'financialSurnameHint',
      desc: '',
      args: [],
    );
  }

  /// `دلار آمریکا`
  String get financialUsd {
    return Intl.message(
      'دلار آمریکا',
      name: 'financialUsd',
      desc: '',
      args: [],
    );
  }

  /// `شرایط برداشت از سپرده‌های مشترک / حقوقی`
  String get financialWithdrawalRules {
    return Intl.message(
      'شرایط برداشت از سپرده‌های مشترک / حقوقی',
      name: 'financialWithdrawalRules',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات دریافت گواهی`
  String get financialDeliveryStep {
    return Intl.message(
      'اطلاعات دریافت گواهی',
      name: 'financialDeliveryStep',
      desc: '',
      args: [],
    );
  }

  /// `خروج از عملیات؟`
  String get flowExitTitle {
    return Intl.message(
      'خروج از عملیات؟',
      name: 'flowExitTitle',
      desc: '',
      args: [],
    );
  }

  /// `معرفی نماینده جدید`
  String get agentTitle {
    return Intl.message(
      'معرفی نماینده جدید',
      name: 'agentTitle',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب سپرده`
  String get agentDeposit {
    return Intl.message(
      'انتخاب سپرده',
      name: 'agentDeposit',
      desc: '',
      args: [],
    );
  }

  /// `سپرده مورد نظر خود را انتخاب کنید`
  String get agentDepositHint {
    return Intl.message(
      'سپرده مورد نظر خود را انتخاب کنید',
      name: 'agentDepositHint',
      desc: '',
      args: [],
    );
  }

  /// `نوع عملیات`
  String get agentOperation {
    return Intl.message(
      'نوع عملیات',
      name: 'agentOperation',
      desc: '',
      args: [],
    );
  }

  /// `عملیات مجاز نماینده را انتخاب کنید`
  String get agentOperationHint {
    return Intl.message(
      'عملیات مجاز نماینده را انتخاب کنید',
      name: 'agentOperationHint',
      desc: '',
      args: [],
    );
  }

  /// `صدور دسته چک`
  String get agentChequeBook {
    return Intl.message(
      'صدور دسته چک',
      name: 'agentChequeBook',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی نماینده`
  String get agentNationalId {
    return Intl.message(
      'کد ملی نماینده',
      name: 'agentNationalId',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی نماینده را وارد کنید`
  String get agentNationalIdHint {
    return Intl.message(
      'کد ملی نماینده را وارد کنید',
      name: 'agentNationalIdHint',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ اعتبار`
  String get agentValidity {
    return Intl.message(
      'تاریخ اعتبار',
      name: 'agentValidity',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ انقضا را تعیین کنید`
  String get agentValidityHint {
    return Intl.message(
      'تاریخ انقضا را تعیین کنید',
      name: 'agentValidityHint',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ معتبر از امروز به بعد با قالب ۱۴۰۵/۰۶/۳۰ وارد کنید.`
  String get agentValidityError {
    return Intl.message(
      'تاریخ معتبر از امروز به بعد با قالب ۱۴۰۵/۰۶/۳۰ وارد کنید.',
      name: 'agentValidityError',
      desc: '',
      args: [],
    );
  }

  /// `ثبت اولیه`
  String get agentPreliminarySave {
    return Intl.message(
      'ثبت اولیه',
      name: 'agentPreliminarySave',
      desc: '',
      args: [],
    );
  }

  /// `افزودن نماینده بعدی`
  String get agentAddNext {
    return Intl.message(
      'افزودن نماینده بعدی',
      name: 'agentAddNext',
      desc: '',
      args: [],
    );
  }

  /// `نماینده جدید`
  String get agentNewPerson {
    return Intl.message(
      'نماینده جدید',
      name: 'agentNewPerson',
      desc: '',
      args: [],
    );
  }

  /// `حذف نماینده`
  String get agentRemove {
    return Intl.message(
      'حذف نماینده',
      name: 'agentRemove',
      desc: '',
      args: [],
    );
  }

  /// `نوع نمایندگی`
  String get agentKind {
    return Intl.message(
      'نوع نمایندگی',
      name: 'agentKind',
      desc: '',
      args: [],
    );
  }

  /// `سپرده`
  String get agentDepositShort {
    return Intl.message(
      'سپرده',
      name: 'agentDepositShort',
      desc: '',
      args: [],
    );
  }

  /// `انصراف`
  String get agentCancel {
    return Intl.message(
      'انصراف',
      name: 'agentCancel',
      desc: '',
      args: [],
    );
  }

  /// `ثبت`
  String get agentSave {
    return Intl.message(
      'ثبت',
      name: 'agentSave',
      desc: '',
      args: [],
    );
  }

  /// `درخواست آزمایشی ثبت شد؛ هیچ نمایندگی بانکی ایجاد نشده است.`
  String get agentMockComplete {
    return Intl.message(
      'درخواست آزمایشی ثبت شد؛ هیچ نمایندگی بانکی ایجاد نشده است.',
      name: 'agentMockComplete',
      desc: '',
      args: [],
    );
  }

  /// `نماینده‌های من`
  String get agentSettingsMine {
    return Intl.message(
      'نماینده‌های من',
      name: 'agentSettingsMine',
      desc: '',
      args: [],
    );
  }

  /// `من به عنوان نماینده`
  String get agentSettingsDelegated {
    return Intl.message(
      'من به عنوان نماینده',
      name: 'agentSettingsDelegated',
      desc: '',
      args: [],
    );
  }

  /// `افزودن نماینده`
  String get agentSettingsAdd {
    return Intl.message(
      'افزودن نماینده',
      name: 'agentSettingsAdd',
      desc: '',
      args: [],
    );
  }

  /// `جزئیات نمایندگی`
  String get agentSettingsDetails {
    return Intl.message(
      'جزئیات نمایندگی',
      name: 'agentSettingsDetails',
      desc: '',
      args: [],
    );
  }

  /// `لغو نمایندگی`
  String get agentSettingsCancel {
    return Intl.message(
      'لغو نمایندگی',
      name: 'agentSettingsCancel',
      desc: '',
      args: [],
    );
  }

  /// `(انتخاب همه)`
  String get agentSettingsSelectAll {
    return Intl.message(
      '(انتخاب همه)',
      name: 'agentSettingsSelectAll',
      desc: '',
      args: [],
    );
  }

  /// `معرفی وام`
  String get agentSettingsLoanReferral {
    return Intl.message(
      'معرفی وام',
      name: 'agentSettingsLoanReferral',
      desc: '',
      args: [],
    );
  }

  /// `رفع سوء اثر چک`
  String get agentSettingsClearChequeRecord {
    return Intl.message(
      'رفع سوء اثر چک',
      name: 'agentSettingsClearChequeRecord',
      desc: '',
      args: [],
    );
  }

  /// `فعال`
  String get agentSettingsActive {
    return Intl.message(
      'فعال',
      name: 'agentSettingsActive',
      desc: '',
      args: [],
    );
  }

  /// `در انتظار تایید`
  String get agentSettingsWaiting {
    return Intl.message(
      'در انتظار تایید',
      name: 'agentSettingsWaiting',
      desc: '',
      args: [],
    );
  }

  /// `منقضی شده`
  String get agentSettingsExpired {
    return Intl.message(
      'منقضی شده',
      name: 'agentSettingsExpired',
      desc: '',
      args: [],
    );
  }

  /// `نمایندگی با این مشخصات وجود ندارد.`
  String get agentSettingsEmpty {
    return Intl.message(
      'نمایندگی با این مشخصات وجود ندارد.',
      name: 'agentSettingsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `نام نماینده:`
  String get agentSettingsNameLabel {
    return Intl.message(
      'نام نماینده:',
      name: 'agentSettingsNameLabel',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی:`
  String get agentSettingsNationalIdLabel {
    return Intl.message(
      'کد ملی:',
      name: 'agentSettingsNationalIdLabel',
      desc: '',
      args: [],
    );
  }

  /// `شماره سپرده:`
  String get agentSettingsDepositLabel {
    return Intl.message(
      'شماره سپرده:',
      name: 'agentSettingsDepositLabel',
      desc: '',
      args: [],
    );
  }

  /// `نوع نمایندگی:`
  String get agentSettingsKindLabel {
    return Intl.message(
      'نوع نمایندگی:',
      name: 'agentSettingsKindLabel',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ معرفی:`
  String get agentSettingsIntroducedLabel {
    return Intl.message(
      'تاریخ معرفی:',
      name: 'agentSettingsIntroducedLabel',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ انقضا:`
  String get agentSettingsExpiryLabel {
    return Intl.message(
      'تاریخ انقضا:',
      name: 'agentSettingsExpiryLabel',
      desc: '',
      args: [],
    );
  }

  /// `مشخصات تایید کنندگان`
  String get agentSettingsConfirmers {
    return Intl.message(
      'مشخصات تایید کنندگان',
      name: 'agentSettingsConfirmers',
      desc: '',
      args: [],
    );
  }

  /// `معرف`
  String get agentSettingsIntroducer {
    return Intl.message(
      'معرف',
      name: 'agentSettingsIntroducer',
      desc: '',
      args: [],
    );
  }

  /// `صاحب سپرده و امضا`
  String get agentSettingsDepositRelation {
    return Intl.message(
      'صاحب سپرده و امضا',
      name: 'agentSettingsDepositRelation',
      desc: '',
      args: [],
    );
  }

  /// `{percentage}٪`
  String agentSettingsShare(String percentage) {
    return Intl.message(
      '$percentage٪',
      name: 'agentSettingsShare',
      desc: '',
      args: [percentage],
    );
  }

  /// `بستن سپرده مازاد`
  String get surplusDepositsTitle {
    return Intl.message(
      'بستن سپرده مازاد',
      name: 'surplusDepositsTitle',
      desc: '',
      args: [],
    );
  }

  /// `سپرده‌ای که می‌خواهید به عنوان سپرده اصلی شما باقی بماند را انتخاب کنید. سپرده‌های مازاد شما بسته و موجودی و سایر موارد مرتبط با آن‌ها به سپرده منتخب شما منتقل می‌گردد.`
  String get surplusDepositsDescription {
    return Intl.message(
      'سپرده‌ای که می‌خواهید به عنوان سپرده اصلی شما باقی بماند را انتخاب کنید. سپرده‌های مازاد شما بسته و موجودی و سایر موارد مرتبط با آن‌ها به سپرده منتخب شما منتقل می‌گردد.',
      name: 'surplusDepositsDescription',
      desc: '',
      args: [],
    );
  }

  /// `سپرده اصلی`
  String get surplusPrimaryDeposit {
    return Intl.message(
      'سپرده اصلی',
      name: 'surplusPrimaryDeposit',
      desc: '',
      args: [],
    );
  }

  /// `سپرده اصلی خود را انتخاب کنید`
  String get surplusPrimaryDepositHint {
    return Intl.message(
      'سپرده اصلی خود را انتخاب کنید',
      name: 'surplusPrimaryDepositHint',
      desc: '',
      args: [],
    );
  }

  /// `تایید و ثبت درخواست`
  String get surplusDepositsSubmit {
    return Intl.message(
      'تایید و ثبت درخواست',
      name: 'surplusDepositsSubmit',
      desc: '',
      args: [],
    );
  }

  /// `نتیجه‌ای یافت نشد`
  String get surplusDepositsEmptyTitle {
    return Intl.message(
      'نتیجه‌ای یافت نشد',
      name: 'surplusDepositsEmptyTitle',
      desc: '',
      args: [],
    );
  }

  /// `شما دارای سپرده قرض الحسنه پس‌انداز حقیقی انفرادی مازاد نمی‌باشید`
  String get surplusDepositsEmptyBody {
    return Intl.message(
      'شما دارای سپرده قرض الحسنه پس‌انداز حقیقی انفرادی مازاد نمی‌باشید',
      name: 'surplusDepositsEmptyBody',
      desc: '',
      args: [],
    );
  }

  /// `سپرده‌های مازاد شما`
  String get surplusDepositsReviewTitle {
    return Intl.message(
      'سپرده‌های مازاد شما',
      name: 'surplusDepositsReviewTitle',
      desc: '',
      args: [],
    );
  }

  /// `درخواست بستن سپرده‌ها به صورت آزمایشی ثبت شد. هیچ سپرده یا موجودی واقعی تغییر نکرده است.`
  String get surplusDepositsMockComplete {
    return Intl.message(
      'درخواست بستن سپرده‌ها به صورت آزمایشی ثبت شد. هیچ سپرده یا موجودی واقعی تغییر نکرده است.',
      name: 'surplusDepositsMockComplete',
      desc: '',
      args: [],
    );
  }

  /// `مسدودی سپرده`
  String get depositBlockTitle {
    return Intl.message(
      'مسدودی سپرده',
      name: 'depositBlockTitle',
      desc: '',
      args: [],
    );
  }

  /// `رفع مسدودی سپرده`
  String get depositUnblockTitle {
    return Intl.message(
      'رفع مسدودی سپرده',
      name: 'depositUnblockTitle',
      desc: '',
      args: [],
    );
  }

  /// `سپرده مورد نظر و علت مسدودی را انتخاب کنید`
  String get depositBlockIntro {
    return Intl.message(
      'سپرده مورد نظر و علت مسدودی را انتخاب کنید',
      name: 'depositBlockIntro',
      desc: '',
      args: [],
    );
  }

  /// `سپرده مورد نظر و علت رفع مسدودی را انتخاب کنید`
  String get depositUnblockIntro {
    return Intl.message(
      'سپرده مورد نظر و علت رفع مسدودی را انتخاب کنید',
      name: 'depositUnblockIntro',
      desc: '',
      args: [],
    );
  }

  /// `علت درخواست`
  String get depositRestrictionReason {
    return Intl.message(
      'علت درخواست',
      name: 'depositRestrictionReason',
      desc: '',
      args: [],
    );
  }

  /// `علت رفع مسدودی`
  String get depositUnblockReason {
    return Intl.message(
      'علت رفع مسدودی',
      name: 'depositUnblockReason',
      desc: '',
      args: [],
    );
  }

  /// `علت درخواست را انتخاب کنید`
  String get depositRestrictionReasonHint {
    return Intl.message(
      'علت درخواست را انتخاب کنید',
      name: 'depositRestrictionReasonHint',
      desc: '',
      args: [],
    );
  }

  /// `توضیحات`
  String get depositRestrictionDescription {
    return Intl.message(
      'توضیحات',
      name: 'depositRestrictionDescription',
      desc: '',
      args: [],
    );
  }

  /// `در صورت نیاز توضیحات را وارد کنید`
  String get depositRestrictionDescriptionHint {
    return Intl.message(
      'در صورت نیاز توضیحات را وارد کنید',
      name: 'depositRestrictionDescriptionHint',
      desc: '',
      args: [],
    );
  }

  /// `مدیریت سپرده`
  String get depositRestrictionManagement {
    return Intl.message(
      'مدیریت سپرده',
      name: 'depositRestrictionManagement',
      desc: '',
      args: [],
    );
  }

  /// `علت مسدودی`
  String get depositBlockedReason {
    return Intl.message(
      'علت مسدودی',
      name: 'depositBlockedReason',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ مسدودی`
  String get depositBlockedDate {
    return Intl.message(
      'تاریخ مسدودی',
      name: 'depositBlockedDate',
      desc: '',
      args: [],
    );
  }

  /// `درخواست به صورت آزمایشی ثبت شد. هیچ سپرده یا کیف پول واقعی تغییر نکرده است.`
  String get depositRestrictionMockComplete {
    return Intl.message(
      'درخواست به صورت آزمایشی ثبت شد. هیچ سپرده یا کیف پول واقعی تغییر نکرده است.',
      name: 'depositRestrictionMockComplete',
      desc: '',
      args: [],
    );
  }

  /// `شرکت`
  String get depositMandateCompany {
    return Intl.message(
      'شرکت',
      name: 'depositMandateCompany',
      desc: '',
      args: [],
    );
  }

  /// `شرکت مورد نظر را انتخاب کنید`
  String get depositMandateCompanyHint {
    return Intl.message(
      'شرکت مورد نظر را انتخاب کنید',
      name: 'depositMandateCompanyHint',
      desc: '',
      args: [],
    );
  }

  /// `موضوع`
  String get depositMandateSubject {
    return Intl.message(
      'موضوع',
      name: 'depositMandateSubject',
      desc: '',
      args: [],
    );
  }

  /// `موضوع سپرده وکالتی را انتخاب کنید`
  String get depositMandateSubjectHint {
    return Intl.message(
      'موضوع سپرده وکالتی را انتخاب کنید',
      name: 'depositMandateSubjectHint',
      desc: '',
      args: [],
    );
  }

  /// `سپرده خود را انتخاب کنید`
  String get depositMandateHint {
    return Intl.message(
      'سپرده خود را انتخاب کنید',
      name: 'depositMandateHint',
      desc: '',
      args: [],
    );
  }

  /// `کارگزار`
  String get depositMandateBroker {
    return Intl.message(
      'کارگزار',
      name: 'depositMandateBroker',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ`
  String get depositMandateAmount {
    return Intl.message(
      'مبلغ',
      name: 'depositMandateAmount',
      desc: '',
      args: [],
    );
  }

  /// `{amount} تومان`
  String depositMandateAmountToman(String amount) {
    return Intl.message(
      '$amount تومان',
      name: 'depositMandateAmountToman',
      desc: '',
      args: [amount],
    );
  }

  /// `درخواست سپرده وکالتی به صورت آزمایشی ثبت شد. هیچ وکالت یا مسدودی مبلغ واقعی ایجاد نشده است.`
  String get depositMandateMockComplete {
    return Intl.message(
      'درخواست سپرده وکالتی به صورت آزمایشی ثبت شد. هیچ وکالت یا مسدودی مبلغ واقعی ایجاد نشده است.',
      name: 'depositMandateMockComplete',
      desc: '',
      args: [],
    );
  }

  /// `رفع سوء اثر چک`
  String get chequeClearanceTitle {
    return Intl.message(
      'رفع سوء اثر چک',
      name: 'chequeClearanceTitle',
      desc: '',
      args: [],
    );
  }

  /// `شماره چک، سپرده متصل به آن و علت درخواست را وارد کنید.`
  String get chequeClearanceIntro {
    return Intl.message(
      'شماره چک، سپرده متصل به آن و علت درخواست را وارد کنید.',
      name: 'chequeClearanceIntro',
      desc: '',
      args: [],
    );
  }

  /// `سپرده`
  String get chequeDepositLabel {
    return Intl.message(
      'سپرده',
      name: 'chequeDepositLabel',
      desc: '',
      args: [],
    );
  }

  /// `سپرده پشت چک را انتخاب کنید`
  String get chequeDepositHint {
    return Intl.message(
      'سپرده پشت چک را انتخاب کنید',
      name: 'chequeDepositHint',
      desc: '',
      args: [],
    );
  }

  /// `شماره چک`
  String get chequeNumberLabel {
    return Intl.message(
      'شماره چک',
      name: 'chequeNumberLabel',
      desc: '',
      args: [],
    );
  }

  /// `شماره چک را انتخاب کنید`
  String get chequeNumberHint {
    return Intl.message(
      'شماره چک را انتخاب کنید',
      name: 'chequeNumberHint',
      desc: '',
      args: [],
    );
  }

  /// `علت درخواست`
  String get chequeReasonLabel {
    return Intl.message(
      'علت درخواست',
      name: 'chequeReasonLabel',
      desc: '',
      args: [],
    );
  }

  /// `علت درخواست را انتخاب کنید`
  String get chequeReasonHint {
    return Intl.message(
      'علت درخواست را انتخاب کنید',
      name: 'chequeReasonHint',
      desc: '',
      args: [],
    );
  }

  /// `واریز مبلغ و مسدودی`
  String get chequeReasonDepositAndBlock {
    return Intl.message(
      'واریز مبلغ و مسدودی',
      name: 'chequeReasonDepositAndBlock',
      desc: '',
      args: [],
    );
  }

  /// `رفع سوءاثر چک بیش از ۳ سال`
  String get chequeReasonOlderThanThreeYears {
    return Intl.message(
      'رفع سوءاثر چک بیش از ۳ سال',
      name: 'chequeReasonOlderThanThreeYears',
      desc: '',
      args: [],
    );
  }

  /// `ارائه لاشه چک`
  String get chequeReasonOriginal {
    return Intl.message(
      'ارائه لاشه چک',
      name: 'chequeReasonOriginal',
      desc: '',
      args: [],
    );
  }

  /// `گواهی عدم پرداخت قسمتی از وجه چک`
  String get chequeReasonPartialPayment {
    return Intl.message(
      'گواهی عدم پرداخت قسمتی از وجه چک',
      name: 'chequeReasonPartialPayment',
      desc: '',
      args: [],
    );
  }

  /// `رضایت نامه محضری`
  String get chequeReasonConsent {
    return Intl.message(
      'رضایت نامه محضری',
      name: 'chequeReasonConsent',
      desc: '',
      args: [],
    );
  }

  /// `نامه قضایی`
  String get chequeReasonJudicial {
    return Intl.message(
      'نامه قضایی',
      name: 'chequeReasonJudicial',
      desc: '',
      args: [],
    );
  }

  /// `نیاز به ارسال پست نیست.`
  String get chequeNoPostRequired {
    return Intl.message(
      'نیاز به ارسال پست نیست.',
      name: 'chequeNoPostRequired',
      desc: '',
      args: [],
    );
  }

  /// `مدارک لازم جهت تحویل به پست:`
  String get chequeDocumentsTitle {
    return Intl.message(
      'مدارک لازم جهت تحویل به پست:',
      name: 'chequeDocumentsTitle',
      desc: '',
      args: [],
    );
  }

  /// `لاشه چک`
  String get chequeDocumentOriginal {
    return Intl.message(
      'لاشه چک',
      name: 'chequeDocumentOriginal',
      desc: '',
      args: [],
    );
  }

  /// `اصل رضایت نامه محضری`
  String get chequeDocumentConsent {
    return Intl.message(
      'اصل رضایت نامه محضری',
      name: 'chequeDocumentConsent',
      desc: '',
      args: [],
    );
  }

  /// `اصل نامه قضایی`
  String get chequeDocumentJudicial {
    return Intl.message(
      'اصل نامه قضایی',
      name: 'chequeDocumentJudicial',
      desc: '',
      args: [],
    );
  }

  /// `شماره نامه قضایی`
  String get chequeJudicialNumber {
    return Intl.message(
      'شماره نامه قضایی',
      name: 'chequeJudicialNumber',
      desc: '',
      args: [],
    );
  }

  /// `شماره نامه قضایی را وارد کنید`
  String get chequeJudicialNumberHint {
    return Intl.message(
      'شماره نامه قضایی را وارد کنید',
      name: 'chequeJudicialNumberHint',
      desc: '',
      args: [],
    );
  }

  /// `شماره نامه قضایی را با ارقام وارد کنید.`
  String get chequeJudicialNumberInvalid {
    return Intl.message(
      'شماره نامه قضایی را با ارقام وارد کنید.',
      name: 'chequeJudicialNumberInvalid',
      desc: '',
      args: [],
    );
  }

  /// `نکات`
  String get chequeConsentNotes {
    return Intl.message(
      'نکات',
      name: 'chequeConsentNotes',
      desc: '',
      args: [],
    );
  }

  /// `متن تنظیمی جهت رضایت نامه محضری در دفترخانه باید کاملاً مطابق با شرایط پیوست شده باشد در غیر این صورت قابل پذیرش نمی‌باشد.`
  String get chequeConsentNotice {
    return Intl.message(
      'متن تنظیمی جهت رضایت نامه محضری در دفترخانه باید کاملاً مطابق با شرایط پیوست شده باشد در غیر این صورت قابل پذیرش نمی‌باشد.',
      name: 'chequeConsentNotice',
      desc: '',
      args: [],
    );
  }

  /// `مشاهده شرایط`
  String get chequeConsentConditions {
    return Intl.message(
      'مشاهده شرایط',
      name: 'chequeConsentConditions',
      desc: '',
      args: [],
    );
  }

  /// `نمونه متن رضایت نامه محضری:`
  String get chequeConsentSample {
    return Intl.message(
      'نمونه متن رضایت نامه محضری:',
      name: 'chequeConsentSample',
      desc: '',
      args: [],
    );
  }

  /// `دانلود نمونه`
  String get chequeDownloadSample {
    return Intl.message(
      'دانلود نمونه',
      name: 'chequeDownloadSample',
      desc: '',
      args: [],
    );
  }

  /// `آدرس ارسالی روی پاکت جهت تحویل به پست:`
  String get chequeMailingAddressTitle {
    return Intl.message(
      'آدرس ارسالی روی پاکت جهت تحویل به پست:',
      name: 'chequeMailingAddressTitle',
      desc: '',
      args: [],
    );
  }

  /// `هنگام تحویل مدارک پاکت گذاری توسط اداره پست انجام خواهد شد`
  String get chequeMailingInstruction {
    return Intl.message(
      'هنگام تحویل مدارک پاکت گذاری توسط اداره پست انجام خواهد شد',
      name: 'chequeMailingInstruction',
      desc: '',
      args: [],
    );
  }

  /// `معرفی نزدیک‌ترین دفتر پستی مجاز`
  String get chequePostalAction {
    return Intl.message(
      'معرفی نزدیک‌ترین دفتر پستی مجاز',
      name: 'chequePostalAction',
      desc: '',
      args: [],
    );
  }

  /// `نزدیک‌ترین دفتر پستی مجاز`
  String get chequePostalTitle {
    return Intl.message(
      'نزدیک‌ترین دفتر پستی مجاز',
      name: 'chequePostalTitle',
      desc: '',
      args: [],
    );
  }

  /// `استان*`
  String get chequeProvinceLabel {
    return Intl.message(
      'استان*',
      name: 'chequeProvinceLabel',
      desc: '',
      args: [],
    );
  }

  /// `استان مورد نظر را انتخاب کنید`
  String get chequeProvinceHint {
    return Intl.message(
      'استان مورد نظر را انتخاب کنید',
      name: 'chequeProvinceHint',
      desc: '',
      args: [],
    );
  }

  /// `شهر*`
  String get chequeCityLabel {
    return Intl.message(
      'شهر*',
      name: 'chequeCityLabel',
      desc: '',
      args: [],
    );
  }

  /// `شهر مورد نظر را انتخاب کنید`
  String get chequeCityHint {
    return Intl.message(
      'شهر مورد نظر را انتخاب کنید',
      name: 'chequeCityHint',
      desc: '',
      args: [],
    );
  }

  /// `استان`
  String get chequeProvinceSummary {
    return Intl.message(
      'استان',
      name: 'chequeProvinceSummary',
      desc: '',
      args: [],
    );
  }

  /// `شهر`
  String get chequeCitySummary {
    return Intl.message(
      'شهر',
      name: 'chequeCitySummary',
      desc: '',
      args: [],
    );
  }

  /// `جستجو`
  String get chequePostalSearch {
    return Intl.message(
      'جستجو',
      name: 'chequePostalSearch',
      desc: '',
      args: [],
    );
  }

  /// `اشتراک‌گذاری`
  String get chequePostalShare {
    return Intl.message(
      'اشتراک‌گذاری',
      name: 'chequePostalShare',
      desc: '',
      args: [],
    );
  }

  /// `دفتر پستی برای این شهر در داده‌های آزمایشی ثبت نشده است.`
  String get chequePostalEmpty {
    return Intl.message(
      'دفتر پستی برای این شهر در داده‌های آزمایشی ثبت نشده است.',
      name: 'chequePostalEmpty',
      desc: '',
      args: [],
    );
  }

  /// `جستجوی دوباره`
  String get chequePostalSearchAgain {
    return Intl.message(
      'جستجوی دوباره',
      name: 'chequePostalSearchAgain',
      desc: '',
      args: [],
    );
  }

  /// `دریافت لیست دفاتر پستی انجام نشد. دوباره تلاش کنید.`
  String get chequePostalFailure {
    return Intl.message(
      'دریافت لیست دفاتر پستی انجام نشد. دوباره تلاش کنید.',
      name: 'chequePostalFailure',
      desc: '',
      args: [],
    );
  }

  /// `اشتراک‌گذاری در این دستگاه در دسترس نیست.`
  String get chequeShareUnavailable {
    return Intl.message(
      'اشتراک‌گذاری در این دستگاه در دسترس نیست.',
      name: 'chequeShareUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `شماره وارد شده در لیست چک‌های شما نیست`
  String get chequeNumberNotFound {
    return Intl.message(
      'شماره وارد شده در لیست چک‌های شما نیست',
      name: 'chequeNumberNotFound',
      desc: '',
      args: [],
    );
  }

  /// `شماره چک را با ارقام و در صورت نیاز / وارد کنید.`
  String get chequeNumberInvalid {
    return Intl.message(
      'شماره چک را با ارقام و در صورت نیاز / وارد کنید.',
      name: 'chequeNumberInvalid',
      desc: '',
      args: [],
    );
  }

  /// `محتوا هنوز آماده نشده است.`
  String get chequeContentUnavailable {
    return Intl.message(
      'محتوا هنوز آماده نشده است.',
      name: 'chequeContentUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `قوانین و مقررات`
  String get chequeTerms {
    return Intl.message(
      'قوانین و مقررات',
      name: 'chequeTerms',
      desc: '',
      args: [],
    );
  }

  /// `درخواست را مطالعه و تایید می‌نمایم.`
  String get chequeTermsPrompt {
    return Intl.message(
      'درخواست را مطالعه و تایید می‌نمایم.',
      name: 'chequeTermsPrompt',
      desc: '',
      args: [],
    );
  }

  /// `تایید و ثبت درخواست`
  String get chequeSubmit {
    return Intl.message(
      'تایید و ثبت درخواست',
      name: 'chequeSubmit',
      desc: '',
      args: [],
    );
  }

  /// `ثبت درخواست انجام نشد. دوباره تلاش کنید.`
  String get chequeSubmitFailure {
    return Intl.message(
      'ثبت درخواست انجام نشد. دوباره تلاش کنید.',
      name: 'chequeSubmitFailure',
      desc: '',
      args: [],
    );
  }

  /// `درخواست ثبت شد.`
  String get chequeRequestComplete {
    return Intl.message(
      'درخواست ثبت شد.',
      name: 'chequeRequestComplete',
      desc: '',
      args: [],
    );
  }

  /// `درخواست به صورت آزمایشی ثبت شد؛ سوءاثر هیچ چک واقعی رفع نشده است.`
  String get chequeMockComplete {
    return Intl.message(
      'درخواست به صورت آزمایشی ثبت شد؛ سوءاثر هیچ چک واقعی رفع نشده است.',
      name: 'chequeMockComplete',
      desc: '',
      args: [],
    );
  }

  /// `درخواست صدور دسته چک`
  String get chequeBookTitle {
    return Intl.message(
      'درخواست صدور دسته چک',
      name: 'chequeBookTitle',
      desc: '',
      args: [],
    );
  }

  /// `مشخصات دسته چک`
  String get chequeBookSelectionStep {
    return Intl.message(
      'مشخصات دسته چک',
      name: 'chequeBookSelectionStep',
      desc: '',
      args: [],
    );
  }

  /// `بررسی اسکان و املاک`
  String get chequeBookResidencyStep {
    return Intl.message(
      'بررسی اسکان و املاک',
      name: 'chequeBookResidencyStep',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات دریافت`
  String get chequeBookDeliveryStep {
    return Intl.message(
      'اطلاعات دریافت',
      name: 'chequeBookDeliveryStep',
      desc: '',
      args: [],
    );
  }

  /// `بعدی: بررسی اسکان و املاک`
  String get chequeBookNextResidency {
    return Intl.message(
      'بعدی: بررسی اسکان و املاک',
      name: 'chequeBookNextResidency',
      desc: '',
      args: [],
    );
  }

  /// `بعدی: اطلاعات دریافت`
  String get chequeBookNextDelivery {
    return Intl.message(
      'بعدی: اطلاعات دریافت',
      name: 'chequeBookNextDelivery',
      desc: '',
      args: [],
    );
  }

  /// `بعدی: تایید اطلاعات و پرداخت کارمزد`
  String get chequeBookNextConfirmation {
    return Intl.message(
      'بعدی: تایید اطلاعات و پرداخت کارمزد',
      name: 'chequeBookNextConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `شماره حساب جاری و تعداد برگ دسته چک را انتخاب کنید.`
  String get chequeBookSelectionPrompt {
    return Intl.message(
      'شماره حساب جاری و تعداد برگ دسته چک را انتخاب کنید.',
      name: 'chequeBookSelectionPrompt',
      desc: '',
      args: [],
    );
  }

  /// `سپرده مورد نظر خود را انتخاب کنید`
  String get chequeBookDepositHint {
    return Intl.message(
      'سپرده مورد نظر خود را انتخاب کنید',
      name: 'chequeBookDepositHint',
      desc: '',
      args: [],
    );
  }

  /// `تعداد برگ`
  String get chequeBookLeafCount {
    return Intl.message(
      'تعداد برگ',
      name: 'chequeBookLeafCount',
      desc: '',
      args: [],
    );
  }

  /// `تعداد برگ دسته چک را انتخاب کنید`
  String get chequeBookLeafCountHint {
    return Intl.message(
      'تعداد برگ دسته چک را انتخاب کنید',
      name: 'chequeBookLeafCountHint',
      desc: '',
      args: [],
    );
  }

  /// `برای صدور دسته‌چک جدید، لازم است حداقل ۸۰٪ برگ‌های دسته چک قبلی به بانک برگشته باشند.`
  String get chequeBookUsedLeavesNotice {
    return Intl.message(
      'برای صدور دسته‌چک جدید، لازم است حداقل ۸۰٪ برگ‌های دسته چک قبلی به بانک برگشته باشند.',
      name: 'chequeBookUsedLeavesNotice',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ افتتاح حساب:`
  String get chequeBookOpenedAt {
    return Intl.message(
      'تاریخ افتتاح حساب:',
      name: 'chequeBookOpenedAt',
      desc: '',
      args: [],
    );
  }

  /// `برای کاربران حقیقی، صدور دسته‌چک ۵۰ برگی پس از پایان سال سوم امکان‌پذیر است.`
  String get chequeBookFiftyLeavesNotice {
    return Intl.message(
      'برای کاربران حقیقی، صدور دسته‌چک ۵۰ برگی پس از پایان سال سوم امکان‌پذیر است.',
      name: 'chequeBookFiftyLeavesNotice',
      desc: '',
      args: [],
    );
  }

  /// `بررسی سامانه اسکان و املاک...`
  String get chequeBookChecking {
    return Intl.message(
      'بررسی سامانه اسکان و املاک...',
      name: 'chequeBookChecking',
      desc: '',
      args: [],
    );
  }

  /// `آدرس محل سکونت شما در `
  String get chequeBookResidencyWarningStart {
    return Intl.message(
      'آدرس محل سکونت شما در ',
      name: 'chequeBookResidencyWarningStart',
      desc: '',
      args: [],
    );
  }

  /// `سامانه اسکان و املاک`
  String get chequeBookRegistryName {
    return Intl.message(
      'سامانه اسکان و املاک',
      name: 'chequeBookRegistryName',
      desc: '',
      args: [],
    );
  }

  /// ` تأیید نشده است.`
  String get chequeBookResidencyWarningEnd {
    return Intl.message(
      ' تأیید نشده است.',
      name: 'chequeBookResidencyWarningEnd',
      desc: '',
      args: [],
    );
  }

  /// `در صورت صحت آدرس، ابتدا آن را در سامانه اسکان و املاک ثبت کرده و سپس برای صدور دسته‌چک اقدام نمایید.`
  String get chequeBookMissingNotice {
    return Intl.message(
      'در صورت صحت آدرس، ابتدا آن را در سامانه اسکان و املاک ثبت کرده و سپس برای صدور دسته‌چک اقدام نمایید.',
      name: 'chequeBookMissingNotice',
      desc: '',
      args: [],
    );
  }

  /// `شما می‌توانید، آدرس مورد نظر را در سامانه‌ی اسکان و املاک کشور ثبت نموده و یا آدرس‌های اضافه خود را حذف نمایید.`
  String get chequeBookMultipleMissingNotice {
    return Intl.message(
      'شما می‌توانید، آدرس مورد نظر را در سامانه‌ی اسکان و املاک کشور ثبت نموده و یا آدرس‌های اضافه خود را حذف نمایید.',
      name: 'chequeBookMultipleMissingNotice',
      desc: '',
      args: [],
    );
  }

  /// `آدرس سامانه اسکان و املاک:`
  String get chequeBookRegistryUrlLabel {
    return Intl.message(
      'آدرس سامانه اسکان و املاک:',
      name: 'chequeBookRegistryUrlLabel',
      desc: '',
      args: [],
    );
  }

  /// `amlak.mrud.ir`
  String get chequeBookRegistryHost {
    return Intl.message(
      'amlak.mrud.ir',
      name: 'chequeBookRegistryHost',
      desc: '',
      args: [],
    );
  }

  /// `در صورت نیاز به تغییر آدرس، از بخش اطلاعات کاربری، `
  String get chequeBookAddressesNoticeStart {
    return Intl.message(
      'در صورت نیاز به تغییر آدرس، از بخش اطلاعات کاربری، ',
      name: 'chequeBookAddressesNoticeStart',
      desc: '',
      args: [],
    );
  }

  /// `آدرس‌های من`
  String get chequeBookMyAddresses {
    return Intl.message(
      'آدرس‌های من',
      name: 'chequeBookMyAddresses',
      desc: '',
      args: [],
    );
  }

  /// ` اقدام نمایید.`
  String get chequeBookAddressesNoticeEnd {
    return Intl.message(
      ' اقدام نمایید.',
      name: 'chequeBookAddressesNoticeEnd',
      desc: '',
      args: [],
    );
  }

  /// `آدرس‌های محل سکونت شما:`
  String get chequeBookResidences {
    return Intl.message(
      'آدرس‌های محل سکونت شما:',
      name: 'chequeBookResidences',
      desc: '',
      args: [],
    );
  }

  /// `آدرس محل سکونت شما:`
  String get chequeBookResidence {
    return Intl.message(
      'آدرس محل سکونت شما:',
      name: 'chequeBookResidence',
      desc: '',
      args: [],
    );
  }

  /// `دارای اسکان و املاک`
  String get chequeBookRegistered {
    return Intl.message(
      'دارای اسکان و املاک',
      name: 'chequeBookRegistered',
      desc: '',
      args: [],
    );
  }

  /// `فاقد اسکان و املاک`
  String get chequeBookNotRegistered {
    return Intl.message(
      'فاقد اسکان و املاک',
      name: 'chequeBookNotRegistered',
      desc: '',
      args: [],
    );
  }

  /// `مشخصات تحویل گیرنده دسته چک را وارد نمایید`
  String get chequeBookLegalRecipientPrompt {
    return Intl.message(
      'مشخصات تحویل گیرنده دسته چک را وارد نمایید',
      name: 'chequeBookLegalRecipientPrompt',
      desc: '',
      args: [],
    );
  }

  /// `نام و نام خانوادگی`
  String get chequeBookRecipientName {
    return Intl.message(
      'نام و نام خانوادگی',
      name: 'chequeBookRecipientName',
      desc: '',
      args: [],
    );
  }

  /// `نام و نام خانوادگی تحویل گیرنده را وارد کنید`
  String get chequeBookRecipientNameHint {
    return Intl.message(
      'نام و نام خانوادگی تحویل گیرنده را وارد کنید',
      name: 'chequeBookRecipientNameHint',
      desc: '',
      args: [],
    );
  }

  /// `نام و نام خانوادگی را وارد کنید.`
  String get chequeBookRecipientNameInvalid {
    return Intl.message(
      'نام و نام خانوادگی را وارد کنید.',
      name: 'chequeBookRecipientNameInvalid',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی`
  String get chequeBookRecipientNationalId {
    return Intl.message(
      'کد ملی',
      name: 'chequeBookRecipientNationalId',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی تحویل گیرنده را وارد کنید`
  String get chequeBookRecipientNationalIdHint {
    return Intl.message(
      'کد ملی تحویل گیرنده را وارد کنید',
      name: 'chequeBookRecipientNationalIdHint',
      desc: '',
      args: [],
    );
  }

  /// `هزینه صدور دسته چک`
  String get chequeBookIssueFee {
    return Intl.message(
      'هزینه صدور دسته چک',
      name: 'chequeBookIssueFee',
      desc: '',
      args: [],
    );
  }

  /// `مطمئنید می‌خواهید آدرس زیر را حذف کنید؟`
  String get chequeBookDeletePrompt {
    return Intl.message(
      'مطمئنید می‌خواهید آدرس زیر را حذف کنید؟',
      name: 'chequeBookDeletePrompt',
      desc: '',
      args: [],
    );
  }

  /// `حذف و ادامه فرآیند`
  String get chequeBookDeleteContinue {
    return Intl.message(
      'حذف و ادامه فرآیند',
      name: 'chequeBookDeleteContinue',
      desc: '',
      args: [],
    );
  }

  /// `درخواست به‌صورت آزمایشی ثبت شد؛ دسته‌چک واقعی صادر و مبلغی برداشت نشده است.`
  String get chequeBookMockComplete {
    return Intl.message(
      'درخواست به‌صورت آزمایشی ثبت شد؛ دسته‌چک واقعی صادر و مبلغی برداشت نشده است.',
      name: 'chequeBookMockComplete',
      desc: '',
      args: [],
    );
  }

  /// `باز کردن مرورگر در این دستگاه امکان‌پذیر نیست.`
  String get chequeBookLinkUnavailable {
    return Intl.message(
      'باز کردن مرورگر در این دستگاه امکان‌پذیر نیست.',
      name: 'chequeBookLinkUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `ابطال چک`
  String get chequeCancelTitle {
    return Intl.message(
      'ابطال چک',
      name: 'chequeCancelTitle',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب سپرده و نوع چک`
  String get chequeCancelSelectionStep {
    return Intl.message(
      'انتخاب سپرده و نوع چک',
      name: 'chequeCancelSelectionStep',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب چک‌ها`
  String get chequeCancelChequesStep {
    return Intl.message(
      'انتخاب چک‌ها',
      name: 'chequeCancelChequesStep',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب علت ابطال`
  String get chequeCancelReasonsStep {
    return Intl.message(
      'انتخاب علت ابطال',
      name: 'chequeCancelReasonsStep',
      desc: '',
      args: [],
    );
  }

  /// `دانلود نامه و ثبت درخواست`
  String get chequeCancelConfirmationStep {
    return Intl.message(
      'دانلود نامه و ثبت درخواست',
      name: 'chequeCancelConfirmationStep',
      desc: '',
      args: [],
    );
  }

  /// `سپرده پشت چک‌ها و نوع چک‌های مورد نظر‌ جهت ابطال را انتخاب کنید.`
  String get chequeCancelSelectionPrompt {
    return Intl.message(
      'سپرده پشت چک‌ها و نوع چک‌های مورد نظر‌ جهت ابطال را انتخاب کنید.',
      name: 'chequeCancelSelectionPrompt',
      desc: '',
      args: [],
    );
  }

  /// `سپرده مورد نظر خود را انتخاب کنید`
  String get chequeCancelDepositHint {
    return Intl.message(
      'سپرده مورد نظر خود را انتخاب کنید',
      name: 'chequeCancelDepositHint',
      desc: '',
      args: [],
    );
  }

  /// `نوع چک`
  String get chequeCancelType {
    return Intl.message(
      'نوع چک',
      name: 'chequeCancelType',
      desc: '',
      args: [],
    );
  }

  /// `نوع چک را انتخاب کنید`
  String get chequeCancelTypeHint {
    return Intl.message(
      'نوع چک را انتخاب کنید',
      name: 'chequeCancelTypeHint',
      desc: '',
      args: [],
    );
  }

  /// `کاغذی`
  String get chequeCancelPaper {
    return Intl.message(
      'کاغذی',
      name: 'chequeCancelPaper',
      desc: '',
      args: [],
    );
  }

  /// `دیجیتال`
  String get chequeCancelDigital {
    return Intl.message(
      'دیجیتال',
      name: 'chequeCancelDigital',
      desc: '',
      args: [],
    );
  }

  /// `در هر درخواست فقط می‌توانید چک‌های مربوط به یک سپرده و از یک نوع (دیجیتال یا کاغذی) را انتخاب کنید.`
  String get chequeCancelSelectionNotice {
    return Intl.message(
      'در هر درخواست فقط می‌توانید چک‌های مربوط به یک سپرده و از یک نوع (دیجیتال یا کاغذی) را انتخاب کنید.',
      name: 'chequeCancelSelectionNotice',
      desc: '',
      args: [],
    );
  }

  /// `چک‌های مورد نظر‌ جهت ابطال را انتخاب کنید`
  String get chequeCancelChequesPrompt {
    return Intl.message(
      'چک‌های مورد نظر‌ جهت ابطال را انتخاب کنید',
      name: 'chequeCancelChequesPrompt',
      desc: '',
      args: [],
    );
  }

  /// `جستجو بر اساس شماره چک یا شناسه صیاد`
  String get chequeCancelSearchHint {
    return Intl.message(
      'جستجو بر اساس شماره چک یا شناسه صیاد',
      name: 'chequeCancelSearchHint',
      desc: '',
      args: [],
    );
  }

  /// `شماره چک`
  String get chequeCancelNumber {
    return Intl.message(
      'شماره چک',
      name: 'chequeCancelNumber',
      desc: '',
      args: [],
    );
  }

  /// `شناسه صیاد`
  String get chequeCancelSayad {
    return Intl.message(
      'شناسه صیاد',
      name: 'chequeCancelSayad',
      desc: '',
      args: [],
    );
  }

  /// `لیست چک‌های انتخاب شده`
  String get chequeCancelReview {
    return Intl.message(
      'لیست چک‌های انتخاب شده',
      name: 'chequeCancelReview',
      desc: '',
      args: [],
    );
  }

  /// `مطمئنید می‌خواید این چک رو از لیست چک‌های ابطالی حذف کنید؟`
  String get chequeCancelRemovePrompt {
    return Intl.message(
      'مطمئنید می‌خواید این چک رو از لیست چک‌های ابطالی حذف کنید؟',
      name: 'chequeCancelRemovePrompt',
      desc: '',
      args: [],
    );
  }

  /// `بله، حذف کن`
  String get chequeCancelRemove {
    return Intl.message(
      'بله، حذف کن',
      name: 'chequeCancelRemove',
      desc: '',
      args: [],
    );
  }

  /// `علت ابطال چک‌ها را انتخاب کنید`
  String get chequeCancelReasonsPrompt {
    return Intl.message(
      'علت ابطال چک‌ها را انتخاب کنید',
      name: 'chequeCancelReasonsPrompt',
      desc: '',
      args: [],
    );
  }

  /// `علت ابطال چک`
  String get chequeCancelReason {
    return Intl.message(
      'علت ابطال چک',
      name: 'chequeCancelReason',
      desc: '',
      args: [],
    );
  }

  /// `علت ابطال چک را انتخاب کنید`
  String get chequeCancelReasonHint {
    return Intl.message(
      'علت ابطال چک را انتخاب کنید',
      name: 'chequeCancelReasonHint',
      desc: '',
      args: [],
    );
  }

  /// `اعمال یک علت برای همه`
  String get chequeCancelAllReasons {
    return Intl.message(
      'اعمال یک علت برای همه',
      name: 'chequeCancelAllReasons',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب علت برای همه`
  String get chequeCancelAllReasonsTitle {
    return Intl.message(
      'انتخاب علت برای همه',
      name: 'chequeCancelAllReasonsTitle',
      desc: '',
      args: [],
    );
  }

  /// `مخدوش - استفاده نشده`
  String get chequeCancelDamaged {
    return Intl.message(
      'مخدوش - استفاده نشده',
      name: 'chequeCancelDamaged',
      desc: '',
      args: [],
    );
  }

  /// `دستور مرجع قضایی`
  String get chequeCancelJudicial {
    return Intl.message(
      'دستور مرجع قضایی',
      name: 'chequeCancelJudicial',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب`
  String get chequeCancelChoose {
    return Intl.message(
      'انتخاب',
      name: 'chequeCancelChoose',
      desc: '',
      args: [],
    );
  }

  /// `جهت ابطال چک‌ها ابتدا نامه‌ی زیر را دانلود و سپس درخواست خود را ثبت نهایی کنید.`
  String get chequeCancelLetterPrompt {
    return Intl.message(
      'جهت ابطال چک‌ها ابتدا نامه‌ی زیر را دانلود و سپس درخواست خود را ثبت نهایی کنید.',
      name: 'chequeCancelLetterPrompt',
      desc: '',
      args: [],
    );
  }

  /// `ذخیره نامه جهت تحویل به پست`
  String get chequeCancelDownload {
    return Intl.message(
      'ذخیره نامه جهت تحویل به پست',
      name: 'chequeCancelDownload',
      desc: '',
      args: [],
    );
  }

  /// `نامه دانلود شده را چاپ و به همراه چک‌های ذکر شده در آن به یکی از دفاتر پستی مجاز جهت ابطال تحویل دهید.`
  String get chequeCancelMailInstruction {
    return Intl.message(
      'نامه دانلود شده را چاپ و به همراه چک‌های ذکر شده در آن به یکی از دفاتر پستی مجاز جهت ابطال تحویل دهید.',
      name: 'chequeCancelMailInstruction',
      desc: '',
      args: [],
    );
  }

  /// `نتیجه‌ای یافت نشد`
  String get chequeCancelEmpty {
    return Intl.message(
      'نتیجه‌ای یافت نشد',
      name: 'chequeCancelEmpty',
      desc: '',
      args: [],
    );
  }

  /// `درخواست ابطال چک به‌صورت آزمایشی ثبت شد؛ هیچ چکی در بانک باطل نشده است.`
  String get chequeCancelMockComplete {
    return Intl.message(
      'درخواست ابطال چک به‌صورت آزمایشی ثبت شد؛ هیچ چکی در بانک باطل نشده است.',
      name: 'chequeCancelMockComplete',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب سپرده و شرایط درخواست`
  String get transferSourceStep {
    return Intl.message(
      'انتخاب سپرده و شرایط درخواست',
      name: 'transferSourceStep',
      desc: '',
      args: [],
    );
  }

  /// `آدرس و زمان مراجعه کارشناس`
  String get transferVisitStep {
    return Intl.message(
      'آدرس و زمان مراجعه کارشناس',
      name: 'transferVisitStep',
      desc: '',
      args: [],
    );
  }

  /// `وارد کردن مقصدها`
  String get transferDestinationsStep {
    return Intl.message(
      'وارد کردن مقصدها',
      name: 'transferDestinationsStep',
      desc: '',
      args: [],
    );
  }

  /// `تایید نهایی و پرداخت کارمزد`
  String get transferConfirmationStep {
    return Intl.message(
      'تایید نهایی و پرداخت کارمزد',
      name: 'transferConfirmationStep',
      desc: '',
      args: [],
    );
  }

  /// `سپرده مورد نظر و تاریخ انتقال وجه را انتخاب کنید`
  String get transferSourcePrompt {
    return Intl.message(
      'سپرده مورد نظر و تاریخ انتقال وجه را انتخاب کنید',
      name: 'transferSourcePrompt',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ انتقال وجه`
  String get transferDate {
    return Intl.message(
      'تاریخ انتقال وجه',
      name: 'transferDate',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ انتقال وجه را تعیین کنید`
  String get transferDateHint {
    return Intl.message(
      'تاریخ انتقال وجه را تعیین کنید',
      name: 'transferDateHint',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ انتخابی نمی‌تواند جزء تعطیلات رسمی باشد.`
  String get transferHolidayNotice {
    return Intl.message(
      'تاریخ انتخابی نمی‌تواند جزء تعطیلات رسمی باشد.',
      name: 'transferHolidayNotice',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب روز جاری فقط تا ساعت ۱۰ صبح امکان پذیر است.`
  String get transferCutoffNotice {
    return Intl.message(
      'انتخاب روز جاری فقط تا ساعت ۱۰ صبح امکان پذیر است.',
      name: 'transferCutoffNotice',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ معتبر و غیرتعطیل وارد کنید؛ انتخاب امروز فقط قبل از ساعت ۱۰ امکان دارد.`
  String get transferDateError {
    return Intl.message(
      'تاریخ معتبر و غیرتعطیل وارد کنید؛ انتخاب امروز فقط قبل از ساعت ۱۰ امکان دارد.',
      name: 'transferDateError',
      desc: '',
      args: [],
    );
  }

  /// `آدرس و زمان مراجعه کارشناس را انتخاب کنید.`
  String get transferVisitPrompt {
    return Intl.message(
      'آدرس و زمان مراجعه کارشناس را انتخاب کنید.',
      name: 'transferVisitPrompt',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ مراجعه`
  String get transferVisitDate {
    return Intl.message(
      'تاریخ مراجعه',
      name: 'transferVisitDate',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ مراجعه را تعیین کنید`
  String get transferVisitDateHint {
    return Intl.message(
      'تاریخ مراجعه را تعیین کنید',
      name: 'transferVisitDateHint',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ مراجعه باید روز کاری و بین امروز و تاریخ انتقال وجه باشد.`
  String get transferVisitDateError {
    return Intl.message(
      'تاریخ مراجعه باید روز کاری و بین امروز و تاریخ انتقال وجه باشد.',
      name: 'transferVisitDateError',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات مقصد را وارد کنید.`
  String get transferDestinationPrompt {
    return Intl.message(
      'اطلاعات مقصد را وارد کنید.',
      name: 'transferDestinationPrompt',
      desc: '',
      args: [],
    );
  }

  /// `افزودن دستی مقصد`
  String get transferAddManual {
    return Intl.message(
      'افزودن دستی مقصد',
      name: 'transferAddManual',
      desc: '',
      args: [],
    );
  }

  /// `افزودن مقصد بعدی`
  String get transferAddNext {
    return Intl.message(
      'افزودن مقصد بعدی',
      name: 'transferAddNext',
      desc: '',
      args: [],
    );
  }

  /// `افزودن مقصد`
  String get transferAddDestination {
    return Intl.message(
      'افزودن مقصد',
      name: 'transferAddDestination',
      desc: '',
      args: [],
    );
  }

  /// `آپلود فایل اکسل`
  String get transferUploadExcel {
    return Intl.message(
      'آپلود فایل اکسل',
      name: 'transferUploadExcel',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ`
  String get transferAmount {
    return Intl.message(
      'مبلغ',
      name: 'transferAmount',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ (ریال)`
  String get transferAmountRial {
    return Intl.message(
      'مبلغ (ریال)',
      name: 'transferAmountRial',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ مورد نظر را وارد کنید`
  String get transferAmountHint {
    return Intl.message(
      'مبلغ مورد نظر را وارد کنید',
      name: 'transferAmountHint',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ معتبر و بزرگ‌تر از صفر وارد کنید.`
  String get transferAmountError {
    return Intl.message(
      'مبلغ معتبر و بزرگ‌تر از صفر وارد کنید.',
      name: 'transferAmountError',
      desc: '',
      args: [],
    );
  }

  /// `نوع انتقال`
  String get transferMethod {
    return Intl.message(
      'نوع انتقال',
      name: 'transferMethod',
      desc: '',
      args: [],
    );
  }

  /// `روش انتقال`
  String get transferMethodRow {
    return Intl.message(
      'روش انتقال',
      name: 'transferMethodRow',
      desc: '',
      args: [],
    );
  }

  /// `نوع انتقال وجه را انتخاب کنید`
  String get transferMethodHint {
    return Intl.message(
      'نوع انتقال وجه را انتخاب کنید',
      name: 'transferMethodHint',
      desc: '',
      args: [],
    );
  }

  /// `ساتنا`
  String get transferSatna {
    return Intl.message(
      'ساتنا',
      name: 'transferSatna',
      desc: '',
      args: [],
    );
  }

  /// `شماره شبا را وارد کنید`
  String get transferIbanHint {
    return Intl.message(
      'شماره شبا را وارد کنید',
      name: 'transferIbanHint',
      desc: '',
      args: [],
    );
  }

  /// `شماره شبای معتبر وارد کنید.`
  String get transferIbanError {
    return Intl.message(
      'شماره شبای معتبر وارد کنید.',
      name: 'transferIbanError',
      desc: '',
      args: [],
    );
  }

  /// `بابت`
  String get transferPurpose {
    return Intl.message(
      'بابت',
      name: 'transferPurpose',
      desc: '',
      args: [],
    );
  }

  /// `علت انتقال را انتخاب کنید`
  String get transferPurposeHint {
    return Intl.message(
      'علت انتقال را انتخاب کنید',
      name: 'transferPurposeHint',
      desc: '',
      args: [],
    );
  }

  /// `واریز حقوق`
  String get transferSalary {
    return Intl.message(
      'واریز حقوق',
      name: 'transferSalary',
      desc: '',
      args: [],
    );
  }

  /// `شناسه واریز / توضیحات`
  String get transferDescription {
    return Intl.message(
      'شناسه واریز / توضیحات',
      name: 'transferDescription',
      desc: '',
      args: [],
    );
  }

  /// `شناسه واریز / توضیحات را وارد کنید`
  String get transferDescriptionHint {
    return Intl.message(
      'شناسه واریز / توضیحات را وارد کنید',
      name: 'transferDescriptionHint',
      desc: '',
      args: [],
    );
  }

  /// `شناسه واریز`
  String get transferIdentifier {
    return Intl.message(
      'شناسه واریز',
      name: 'transferIdentifier',
      desc: '',
      args: [],
    );
  }

  /// `ثبت`
  String get transferSave {
    return Intl.message(
      'ثبت',
      name: 'transferSave',
      desc: '',
      args: [],
    );
  }

  /// `بررسی`
  String get transferReview {
    return Intl.message(
      'بررسی',
      name: 'transferReview',
      desc: '',
      args: [],
    );
  }

  /// `تایید و مرحله بعد`
  String get transferConfirmNext {
    return Intl.message(
      'تایید و مرحله بعد',
      name: 'transferConfirmNext',
      desc: '',
      args: [],
    );
  }

  /// `فایل XLS غیرخالی با حداکثر حجم ۱۰۰ کیلوبایت انتخاب کنید.`
  String get transferFileInvalid {
    return Intl.message(
      'فایل XLS غیرخالی با حداکثر حجم ۱۰۰ کیلوبایت انتخاب کنید.',
      name: 'transferFileInvalid',
      desc: '',
      args: [],
    );
  }

  /// `برای`
  String get transferUploadBefore {
    return Intl.message(
      'برای',
      name: 'transferUploadBefore',
      desc: '',
      args: [],
    );
  }

  /// `بارگذاری فایل اینجا`
  String get transferUploadAction {
    return Intl.message(
      'بارگذاری فایل اینجا',
      name: 'transferUploadAction',
      desc: '',
      args: [],
    );
  }

  /// `را کلیک کنید.`
  String get transferUploadAfter {
    return Intl.message(
      'را کلیک کنید.',
      name: 'transferUploadAfter',
      desc: '',
      args: [],
    );
  }

  /// `فرمت فایل: XLS  |  حداکثر حجم: ۱۰۰ KB`
  String get transferFileRequirements {
    return Intl.message(
      'فرمت فایل: XLS  |  حداکثر حجم: ۱۰۰ KB',
      name: 'transferFileRequirements',
      desc: '',
      args: [],
    );
  }

  /// `حذف مقصد`
  String get transferDeleteDestination {
    return Intl.message(
      'حذف مقصد',
      name: 'transferDeleteDestination',
      desc: '',
      args: [],
    );
  }

  /// `کارمزد خدمت در محل`
  String get transferServiceFee {
    return Intl.message(
      'کارمزد خدمت در محل',
      name: 'transferServiceFee',
      desc: '',
      args: [],
    );
  }

  /// `درخواست به‌صورت آزمایشی ثبت شد؛ هیچ وجه یا کارمزدی در بانک جابه‌جا نشده است.`
  String get transferMockComplete {
    return Intl.message(
      'درخواست به‌صورت آزمایشی ثبت شد؛ هیچ وجه یا کارمزدی در بانک جابه‌جا نشده است.',
      name: 'transferMockComplete',
      desc: '',
      args: [],
    );
  }

  /// `فایل مقصدها تایید شد؛ بررسی محتوای اکسل در نسخه بعد انجام می‌شود.`
  String get transferFileAccepted {
    return Intl.message(
      'فایل مقصدها تایید شد؛ بررسی محتوای اکسل در نسخه بعد انجام می‌شود.',
      name: 'transferFileAccepted',
      desc: '',
      args: [],
    );
  }

  /// `آدرس مراجعه کارشناس را انتخاب کنید`
  String get transferAddressHint {
    return Intl.message(
      'آدرس مراجعه کارشناس را انتخاب کنید',
      name: 'transferAddressHint',
      desc: '',
      args: [],
    );
  }

  /// `فایل اکسل باید `
  String get transferSamplePrefix {
    return Intl.message(
      'فایل اکسل باید ',
      name: 'transferSamplePrefix',
      desc: '',
      args: [],
    );
  }

  /// `مطابق نمونه`
  String get transferSampleLink {
    return Intl.message(
      'مطابق نمونه',
      name: 'transferSampleLink',
      desc: '',
      args: [],
    );
  }

  /// ` باشد.`
  String get transferSampleSuffix {
    return Intl.message(
      ' باشد.',
      name: 'transferSampleSuffix',
      desc: '',
      args: [],
    );
  }

  /// `داخلی`
  String get transferInternal {
    return Intl.message(
      'داخلی',
      name: 'transferInternal',
      desc: '',
      args: [],
    );
  }

  /// `پایا`
  String get transferPaya {
    return Intl.message(
      'پایا',
      name: 'transferPaya',
      desc: '',
      args: [],
    );
  }

  /// `حذف فایل`
  String get transferDeleteFile {
    return Intl.message(
      'حذف فایل',
      name: 'transferDeleteFile',
      desc: '',
      args: [],
    );
  }

  /// `گزارش درخواست‌ها`
  String get reportTitle {
    return Intl.message(
      'گزارش درخواست‌ها',
      name: 'reportTitle',
      desc: '',
      args: [],
    );
  }

  /// `نوع درخواست`
  String get reportRequestType {
    return Intl.message(
      'نوع درخواست',
      name: 'reportRequestType',
      desc: '',
      args: [],
    );
  }

  /// `وضعیت درخواست`
  String get reportRequestStatus {
    return Intl.message(
      'وضعیت درخواست',
      name: 'reportRequestStatus',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ درخواست`
  String get reportRequestDate {
    return Intl.message(
      'تاریخ درخواست',
      name: 'reportRequestDate',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ`
  String get reportDate {
    return Intl.message(
      'تاریخ',
      name: 'reportDate',
      desc: '',
      args: [],
    );
  }

  /// `وضعیت`
  String get reportStatus {
    return Intl.message(
      'وضعیت',
      name: 'reportStatus',
      desc: '',
      args: [],
    );
  }

  /// `شناسه`
  String get reportIdentifier {
    return Intl.message(
      'شناسه',
      name: 'reportIdentifier',
      desc: '',
      args: [],
    );
  }

  /// `جزئیات`
  String get reportDetails {
    return Intl.message(
      'جزئیات',
      name: 'reportDetails',
      desc: '',
      args: [],
    );
  }

  /// `شناسه پرداخت`
  String get reportSearchIdentifier {
    return Intl.message(
      'شناسه پرداخت',
      name: 'reportSearchIdentifier',
      desc: '',
      args: [],
    );
  }

  /// `جستجوی نوع درخواست`
  String get reportSearchTypes {
    return Intl.message(
      'جستجوی نوع درخواست',
      name: 'reportSearchTypes',
      desc: '',
      args: [],
    );
  }

  /// `(انتخاب همه)`
  String get reportSelectAll {
    return Intl.message(
      '(انتخاب همه)',
      name: 'reportSelectAll',
      desc: '',
      args: [],
    );
  }

  /// `اعمال فیلتر`
  String get reportApplyFilter {
    return Intl.message(
      'اعمال فیلتر',
      name: 'reportApplyFilter',
      desc: '',
      args: [],
    );
  }

  /// `نوع درخواستی پیدا نشد.`
  String get reportNoTypes {
    return Intl.message(
      'نوع درخواستی پیدا نشد.',
      name: 'reportNoTypes',
      desc: '',
      args: [],
    );
  }

  /// `درخواستی با این مشخصات پیدا نشد.`
  String get reportNoResults {
    return Intl.message(
      'درخواستی با این مشخصات پیدا نشد.',
      name: 'reportNoResults',
      desc: '',
      args: [],
    );
  }

  /// `دریافت گزارش درخواست‌ها ناموفق بود.`
  String get reportLoadError {
    return Intl.message(
      'دریافت گزارش درخواست‌ها ناموفق بود.',
      name: 'reportLoadError',
      desc: '',
      args: [],
    );
  }

  /// `جزئیات درخواست`
  String get reportDetailsTitle {
    return Intl.message(
      'جزئیات درخواست',
      name: 'reportDetailsTitle',
      desc: '',
      args: [],
    );
  }

  /// `لغو درخواست`
  String get reportCancelRequest {
    return Intl.message(
      'لغو درخواست',
      name: 'reportCancelRequest',
      desc: '',
      args: [],
    );
  }

  /// `مطمئنید می‌خواید این درخواست رو لغو کنید؟`
  String get reportCancelPrompt {
    return Intl.message(
      'مطمئنید می‌خواید این درخواست رو لغو کنید؟',
      name: 'reportCancelPrompt',
      desc: '',
      args: [],
    );
  }

  /// `بله، لغو کن`
  String get reportConfirmCancel {
    return Intl.message(
      'بله، لغو کن',
      name: 'reportConfirmCancel',
      desc: '',
      args: [],
    );
  }

  /// `لغو درخواست انجام نشد. دوباره تلاش کنید یا گزارش را به‌روز کنید.`
  String get reportCancelError {
    return Intl.message(
      'لغو درخواست انجام نشد. دوباره تلاش کنید یا گزارش را به‌روز کنید.',
      name: 'reportCancelError',
      desc: '',
      args: [],
    );
  }

  /// `در انتظار تایید`
  String get reportStatusAwaitingApproval {
    return Intl.message(
      'در انتظار تایید',
      name: 'reportStatusAwaitingApproval',
      desc: '',
      args: [],
    );
  }

  /// `انجام شده خودکار`
  String get reportStatusCompleted {
    return Intl.message(
      'انجام شده خودکار',
      name: 'reportStatusCompleted',
      desc: '',
      args: [],
    );
  }

  /// `رد شده`
  String get reportStatusRejected {
    return Intl.message(
      'رد شده',
      name: 'reportStatusRejected',
      desc: '',
      args: [],
    );
  }

  /// `خطای سیستم`
  String get reportStatusSystemError {
    return Intl.message(
      'خطای سیستم',
      name: 'reportStatusSystemError',
      desc: '',
      args: [],
    );
  }

  /// `لغو شده`
  String get reportStatusCancelled {
    return Intl.message(
      'لغو شده',
      name: 'reportStatusCancelled',
      desc: '',
      args: [],
    );
  }

  /// `امروز`
  String get reportDateToday {
    return Intl.message(
      'امروز',
      name: 'reportDateToday',
      desc: '',
      args: [],
    );
  }

  /// `هفته گذشته`
  String get reportDateLastWeek {
    return Intl.message(
      'هفته گذشته',
      name: 'reportDateLastWeek',
      desc: '',
      args: [],
    );
  }

  /// `ماه گذشته`
  String get reportDateLastMonth {
    return Intl.message(
      'ماه گذشته',
      name: 'reportDateLastMonth',
      desc: '',
      args: [],
    );
  }

  /// `۳ ماه گذشته`
  String get reportDateLastThreeMonths {
    return Intl.message(
      '۳ ماه گذشته',
      name: 'reportDateLastThreeMonths',
      desc: '',
      args: [],
    );
  }

  /// `افتتاح سپرده جاری`
  String get reportTypeCurrentDeposit {
    return Intl.message(
      'افتتاح سپرده جاری',
      name: 'reportTypeCurrentDeposit',
      desc: '',
      args: [],
    );
  }

  /// `مسدودی سپرده`
  String get reportTypeBlockDeposit {
    return Intl.message(
      'مسدودی سپرده',
      name: 'reportTypeBlockDeposit',
      desc: '',
      args: [],
    );
  }

  /// `رفع مسدودی سپرده`
  String get reportTypeUnblockDeposit {
    return Intl.message(
      'رفع مسدودی سپرده',
      name: 'reportTypeUnblockDeposit',
      desc: '',
      args: [],
    );
  }

  /// `تغییر گذرواژه موبایل بانک`
  String get reportTypeMobilePassword {
    return Intl.message(
      'تغییر گذرواژه موبایل بانک',
      name: 'reportTypeMobilePassword',
      desc: '',
      args: [],
    );
  }

  /// `تغییر گذرواژه اینترنت بانک`
  String get reportTypeInternetPassword {
    return Intl.message(
      'تغییر گذرواژه اینترنت بانک',
      name: 'reportTypeInternetPassword',
      desc: '',
      args: [],
    );
  }

  /// `تغییر سپرده جهت کسر اقساط`
  String get reportTypeInstallmentDeposit {
    return Intl.message(
      'تغییر سپرده جهت کسر اقساط',
      name: 'reportTypeInstallmentDeposit',
      desc: '',
      args: [],
    );
  }

  /// `صدور دسته چک`
  String get reportTypeChequeBook {
    return Intl.message(
      'صدور دسته چک',
      name: 'reportTypeChequeBook',
      desc: '',
      args: [],
    );
  }

  /// `رفع سوء اثر چک`
  String get reportTypeChequeClearance {
    return Intl.message(
      'رفع سوء اثر چک',
      name: 'reportTypeChequeClearance',
      desc: '',
      args: [],
    );
  }

  /// `انتقال وجه در محل`
  String get reportTypeOnSiteTransfer {
    return Intl.message(
      'انتقال وجه در محل',
      name: 'reportTypeOnSiteTransfer',
      desc: '',
      args: [],
    );
  }

  /// `خطا در پردازش`
  String get reportStatusProcessingError {
    return Intl.message(
      'خطا در پردازش',
      name: 'reportStatusProcessingError',
      desc: '',
      args: [],
    );
  }

  /// `در انتظار بررسی`
  String get reportStatusAwaitingReview {
    return Intl.message(
      'در انتظار بررسی',
      name: 'reportStatusAwaitingReview',
      desc: '',
      args: [],
    );
  }

  /// `تغییر شماره تلفن همراه`
  String get profileChangePhone {
    return Intl.message(
      'تغییر شماره تلفن همراه',
      name: 'profileChangePhone',
      desc: '',
      args: [],
    );
  }

  /// `شماره باید با کد ملی دارنده حساب مطابقت داشته باشد`
  String get profilePhoneNotice {
    return Intl.message(
      'شماره باید با کد ملی دارنده حساب مطابقت داشته باشد',
      name: 'profilePhoneNotice',
      desc: '',
      args: [],
    );
  }

  /// `شماره فعلی`
  String get profileCurrentPhone {
    return Intl.message(
      'شماره فعلی',
      name: 'profileCurrentPhone',
      desc: '',
      args: [],
    );
  }

  /// `شماره جدید`
  String get profileNewPhone {
    return Intl.message(
      'شماره جدید',
      name: 'profileNewPhone',
      desc: '',
      args: [],
    );
  }

  /// `شماره جدید خود را وارد کنید`
  String get profileNewPhoneHint {
    return Intl.message(
      'شماره جدید خود را وارد کنید',
      name: 'profileNewPhoneHint',
      desc: '',
      args: [],
    );
  }

  /// `رمز دوم`
  String get profileSecondPassword {
    return Intl.message(
      'رمز دوم',
      name: 'profileSecondPassword',
      desc: '',
      args: [],
    );
  }

  /// `وارد کردن رمز`
  String get profileOtpHint {
    return Intl.message(
      'وارد کردن رمز',
      name: 'profileOtpHint',
      desc: '',
      args: [],
    );
  }

  /// `درخواست رمز پویا`
  String get profileRequestOtp {
    return Intl.message(
      'درخواست رمز پویا',
      name: 'profileRequestOtp',
      desc: '',
      args: [],
    );
  }

  /// `رمز وارد شده صحیح نیست`
  String get profileOtpInvalid {
    return Intl.message(
      'رمز وارد شده صحیح نیست',
      name: 'profileOtpInvalid',
      desc: '',
      args: [],
    );
  }

  /// `اعتبار رمز به پایان رسیده است؛ دوباره درخواست دهید`
  String get profileOtpExpired {
    return Intl.message(
      'اعتبار رمز به پایان رسیده است؛ دوباره درخواست دهید',
      name: 'profileOtpExpired',
      desc: '',
      args: [],
    );
  }

  /// `هزینه استعلام شاهکار`
  String get profileShahkarFee {
    return Intl.message(
      'هزینه استعلام شاهکار',
      name: 'profileShahkarFee',
      desc: '',
      args: [],
    );
  }

  /// `درخواست تغییر شماره همراه ثبت شد.`
  String get profilePhoneSubmitted {
    return Intl.message(
      'درخواست تغییر شماره همراه ثبت شد.',
      name: 'profilePhoneSubmitted',
      desc: '',
      args: [],
    );
  }

  /// `افزودن آدرس جدید`
  String get profileAddAddress {
    return Intl.message(
      'افزودن آدرس جدید',
      name: 'profileAddAddress',
      desc: '',
      args: [],
    );
  }

  /// `ویرایش آدرس`
  String get profileEditAddress {
    return Intl.message(
      'ویرایش آدرس',
      name: 'profileEditAddress',
      desc: '',
      args: [],
    );
  }

  /// `حذف آدرس`
  String get profileDeleteAddress {
    return Intl.message(
      'حذف آدرس',
      name: 'profileDeleteAddress',
      desc: '',
      args: [],
    );
  }

  /// `نوع آدرس`
  String get profileAddressType {
    return Intl.message(
      'نوع آدرس',
      name: 'profileAddressType',
      desc: '',
      args: [],
    );
  }

  /// `خانه`
  String get profileHome {
    return Intl.message(
      'خانه',
      name: 'profileHome',
      desc: '',
      args: [],
    );
  }

  /// `محل کار`
  String get profileWork {
    return Intl.message(
      'محل کار',
      name: 'profileWork',
      desc: '',
      args: [],
    );
  }

  /// `شماره تلفن:`
  String get profileTelephone {
    return Intl.message(
      'شماره تلفن:',
      name: 'profileTelephone',
      desc: '',
      args: [],
    );
  }

  /// `آدرس پستی:`
  String get profilePostalAddress {
    return Intl.message(
      'آدرس پستی:',
      name: 'profilePostalAddress',
      desc: '',
      args: [],
    );
  }

  /// `وضعیت اسکان و املاک`
  String get profileResidenceStatus {
    return Intl.message(
      'وضعیت اسکان و املاک',
      name: 'profileResidenceStatus',
      desc: '',
      args: [],
    );
  }

  /// `بررسی`
  String get profileReview {
    return Intl.message(
      'بررسی',
      name: 'profileReview',
      desc: '',
      args: [],
    );
  }

  /// `در حال استعلام ...`
  String get profileQuerying {
    return Intl.message(
      'در حال استعلام ...',
      name: 'profileQuerying',
      desc: '',
      args: [],
    );
  }

  /// `معتبر`
  String get profileValid {
    return Intl.message(
      'معتبر',
      name: 'profileValid',
      desc: '',
      args: [],
    );
  }

  /// `فاقد اسکان و املاک`
  String get profileMissingResidence {
    return Intl.message(
      'فاقد اسکان و املاک',
      name: 'profileMissingResidence',
      desc: '',
      args: [],
    );
  }

  /// `برای انجام درخواست‌های (صدور دسته چک، افتتاح حساب جاری،...) آدرس‌های محل سکونت باید در`
  String get profileResidenceNotice {
    return Intl.message(
      'برای انجام درخواست‌های (صدور دسته چک، افتتاح حساب جاری،...) آدرس‌های محل سکونت باید در',
      name: 'profileResidenceNotice',
      desc: '',
      args: [],
    );
  }

  /// `آدرسی ثبت نشده است`
  String get profileAddressesEmpty {
    return Intl.message(
      'آدرسی ثبت نشده است',
      name: 'profileAddressesEmpty',
      desc: '',
      args: [],
    );
  }

  /// `استعلام انجام نشد؛ دوباره بررسی کنید`
  String get profileReviewError {
    return Intl.message(
      'استعلام انجام نشد؛ دوباره بررسی کنید',
      name: 'profileReviewError',
      desc: '',
      args: [],
    );
  }

  /// `عملیات انجام نشد؛ دوباره تلاش کنید`
  String get profileOperationError {
    return Intl.message(
      'عملیات انجام نشد؛ دوباره تلاش کنید',
      name: 'profileOperationError',
      desc: '',
      args: [],
    );
  }

  /// `افزودن شغل جدید`
  String get profileAddJobInformation {
    return Intl.message(
      'افزودن شغل جدید',
      name: 'profileAddJobInformation',
      desc: '',
      args: [],
    );
  }

  /// `ویرایش شغل`
  String get profileEditJobInformation {
    return Intl.message(
      'ویرایش شغل',
      name: 'profileEditJobInformation',
      desc: '',
      args: [],
    );
  }

  /// `حذف شغل`
  String get profileDeleteJobInformation {
    return Intl.message(
      'حذف شغل',
      name: 'profileDeleteJobInformation',
      desc: '',
      args: [],
    );
  }

  /// `شغل`
  String get profileJobInformation {
    return Intl.message(
      'شغل',
      name: 'profileJobInformation',
      desc: '',
      args: [],
    );
  }

  /// `شغل خود را انتخاب کنید`
  String get profileJobInformationHint {
    return Intl.message(
      'شغل خود را انتخاب کنید',
      name: 'profileJobInformationHint',
      desc: '',
      args: [],
    );
  }

  /// `شرح شغل`
  String get profileJobInformationDescription {
    return Intl.message(
      'شرح شغل',
      name: 'profileJobInformationDescription',
      desc: '',
      args: [],
    );
  }

  /// `شرح شغل خود را وارد کنید`
  String get profileJobInformationDescriptionHint {
    return Intl.message(
      'شرح شغل خود را وارد کنید',
      name: 'profileJobInformationDescriptionHint',
      desc: '',
      args: [],
    );
  }

  /// `شرح شغل را وارد کنید`
  String get profileDescriptionRequired {
    return Intl.message(
      'شرح شغل را وارد کنید',
      name: 'profileDescriptionRequired',
      desc: '',
      args: [],
    );
  }

  /// `حداکثر تا ۳ ساعت پس از ثبت درخواست شغل جدید قابل مشاهده خواهد بود`
  String get profileJobInformationNotice {
    return Intl.message(
      'حداکثر تا ۳ ساعت پس از ثبت درخواست شغل جدید قابل مشاهده خواهد بود',
      name: 'profileJobInformationNotice',
      desc: '',
      args: [],
    );
  }

  /// `عنوان شغلی انتخاب شده ({selected}) از گروه فاقدین شغل است و با شغل قبلی شما ({existing}) نمی‌تواند به صورت همزمان انتخاب شود.`
  String profileJobInformationConflict(String selected, String existing) {
    return Intl.message(
      'عنوان شغلی انتخاب شده ($selected) از گروه فاقدین شغل است و با شغل قبلی شما ($existing) نمی‌تواند به صورت همزمان انتخاب شود.',
      name: 'profileJobInformationConflict',
      desc: '',
      args: [selected, existing],
    );
  }

  /// `برای تغییر از عنوان شغلی {previous} به {selected} نیاز به بررسی اپراتور است که پس از تایید تغییرات در پنل کاربری شما قابل مشاهده خواهد بود.`
  String profileJobInformationReview(String previous, String selected) {
    return Intl.message(
      'برای تغییر از عنوان شغلی $previous به $selected نیاز به بررسی اپراتور است که پس از تایید تغییرات در پنل کاربری شما قابل مشاهده خواهد بود.',
      name: 'profileJobInformationReview',
      desc: '',
      args: [previous, selected],
    );
  }

  /// `درخواست شغل ثبت شد و پس از بررسی قابل مشاهده خواهد بود.`
  String get profileJobInformationQueued {
    return Intl.message(
      'درخواست شغل ثبت شد و پس از بررسی قابل مشاهده خواهد بود.',
      name: 'profileJobInformationQueued',
      desc: '',
      args: [],
    );
  }

  /// `شغلی ثبت نشده است`
  String get profileJobInformationEmpty {
    return Intl.message(
      'شغلی ثبت نشده است',
      name: 'profileJobInformationEmpty',
      desc: '',
      args: [],
    );
  }

  /// `عنوان`
  String get profileTitle {
    return Intl.message(
      'عنوان',
      name: 'profileTitle',
      desc: '',
      args: [],
    );
  }

  /// `شرح`
  String get profileDescription {
    return Intl.message(
      'شرح',
      name: 'profileDescription',
      desc: '',
      args: [],
    );
  }

  /// `طراح`
  String get profileDesigner {
    return Intl.message(
      'طراح',
      name: 'profileDesigner',
      desc: '',
      args: [],
    );
  }

  /// `مدرس`
  String get profileTeacher {
    return Intl.message(
      'مدرس',
      name: 'profileTeacher',
      desc: '',
      args: [],
    );
  }

  /// `استاد`
  String get profileProfessor {
    return Intl.message(
      'استاد',
      name: 'profileProfessor',
      desc: '',
      args: [],
    );
  }

  /// `خانه‌دار`
  String get profileHomemaker {
    return Intl.message(
      'خانه‌دار',
      name: 'profileHomemaker',
      desc: '',
      args: [],
    );
  }

  /// `ثبت درخواست`
  String get profileSubmit {
    return Intl.message(
      'ثبت درخواست',
      name: 'profileSubmit',
      desc: '',
      args: [],
    );
  }

  /// ` سامانه اسکان و املاک`
  String get profileResidenceRegistry {
    return Intl.message(
      ' سامانه اسکان و املاک',
      name: 'profileResidenceRegistry',
      desc: '',
      args: [],
    );
  }

  /// ` ثبت شده باشند.`
  String get profileResidenceRegistered {
    return Intl.message(
      ' ثبت شده باشند.',
      name: 'profileResidenceRegistered',
      desc: '',
      args: [],
    );
  }

  /// `از حذف شغل خود ({occupation}) مطمئن هستید؟`
  String profileDeleteJobInformationPrompt(String occupation) {
    return Intl.message(
      'از حذف شغل خود ($occupation) مطمئن هستید؟',
      name: 'profileDeleteJobInformationPrompt',
      desc: '',
      args: [occupation],
    );
  }

  /// `وجود حداقل یک شغل ثبت شده در پیشخوان الزامی‌است. شما می‌توانید بجای حذف این شغل آن را ویرایش کنید.`
  String get profileMinimumJobInformation {
    return Intl.message(
      'وجود حداقل یک شغل ثبت شده در پیشخوان الزامی‌است. شما می‌توانید بجای حذف این شغل آن را ویرایش کنید.',
      name: 'profileMinimumJobInformation',
      desc: '',
      args: [],
    );
  }

  /// `وجود حداقل یک آدرس خانه در پیشخوان الزامی‌است. لطفا ابتدا آدرس خانه خود را ثبت کرده سپس اقدام به ویرایش یا حذف این آدرس کنید.`
  String get profileMinimumAddress {
    return Intl.message(
      'وجود حداقل یک آدرس خانه در پیشخوان الزامی‌است. لطفا ابتدا آدرس خانه خود را ثبت کرده سپس اقدام به ویرایش یا حذف این آدرس کنید.',
      name: 'profileMinimumAddress',
      desc: '',
      args: [],
    );
  }

  /// `فعالسازی موبایل بانک`
  String get modernActivate {
    return Intl.message(
      'فعالسازی موبایل بانک',
      name: 'modernActivate',
      desc: '',
      args: [],
    );
  }

  /// `برای ورود به همراه بانک رسالت نیاز به فعالسازی آن دارید.`
  String get modernActivationIntro {
    return Intl.message(
      'برای ورود به همراه بانک رسالت نیاز به فعالسازی آن دارید.',
      name: 'modernActivationIntro',
      desc: '',
      args: [],
    );
  }

  /// `نام کاربری شما به صورت پیش‌فرض، شماره مشتری می‌باشد. شماره مشتری روی کارت بانکی شما، درست بالای شماره کارت ثبت شده است.`
  String get modernUsernameNotice {
    return Intl.message(
      'نام کاربری شما به صورت پیش‌فرض، شماره مشتری می‌باشد. شماره مشتری روی کارت بانکی شما، درست بالای شماره کارت ثبت شده است.',
      name: 'modernUsernameNotice',
      desc: '',
      args: [],
    );
  }

  /// `احراز هویت مشروط به تطابق کد ملی و شماره همراه است.`
  String get modernIdentityNotice {
    return Intl.message(
      'احراز هویت مشروط به تطابق کد ملی و شماره همراه است.',
      name: 'modernIdentityNotice',
      desc: '',
      args: [],
    );
  }

  /// `کارمزد ثبت احوال`
  String get modernRegistryFee {
    return Intl.message(
      'کارمزد ثبت احوال',
      name: 'modernRegistryFee',
      desc: '',
      args: [],
    );
  }

  /// `کارمزد دریافت رمز`
  String get modernPasswordFee {
    return Intl.message(
      'کارمزد دریافت رمز',
      name: 'modernPasswordFee',
      desc: '',
      args: [],
    );
  }

  /// `پرداخت کارمزد`
  String get modernPaymentStep {
    return Intl.message(
      'پرداخت کارمزد',
      name: 'modernPaymentStep',
      desc: '',
      args: [],
    );
  }

  /// `عملیات همراه بانک`
  String get modernOperations {
    return Intl.message(
      'عملیات همراه بانک',
      name: 'modernOperations',
      desc: '',
      args: [],
    );
  }

  /// `فراموشی رمز موبایل بانک`
  String get modernRecoveryTitle {
    return Intl.message(
      'فراموشی رمز موبایل بانک',
      name: 'modernRecoveryTitle',
      desc: '',
      args: [],
    );
  }

  /// `وضعیت درخواست`
  String get modernRequestStatus {
    return Intl.message(
      'وضعیت درخواست',
      name: 'modernRequestStatus',
      desc: '',
      args: [],
    );
  }

  /// `در انتظار نتیجه تایید هویت`
  String get modernAwaitingIdentity {
    return Intl.message(
      'در انتظار نتیجه تایید هویت',
      name: 'modernAwaitingIdentity',
      desc: '',
      args: [],
    );
  }

  /// `درصورتی که فرآیند احراز هویت با خطا روبرو شود مبلغ کارمزد کسر شده تا ۷۲ ساعت به کیف پول شما باز خواهد گشت.`
  String get modernRefundNotice {
    return Intl.message(
      'درصورتی که فرآیند احراز هویت با خطا روبرو شود مبلغ کارمزد کسر شده تا ۷۲ ساعت به کیف پول شما باز خواهد گشت.',
      name: 'modernRefundNotice',
      desc: '',
      args: [],
    );
  }

  /// `احراز هویت تأیید نشده است. می‌توانید درخواست جدیدی ثبت کنید.`
  String get modernRejected {
    return Intl.message(
      'احراز هویت تأیید نشده است. می‌توانید درخواست جدیدی ثبت کنید.',
      name: 'modernRejected',
      desc: '',
      args: [],
    );
  }

  /// `این تصویر نمونهٔ مرحلهٔ پس از ضبط است؛ فعلاً ویدئویی ضبط یا ارسال نمی‌شود.`
  String get modernPreviewNotice {
    return Intl.message(
      'این تصویر نمونهٔ مرحلهٔ پس از ضبط است؛ فعلاً ویدئویی ضبط یا ارسال نمی‌شود.',
      name: 'modernPreviewNotice',
      desc: '',
      args: [],
    );
  }

  /// `متن قوانین این خدمت هنوز ارائه نشده است.`
  String get modernTermsUnavailable {
    return Intl.message(
      'متن قوانین این خدمت هنوز ارائه نشده است.',
      name: 'modernTermsUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `تغییر سقف انتقال وجه`
  String get modernLimitsTitle {
    return Intl.message(
      'تغییر سقف انتقال وجه',
      name: 'modernLimitsTitle',
      desc: '',
      args: [],
    );
  }

  /// `سقف مجاز انتقال وجه روزانه در موبایل بانک شما به شرح زیر است.`
  String get modernLimitsIntro {
    return Intl.message(
      'سقف مجاز انتقال وجه روزانه در موبایل بانک شما به شرح زیر است.',
      name: 'modernLimitsIntro',
      desc: '',
      args: [],
    );
  }

  /// `سقف مجاز روزانه هر یک از انتقال وجه‌های زیر را برای موبایل بانک خود مشخص و ثبت کنید.`
  String get modernLimitsEditIntro {
    return Intl.message(
      'سقف مجاز روزانه هر یک از انتقال وجه‌های زیر را برای موبایل بانک خود مشخص و ثبت کنید.',
      name: 'modernLimitsEditIntro',
      desc: '',
      args: [],
    );
  }

  /// `درون بانکی`
  String get modernInternal {
    return Intl.message(
      'درون بانکی',
      name: 'modernInternal',
      desc: '',
      args: [],
    );
  }

  /// `حواله پایا بین بانکی`
  String get modernPaya {
    return Intl.message(
      'حواله پایا بین بانکی',
      name: 'modernPaya',
      desc: '',
      args: [],
    );
  }

  /// `ساتنا بین بانکی`
  String get modernSatna {
    return Intl.message(
      'ساتنا بین بانکی',
      name: 'modernSatna',
      desc: '',
      args: [],
    );
  }

  /// `ویرایش`
  String get modernEdit {
    return Intl.message(
      'ویرایش',
      name: 'modernEdit',
      desc: '',
      args: [],
    );
  }

  /// `مبلغی بیشتر از صفر و حداکثر تا سقف مجاز وارد کنید.`
  String get modernLimitError {
    return Intl.message(
      'مبلغی بیشتر از صفر و حداکثر تا سقف مجاز وارد کنید.',
      name: 'modernLimitError',
      desc: '',
      args: [],
    );
  }

  /// `حداکثر مبلغ مجاز انتقال وجه روزانه: {amount} ریال`
  String modernMaximumLimit(String amount) {
    return Intl.message(
      'حداکثر مبلغ مجاز انتقال وجه روزانه: $amount ریال',
      name: 'modernMaximumLimit',
      desc: '',
      args: [amount],
    );
  }

  /// `{amount} تومان`
  String modernToman(String amount) {
    return Intl.message(
      '$amount تومان',
      name: 'modernToman',
      desc: '',
      args: [amount],
    );
  }

  /// `سقف انتقال وجه در نسخهٔ آزمایشی ذخیره شد؛ تغییری در حساب بانکی انجام نشده است.`
  String get modernLimitsSaved {
    return Intl.message(
      'سقف انتقال وجه در نسخهٔ آزمایشی ذخیره شد؛ تغییری در حساب بانکی انجام نشده است.',
      name: 'modernLimitsSaved',
      desc: '',
      args: [],
    );
  }

  /// `غیرفعالسازی`
  String get modernDeactivate {
    return Intl.message(
      'غیرفعالسازی',
      name: 'modernDeactivate',
      desc: '',
      args: [],
    );
  }

  /// `غیرفعالسازی موبایل بانک`
  String get modernDeactivationTitle {
    return Intl.message(
      'غیرفعالسازی موبایل بانک',
      name: 'modernDeactivationTitle',
      desc: '',
      args: [],
    );
  }

  /// `علت درخواست غیرفعالسازی موبایل بانک خود را انتخاب کنید.`
  String get modernDeactivationIntro {
    return Intl.message(
      'علت درخواست غیرفعالسازی موبایل بانک خود را انتخاب کنید.',
      name: 'modernDeactivationIntro',
      desc: '',
      args: [],
    );
  }

  /// `نام کاربری`
  String get modernUsername {
    return Intl.message(
      'نام کاربری',
      name: 'modernUsername',
      desc: '',
      args: [],
    );
  }

  /// `علت درخواست`
  String get modernReason {
    return Intl.message(
      'علت درخواست',
      name: 'modernReason',
      desc: '',
      args: [],
    );
  }

  /// `علت درخواست خود را انتخاب کنید`
  String get modernReasonHint {
    return Intl.message(
      'علت درخواست خود را انتخاب کنید',
      name: 'modernReasonHint',
      desc: '',
      args: [],
    );
  }

  /// `احتمال هک شدن`
  String get modernCompromised {
    return Intl.message(
      'احتمال هک شدن',
      name: 'modernCompromised',
      desc: '',
      args: [],
    );
  }

  /// `سایر`
  String get modernOtherReason {
    return Intl.message(
      'سایر',
      name: 'modernOtherReason',
      desc: '',
      args: [],
    );
  }

  /// `درخواست غیرفعالسازی در نسخهٔ آزمایشی ثبت شد؛ سرویس بانکی واقعی تغییر نکرده است.`
  String get modernDeactivationSaved {
    return Intl.message(
      'درخواست غیرفعالسازی در نسخهٔ آزمایشی ثبت شد؛ سرویس بانکی واقعی تغییر نکرده است.',
      name: 'modernDeactivationSaved',
      desc: '',
      args: [],
    );
  }

  /// `برای تغییر رمز موبایل بانک ابتدا وارد موبایل بانک خود شوید.`
  String get modernGuideLogin {
    return Intl.message(
      'برای تغییر رمز موبایل بانک ابتدا وارد موبایل بانک خود شوید.',
      name: 'modernGuideLogin',
      desc: '',
      args: [],
    );
  }

  /// `از بخش سایر، گزینه تغییر رمز عبور را انتخاب کنید.`
  String get modernGuideOther {
    return Intl.message(
      'از بخش سایر، گزینه تغییر رمز عبور را انتخاب کنید.',
      name: 'modernGuideOther',
      desc: '',
      args: [],
    );
  }

  /// `رمز عبور فعلی خود و رمز جدید خود را وارد و تکرار کنید.`
  String get modernGuidePassword {
    return Intl.message(
      'رمز عبور فعلی خود و رمز جدید خود را وارد و تکرار کنید.',
      name: 'modernGuidePassword',
      desc: '',
      args: [],
    );
  }

  /// `مرحله {page} از ۴`
  String modernGuidePage(int page) {
    return Intl.message(
      'مرحله $page از ۴',
      name: 'modernGuidePage',
      desc: '',
      args: [page],
    );
  }

  /// `وارد کردن سریال پشت کارت ملی`
  String get modernSerialStep {
    return Intl.message(
      'وارد کردن سریال پشت کارت ملی',
      name: 'modernSerialStep',
      desc: '',
      args: [],
    );
  }

  /// `احراز هویت`
  String get modernKycStep {
    return Intl.message(
      'احراز هویت',
      name: 'modernKycStep',
      desc: '',
      args: [],
    );
  }

  /// `درخواست انجام نشد. اطلاعات را بررسی و دوباره تلاش کنید.`
  String get authRequestFailed {
    return Intl.message(
      'درخواست انجام نشد. اطلاعات را بررسی و دوباره تلاش کنید.',
      name: 'authRequestFailed',
      desc: '',
      args: [],
    );
  }

  /// `ارتباط با سرور برقرار نشد. دوباره تلاش کنید.`
  String get authNetworkError {
    return Intl.message(
      'ارتباط با سرور برقرار نشد. دوباره تلاش کنید.',
      name: 'authNetworkError',
      desc: '',
      args: [],
    );
  }

  /// `رمز تأیید صحیح نیست یا اعتبار آن تمام شده است.`
  String get authOtpRejected {
    return Intl.message(
      'رمز تأیید صحیح نیست یا اعتبار آن تمام شده است.',
      name: 'authOtpRejected',
      desc: '',
      args: [],
    );
  }

  /// `سرویس تغییر شماره همراه هنوز متصل نشده است.`
  String get authChangePhoneUnavailable {
    return Intl.message(
      'سرویس تغییر شماره همراه هنوز متصل نشده است.',
      name: 'authChangePhoneUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `کیف پول`
  String get walletTitle {
    return Intl.message(
      'کیف پول',
      name: 'walletTitle',
      desc: '',
      args: [],
    );
  }

  /// `عملیات کیف پول`
  String get walletOperations {
    return Intl.message(
      'عملیات کیف پول',
      name: 'walletOperations',
      desc: '',
      args: [],
    );
  }

  /// `شارژ کیف پول`
  String get walletChargeTitle {
    return Intl.message(
      'شارژ کیف پول',
      name: 'walletChargeTitle',
      desc: '',
      args: [],
    );
  }

  /// `دشارژ کیف پول`
  String get walletWithdrawTitle {
    return Intl.message(
      'دشارژ کیف پول',
      name: 'walletWithdrawTitle',
      desc: '',
      args: [],
    );
  }

  /// `انتقال کیف به کیف`
  String get walletTransferTitle {
    return Intl.message(
      'انتقال کیف به کیف',
      name: 'walletTransferTitle',
      desc: '',
      args: [],
    );
  }

  /// `تغییر سپرده متصل به کیف`
  String get walletLinkedDepositTitle {
    return Intl.message(
      'تغییر سپرده متصل به کیف',
      name: 'walletLinkedDepositTitle',
      desc: '',
      args: [],
    );
  }

  /// `گزارش کیف پول`
  String get walletTransactionsTitle {
    return Intl.message(
      'گزارش کیف پول',
      name: 'walletTransactionsTitle',
      desc: '',
      args: [],
    );
  }

  /// `مشاهده گردش کیف پول`
  String get walletViewTransactions {
    return Intl.message(
      'مشاهده گردش کیف پول',
      name: 'walletViewTransactions',
      desc: '',
      args: [],
    );
  }

  /// `موجودی فعلی کیف پول`
  String get walletCurrentBalance {
    return Intl.message(
      'موجودی فعلی کیف پول',
      name: 'walletCurrentBalance',
      desc: '',
      args: [],
    );
  }

  /// `موجودی کیف پس از تراکنش`
  String get walletBalanceAfter {
    return Intl.message(
      'موجودی کیف پس از تراکنش',
      name: 'walletBalanceAfter',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ شارژ`
  String get walletChargeAmount {
    return Intl.message(
      'مبلغ شارژ',
      name: 'walletChargeAmount',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ دشارژ`
  String get walletWithdrawAmount {
    return Intl.message(
      'مبلغ دشارژ',
      name: 'walletWithdrawAmount',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ انتقال`
  String get walletTransferAmount {
    return Intl.message(
      'مبلغ انتقال',
      name: 'walletTransferAmount',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ را وارد کنید`
  String get walletAmountHint {
    return Intl.message(
      'مبلغ را وارد کنید',
      name: 'walletAmountHint',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ معتبر وارد کنید؛ مبلغ برداشت نباید بیشتر از موجودی باشد.`
  String get walletAmountInvalid {
    return Intl.message(
      'مبلغ معتبر وارد کنید؛ مبلغ برداشت نباید بیشتر از موجودی باشد.',
      name: 'walletAmountInvalid',
      desc: '',
      args: [],
    );
  }

  /// `رمز دوم`
  String get walletSecondPassword {
    return Intl.message(
      'رمز دوم',
      name: 'walletSecondPassword',
      desc: '',
      args: [],
    );
  }

  /// `وارد کردن رمز`
  String get walletOtpHint {
    return Intl.message(
      'وارد کردن رمز',
      name: 'walletOtpHint',
      desc: '',
      args: [],
    );
  }

  /// `درخواست رمز پویا`
  String get walletRequestOtp {
    return Intl.message(
      'درخواست رمز پویا',
      name: 'walletRequestOtp',
      desc: '',
      args: [],
    );
  }

  /// `درخواست مجدد رمز`
  String get walletResendOtp {
    return Intl.message(
      'درخواست مجدد رمز',
      name: 'walletResendOtp',
      desc: '',
      args: [],
    );
  }

  /// `تایید و پرداخت`
  String get walletConfirmPayment {
    return Intl.message(
      'تایید و پرداخت',
      name: 'walletConfirmPayment',
      desc: '',
      args: [],
    );
  }

  /// `تایید و انتقال`
  String get walletConfirmTransfer {
    return Intl.message(
      'تایید و انتقال',
      name: 'walletConfirmTransfer',
      desc: '',
      args: [],
    );
  }

  /// `کیف مقصد`
  String get walletDestination {
    return Intl.message(
      'کیف مقصد',
      name: 'walletDestination',
      desc: '',
      args: [],
    );
  }

  /// `شماره کیف مقصد یا شماره همراه صاحب کیف`
  String get walletDestinationHint {
    return Intl.message(
      'شماره کیف مقصد یا شماره همراه صاحب کیف',
      name: 'walletDestinationHint',
      desc: '',
      args: [],
    );
  }

  /// `نام کاربر`
  String get walletRecipientName {
    return Intl.message(
      'نام کاربر',
      name: 'walletRecipientName',
      desc: '',
      args: [],
    );
  }

  /// `شماره کیف یا همراه معتبر وارد کنید.`
  String get walletRecipientInvalid {
    return Intl.message(
      'شماره کیف یا همراه معتبر وارد کنید.',
      name: 'walletRecipientInvalid',
      desc: '',
      args: [],
    );
  }

  /// `استعلام مجدد مقصد`
  String get walletInquiryRetry {
    return Intl.message(
      'استعلام مجدد مقصد',
      name: 'walletInquiryRetry',
      desc: '',
      args: [],
    );
  }

  /// `سپرده مورد نظر جهت اتصال به کیف پول را انتخاب کنید.`
  String get walletLinkedDepositIntro {
    return Intl.message(
      'سپرده مورد نظر جهت اتصال به کیف پول را انتخاب کنید.',
      name: 'walletLinkedDepositIntro',
      desc: '',
      args: [],
    );
  }

  /// `از سپرده`
  String get walletFromDeposit {
    return Intl.message(
      'از سپرده',
      name: 'walletFromDeposit',
      desc: '',
      args: [],
    );
  }

  /// `به سپرده`
  String get walletToDeposit {
    return Intl.message(
      'به سپرده',
      name: 'walletToDeposit',
      desc: '',
      args: [],
    );
  }

  /// `سپرده مورد نظر را انتخاب کنید`
  String get walletDepositHint {
    return Intl.message(
      'سپرده مورد نظر را انتخاب کنید',
      name: 'walletDepositHint',
      desc: '',
      args: [],
    );
  }

  /// `قوانین و مقررات`
  String get walletTerms {
    return Intl.message(
      'قوانین و مقررات',
      name: 'walletTerms',
      desc: '',
      args: [],
    );
  }

  /// `درخواست را مطالعه و تایید می‌نمایم.`
  String get walletTermsAcceptance {
    return Intl.message(
      'درخواست را مطالعه و تایید می‌نمایم.',
      name: 'walletTermsAcceptance',
      desc: '',
      args: [],
    );
  }

  /// `سپرده متصل به کیف پول تغییر کرد.`
  String get walletDepositChanged {
    return Intl.message(
      'سپرده متصل به کیف پول تغییر کرد.',
      name: 'walletDepositChanged',
      desc: '',
      args: [],
    );
  }

  /// `رسید تراکنش`
  String get walletReceiptTitle {
    return Intl.message(
      'رسید تراکنش',
      name: 'walletReceiptTitle',
      desc: '',
      args: [],
    );
  }

  /// `شارژ موفق`
  String get walletChargeSuccess {
    return Intl.message(
      'شارژ موفق',
      name: 'walletChargeSuccess',
      desc: '',
      args: [],
    );
  }

  /// `برداشت موفق`
  String get walletWithdrawSuccess {
    return Intl.message(
      'برداشت موفق',
      name: 'walletWithdrawSuccess',
      desc: '',
      args: [],
    );
  }

  /// `انتقال موفق`
  String get walletTransferSuccess {
    return Intl.message(
      'انتقال موفق',
      name: 'walletTransferSuccess',
      desc: '',
      args: [],
    );
  }

  /// `شارژ کیف پول با موفقیت انجام شد.`
  String get walletChargeComplete {
    return Intl.message(
      'شارژ کیف پول با موفقیت انجام شد.',
      name: 'walletChargeComplete',
      desc: '',
      args: [],
    );
  }

  /// `برداشت از کیف پول با موفقیت انجام شد.`
  String get walletWithdrawComplete {
    return Intl.message(
      'برداشت از کیف پول با موفقیت انجام شد.',
      name: 'walletWithdrawComplete',
      desc: '',
      args: [],
    );
  }

  /// `انتقال به کیف مقصد با موفقیت انجام شد.`
  String get walletTransferComplete {
    return Intl.message(
      'انتقال به کیف مقصد با موفقیت انجام شد.',
      name: 'walletTransferComplete',
      desc: '',
      args: [],
    );
  }

  /// `اشتراک گذاری رسید`
  String get walletShareReceipt {
    return Intl.message(
      'اشتراک گذاری رسید',
      name: 'walletShareReceipt',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ`
  String get walletAmount {
    return Intl.message(
      'مبلغ',
      name: 'walletAmount',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ تراکنش`
  String get walletTransactionDate {
    return Intl.message(
      'تاریخ تراکنش',
      name: 'walletTransactionDate',
      desc: '',
      args: [],
    );
  }

  /// `برداشت از`
  String get walletReceiptSource {
    return Intl.message(
      'برداشت از',
      name: 'walletReceiptSource',
      desc: '',
      args: [],
    );
  }

  /// `واریز به`
  String get walletReceiptDestination {
    return Intl.message(
      'واریز به',
      name: 'walletReceiptDestination',
      desc: '',
      args: [],
    );
  }

  /// `شماره پیگیری`
  String get walletTrackingId {
    return Intl.message(
      'شماره پیگیری',
      name: 'walletTrackingId',
      desc: '',
      args: [],
    );
  }

  /// `نوع تراکنش`
  String get walletTransactionType {
    return Intl.message(
      'نوع تراکنش',
      name: 'walletTransactionType',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ`
  String get walletDateFilter {
    return Intl.message(
      'تاریخ',
      name: 'walletDateFilter',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ`
  String get walletAmountFilter {
    return Intl.message(
      'مبلغ',
      name: 'walletAmountFilter',
      desc: '',
      args: [],
    );
  }

  /// `(انتخاب همه)`
  String get walletSelectAll {
    return Intl.message(
      '(انتخاب همه)',
      name: 'walletSelectAll',
      desc: '',
      args: [],
    );
  }

  /// `شارژ`
  String get walletCharge {
    return Intl.message(
      'شارژ',
      name: 'walletCharge',
      desc: '',
      args: [],
    );
  }

  /// `دشارژ`
  String get walletWithdraw {
    return Intl.message(
      'دشارژ',
      name: 'walletWithdraw',
      desc: '',
      args: [],
    );
  }

  /// `انتقال کیف به کیف`
  String get walletTransfer {
    return Intl.message(
      'انتقال کیف به کیف',
      name: 'walletTransfer',
      desc: '',
      args: [],
    );
  }

  /// `خرید`
  String get walletShopping {
    return Intl.message(
      'خرید',
      name: 'walletShopping',
      desc: '',
      args: [],
    );
  }

  /// `امروز`
  String get walletToday {
    return Intl.message(
      'امروز',
      name: 'walletToday',
      desc: '',
      args: [],
    );
  }

  /// `هفته گذشته`
  String get walletLastWeek {
    return Intl.message(
      'هفته گذشته',
      name: 'walletLastWeek',
      desc: '',
      args: [],
    );
  }

  /// `ماه گذشته`
  String get walletLastMonth {
    return Intl.message(
      'ماه گذشته',
      name: 'walletLastMonth',
      desc: '',
      args: [],
    );
  }

  /// `۳ ماه گذشته`
  String get walletLastThreeMonths {
    return Intl.message(
      '۳ ماه گذشته',
      name: 'walletLastThreeMonths',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ دلخواه`
  String get walletCustomDate {
    return Intl.message(
      'تاریخ دلخواه',
      name: 'walletCustomDate',
      desc: '',
      args: [],
    );
  }

  /// `از تاریخ`
  String get walletFromDate {
    return Intl.message(
      'از تاریخ',
      name: 'walletFromDate',
      desc: '',
      args: [],
    );
  }

  /// `تا تاریخ`
  String get walletToDate {
    return Intl.message(
      'تا تاریخ',
      name: 'walletToDate',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ شروع`
  String get walletStartDate {
    return Intl.message(
      'تاریخ شروع',
      name: 'walletStartDate',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ پایان`
  String get walletEndDate {
    return Intl.message(
      'تاریخ پایان',
      name: 'walletEndDate',
      desc: '',
      args: [],
    );
  }

  /// `از مبلغ`
  String get walletMinAmount {
    return Intl.message(
      'از مبلغ',
      name: 'walletMinAmount',
      desc: '',
      args: [],
    );
  }

  /// `تا مبلغ`
  String get walletMaxAmount {
    return Intl.message(
      'تا مبلغ',
      name: 'walletMaxAmount',
      desc: '',
      args: [],
    );
  }

  /// `اعمال فیلتر`
  String get walletApplyFilter {
    return Intl.message(
      'اعمال فیلتر',
      name: 'walletApplyFilter',
      desc: '',
      args: [],
    );
  }

  /// `انصراف`
  String get walletCancel {
    return Intl.message(
      'انصراف',
      name: 'walletCancel',
      desc: '',
      args: [],
    );
  }

  /// `ابتدای بازه نباید بیشتر از انتهای آن باشد.`
  String get walletRangeInvalid {
    return Intl.message(
      'ابتدای بازه نباید بیشتر از انتهای آن باشد.',
      name: 'walletRangeInvalid',
      desc: '',
      args: [],
    );
  }

  /// `تراکنشی با این مشخصات یافت نشد.`
  String get walletEmptyTransactions {
    return Intl.message(
      'تراکنشی با این مشخصات یافت نشد.',
      name: 'walletEmptyTransactions',
      desc: '',
      args: [],
    );
  }

  /// `تلاش مجدد`
  String get walletRetry {
    return Intl.message(
      'تلاش مجدد',
      name: 'walletRetry',
      desc: '',
      args: [],
    );
  }

  /// `{amount} تومان`
  String walletTomanAmount(String amount) {
    return Intl.message(
      '$amount تومان',
      name: 'walletTomanAmount',
      desc: '',
      args: [amount],
    );
  }

  /// `شماره پیگیری کپی شد.`
  String get walletCopied {
    return Intl.message(
      'شماره پیگیری کپی شد.',
      name: 'walletCopied',
      desc: '',
      args: [],
    );
  }

  /// `تغییر سپرده متصل به کیف`
  String get walletLinkedDepositShort {
    return Intl.message(
      'تغییر سپرده متصل به کیف',
      name: 'walletLinkedDepositShort',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب تاریخ`
  String get walletDateSelection {
    return Intl.message(
      'انتخاب تاریخ',
      name: 'walletDateSelection',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ شمسی معتبر با قالب YYYY/MM/DD وارد کنید.`
  String get walletDateInvalid {
    return Intl.message(
      'تاریخ شمسی معتبر با قالب YYYY/MM/DD وارد کنید.',
      name: 'walletDateInvalid',
      desc: '',
      args: [],
    );
  }

  /// `کارت مورد نظر و علت مسدودی را انتخاب کنید`
  String get cardBlockIntro {
    return Intl.message(
      'کارت مورد نظر و علت مسدودی را انتخاب کنید',
      name: 'cardBlockIntro',
      desc: '',
      args: [],
    );
  }

  /// `کارت مورد نظر و علت رفع مسدودی را انتخاب کنید`
  String get cardUnblockIntro {
    return Intl.message(
      'کارت مورد نظر و علت رفع مسدودی را انتخاب کنید',
      name: 'cardUnblockIntro',
      desc: '',
      args: [],
    );
  }

  /// `مفقود شدن کارت`
  String get cardRestrictionLost {
    return Intl.message(
      'مفقود شدن کارت',
      name: 'cardRestrictionLost',
      desc: '',
      args: [],
    );
  }

  /// `سرقت کارت`
  String get cardRestrictionStolen {
    return Intl.message(
      'سرقت کارت',
      name: 'cardRestrictionStolen',
      desc: '',
      args: [],
    );
  }

  /// `پیدا شدن کارت`
  String get cardRestrictionFound {
    return Intl.message(
      'پیدا شدن کارت',
      name: 'cardRestrictionFound',
      desc: '',
      args: [],
    );
  }

  /// `سایر موارد`
  String get cardRestrictionOther {
    return Intl.message(
      'سایر موارد',
      name: 'cardRestrictionOther',
      desc: '',
      args: [],
    );
  }

  /// `پس از مسدود کردن کارت امکان استفاده از آن تا رفع مسدودی وجود ندارد، مطمئنید که می‌خواهید کارت را مسدود کنید؟`
  String get cardBlockConfirmation {
    return Intl.message(
      'پس از مسدود کردن کارت امکان استفاده از آن تا رفع مسدودی وجود ندارد، مطمئنید که می‌خواهید کارت را مسدود کنید؟',
      name: 'cardBlockConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `بله مسدود شود`
  String get cardBlockConfirm {
    return Intl.message(
      'بله مسدود شود',
      name: 'cardBlockConfirm',
      desc: '',
      args: [],
    );
  }

  /// `به‌روزرسانی اطلاعات و هزینه`
  String get cardRestrictionRefresh {
    return Intl.message(
      'به‌روزرسانی اطلاعات و هزینه',
      name: 'cardRestrictionRefresh',
      desc: '',
      args: [],
    );
  }

  /// `سپرده متصل به کارت`
  String get cardRestrictionLinkedDeposit {
    return Intl.message(
      'سپرده متصل به کارت',
      name: 'cardRestrictionLinkedDeposit',
      desc: '',
      args: [],
    );
  }

  /// `درخواست وام`
  String get loanRequestTitle {
    return Intl.message(
      'درخواست وام',
      name: 'loanRequestTitle',
      desc: '',
      args: [],
    );
  }

  /// `پیشنهاد می‌کنیم پیش از درخواست وام ویدئوی راهنما را تماشا کنید.`
  String get loanRequestVideoHint {
    return Intl.message(
      'پیشنهاد می‌کنیم پیش از درخواست وام ویدئوی راهنما را تماشا کنید.',
      name: 'loanRequestVideoHint',
      desc: '',
      args: [],
    );
  }

  /// `اعتبارسنجی و تعیین مبلغ وام`
  String get loanRequestAssessment {
    return Intl.message(
      'اعتبارسنجی و تعیین مبلغ وام',
      name: 'loanRequestAssessment',
      desc: '',
      args: [],
    );
  }

  /// `استعلامات`
  String get loanRequestInquiries {
    return Intl.message(
      'استعلامات',
      name: 'loanRequestInquiries',
      desc: '',
      args: [],
    );
  }

  /// `چک / سفته الکترونیک`
  String get loanRequestCollateral {
    return Intl.message(
      'چک / سفته الکترونیک',
      name: 'loanRequestCollateral',
      desc: '',
      args: [],
    );
  }

  /// `امضاء قرارداد`
  String get loanRequestContract {
    return Intl.message(
      'امضاء قرارداد',
      name: 'loanRequestContract',
      desc: '',
      args: [],
    );
  }

  /// `پایان`
  String get loanRequestEnd {
    return Intl.message(
      'پایان',
      name: 'loanRequestEnd',
      desc: '',
      args: [],
    );
  }

  /// `مرحله بعد`
  String get loanRequestNext {
    return Intl.message(
      'مرحله بعد',
      name: 'loanRequestNext',
      desc: '',
      args: [],
    );
  }

  /// `سپرده*`
  String get loanRequestDeposit {
    return Intl.message(
      'سپرده*',
      name: 'loanRequestDeposit',
      desc: '',
      args: [],
    );
  }

  /// `سپرده خود را انتخاب کنید`
  String get loanRequestDepositHint {
    return Intl.message(
      'سپرده خود را انتخاب کنید',
      name: 'loanRequestDepositHint',
      desc: '',
      args: [],
    );
  }

  /// `نوع بازپرداخت:`
  String get loanRequestRepayment {
    return Intl.message(
      'نوع بازپرداخت:',
      name: 'loanRequestRepayment',
      desc: '',
      args: [],
    );
  }

  /// `قسطی`
  String get loanRequestInstallments {
    return Intl.message(
      'قسطی',
      name: 'loanRequestInstallments',
      desc: '',
      args: [],
    );
  }

  /// `یکجا`
  String get loanRequestLumpSum {
    return Intl.message(
      'یکجا',
      name: 'loanRequestLumpSum',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ وام`
  String get loanRequestAmount {
    return Intl.message(
      'مبلغ وام',
      name: 'loanRequestAmount',
      desc: '',
      args: [],
    );
  }

  /// `مدت زمان بازپرداخت`
  String get loanRequestMonths {
    return Intl.message(
      'مدت زمان بازپرداخت',
      name: 'loanRequestMonths',
      desc: '',
      args: [],
    );
  }

  /// `ماه`
  String get loanRequestMonthUnit {
    return Intl.message(
      'ماه',
      name: 'loanRequestMonthUnit',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ قسط ماهانه`
  String get loanRequestMonthly {
    return Intl.message(
      'مبلغ قسط ماهانه',
      name: 'loanRequestMonthly',
      desc: '',
      args: [],
    );
  }

  /// `مجموع وام‌های جاری`
  String get loanRequestCurrentTotal {
    return Intl.message(
      'مجموع وام‌های جاری',
      name: 'loanRequestCurrentTotal',
      desc: '',
      args: [],
    );
  }

  /// `امتیاز ۱۰ ماهه`
  String get loanRequestScore {
    return Intl.message(
      'امتیاز ۱۰ ماهه',
      name: 'loanRequestScore',
      desc: '',
      args: [],
    );
  }

  /// `مشاهده جدول اقساط`
  String get loanRequestTable {
    return Intl.message(
      'مشاهده جدول اقساط',
      name: 'loanRequestTable',
      desc: '',
      args: [],
    );
  }

  /// `طبقه اعتباری`
  String get loanRequestTier {
    return Intl.message(
      'طبقه اعتباری',
      name: 'loanRequestTier',
      desc: '',
      args: [],
    );
  }

  /// `نامشخص`
  String get loanRequestUnknown {
    return Intl.message(
      'نامشخص',
      name: 'loanRequestUnknown',
      desc: '',
      args: [],
    );
  }

  /// `ممتاز`
  String get loanRequestExcellent {
    return Intl.message(
      'ممتاز',
      name: 'loanRequestExcellent',
      desc: '',
      args: [],
    );
  }

  /// `کاملاً متناسب`
  String get loanRequestFullySuitable {
    return Intl.message(
      'کاملاً متناسب',
      name: 'loanRequestFullySuitable',
      desc: '',
      args: [],
    );
  }

  /// `متناسب`
  String get loanRequestSuitable {
    return Intl.message(
      'متناسب',
      name: 'loanRequestSuitable',
      desc: '',
      args: [],
    );
  }

  /// `نامتناسب`
  String get loanRequestUnsuitable {
    return Intl.message(
      'نامتناسب',
      name: 'loanRequestUnsuitable',
      desc: '',
      args: [],
    );
  }

  /// `هسته اعتماد اجتماعی`
  String get loanRequestSocialCore {
    return Intl.message(
      'هسته اعتماد اجتماعی',
      name: 'loanRequestSocialCore',
      desc: '',
      args: [],
    );
  }

  /// `بررسی وضعیت:`
  String get loanRequestStatusCheck {
    return Intl.message(
      'بررسی وضعیت:',
      name: 'loanRequestStatusCheck',
      desc: '',
      args: [],
    );
  }

  /// `مانده وام قابل دریافت مجاز می‌باشد.`
  String get loanRequestAvailability {
    return Intl.message(
      'مانده وام قابل دریافت مجاز می‌باشد.',
      name: 'loanRequestAvailability',
      desc: '',
      args: [],
    );
  }

  /// `اعتبار مورد نیاز کافی است.`
  String get loanRequestCreditEnough {
    return Intl.message(
      'اعتبار مورد نیاز کافی است.',
      name: 'loanRequestCreditEnough',
      desc: '',
      args: [],
    );
  }

  /// `برای دریافت این مبلغ وام به ضامن و اسناد ضمانتی نیاز ندارید.`
  String get loanRequestNoCollateral {
    return Intl.message(
      'برای دریافت این مبلغ وام به ضامن و اسناد ضمانتی نیاز ندارید.',
      name: 'loanRequestNoCollateral',
      desc: '',
      args: [],
    );
  }

  /// `برای ضمانت وام خود، چک یا سفته الکترونیک معادل ۱۲۰٪ مبلغ وام در وجه بانک تهیه و شناسه آن را وارد کنید.`
  String get loanRequestOwnCollateralHint {
    return Intl.message(
      'برای ضمانت وام خود، چک یا سفته الکترونیک معادل ۱۲۰٪ مبلغ وام در وجه بانک تهیه و شناسه آن را وارد کنید.',
      name: 'loanRequestOwnCollateralHint',
      desc: '',
      args: [],
    );
  }

  /// `شما و ضامن هر کدام باید چک یا سفته الکترونیک معادل ۱۲۰٪ مبلغ وام تهیه و شناسه آن را وارد کنید.`
  String get loanRequestGuarantorCollateralHint {
    return Intl.message(
      'شما و ضامن هر کدام باید چک یا سفته الکترونیک معادل ۱۲۰٪ مبلغ وام تهیه و شناسه آن را وارد کنید.',
      name: 'loanRequestGuarantorCollateralHint',
      desc: '',
      args: [],
    );
  }

  /// `ارزیابی توان مالی شما در سامانه مرآت انجام نشده است. تا تعیین توان بازپرداخت ماهانه، امکان درخواست وام وجود ندارد.`
  String get loanRequestUnknownHint {
    return Intl.message(
      'ارزیابی توان مالی شما در سامانه مرآت انجام نشده است. تا تعیین توان بازپرداخت ماهانه، امکان درخواست وام وجود ندارد.',
      name: 'loanRequestUnknownHint',
      desc: '',
      args: [],
    );
  }

  /// `توان بازپرداخت برای مبلغ انتخاب‌شده کافی نیست. مبلغ وام را کاهش دهید یا مدت بازپرداخت را افزایش دهید.`
  String get loanRequestUnsuitableHint {
    return Intl.message(
      'توان بازپرداخت برای مبلغ انتخاب‌شده کافی نیست. مبلغ وام را کاهش دهید یا مدت بازپرداخت را افزایش دهید.',
      name: 'loanRequestUnsuitableHint',
      desc: '',
      args: [],
    );
  }

  /// `اعتبارسنجی مرآت`
  String get loanRequestMerat {
    return Intl.message(
      'اعتبارسنجی مرآت',
      name: 'loanRequestMerat',
      desc: '',
      args: [],
    );
  }

  /// `سیستم درحال بررسی استعلامات`
  String get loanRequestReviewing {
    return Intl.message(
      'سیستم درحال بررسی استعلامات',
      name: 'loanRequestReviewing',
      desc: '',
      args: [],
    );
  }

  /// `استعلام‌ها توسط سیستم بررسی شد.`
  String get loanRequestReviewed {
    return Intl.message(
      'استعلام‌ها توسط سیستم بررسی شد.',
      name: 'loanRequestReviewed',
      desc: '',
      args: [],
    );
  }

  /// `در حال بررسی ...`
  String get loanRequestProcessing {
    return Intl.message(
      'در حال بررسی ...',
      name: 'loanRequestProcessing',
      desc: '',
      args: [],
    );
  }

  /// `تایید شد.`
  String get loanRequestApproved {
    return Intl.message(
      'تایید شد.',
      name: 'loanRequestApproved',
      desc: '',
      args: [],
    );
  }

  /// `استعلام تایید نشد. پس از رفع مشکل تلاش مجدد کنید.`
  String get loanRequestRejected {
    return Intl.message(
      'استعلام تایید نشد. پس از رفع مشکل تلاش مجدد کنید.',
      name: 'loanRequestRejected',
      desc: '',
      args: [],
    );
  }

  /// `چک برگشتی`
  String get loanRequestReturnedCheque {
    return Intl.message(
      'چک برگشتی',
      name: 'loanRequestReturnedCheque',
      desc: '',
      args: [],
    );
  }

  /// `بدهی بانکی`
  String get loanRequestBankDebt {
    return Intl.message(
      'بدهی بانکی',
      name: 'loanRequestBankDebt',
      desc: '',
      args: [],
    );
  }

  /// `مانده بدهی`
  String get loanRequestOutstandingDebt {
    return Intl.message(
      'مانده بدهی',
      name: 'loanRequestOutstandingDebt',
      desc: '',
      args: [],
    );
  }

  /// `نظام وظیفه`
  String get loanRequestMilitary {
    return Intl.message(
      'نظام وظیفه',
      name: 'loanRequestMilitary',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ وام درخواستی:`
  String get loanRequestRequestedAmount {
    return Intl.message(
      'مبلغ وام درخواستی:',
      name: 'loanRequestRequestedAmount',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ تضمین مورد نیاز:`
  String get loanRequestCollateralAmount {
    return Intl.message(
      'مبلغ تضمین مورد نیاز:',
      name: 'loanRequestCollateralAmount',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی ضامن`
  String get loanRequestGuarantorId {
    return Intl.message(
      'کد ملی ضامن',
      name: 'loanRequestGuarantorId',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی ضامن را وارد کنید`
  String get loanRequestGuarantorIdHint {
    return Intl.message(
      'کد ملی ضامن را وارد کنید',
      name: 'loanRequestGuarantorIdHint',
      desc: '',
      args: [],
    );
  }

  /// `بررسی`
  String get loanRequestCheck {
    return Intl.message(
      'بررسی',
      name: 'loanRequestCheck',
      desc: '',
      args: [],
    );
  }

  /// `نام ضامن`
  String get loanRequestGuarantorName {
    return Intl.message(
      'نام ضامن',
      name: 'loanRequestGuarantorName',
      desc: '',
      args: [],
    );
  }

  /// `ضامن معرفی‌شده مشتری بانک قرض‌الحسنه رسالت نیست. لطفاً فرد دیگری معرفی کنید.`
  String get loanRequestGuarantorNotCustomer {
    return Intl.message(
      'ضامن معرفی‌شده مشتری بانک قرض‌الحسنه رسالت نیست. لطفاً فرد دیگری معرفی کنید.',
      name: 'loanRequestGuarantorNotCustomer',
      desc: '',
      args: [],
    );
  }

  /// `ضامن معرفی‌شده سقف ضمانت کافی ندارد. لطفاً فرد دیگری معرفی کنید.`
  String get loanRequestGuarantorFull {
    return Intl.message(
      'ضامن معرفی‌شده سقف ضمانت کافی ندارد. لطفاً فرد دیگری معرفی کنید.',
      name: 'loanRequestGuarantorFull',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات شما:`
  String get loanRequestOwnInfo {
    return Intl.message(
      'اطلاعات شما:',
      name: 'loanRequestOwnInfo',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات ضامن:`
  String get loanRequestGuarantorInfo {
    return Intl.message(
      'اطلاعات ضامن:',
      name: 'loanRequestGuarantorInfo',
      desc: '',
      args: [],
    );
  }

  /// `سفته الکترونیک`
  String get loanRequestNote {
    return Intl.message(
      'سفته الکترونیک',
      name: 'loanRequestNote',
      desc: '',
      args: [],
    );
  }

  /// `چک الکترونیک`
  String get loanRequestCheque {
    return Intl.message(
      'چک الکترونیک',
      name: 'loanRequestCheque',
      desc: '',
      args: [],
    );
  }

  /// `شماره خزانه‌داری سفته الکترونیک`
  String get loanRequestNoteNumber {
    return Intl.message(
      'شماره خزانه‌داری سفته الکترونیک',
      name: 'loanRequestNoteNumber',
      desc: '',
      args: [],
    );
  }

  /// `شناسه چک الکترونیک`
  String get loanRequestChequeNumber {
    return Intl.message(
      'شناسه چک الکترونیک',
      name: 'loanRequestChequeNumber',
      desc: '',
      args: [],
    );
  }

  /// `شماره واردشده صحیح نیست.`
  String get loanRequestInstrumentInvalid {
    return Intl.message(
      'شماره واردشده صحیح نیست.',
      name: 'loanRequestInstrumentInvalid',
      desc: '',
      args: [],
    );
  }

  /// `پوشش بیمه عمر وام`
  String get loanRequestInsurance {
    return Intl.message(
      'پوشش بیمه عمر وام',
      name: 'loanRequestInsurance',
      desc: '',
      args: [],
    );
  }

  /// `این تسهیلات دارای پوشش بیمه عمر است.`
  String get loanRequestInsuranceHint {
    return Intl.message(
      'این تسهیلات دارای پوشش بیمه عمر است.',
      name: 'loanRequestInsuranceHint',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ بیمه`
  String get loanRequestInsuranceAmount {
    return Intl.message(
      'مبلغ بیمه',
      name: 'loanRequestInsuranceAmount',
      desc: '',
      args: [],
    );
  }

  /// `جزئیات بیمه عمر وام`
  String get loanRequestInsuranceDetails {
    return Intl.message(
      'جزئیات بیمه عمر وام',
      name: 'loanRequestInsuranceDetails',
      desc: '',
      args: [],
    );
  }

  /// `مشاهده قرارداد`
  String get loanRequestViewContract {
    return Intl.message(
      'مشاهده قرارداد',
      name: 'loanRequestViewContract',
      desc: '',
      args: [],
    );
  }

  /// `مشاهده قرارداد و ادامه`
  String get loanRequestContractContinue {
    return Intl.message(
      'مشاهده قرارداد و ادامه',
      name: 'loanRequestContractContinue',
      desc: '',
      args: [],
    );
  }

  /// `تایید قوانین و مقررات`
  String get loanRequestContractAccept {
    return Intl.message(
      'تایید قوانین و مقررات',
      name: 'loanRequestContractAccept',
      desc: '',
      args: [],
    );
  }

  /// `دانلود قرارداد`
  String get loanRequestDownloadContract {
    return Intl.message(
      'دانلود قرارداد',
      name: 'loanRequestDownloadContract',
      desc: '',
      args: [],
    );
  }

  /// `پیش‌نمایش آزمایشی قرارداد درخواست تسهیلات. متن نهایی قرارداد مورد تایید بانک هنوز ارائه نشده است. تایید این نمونه فقط برای آزمایش جریان برنامه است و امضای بانکی ایجاد نمی‌کند.`
  String get loanRequestMockContract {
    return Intl.message(
      'پیش‌نمایش آزمایشی قرارداد درخواست تسهیلات. متن نهایی قرارداد مورد تایید بانک هنوز ارائه نشده است. تایید این نمونه فقط برای آزمایش جریان برنامه است و امضای بانکی ایجاد نمی‌کند.',
      name: 'loanRequestMockContract',
      desc: '',
      args: [],
    );
  }

  /// `متن نهایی پوشش و قرارداد بیمه باید توسط بانک ارائه شود. این صفحه صرفاً نمونه آزمایشی است.`
  String get loanRequestMissingInsurance {
    return Intl.message(
      'متن نهایی پوشش و قرارداد بیمه باید توسط بانک ارائه شود. این صفحه صرفاً نمونه آزمایشی است.',
      name: 'loanRequestMissingInsurance',
      desc: '',
      args: [],
    );
  }

  /// `کد تایید را وارد کنید`
  String get loanRequestOtpTitle {
    return Intl.message(
      'کد تایید را وارد کنید',
      name: 'loanRequestOtpTitle',
      desc: '',
      args: [],
    );
  }

  /// `کد تایید ارسال‌شده به شماره زیر را وارد کنید.`
  String get loanRequestOtpHint {
    return Intl.message(
      'کد تایید ارسال‌شده به شماره زیر را وارد کنید.',
      name: 'loanRequestOtpHint',
      desc: '',
      args: [],
    );
  }

  /// `ثبت`
  String get loanRequestSubmit {
    return Intl.message(
      'ثبت',
      name: 'loanRequestSubmit',
      desc: '',
      args: [],
    );
  }

  /// `ارسال مجدد`
  String get loanRequestResend {
    return Intl.message(
      'ارسال مجدد',
      name: 'loanRequestResend',
      desc: '',
      args: [],
    );
  }

  /// `کد تایید صحیح نیست یا منقضی شده است.`
  String get loanRequestOtpInvalid {
    return Intl.message(
      'کد تایید صحیح نیست یا منقضی شده است.',
      name: 'loanRequestOtpInvalid',
      desc: '',
      args: [],
    );
  }

  /// `درخواست تسهیلات شما با موفقیت ثبت شد. پرونده شما جهت بررسی در صف پردازش قرار دارد. نتیجه نهایی متعاقباً اعلام خواهد شد.`
  String get loanRequestSuccess {
    return Intl.message(
      'درخواست تسهیلات شما با موفقیت ثبت شد. پرونده شما جهت بررسی در صف پردازش قرار دارد. نتیجه نهایی متعاقباً اعلام خواهد شد.',
      name: 'loanRequestSuccess',
      desc: '',
      args: [],
    );
  }

  /// `کد پیگیری عملیات:`
  String get loanRequestTracking {
    return Intl.message(
      'کد پیگیری عملیات:',
      name: 'loanRequestTracking',
      desc: '',
      args: [],
    );
  }

  /// `آماده واریز`
  String get loanRequestReady {
    return Intl.message(
      'آماده واریز',
      name: 'loanRequestReady',
      desc: '',
      args: [],
    );
  }

  /// `درخواست جاری`
  String get loanRequestCurrent {
    return Intl.message(
      'درخواست جاری',
      name: 'loanRequestCurrent',
      desc: '',
      args: [],
    );
  }

  /// `در انتظار سفته`
  String get loanRequestAwaitingCollateral {
    return Intl.message(
      'در انتظار سفته',
      name: 'loanRequestAwaitingCollateral',
      desc: '',
      args: [],
    );
  }

  /// `در انتظار امضا`
  String get loanRequestAwaitingSignature {
    return Intl.message(
      'در انتظار امضا',
      name: 'loanRequestAwaitingSignature',
      desc: '',
      args: [],
    );
  }

  /// `ادامه فرآیند`
  String get loanRequestContinue {
    return Intl.message(
      'ادامه فرآیند',
      name: 'loanRequestContinue',
      desc: '',
      args: [],
    );
  }

  /// `انصراف`
  String get loanRequestCancel {
    return Intl.message(
      'انصراف',
      name: 'loanRequestCancel',
      desc: '',
      args: [],
    );
  }

  /// `از انصراف از درخواست جاری مطمئن هستید؟`
  String get loanRequestCancelPrompt {
    return Intl.message(
      'از انصراف از درخواست جاری مطمئن هستید؟',
      name: 'loanRequestCancelPrompt',
      desc: '',
      args: [],
    );
  }

  /// `محتوا یا سرویس مورد تایید بانک هنوز متصل نشده است.`
  String get loanRequestUnavailable {
    return Intl.message(
      'محتوا یا سرویس مورد تایید بانک هنوز متصل نشده است.',
      name: 'loanRequestUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `طبقه اعتباری از ارزیابی توان مالی مرآت شما به دست می‌آید و مشخص‌کننده توان بازپرداخت اقساط وام توسط شماست. این طبقه اعتباری شامل سه بازه است.\n\n• ممتاز: در این بازه شما نیاز به ضامن ندارید و می‌توانید بدون گذاشتن چک یا سفته الکترونیک درخواست وام نمایید.\n\n• کاملاً متناسب: در این بازه شما نیاز به ضامن ندارید و خودتان می‌توانید با گذاشتن چک یا سفته الکترونیک درخواست وام نمایید.\n\n• متناسب: در این بازه شما نیاز به ضامن دارید و هم شما و هم ضامن باید معادل ۱۲۰٪ مبلغ وام درخواستی چک یا سفته الکترونیک تهیه کنید.`
  String get loanRequestCreditInfo {
    return Intl.message(
      'طبقه اعتباری از ارزیابی توان مالی مرآت شما به دست می‌آید و مشخص‌کننده توان بازپرداخت اقساط وام توسط شماست. این طبقه اعتباری شامل سه بازه است.\n\n• ممتاز: در این بازه شما نیاز به ضامن ندارید و می‌توانید بدون گذاشتن چک یا سفته الکترونیک درخواست وام نمایید.\n\n• کاملاً متناسب: در این بازه شما نیاز به ضامن ندارید و خودتان می‌توانید با گذاشتن چک یا سفته الکترونیک درخواست وام نمایید.\n\n• متناسب: در این بازه شما نیاز به ضامن دارید و هم شما و هم ضامن باید معادل ۱۲۰٪ مبلغ وام درخواستی چک یا سفته الکترونیک تهیه کنید.',
      name: 'loanRequestCreditInfo',
      desc: '',
      args: [],
    );
  }

  /// `گزارش درخواست‌ها`
  String get loanRequestReports {
    return Intl.message(
      'گزارش درخواست‌ها',
      name: 'loanRequestReports',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ درخواست:`
  String get loanRequestRequestDate {
    return Intl.message(
      'تاریخ درخواست:',
      name: 'loanRequestRequestDate',
      desc: '',
      args: [],
    );
  }

  /// `شماره درخواست:`
  String get loanRequestRequestNumber {
    return Intl.message(
      'شماره درخواست:',
      name: 'loanRequestRequestNumber',
      desc: '',
      args: [],
    );
  }

  /// `راهکارها`
  String get loanRequestSolution {
    return Intl.message(
      'راهکارها',
      name: 'loanRequestSolution',
      desc: '',
      args: [],
    );
  }

  /// `تسویه وام‌های قبلی`
  String get loanRequestSettle {
    return Intl.message(
      'تسویه وام‌های قبلی',
      name: 'loanRequestSettle',
      desc: '',
      args: [],
    );
  }

  /// `قوانین و مقررات درخواست را مطالعه و تایید می‌نمایم.`
  String get loanRequestTerms {
    return Intl.message(
      'قوانین و مقررات درخواست را مطالعه و تایید می‌نمایم.',
      name: 'loanRequestTerms',
      desc: '',
      args: [],
    );
  }

  /// `جدول اقساط`
  String get loanRequestScheduleTitle {
    return Intl.message(
      'جدول اقساط',
      name: 'loanRequestScheduleTitle',
      desc: '',
      args: [],
    );
  }

  /// `کارمزد`
  String get loanRequestFee {
    return Intl.message(
      'کارمزد',
      name: 'loanRequestFee',
      desc: '',
      args: [],
    );
  }

  /// `قسط`
  String get loanRequestInstallment {
    return Intl.message(
      'قسط',
      name: 'loanRequestInstallment',
      desc: '',
      args: [],
    );
  }

  /// `توان بازپرداخت ماهانه مورد نیاز:`
  String get loanRequestNeededCapacity {
    return Intl.message(
      'توان بازپرداخت ماهانه مورد نیاز:',
      name: 'loanRequestNeededCapacity',
      desc: '',
      args: [],
    );
  }

  /// `توان بازپرداخت ماهانه شما:`
  String get loanRequestYourCapacity {
    return Intl.message(
      'توان بازپرداخت ماهانه شما:',
      name: 'loanRequestYourCapacity',
      desc: '',
      args: [],
    );
  }

  /// `کسری توان بازپرداخت:`
  String get loanRequestCapacityDeficit {
    return Intl.message(
      'کسری توان بازپرداخت:',
      name: 'loanRequestCapacityDeficit',
      desc: '',
      args: [],
    );
  }

  /// `بالا بردن توان بازپرداخت با ارائه اسناد درآمدی در مرآت`
  String get loanRequestIncomeSolution {
    return Intl.message(
      'بالا بردن توان بازپرداخت با ارائه اسناد درآمدی در مرآت',
      name: 'loanRequestIncomeSolution',
      desc: '',
      args: [],
    );
  }

  /// `در صورت داشتن شرایط، با ارائه اسناد شغلی در سامانه مرآت می‌توانید درخواست افزایش توان مالی ثبت کنید.`
  String get loanRequestIncomeExplanation {
    return Intl.message(
      'در صورت داشتن شرایط، با ارائه اسناد شغلی در سامانه مرآت می‌توانید درخواست افزایش توان مالی ثبت کنید.',
      name: 'loanRequestIncomeExplanation',
      desc: '',
      args: [],
    );
  }

  /// `با تسویه وام‌های جاری می‌توانید برای ارزیابی مجدد توان بازپرداخت خود اقدام کنید.`
  String get loanRequestSettleExplanation {
    return Intl.message(
      'با تسویه وام‌های جاری می‌توانید برای ارزیابی مجدد توان بازپرداخت خود اقدام کنید.',
      name: 'loanRequestSettleExplanation',
      desc: '',
      args: [],
    );
  }

  /// `بعدی: `
  String get loanRequestNextPrefix {
    return Intl.message(
      'بعدی: ',
      name: 'loanRequestNextPrefix',
      desc: '',
      args: [],
    );
  }

  /// `مرحله جاری:`
  String get loanRequestCurrentStage {
    return Intl.message(
      'مرحله جاری:',
      name: 'loanRequestCurrentStage',
      desc: '',
      args: [],
    );
  }

  /// `درخواست جاری`
  String get loanRequestCurrentHeader {
    return Intl.message(
      'درخواست جاری',
      name: 'loanRequestCurrentHeader',
      desc: '',
      args: [],
    );
  }

  /// `برای ضمانت وام خود، لازم است سفته یا چک الکترونیک معادل ۱۲۰٪ مبلغ وام به ارزش {amount} تهیه کنید.`
  String loanRequestCollateralDetails(String amount) {
    return Intl.message(
      'برای ضمانت وام خود، لازم است سفته یا چک الکترونیک معادل ۱۲۰٪ مبلغ وام به ارزش $amount تهیه کنید.',
      name: 'loanRequestCollateralDetails',
      desc: '',
      args: [amount],
    );
  }

  /// `همچنین ضامن شما باید همین مبلغ سند ضمانت تهیه کند. سفته را از سامانه آی‌کاپ خریداری و شماره خزانه‌داری آن را وارد کنید.`
  String get loanRequestGuarantorDetails {
    return Intl.message(
      'همچنین ضامن شما باید همین مبلغ سند ضمانت تهیه کند. سفته را از سامانه آی‌کاپ خریداری و شماره خزانه‌داری آن را وارد کنید.',
      name: 'loanRequestGuarantorDetails',
      desc: '',
      args: [],
    );
  }

  /// `سفته را از سامانه آی‌کاپ خریداری کنید یا چک الکترونیک در وجه بانک قرض‌الحسنه رسالت ثبت نمایید و شناسه آن را وارد کنید.`
  String get loanRequestOwnDetails {
    return Intl.message(
      'سفته را از سامانه آی‌کاپ خریداری کنید یا چک الکترونیک در وجه بانک قرض‌الحسنه رسالت ثبت نمایید و شناسه آن را وارد کنید.',
      name: 'loanRequestOwnDetails',
      desc: '',
      args: [],
    );
  }

  /// `سامانه آی‌کاپ`
  String get loanRequestIcup {
    return Intl.message(
      'سامانه آی‌کاپ',
      name: 'loanRequestIcup',
      desc: '',
      args: [],
    );
  }

  /// `کد خزانه‌داری سفته خود و سفته ضامن را وارد کنید.`
  String get loanRequestEnterBoth {
    return Intl.message(
      'کد خزانه‌داری سفته خود و سفته ضامن را وارد کنید.',
      name: 'loanRequestEnterBoth',
      desc: '',
      args: [],
    );
  }

  /// `برای دریافت این مبلغ به ضامن نیاز دارید. شما و ضامن هر کدام باید اسناد ضمانت معادل ۱۲۰٪ مبلغ وام تهیه کنید.`
  String get loanRequestRaiseCollateral {
    return Intl.message(
      'برای دریافت این مبلغ به ضامن نیاز دارید. شما و ضامن هر کدام باید اسناد ضمانت معادل ۱۲۰٪ مبلغ وام تهیه کنید.',
      name: 'loanRequestRaiseCollateral',
      desc: '',
      args: [],
    );
  }

  /// `بیمه عمر وام`
  String get loanRequestInsuranceOptional {
    return Intl.message(
      'بیمه عمر وام',
      name: 'loanRequestInsuranceOptional',
      desc: '',
      args: [],
    );
  }

  /// `با انتخاب این گزینه، وام شما تحت پوشش بیمه عمر قرار می‌گیرد.`
  String get loanRequestInsuranceOptionalHint {
    return Intl.message(
      'با انتخاب این گزینه، وام شما تحت پوشش بیمه عمر قرار می‌گیرد.',
      name: 'loanRequestInsuranceOptionalHint',
      desc: '',
      args: [],
    );
  }

  /// `مشاهده جزئیات`
  String get loanRequestDetails {
    return Intl.message(
      'مشاهده جزئیات',
      name: 'loanRequestDetails',
      desc: '',
      args: [],
    );
  }

  /// `کد OTP ارسال شده به شماره {phone} را وارد کنید.`
  String loanRequestOtpMessage(String phone) {
    return Intl.message(
      'کد OTP ارسال شده به شماره $phone را وارد کنید.',
      name: 'loanRequestOtpMessage',
      desc: '',
      args: [phone],
    );
  }

  /// `شماره خزانه‌داری سفته را وارد کنید`
  String get loanRequestNoteHint {
    return Intl.message(
      'شماره خزانه‌داری سفته را وارد کنید',
      name: 'loanRequestNoteHint',
      desc: '',
      args: [],
    );
  }

  /// `شناسه چک الکترونیک را وارد کنید`
  String get loanRequestChequeHint {
    return Intl.message(
      'شناسه چک الکترونیک را وارد کنید',
      name: 'loanRequestChequeHint',
      desc: '',
      args: [],
    );
  }

  /// `پیش‌نمایش آزمایشی — طرفین قرارداد\nاطلاعات متقاضی، بانک و مشخصات سپرده در این قسمت از قرارداد نهایی قرار می‌گیرد. این متن نمونه جایگزین قرارداد بانک نیست.\n\nپیش‌نمایش آزمایشی — مبلغ و شرایط تسهیلات\nمبلغ تسهیلات، روش بازپرداخت، تعداد اقساط و سررسیدها باید از قرارداد رسمی و نتیجه بررسی درخواست دریافت شوند. مبالغ و تاریخ‌های نسخه Mock صرفاً برای آزمون رابط هستند.\n\nپیش‌نمایش آزمایشی — تضامین\nمشخصات اسناد ضمانت و ضامن، در صورت نیاز، پس از بررسی و تطبیق توسط بانک به قرارداد افزوده می‌شود. نمایش این بخش به معنی تأیید ضمانت نیست.\n\nپیش‌نمایش آزمایشی — پوشش بیمه\nشرح پوشش، شرایط و مبلغ بیمه باید از متن مصوب بانک دریافت شود. تغییر انتخاب بیمه در این نسخه فقط یک سناریوی آزمایشی است و خرید بیمه انجام نمی‌دهد.\n\nپیش‌نمایش آزمایشی — تعهدات و مقررات\nحقوق و تعهدات طرفین، مقررات بازپرداخت و سایر شرایط در متن نهایی مصوب بانک درج خواهد شد. برای نمایش و آزمون اسکرول، این قسمت نمونه‌ای از فضای متن قرارداد است.\n\nپیش‌نمایش آزمایشی — تأیید و امضا\nانتخاب تأیید و واردکردن کد آزمایشی صرفاً مسیر رابط را آزمایش می‌کند. این نسخه امضای الکترونیک یا قرارداد لازم‌الاجرا ایجاد نمی‌کند.`
  String get loanRequestMockContractBody {
    return Intl.message(
      'پیش‌نمایش آزمایشی — طرفین قرارداد\nاطلاعات متقاضی، بانک و مشخصات سپرده در این قسمت از قرارداد نهایی قرار می‌گیرد. این متن نمونه جایگزین قرارداد بانک نیست.\n\nپیش‌نمایش آزمایشی — مبلغ و شرایط تسهیلات\nمبلغ تسهیلات، روش بازپرداخت، تعداد اقساط و سررسیدها باید از قرارداد رسمی و نتیجه بررسی درخواست دریافت شوند. مبالغ و تاریخ‌های نسخه Mock صرفاً برای آزمون رابط هستند.\n\nپیش‌نمایش آزمایشی — تضامین\nمشخصات اسناد ضمانت و ضامن، در صورت نیاز، پس از بررسی و تطبیق توسط بانک به قرارداد افزوده می‌شود. نمایش این بخش به معنی تأیید ضمانت نیست.\n\nپیش‌نمایش آزمایشی — پوشش بیمه\nشرح پوشش، شرایط و مبلغ بیمه باید از متن مصوب بانک دریافت شود. تغییر انتخاب بیمه در این نسخه فقط یک سناریوی آزمایشی است و خرید بیمه انجام نمی‌دهد.\n\nپیش‌نمایش آزمایشی — تعهدات و مقررات\nحقوق و تعهدات طرفین، مقررات بازپرداخت و سایر شرایط در متن نهایی مصوب بانک درج خواهد شد. برای نمایش و آزمون اسکرول، این قسمت نمونه‌ای از فضای متن قرارداد است.\n\nپیش‌نمایش آزمایشی — تأیید و امضا\nانتخاب تأیید و واردکردن کد آزمایشی صرفاً مسیر رابط را آزمایش می‌کند. این نسخه امضای الکترونیک یا قرارداد لازم‌الاجرا ایجاد نمی‌کند.',
      name: 'loanRequestMockContractBody',
      desc: '',
      args: [],
    );
  }

  /// `برای ضمانت وام خود، لازم است سند الکترونیک معادل ۱۲۰٪ مبلغ وام، به ارزش `
  String get loanRequestCollateralBefore {
    return Intl.message(
      'برای ضمانت وام خود، لازم است سند الکترونیک معادل ۱۲۰٪ مبلغ وام، به ارزش ',
      name: 'loanRequestCollateralBefore',
      desc: '',
      args: [],
    );
  }

  /// ` تهیه کنید.`
  String get loanRequestCollateralAfter {
    return Intl.message(
      ' تهیه کنید.',
      name: 'loanRequestCollateralAfter',
      desc: '',
      args: [],
    );
  }

  /// `سفته را از `
  String get loanRequestIcupBefore {
    return Intl.message(
      'سفته را از ',
      name: 'loanRequestIcupBefore',
      desc: '',
      args: [],
    );
  }

  /// ` خریداری کنید یا چک الکترونیک در وجه بانک قرض‌الحسنه رسالت ثبت نمایید و شناسه آن را وارد کنید.`
  String get loanRequestIcupAfter {
    return Intl.message(
      ' خریداری کنید یا چک الکترونیک در وجه بانک قرض‌الحسنه رسالت ثبت نمایید و شناسه آن را وارد کنید.',
      name: 'loanRequestIcupAfter',
      desc: '',
      args: [],
    );
  }

  /// `مرآت`
  String get loanRequestMeratLink {
    return Intl.message(
      'مرآت',
      name: 'loanRequestMeratLink',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ سفته مورد نیاز:`
  String get loanRequestNoteAmount {
    return Intl.message(
      'مبلغ سفته مورد نیاز:',
      name: 'loanRequestNoteAmount',
      desc: '',
      args: [],
    );
  }

  /// `برای دریافت این مبلغ به ضامن نیاز ندارید. کافیست یک فقره سفته الکترونیک به مبلغ ۱۲۰٪ مبلغ وام خود به ارزش {amount} از سامانه آی‌کاپ خریداری یا چک الکترونیک در وجه بانک قرض‌الحسنه رسالت ثبت نمایید.`
  String loanRequestOwnAssessmentHint(String amount) {
    return Intl.message(
      'برای دریافت این مبلغ به ضامن نیاز ندارید. کافیست یک فقره سفته الکترونیک به مبلغ ۱۲۰٪ مبلغ وام خود به ارزش $amount از سامانه آی‌کاپ خریداری یا چک الکترونیک در وجه بانک قرض‌الحسنه رسالت ثبت نمایید.',
      name: 'loanRequestOwnAssessmentHint',
      desc: '',
      args: [amount],
    );
  }

  /// `برای دریافت این مبلغ به ضامن نیاز دارید. شما و ضامن هر کدام باید یک فقره سفته الکترونیک به مبلغ ۱۲۰٪ مبلغ وام درخواستی، به ارزش {amount} از سامانه آی‌کاپ خریداری یا چک الکترونیک در وجه بانک قرض‌الحسنه رسالت ثبت نمایید.`
  String loanRequestBothAssessmentHint(String amount) {
    return Intl.message(
      'برای دریافت این مبلغ به ضامن نیاز دارید. شما و ضامن هر کدام باید یک فقره سفته الکترونیک به مبلغ ۱۲۰٪ مبلغ وام درخواستی، به ارزش $amount از سامانه آی‌کاپ خریداری یا چک الکترونیک در وجه بانک قرض‌الحسنه رسالت ثبت نمایید.',
      name: 'loanRequestBothAssessmentHint',
      desc: '',
      args: [amount],
    );
  }

  /// `سقف وام قرض الحسنه برای افراد حقیقی حداکثر پانصد میلیون تومان و اشخاص حقیقی دارای مدرک صنفی، حداکثر یک میلیارد تومان با حداکثر مدت بازپرداخت ۶۰ ماه می باشد.`
  String get loanEstimateLimit {
    return Intl.message(
      'سقف وام قرض الحسنه برای افراد حقیقی حداکثر پانصد میلیون تومان و اشخاص حقیقی دارای مدرک صنفی، حداکثر یک میلیارد تومان با حداکثر مدت بازپرداخت ۶۰ ماه می باشد.',
      name: 'loanEstimateLimit',
      desc: '',
      args: [],
    );
  }

  /// `برآورد اعتبار پیشرفته`
  String get loanEstimateAdvanced {
    return Intl.message(
      'برآورد اعتبار پیشرفته',
      name: 'loanEstimateAdvanced',
      desc: '',
      args: [],
    );
  }

  /// `ادامه و درخواست وام`
  String get loanEstimateContinue {
    return Intl.message(
      'ادامه و درخواست وام',
      name: 'loanEstimateContinue',
      desc: '',
      args: [],
    );
  }

  /// `ضوابط پرداخت وام`
  String get loanEstimateDisclaimerTitle {
    return Intl.message(
      'ضوابط پرداخت وام',
      name: 'loanEstimateDisclaimerTitle',
      desc: '',
      args: [],
    );
  }

  /// `بانک برای پرداخت وام هیچگونه شرط و تعهدی نداشته و متقابلا از مشتریان محترم هم شرطی را نخواهد پذیرفت. پرداخت وام بر اساس آیین نامه و ضوابط داخلی بانک می باشد.`
  String get loanEstimateDisclaimer {
    return Intl.message(
      'بانک برای پرداخت وام هیچگونه شرط و تعهدی نداشته و متقابلا از مشتریان محترم هم شرطی را نخواهد پذیرفت. پرداخت وام بر اساس آیین نامه و ضوابط داخلی بانک می باشد.',
      name: 'loanEstimateDisclaimer',
      desc: '',
      args: [],
    );
  }

  /// `راهنمای حالت‌های برآورد اعتبار وام`
  String get loanEstimateGuideTitle {
    return Intl.message(
      'راهنمای حالت‌های برآورد اعتبار وام',
      name: 'loanEstimateGuideTitle',
      desc: '',
      args: [],
    );
  }

  /// `متوجه شدم`
  String get loanEstimateUnderstood {
    return Intl.message(
      'متوجه شدم',
      name: 'loanEstimateUnderstood',
      desc: '',
      args: [],
    );
  }

  /// `حالت عادی:`
  String get loanEstimateNormalLabel {
    return Intl.message(
      'حالت عادی:',
      name: 'loanEstimateNormalLabel',
      desc: '',
      args: [],
    );
  }

  /// ` محاسبه سریع بر اساس اعتبار موجود و قطعی سپرده شما.`
  String get loanEstimateNormalBody {
    return Intl.message(
      ' محاسبه سریع بر اساس اعتبار موجود و قطعی سپرده شما.',
      name: 'loanEstimateNormalBody',
      desc: '',
      args: [],
    );
  }

  /// `حالت پیشرفته:`
  String get loanEstimateAdvancedLabel {
    return Intl.message(
      'حالت پیشرفته:',
      name: 'loanEstimateAdvancedLabel',
      desc: '',
      args: [],
    );
  }

  /// ` امکان شبیه‌سازی مبالغ دلخواه و بررسی موانع (مانند نیاز به ضامن یا اعتبار تکمیلی).`
  String get loanEstimateAdvancedBody {
    return Intl.message(
      ' امکان شبیه‌سازی مبالغ دلخواه و بررسی موانع (مانند نیاز به ضامن یا اعتبار تکمیلی).',
      name: 'loanEstimateAdvancedBody',
      desc: '',
      args: [],
    );
  }

  /// `حالت عادی: محاسبه سریع بر اساس اعتبار موجود و قطعی سپرده شما.\nحالت پیشرفته: امکان شبیه‌سازی مبالغ دلخواه و بررسی موانع (مانند نیاز به ضامن یا اعتبار تکمیلی).`
  String get loanEstimateGuideBody {
    return Intl.message(
      'حالت عادی: محاسبه سریع بر اساس اعتبار موجود و قطعی سپرده شما.\nحالت پیشرفته: امکان شبیه‌سازی مبالغ دلخواه و بررسی موانع (مانند نیاز به ضامن یا اعتبار تکمیلی).',
      name: 'loanEstimateGuideBody',
      desc: '',
      args: [],
    );
  }

  /// `سپرده`
  String get loanEstimateDeposit {
    return Intl.message(
      'سپرده',
      name: 'loanEstimateDeposit',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب سپرده`
  String get loanEstimateDepositHint {
    return Intl.message(
      'انتخاب سپرده',
      name: 'loanEstimateDepositHint',
      desc: '',
      args: [],
    );
  }

  /// `مدت بازپرداخت`
  String get loanEstimateMonths {
    return Intl.message(
      'مدت بازپرداخت',
      name: 'loanEstimateMonths',
      desc: '',
      args: [],
    );
  }

  /// `وضعیت شرایط دریافت وام`
  String get loanEstimateConditions {
    return Intl.message(
      'وضعیت شرایط دریافت وام',
      name: 'loanEstimateConditions',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ انتخابی در محدوده مجاز دریافت وام است.`
  String get loanEstimateAmountAllowed {
    return Intl.message(
      'مبلغ انتخابی در محدوده مجاز دریافت وام است.',
      name: 'loanEstimateAmountAllowed',
      desc: '',
      args: [],
    );
  }

  /// `امتیاز سپرده شما برای این مبلغ کافی است.`
  String get loanEstimateScoreEnough {
    return Intl.message(
      'امتیاز سپرده شما برای این مبلغ کافی است.',
      name: 'loanEstimateScoreEnough',
      desc: '',
      args: [],
    );
  }

  /// `دریافت این مبلغ بدون نیاز به ضامن و وثیقه امکان‌پذیر است.`
  String get loanEstimateNoCollateral {
    return Intl.message(
      'دریافت این مبلغ بدون نیاز به ضامن و وثیقه امکان‌پذیر است.',
      name: 'loanEstimateNoCollateral',
      desc: '',
      args: [],
    );
  }

  /// `وام‌های واجد شرایط امهال (تجدید اقساط) در ادامه فهرست شده‌اند. پس از انتخاب وام و پذیرش قوانین، درخواست شما برای بررسی به کارشناس بانک ارسال می‌شود و نتیجه آن از بخش «گزارش درخواست‌های من» قابل پیگیری است.`
  String get loanDeferralIntro {
    return Intl.message(
      'وام‌های واجد شرایط امهال (تجدید اقساط) در ادامه فهرست شده‌اند. پس از انتخاب وام و پذیرش قوانین، درخواست شما برای بررسی به کارشناس بانک ارسال می‌شود و نتیجه آن از بخش «گزارش درخواست‌های من» قابل پیگیری است.',
      name: 'loanDeferralIntro',
      desc: '',
      args: [],
    );
  }

  /// `ثبت درخواست امهال`
  String get loanDeferralSubmit {
    return Intl.message(
      'ثبت درخواست امهال',
      name: 'loanDeferralSubmit',
      desc: '',
      args: [],
    );
  }

  /// `وام واجد شرایط امهال موجود نیست.`
  String get loanDeferralEmpty {
    return Intl.message(
      'وام واجد شرایط امهال موجود نیست.',
      name: 'loanDeferralEmpty',
      desc: '',
      args: [],
    );
  }

  /// `تلاش مجدد`
  String get loanDeferralRetry {
    return Intl.message(
      'تلاش مجدد',
      name: 'loanDeferralRetry',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات وام`
  String get loanDeferralDetails {
    return Intl.message(
      'اطلاعات وام',
      name: 'loanDeferralDetails',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ کل وام:`
  String get loanDeferralTotal {
    return Intl.message(
      'مبلغ کل وام:',
      name: 'loanDeferralTotal',
      desc: '',
      args: [],
    );
  }

  /// `بدهی باقی‌مانده:`
  String get loanDeferralRemaining {
    return Intl.message(
      'بدهی باقی‌مانده:',
      name: 'loanDeferralRemaining',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ هر قسط:`
  String get loanDeferralInstallment {
    return Intl.message(
      'مبلغ هر قسط:',
      name: 'loanDeferralInstallment',
      desc: '',
      args: [],
    );
  }

  /// `مدت بازپرداخت:`
  String get loanDeferralDuration {
    return Intl.message(
      'مدت بازپرداخت:',
      name: 'loanDeferralDuration',
      desc: '',
      args: [],
    );
  }

  /// `{count} ماه`
  String loanDeferralMonths(String count) {
    return Intl.message(
      '$count ماه',
      name: 'loanDeferralMonths',
      desc: '',
      args: [count],
    );
  }

  /// `تاریخ دریافت وام:`
  String get loanDeferralReceived {
    return Intl.message(
      'تاریخ دریافت وام:',
      name: 'loanDeferralReceived',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ آخرین قسط:`
  String get loanDeferralLast {
    return Intl.message(
      'تاریخ آخرین قسط:',
      name: 'loanDeferralLast',
      desc: '',
      args: [],
    );
  }

  /// `نوع وام:`
  String get loanDeferralType {
    return Intl.message(
      'نوع وام:',
      name: 'loanDeferralType',
      desc: '',
      args: [],
    );
  }

  /// `تسهیلات قرض الحسنه عادی بدون کارمزد`
  String get loanDeferralProduct {
    return Intl.message(
      'تسهیلات قرض الحسنه عادی بدون کارمزد',
      name: 'loanDeferralProduct',
      desc: '',
      args: [],
    );
  }

  /// `شماره وام:`
  String get loanDeferralNumber {
    return Intl.message(
      'شماره وام:',
      name: 'loanDeferralNumber',
      desc: '',
      args: [],
    );
  }

  /// `شماره سپرده:`
  String get loanDeferralDeposit {
    return Intl.message(
      'شماره سپرده:',
      name: 'loanDeferralDeposit',
      desc: '',
      args: [],
    );
  }

  /// `بعد از سررسید:`
  String get loanDeferralNotYetDue {
    return Intl.message(
      'بعد از سررسید:',
      name: 'loanDeferralNotYetDue',
      desc: '',
      args: [],
    );
  }

  /// `سررسید گذشته:`
  String get loanDeferralOverdue {
    return Intl.message(
      'سررسید گذشته:',
      name: 'loanDeferralOverdue',
      desc: '',
      args: [],
    );
  }

  /// `تاییدیه تعهدنامه`
  String get loanDeferralConsentTitle {
    return Intl.message(
      'تاییدیه تعهدنامه',
      name: 'loanDeferralConsentTitle',
      desc: '',
      args: [],
    );
  }

  /// `اینجانب [{name}] به شماره ملی [{nationalId}] به عنوان وام گیرنده در پرونده وام شماره [⁦{loanNumber}⁩] تقاضای مساعدت در خصوص امهال وام مذکور مبنی بر تجدید اقساط حداکثر در {count} قسط را دارم. ضمناً بدینوسیله حق طرح هرگونه ادعا و اعتراض نسبت به وام دریافتی ذکر شده از بانک قرض الحسنه رسالت را از خود سلب و ساقط می‌نمایم.`
  String loanDeferralConsent(
      String name, String nationalId, String loanNumber, String count) {
    return Intl.message(
      'اینجانب [$name] به شماره ملی [$nationalId] به عنوان وام گیرنده در پرونده وام شماره [⁦$loanNumber⁩] تقاضای مساعدت در خصوص امهال وام مذکور مبنی بر تجدید اقساط حداکثر در $count قسط را دارم. ضمناً بدینوسیله حق طرح هرگونه ادعا و اعتراض نسبت به وام دریافتی ذکر شده از بانک قرض الحسنه رسالت را از خود سلب و ساقط می‌نمایم.',
      name: 'loanDeferralConsent',
      desc: '',
      args: [name, nationalId, loanNumber, count],
    );
  }

  /// `تایید تعهدنامه و ثبت نهایی`
  String get loanDeferralConfirm {
    return Intl.message(
      'تایید تعهدنامه و ثبت نهایی',
      name: 'loanDeferralConfirm',
      desc: '',
      args: [],
    );
  }

  /// `انصراف`
  String get loanDeferralCancel {
    return Intl.message(
      'انصراف',
      name: 'loanDeferralCancel',
      desc: '',
      args: [],
    );
  }

  /// `درخواست شما با موفقیت ثبت شد`
  String get loanDeferralSuccess {
    return Intl.message(
      'درخواست شما با موفقیت ثبت شد',
      name: 'loanDeferralSuccess',
      desc: '',
      args: [],
    );
  }

  /// `درخواست امهال وام شماره ⁦{loanNumber}⁩ ثبت و برای بررسی کارشناس بانک ارسال شد. وضعیت این درخواست را می‌توانید در بخش «گزارش درخواست‌های من» دنبال کنید.`
  String loanDeferralReceipt(String loanNumber) {
    return Intl.message(
      'درخواست امهال وام شماره ⁦$loanNumber⁩ ثبت و برای بررسی کارشناس بانک ارسال شد. وضعیت این درخواست را می‌توانید در بخش «گزارش درخواست‌های من» دنبال کنید.',
      name: 'loanDeferralReceipt',
      desc: '',
      args: [loanNumber],
    );
  }

  /// `کد پیگیری عملیات`
  String get loanDeferralTracking {
    return Intl.message(
      'کد پیگیری عملیات',
      name: 'loanDeferralTracking',
      desc: '',
      args: [],
    );
  }

  /// `گزارش درخواست‌های من`
  String get loanDeferralReports {
    return Intl.message(
      'گزارش درخواست‌های من',
      name: 'loanDeferralReports',
      desc: '',
      args: [],
    );
  }

  /// `کپی کد پیگیری`
  String get loanDeferralCopy {
    return Intl.message(
      'کپی کد پیگیری',
      name: 'loanDeferralCopy',
      desc: '',
      args: [],
    );
  }

  /// `ضوابط و شرایط`
  String get loanDeferralTerms {
    return Intl.message(
      'ضوابط و شرایط',
      name: 'loanDeferralTerms',
      desc: '',
      args: [],
    );
  }

  /// `درخواست را مطالعه کرده و تایید می‌کنم.`
  String get loanDeferralTermsPrompt {
    return Intl.message(
      'درخواست را مطالعه کرده و تایید می‌کنم.',
      name: 'loanDeferralTermsPrompt',
      desc: '',
      args: [],
    );
  }

  /// `اصلاح اقساط پرداختی`
  String get loanCorrectionTitle {
    return Intl.message(
      'اصلاح اقساط پرداختی',
      name: 'loanCorrectionTitle',
      desc: '',
      args: [],
    );
  }

  /// `اسناد پرداختی مازاد (اقساط پرداخت‌شده پیش از موعد) در ادامه فهرست شده‌اند. برای اصلاح و استرداد وجه، موارد مدنظر خود را انتخاب کنید. ثبت این درخواست تنها برای اقساطی امکان‌پذیر است که کامل پرداخت شده باشند.`
  String get loanCorrectionIntro {
    return Intl.message(
      'اسناد پرداختی مازاد (اقساط پرداخت‌شده پیش از موعد) در ادامه فهرست شده‌اند. برای اصلاح و استرداد وجه، موارد مدنظر خود را انتخاب کنید. ثبت این درخواست تنها برای اقساطی امکان‌پذیر است که کامل پرداخت شده باشند.',
      name: 'loanCorrectionIntro',
      desc: '',
      args: [],
    );
  }

  /// `این فرآیند منوط به نداشتن درخواست وام فعال در سیستم است.`
  String get loanCorrectionCondition {
    return Intl.message(
      'این فرآیند منوط به نداشتن درخواست وام فعال در سیستم است.',
      name: 'loanCorrectionCondition',
      desc: '',
      args: [],
    );
  }

  /// `سند پرداختی مازاد یا قسط پیش از موعدی برای وام‌های شما یافت نشد.`
  String get loanCorrectionEmpty {
    return Intl.message(
      'سند پرداختی مازاد یا قسط پیش از موعدی برای وام‌های شما یافت نشد.',
      name: 'loanCorrectionEmpty',
      desc: '',
      args: [],
    );
  }

  /// `سپرده متصل:`
  String get loanCorrectionDeposit {
    return Intl.message(
      'سپرده متصل:',
      name: 'loanCorrectionDeposit',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ واریز:`
  String get loanCorrectionAmount {
    return Intl.message(
      'مبلغ واریز:',
      name: 'loanCorrectionAmount',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ واریز:`
  String get loanCorrectionDate {
    return Intl.message(
      'تاریخ واریز:',
      name: 'loanCorrectionDate',
      desc: '',
      args: [],
    );
  }

  /// `تایید و ثبت درخواست`
  String get loanCorrectionSubmit {
    return Intl.message(
      'تایید و ثبت درخواست',
      name: 'loanCorrectionSubmit',
      desc: '',
      args: [],
    );
  }

  /// `درخواست اصلاح و استرداد اقساط پرداختی شما ثبت شد. وضعیت این درخواست را می‌توانید در بخش «گزارش درخواست‌های من» دنبال کنید.`
  String get loanCorrectionReceipt {
    return Intl.message(
      'درخواست اصلاح و استرداد اقساط پرداختی شما ثبت شد. وضعیت این درخواست را می‌توانید در بخش «گزارش درخواست‌های من» دنبال کنید.',
      name: 'loanCorrectionReceipt',
      desc: '',
      args: [],
    );
  }

  /// `امکان ثبت درخواست وجود ندارد`
  String get loanCorrectionBlockedTitle {
    return Intl.message(
      'امکان ثبت درخواست وجود ندارد',
      name: 'loanCorrectionBlockedTitle',
      desc: '',
      args: [],
    );
  }

  /// `شما یک درخواست وام فعال به شماره ⁦{number}⁩ دارید. برای ثبت درخواست اصلاح اقساط، ابتدا باید وضعیت درخواست وام فعال خود را مشخص کنید.`
  String loanCorrectionBlockedBody(String number) {
    return Intl.message(
      'شما یک درخواست وام فعال به شماره ⁦$number⁩ دارید. برای ثبت درخواست اصلاح اقساط، ابتدا باید وضعیت درخواست وام فعال خود را مشخص کنید.',
      name: 'loanCorrectionBlockedBody',
      desc: '',
      args: [number],
    );
  }

  /// `مشاهده درخواست وام فعال`
  String get loanCorrectionViewActive {
    return Intl.message(
      'مشاهده درخواست وام فعال',
      name: 'loanCorrectionViewActive',
      desc: '',
      args: [],
    );
  }

  /// `مدیریت اسناد ضمانتی`
  String get guaranteeTitle {
    return Intl.message(
      'مدیریت اسناد ضمانتی',
      name: 'guaranteeTitle',
      desc: '',
      args: [],
    );
  }

  /// `آماده عودت`
  String get guaranteeReadyTab {
    return Intl.message(
      'آماده عودت',
      name: 'guaranteeReadyTab',
      desc: '',
      args: [],
    );
  }

  /// `اسناد وام‌های فعال`
  String get guaranteeActiveTab {
    return Intl.message(
      'اسناد وام‌های فعال',
      name: 'guaranteeActiveTab',
      desc: '',
      args: [],
    );
  }

  /// `تاریخچه و پیگیری`
  String get guaranteeHistoryTab {
    return Intl.message(
      'تاریخچه و پیگیری',
      name: 'guaranteeHistoryTab',
      desc: '',
      args: [],
    );
  }

  /// `اسناد ضمانتی واجد شرایط عودت در ادامه فهرست شده‌اند. برای ثبت درخواست عودت، سند خود را انتخاب کنید.`
  String get guaranteeEmptyIntro {
    return Intl.message(
      'اسناد ضمانتی واجد شرایط عودت در ادامه فهرست شده‌اند. برای ثبت درخواست عودت، سند خود را انتخاب کنید.',
      name: 'guaranteeEmptyIntro',
      desc: '',
      args: [],
    );
  }

  /// `مشتری گرامی، لیست اسناد ضمانتی (چک و سفته الکترونیک) که تعهد آن‌ها پایان یافته یا آزاد شده‌اند در زیر نمایش داده می‌شود. می‌توانید سند یا اسناد مدنظر خود را انتخاب کرده و درخواست عودت یا آزادسازی ثبت نمایید.`
  String get guaranteeReadyIntro {
    return Intl.message(
      'مشتری گرامی، لیست اسناد ضمانتی (چک و سفته الکترونیک) که تعهد آن‌ها پایان یافته یا آزاد شده‌اند در زیر نمایش داده می‌شود. می‌توانید سند یا اسناد مدنظر خود را انتخاب کرده و درخواست عودت یا آزادسازی ثبت نمایید.',
      name: 'guaranteeReadyIntro',
      desc: '',
      args: [],
    );
  }

  /// `لیست اسناد ضمانتی قابل عودت:`
  String get guaranteeReadyList {
    return Intl.message(
      'لیست اسناد ضمانتی قابل عودت:',
      name: 'guaranteeReadyList',
      desc: '',
      args: [],
    );
  }

  /// `اسنادی که وام آن‌ها هنوز در جریان است و هنوز قابل عودت نیستند.`
  String get guaranteeActiveIntro {
    return Intl.message(
      'اسنادی که وام آن‌ها هنوز در جریان است و هنوز قابل عودت نیستند.',
      name: 'guaranteeActiveIntro',
      desc: '',
      args: [],
    );
  }

  /// `در حال حاضر سند ضمانتی آزاد شده‌ای موجود نیست.`
  String get guaranteeEmpty {
    return Intl.message(
      'در حال حاضر سند ضمانتی آزاد شده‌ای موجود نیست.',
      name: 'guaranteeEmpty',
      desc: '',
      args: [],
    );
  }

  /// `سند خود را در لیست پیدا نکردید؟`
  String get guaranteeMissing {
    return Intl.message(
      'سند خود را در لیست پیدا نکردید؟',
      name: 'guaranteeMissing',
      desc: '',
      args: [],
    );
  }

  /// `ثبت دستی مشخصات`
  String get guaranteeManualAction {
    return Intl.message(
      'ثبت دستی مشخصات',
      name: 'guaranteeManualAction',
      desc: '',
      args: [],
    );
  }

  /// `ثبت دستی سند`
  String get guaranteeManualTitle {
    return Intl.message(
      'ثبت دستی سند',
      name: 'guaranteeManualTitle',
      desc: '',
      args: [],
    );
  }

  /// `نوع سند:`
  String get guaranteeType {
    return Intl.message(
      'نوع سند:',
      name: 'guaranteeType',
      desc: '',
      args: [],
    );
  }

  /// `چک صیادی`
  String get guaranteeCheque {
    return Intl.message(
      'چک صیادی',
      name: 'guaranteeCheque',
      desc: '',
      args: [],
    );
  }

  /// `چک الکترونیک`
  String get guaranteeElectronicCheque {
    return Intl.message(
      'چک الکترونیک',
      name: 'guaranteeElectronicCheque',
      desc: '',
      args: [],
    );
  }

  /// `سفته الکترونیکی`
  String get guaranteeNote {
    return Intl.message(
      'سفته الکترونیکی',
      name: 'guaranteeNote',
      desc: '',
      args: [],
    );
  }

  /// `سفته دیجیتال`
  String get guaranteeDigitalNote {
    return Intl.message(
      'سفته دیجیتال',
      name: 'guaranteeDigitalNote',
      desc: '',
      args: [],
    );
  }

  /// `شناسه صیاد*`
  String get guaranteeSayadLabel {
    return Intl.message(
      'شناسه صیاد*',
      name: 'guaranteeSayadLabel',
      desc: '',
      args: [],
    );
  }

  /// `شناسه صیاد ۱۶ رقمی را وارد کنید`
  String get guaranteeSayadHint {
    return Intl.message(
      'شناسه صیاد ۱۶ رقمی را وارد کنید',
      name: 'guaranteeSayadHint',
      desc: '',
      args: [],
    );
  }

  /// `شماره خزانه‌داری سفته*`
  String get guaranteeTreasuryLabel {
    return Intl.message(
      'شماره خزانه‌داری سفته*',
      name: 'guaranteeTreasuryLabel',
      desc: '',
      args: [],
    );
  }

  /// `شماره خزانه‌داری سفته را وارد کنید`
  String get guaranteeTreasuryHint {
    return Intl.message(
      'شماره خزانه‌داری سفته را وارد کنید',
      name: 'guaranteeTreasuryHint',
      desc: '',
      args: [],
    );
  }

  /// `شناسه معتبر سند را وارد کنید.`
  String get guaranteeIdentifierInvalid {
    return Intl.message(
      'شناسه معتبر سند را وارد کنید.',
      name: 'guaranteeIdentifierInvalid',
      desc: '',
      args: [],
    );
  }

  /// `پاک کردن شناسه سند`
  String get guaranteeClearIdentifier {
    return Intl.message(
      'پاک کردن شناسه سند',
      name: 'guaranteeClearIdentifier',
      desc: '',
      args: [],
    );
  }

  /// `شماره / شناسه سند:`
  String get guaranteeIdentifier {
    return Intl.message(
      'شماره / شناسه سند:',
      name: 'guaranteeIdentifier',
      desc: '',
      args: [],
    );
  }

  /// `شماره پرونده وام:`
  String get guaranteeLoanNumber {
    return Intl.message(
      'شماره پرونده وام:',
      name: 'guaranteeLoanNumber',
      desc: '',
      args: [],
    );
  }

  /// `وضعیت:`
  String get guaranteeStatus {
    return Intl.message(
      'وضعیت:',
      name: 'guaranteeStatus',
      desc: '',
      args: [],
    );
  }

  /// `در حال بررسی`
  String get guaranteeUnderReview {
    return Intl.message(
      'در حال بررسی',
      name: 'guaranteeUnderReview',
      desc: '',
      args: [],
    );
  }

  /// `قابل عودت`
  String get guaranteeReturnable {
    return Intl.message(
      'قابل عودت',
      name: 'guaranteeReturnable',
      desc: '',
      args: [],
    );
  }

  /// `عودت شده`
  String get guaranteeReturned {
    return Intl.message(
      'عودت شده',
      name: 'guaranteeReturned',
      desc: '',
      args: [],
    );
  }

  /// `رد شده`
  String get guaranteeRejected {
    return Intl.message(
      'رد شده',
      name: 'guaranteeRejected',
      desc: '',
      args: [],
    );
  }

  /// `در جریان`
  String get guaranteeInUse {
    return Intl.message(
      'در جریان',
      name: 'guaranteeInUse',
      desc: '',
      args: [],
    );
  }

  /// `ویرایش سند`
  String get guaranteeEdit {
    return Intl.message(
      'ویرایش سند',
      name: 'guaranteeEdit',
      desc: '',
      args: [],
    );
  }

  /// `استعلام و بررسی سند`
  String get guaranteeInquire {
    return Intl.message(
      'استعلام و بررسی سند',
      name: 'guaranteeInquire',
      desc: '',
      args: [],
    );
  }

  /// `سند قابل عودت می‌باشد.`
  String get guaranteeEligible {
    return Intl.message(
      'سند قابل عودت می‌باشد.',
      name: 'guaranteeEligible',
      desc: '',
      args: [],
    );
  }

  /// `این سند در حال حاضر قابل عودت نیست.`
  String get guaranteeNotEligible {
    return Intl.message(
      'این سند در حال حاضر قابل عودت نیست.',
      name: 'guaranteeNotEligible',
      desc: '',
      args: [],
    );
  }

  /// `ثبت و ارسال جهت بررسی کارشناس`
  String get guaranteeSubmitManual {
    return Intl.message(
      'ثبت و ارسال جهت بررسی کارشناس',
      name: 'guaranteeSubmitManual',
      desc: '',
      args: [],
    );
  }

  /// `درخواست شما با موفقیت ثبت شد.`
  String get guaranteeSuccess {
    return Intl.message(
      'درخواست شما با موفقیت ثبت شد.',
      name: 'guaranteeSuccess',
      desc: '',
      args: [],
    );
  }

  /// `درخواست عودت سند ضمانتی شما ثبت شد. وضعیت این درخواست را می‌توانید در بخش «گزارش درخواست‌های من» دنبال کنید.`
  String get guaranteeReceipt {
    return Intl.message(
      'درخواست عودت سند ضمانتی شما ثبت شد. وضعیت این درخواست را می‌توانید در بخش «گزارش درخواست‌های من» دنبال کنید.',
      name: 'guaranteeReceipt',
      desc: '',
      args: [],
    );
  }

  /// `مشاهده درخواست‌های من`
  String get guaranteeReports {
    return Intl.message(
      'مشاهده درخواست‌های من',
      name: 'guaranteeReports',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات سند ضمانتی`
  String get guaranteeDetailsTitle {
    return Intl.message(
      'اطلاعات سند ضمانتی',
      name: 'guaranteeDetailsTitle',
      desc: '',
      args: [],
    );
  }

  /// `مدیریت اعتبار سپرده‌های من`
  String get depositCreditTitle {
    return Intl.message(
      'مدیریت اعتبار سپرده‌های من',
      name: 'depositCreditTitle',
      desc: '',
      args: [],
    );
  }

  /// `سپرده جاری`
  String get depositCreditCurrent {
    return Intl.message(
      'سپرده جاری',
      name: 'depositCreditCurrent',
      desc: '',
      args: [],
    );
  }

  /// `سپرده قرض الحسنه`
  String get depositCreditInterestFree {
    return Intl.message(
      'سپرده قرض الحسنه',
      name: 'depositCreditInterestFree',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب سپرده مقصد`
  String get depositCreditDestinationStep {
    return Intl.message(
      'انتخاب سپرده مقصد',
      name: 'depositCreditDestinationStep',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب سپرده‌های مبدأ`
  String get depositCreditSourcesStep {
    return Intl.message(
      'انتخاب سپرده‌های مبدأ',
      name: 'depositCreditSourcesStep',
      desc: '',
      args: [],
    );
  }

  /// `تایید و ثبت`
  String get depositCreditReviewStep {
    return Intl.message(
      'تایید و ثبت',
      name: 'depositCreditReviewStep',
      desc: '',
      args: [],
    );
  }

  /// `بعدی: انتخاب سپرده‌های مبدأ`
  String get depositCreditNextSources {
    return Intl.message(
      'بعدی: انتخاب سپرده‌های مبدأ',
      name: 'depositCreditNextSources',
      desc: '',
      args: [],
    );
  }

  /// `بعدی: تایید و ثبت`
  String get depositCreditNextReview {
    return Intl.message(
      'بعدی: تایید و ثبت',
      name: 'depositCreditNextReview',
      desc: '',
      args: [],
    );
  }

  /// `پایان`
  String get depositCreditEnd {
    return Intl.message(
      'پایان',
      name: 'depositCreditEnd',
      desc: '',
      args: [],
    );
  }

  /// `فهرست سپرده‌ها و اعتبار فعلی آن‌ها در ادامه نمایش داده شده است. سپرده‌ای را که می‌خواهید اعتبارها در آن تجمیع شود، به عنوان «سپرده مقصد» انتخاب کنید.`
  String get depositCreditDestinationIntro {
    return Intl.message(
      'فهرست سپرده‌ها و اعتبار فعلی آن‌ها در ادامه نمایش داده شده است. سپرده‌ای را که می‌خواهید اعتبارها در آن تجمیع شود، به عنوان «سپرده مقصد» انتخاب کنید.',
      name: 'depositCreditDestinationIntro',
      desc: '',
      args: [],
    );
  }

  /// `سپرده‌های مبدا را انتخاب کرده و میزان اعتبار انتقالی از هر سپرده را مشخص کنید.`
  String get depositCreditSourcesIntro {
    return Intl.message(
      'سپرده‌های مبدا را انتخاب کرده و میزان اعتبار انتقالی از هر سپرده را مشخص کنید.',
      name: 'depositCreditSourcesIntro',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات ثبت‌شده را بررسی کرده و در صورت تایید، درخواست تجمیع اعتبار را نهایی کنید.`
  String get depositCreditReviewIntro {
    return Intl.message(
      'اطلاعات ثبت‌شده را بررسی کرده و در صورت تایید، درخواست تجمیع اعتبار را نهایی کنید.',
      name: 'depositCreditReviewIntro',
      desc: '',
      args: [],
    );
  }

  /// `اعتبار ۱۰ ماهه:`
  String get depositCreditBalance {
    return Intl.message(
      'اعتبار ۱۰ ماهه:',
      name: 'depositCreditBalance',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ اعتبار انتقالی (۱۰ ماهه)`
  String get depositCreditTransferAmount {
    return Intl.message(
      'مبلغ اعتبار انتقالی (۱۰ ماهه)',
      name: 'depositCreditTransferAmount',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ انتقالی (۱۰ ماهه):`
  String get depositCreditTransferredAmount {
    return Intl.message(
      'مبلغ انتقالی (۱۰ ماهه):',
      name: 'depositCreditTransferredAmount',
      desc: '',
      args: [],
    );
  }

  /// `{amount} میلیون تومان`
  String depositCreditTomanAmount(String amount) {
    return Intl.message(
      '$amount میلیون تومان',
      name: 'depositCreditTomanAmount',
      desc: '',
      args: [amount],
    );
  }

  /// `سپرده مقصد:`
  String get depositCreditDestinationLabel {
    return Intl.message(
      'سپرده مقصد:',
      name: 'depositCreditDestinationLabel',
      desc: '',
      args: [],
    );
  }

  /// `نوع سپرده:`
  String get depositCreditTypeLabel {
    return Intl.message(
      'نوع سپرده:',
      name: 'depositCreditTypeLabel',
      desc: '',
      args: [],
    );
  }

  /// `مجموع اعتبار انتقالی (۱۰ ماهه):`
  String get depositCreditTotalTransfer {
    return Intl.message(
      'مجموع اعتبار انتقالی (۱۰ ماهه):',
      name: 'depositCreditTotalTransfer',
      desc: '',
      args: [],
    );
  }

  /// `مشخصات سپرده‌های مبدا`
  String get depositCreditSourceDetails {
    return Intl.message(
      'مشخصات سپرده‌های مبدا',
      name: 'depositCreditSourceDetails',
      desc: '',
      args: [],
    );
  }

  /// `توضیحات`
  String get depositCreditDescription {
    return Intl.message(
      'توضیحات',
      name: 'depositCreditDescription',
      desc: '',
      args: [],
    );
  }

  /// `توضیحات را وارد کنید...`
  String get depositCreditDescriptionHint {
    return Intl.message(
      'توضیحات را وارد کنید...',
      name: 'depositCreditDescriptionHint',
      desc: '',
      args: [],
    );
  }

  /// `مجموع اعتبار انتخابی:`
  String get depositCreditSelectedTotal {
    return Intl.message(
      'مجموع اعتبار انتخابی:',
      name: 'depositCreditSelectedTotal',
      desc: '',
      args: [],
    );
  }

  /// `- ریال`
  String get depositCreditNoAmount {
    return Intl.message(
      '- ریال',
      name: 'depositCreditNoAmount',
      desc: '',
      args: [],
    );
  }

  /// `انتقال تمام اعتبار موجود در همه سپرده‌ها`
  String get depositCreditTransferAll {
    return Intl.message(
      'انتقال تمام اعتبار موجود در همه سپرده‌ها',
      name: 'depositCreditTransferAll',
      desc: '',
      args: [],
    );
  }

  /// `مرحله بعد`
  String get depositCreditNext {
    return Intl.message(
      'مرحله بعد',
      name: 'depositCreditNext',
      desc: '',
      args: [],
    );
  }

  /// `تایید و ادامه`
  String get depositCreditContinue {
    return Intl.message(
      'تایید و ادامه',
      name: 'depositCreditContinue',
      desc: '',
      args: [],
    );
  }

  /// `درخواست انتقال اعتبار سپرده‌های شما ثبت شد. وضعیت این درخواست را می‌توانید در بخش «گزارش درخواست‌های من» دنبال کنید.`
  String get depositCreditReceipt {
    return Intl.message(
      'درخواست انتقال اعتبار سپرده‌های شما ثبت شد. وضعیت این درخواست را می‌توانید در بخش «گزارش درخواست‌های من» دنبال کنید.',
      name: 'depositCreditReceipt',
      desc: '',
      args: [],
    );
  }

  /// `گزارش درخواست‌های من`
  String get depositCreditReports {
    return Intl.message(
      'گزارش درخواست‌های من',
      name: 'depositCreditReports',
      desc: '',
      args: [],
    );
  }

  /// `سپرده‌ای برای مدیریت اعتبار موجود نیست.`
  String get depositCreditEmpty {
    return Intl.message(
      'سپرده‌ای برای مدیریت اعتبار موجود نیست.',
      name: 'depositCreditEmpty',
      desc: '',
      args: [],
    );
  }

  /// `سپردهٔ مبدأ با اعتبار قابل انتقال موجود نیست.`
  String get depositCreditNoSources {
    return Intl.message(
      'سپردهٔ مبدأ با اعتبار قابل انتقال موجود نیست.',
      name: 'depositCreditNoSources',
      desc: '',
      args: [],
    );
  }

  /// `حامی باش`
  String get supporterTitle {
    return Intl.message(
      'حامی باش',
      name: 'supporterTitle',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب سپرده مبدا`
  String get supporterSource {
    return Intl.message(
      'انتخاب سپرده مبدا',
      name: 'supporterSource',
      desc: '',
      args: [],
    );
  }

  /// `افزودن مقصد`
  String get supporterRecipients {
    return Intl.message(
      'افزودن مقصد',
      name: 'supporterRecipients',
      desc: '',
      args: [],
    );
  }

  /// `تأیید و ثبت درخواست`
  String get supporterReview {
    return Intl.message(
      'تأیید و ثبت درخواست',
      name: 'supporterReview',
      desc: '',
      args: [],
    );
  }

  /// `برای مشاهده اعتبار قابل انتقال، سپرده مبدا خود را انتخاب کنید.`
  String get supporterSourceIntro {
    return Intl.message(
      'برای مشاهده اعتبار قابل انتقال، سپرده مبدا خود را انتخاب کنید.',
      name: 'supporterSourceIntro',
      desc: '',
      args: [],
    );
  }

  /// `سپرده فرد یا افراد گیرنده اعتبار را به فهرست اضافه کنید. می‌توانید اطلاعات را به صورت دستی وارد کرده یا فایل گروهی بارگذاری کنید.`
  String get supporterRecipientsIntro {
    return Intl.message(
      'سپرده فرد یا افراد گیرنده اعتبار را به فهرست اضافه کنید. می‌توانید اطلاعات را به صورت دستی وارد کرده یا فایل گروهی بارگذاری کنید.',
      name: 'supporterRecipientsIntro',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات درخواست خود را بررسی و تأیید کنید.`
  String get supporterReviewIntro {
    return Intl.message(
      'اطلاعات درخواست خود را بررسی و تأیید کنید.',
      name: 'supporterReviewIntro',
      desc: '',
      args: [],
    );
  }

  /// `سپرده`
  String get supporterDeposit {
    return Intl.message(
      'سپرده',
      name: 'supporterDeposit',
      desc: '',
      args: [],
    );
  }

  /// `سپرده مورد نظر را انتخاب کنید`
  String get supporterDepositHint {
    return Intl.message(
      'سپرده مورد نظر را انتخاب کنید',
      name: 'supporterDepositHint',
      desc: '',
      args: [],
    );
  }

  /// `اعتبار قابل انتقال (۱۰ ماهه):`
  String get supporterAvailable {
    return Intl.message(
      'اعتبار قابل انتقال (۱۰ ماهه):',
      name: 'supporterAvailable',
      desc: '',
      args: [],
    );
  }

  /// `اعتبار باقیمانده`
  String get supporterRemaining {
    return Intl.message(
      'اعتبار باقیمانده',
      name: 'supporterRemaining',
      desc: '',
      args: [],
    );
  }

  /// `افزودن دستی مقصد`
  String get supporterManual {
    return Intl.message(
      'افزودن دستی مقصد',
      name: 'supporterManual',
      desc: '',
      args: [],
    );
  }

  /// `آپلود فایل CSV`
  String get supporterCsv {
    return Intl.message(
      'آپلود فایل CSV',
      name: 'supporterCsv',
      desc: '',
      args: [],
    );
  }

  /// `دانلود فایل نمونه`
  String get supporterTemplate {
    return Intl.message(
      'دانلود فایل نمونه',
      name: 'supporterTemplate',
      desc: '',
      args: [],
    );
  }

  /// `فایل CSV باید طبق نمونه باشد.`
  String get supporterTemplateHint {
    return Intl.message(
      'فایل CSV باید طبق نمونه باشد.',
      name: 'supporterTemplateHint',
      desc: '',
      args: [],
    );
  }

  /// `افزودن مقصد جدید`
  String get supporterAddNew {
    return Intl.message(
      'افزودن مقصد جدید',
      name: 'supporterAddNew',
      desc: '',
      args: [],
    );
  }

  /// `شماره سپرده مقصد`
  String get supporterAccount {
    return Intl.message(
      'شماره سپرده مقصد',
      name: 'supporterAccount',
      desc: '',
      args: [],
    );
  }

  /// `شماره سپرده را وارد کنید`
  String get supporterAccountHint {
    return Intl.message(
      'شماره سپرده را وارد کنید',
      name: 'supporterAccountHint',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی`
  String get supporterNationalId {
    return Intl.message(
      'کد ملی',
      name: 'supporterNationalId',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی صاحب سپرده را وارد کنید`
  String get supporterNationalIdHint {
    return Intl.message(
      'کد ملی صاحب سپرده را وارد کنید',
      name: 'supporterNationalIdHint',
      desc: '',
      args: [],
    );
  }

  /// `شماره سپرده معتبر نیست.`
  String get supporterAccountInvalid {
    return Intl.message(
      'شماره سپرده معتبر نیست.',
      name: 'supporterAccountInvalid',
      desc: '',
      args: [],
    );
  }

  /// `سپرده مقصد باید با سپرده مبدا متفاوت باشد.`
  String get supporterSelf {
    return Intl.message(
      'سپرده مقصد باید با سپرده مبدا متفاوت باشد.',
      name: 'supporterSelf',
      desc: '',
      args: [],
    );
  }

  /// `این مقصد قبلاً اضافه شده است.`
  String get supporterDuplicate {
    return Intl.message(
      'این مقصد قبلاً اضافه شده است.',
      name: 'supporterDuplicate',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی معتبر نیست.`
  String get supporterNationalIdInvalid {
    return Intl.message(
      'کد ملی معتبر نیست.',
      name: 'supporterNationalIdInvalid',
      desc: '',
      args: [],
    );
  }

  /// `استعلام`
  String get supporterInquire {
    return Intl.message(
      'استعلام',
      name: 'supporterInquire',
      desc: '',
      args: [],
    );
  }

  /// `نام صاحب سپرده`
  String get supporterOwner {
    return Intl.message(
      'نام صاحب سپرده',
      name: 'supporterOwner',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ مشخص`
  String get supporterSpecified {
    return Intl.message(
      'مبلغ مشخص',
      name: 'supporterSpecified',
      desc: '',
      args: [],
    );
  }

  /// `تمام اعتبار`
  String get supporterAll {
    return Intl.message(
      'تمام اعتبار',
      name: 'supporterAll',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ انتقال`
  String get supporterAmount {
    return Intl.message(
      'مبلغ انتقال',
      name: 'supporterAmount',
      desc: '',
      args: [],
    );
  }

  /// `مدت بازپرداخت`
  String get supporterDuration {
    return Intl.message(
      'مدت بازپرداخت',
      name: 'supporterDuration',
      desc: '',
      args: [],
    );
  }

  /// `ماه`
  String get supporterMonths {
    return Intl.message(
      'ماه',
      name: 'supporterMonths',
      desc: '',
      args: [],
    );
  }

  /// `اعتبار ۱۰ ماهه`
  String get supporterTenMonthCredit {
    return Intl.message(
      'اعتبار ۱۰ ماهه',
      name: 'supporterTenMonthCredit',
      desc: '',
      args: [],
    );
  }

  /// `ثبت اولیه`
  String get supporterSave {
    return Intl.message(
      'ثبت اولیه',
      name: 'supporterSave',
      desc: '',
      args: [],
    );
  }

  /// `ذخیره تغییرات`
  String get supporterSaveChanges {
    return Intl.message(
      'ذخیره تغییرات',
      name: 'supporterSaveChanges',
      desc: '',
      args: [],
    );
  }

  /// `انصراف`
  String get supporterCancel {
    return Intl.message(
      'انصراف',
      name: 'supporterCancel',
      desc: '',
      args: [],
    );
  }

  /// `ویرایش مقصد`
  String get supporterEdit {
    return Intl.message(
      'ویرایش مقصد',
      name: 'supporterEdit',
      desc: '',
      args: [],
    );
  }

  /// `حذف مقصد`
  String get supporterDelete {
    return Intl.message(
      'حذف مقصد',
      name: 'supporterDelete',
      desc: '',
      args: [],
    );
  }

  /// `آیا از حذف این مقصد اطمینان دارید؟`
  String get supporterDeleteBody {
    return Intl.message(
      'آیا از حذف این مقصد اطمینان دارید؟',
      name: 'supporterDeleteBody',
      desc: '',
      args: [],
    );
  }

  /// `جزئیات مقصدها`
  String get supporterDetails {
    return Intl.message(
      'جزئیات مقصدها',
      name: 'supporterDetails',
      desc: '',
      args: [],
    );
  }

  /// `مجموع اعتبار انتقالی`
  String get supporterTotal {
    return Intl.message(
      'مجموع اعتبار انتقالی',
      name: 'supporterTotal',
      desc: '',
      args: [],
    );
  }

  /// `برای`
  String get supporterUploadPrompt {
    return Intl.message(
      'برای',
      name: 'supporterUploadPrompt',
      desc: '',
      args: [],
    );
  }

  /// `بارگذاری فایل اینجا`
  String get supporterUploadAction {
    return Intl.message(
      'بارگذاری فایل اینجا',
      name: 'supporterUploadAction',
      desc: '',
      args: [],
    );
  }

  /// `را کلیک کنید.`
  String get supporterUploadSuffix {
    return Intl.message(
      'را کلیک کنید.',
      name: 'supporterUploadSuffix',
      desc: '',
      args: [],
    );
  }

  /// `فرمت فایل: CSV | حداکثر حجم: ۱۰۰ KB`
  String get supporterCsvRequirements {
    return Intl.message(
      'فرمت فایل: CSV | حداکثر حجم: ۱۰۰ KB',
      name: 'supporterCsvRequirements',
      desc: '',
      args: [],
    );
  }

  /// `بررسی لیست`
  String get supporterReviewCsv {
    return Intl.message(
      'بررسی لیست',
      name: 'supporterReviewCsv',
      desc: '',
      args: [],
    );
  }

  /// `امکان ثبت این فایل وجود ندارد.`
  String get supporterCsvLimitTitle {
    return Intl.message(
      'امکان ثبت این فایل وجود ندارد.',
      name: 'supporterCsvLimitTitle',
      desc: '',
      args: [],
    );
  }

  /// `مجموع مبالغ فایل بیشتر از اعتبار قابل انتقال است. مبلغ‌ها را اصلاح و فایل را دوباره بارگذاری کنید یا مقصدها را به صورت دستی وارد کنید.`
  String get supporterCsvLimitBody {
    return Intl.message(
      'مجموع مبالغ فایل بیشتر از اعتبار قابل انتقال است. مبلغ‌ها را اصلاح و فایل را دوباره بارگذاری کنید یا مقصدها را به صورت دستی وارد کنید.',
      name: 'supporterCsvLimitBody',
      desc: '',
      args: [],
    );
  }

  /// `بارگذاری مجدد`
  String get supporterRetryCsv {
    return Intl.message(
      'بارگذاری مجدد',
      name: 'supporterRetryCsv',
      desc: '',
      args: [],
    );
  }

  /// `درخواست انتقال اعتبار شما با موفقیت ثبت شد. برای پیگیری وضعیت، به گزارش درخواست‌ها مراجعه کنید.`
  String get supporterReceipt {
    return Intl.message(
      'درخواست انتقال اعتبار شما با موفقیت ثبت شد. برای پیگیری وضعیت، به گزارش درخواست‌ها مراجعه کنید.',
      name: 'supporterReceipt',
      desc: '',
      args: [],
    );
  }

  /// `نوع انتقال:`
  String get supporterTransferType {
    return Intl.message(
      'نوع انتقال:',
      name: 'supporterTransferType',
      desc: '',
      args: [],
    );
  }

  /// `تعیین مقصدها`
  String get supporterRecipientsStep {
    return Intl.message(
      'تعیین مقصدها',
      name: 'supporterRecipientsStep',
      desc: '',
      args: [],
    );
  }

  /// `بارگذاری فایل گروهی`
  String get supporterCsvTitle {
    return Intl.message(
      'بارگذاری فایل گروهی',
      name: 'supporterCsvTitle',
      desc: '',
      args: [],
    );
  }

  /// `گزارش حمایت‌ها`
  String get supportReportsTitle {
    return Intl.message(
      'گزارش حمایت‌ها',
      name: 'supportReportsTitle',
      desc: '',
      args: [],
    );
  }

  /// `حمایت دیگران از من`
  String get supportReportsReceived {
    return Intl.message(
      'حمایت دیگران از من',
      name: 'supportReportsReceived',
      desc: '',
      args: [],
    );
  }

  /// `حمایت من از دیگران`
  String get supportReportsSent {
    return Intl.message(
      'حمایت من از دیگران',
      name: 'supportReportsSent',
      desc: '',
      args: [],
    );
  }

  /// `در این بخش، فهرست اعتبارهایی که دیگران از ۳ ماه تا ۳ ساعت گذشته به سپرده شما منتقل کرده‌اند نمایش داده می‌شود.`
  String get supportReportsReceivedIntro {
    return Intl.message(
      'در این بخش، فهرست اعتبارهایی که دیگران از ۳ ماه تا ۳ ساعت گذشته به سپرده شما منتقل کرده‌اند نمایش داده می‌شود.',
      name: 'supportReportsReceivedIntro',
      desc: '',
      args: [],
    );
  }

  /// `در این بخش، فهرست اعتبارهایی که از ۳ ماه تا ۳ ساعت گذشته به سپرده دیگران منتقل کرده‌اید نمایش داده می‌شود.`
  String get supportReportsSentIntro {
    return Intl.message(
      'در این بخش، فهرست اعتبارهایی که از ۳ ماه تا ۳ ساعت گذشته به سپرده دیگران منتقل کرده‌اید نمایش داده می‌شود.',
      name: 'supportReportsSentIntro',
      desc: '',
      args: [],
    );
  }

  /// `در ۳ ماه گذشته، هیچ اعتباری از سوی دیگران به سپرده شما منتقل نشده است.`
  String get supportReportsReceivedEmpty {
    return Intl.message(
      'در ۳ ماه گذشته، هیچ اعتباری از سوی دیگران به سپرده شما منتقل نشده است.',
      name: 'supportReportsReceivedEmpty',
      desc: '',
      args: [],
    );
  }

  /// `در ۳ ماه گذشته، هیچ اعتباری به سپرده دیگران منتقل نکرده‌اید.`
  String get supportReportsSentEmpty {
    return Intl.message(
      'در ۳ ماه گذشته، هیچ اعتباری به سپرده دیگران منتقل نکرده‌اید.',
      name: 'supportReportsSentEmpty',
      desc: '',
      args: [],
    );
  }

  /// `سپرده حامی:`
  String get supportReportsSupporterDeposit {
    return Intl.message(
      'سپرده حامی:',
      name: 'supportReportsSupporterDeposit',
      desc: '',
      args: [],
    );
  }

  /// `سپرده گیرنده:`
  String get supportReportsRecipientDeposit {
    return Intl.message(
      'سپرده گیرنده:',
      name: 'supportReportsRecipientDeposit',
      desc: '',
      args: [],
    );
  }

  /// `سپرده شما:`
  String get supportReportsMyDeposit {
    return Intl.message(
      'سپرده شما:',
      name: 'supportReportsMyDeposit',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ و مدت اعتبار:`
  String get supportReportsAmountPeriod {
    return Intl.message(
      'مبلغ و مدت اعتبار:',
      name: 'supportReportsAmountPeriod',
      desc: '',
      args: [],
    );
  }

  /// `ماهه`
  String get supportReportsMonthSuffix {
    return Intl.message(
      'ماهه',
      name: 'supportReportsMonthSuffix',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ انتقال:`
  String get supportReportsDate {
    return Intl.message(
      'تاریخ انتقال:',
      name: 'supportReportsDate',
      desc: '',
      args: [],
    );
  }

  /// `بازگرداندن اعتبار`
  String get supportReportsReturn {
    return Intl.message(
      'بازگرداندن اعتبار',
      name: 'supportReportsReturn',
      desc: '',
      args: [],
    );
  }

  /// `بازگردانده شده`
  String get supportReportsReturned {
    return Intl.message(
      'بازگردانده شده',
      name: 'supportReportsReturned',
      desc: '',
      args: [],
    );
  }

  /// `بازگرداندن اعتبار حمایت`
  String get supportReportsReturnTitle {
    return Intl.message(
      'بازگرداندن اعتبار حمایت',
      name: 'supportReportsReturnTitle',
      desc: '',
      args: [],
    );
  }

  /// `بله، اعتبار بازگردانده شود`
  String get supportReportsConfirmReturn {
    return Intl.message(
      'بله، اعتبار بازگردانده شود',
      name: 'supportReportsConfirmReturn',
      desc: '',
      args: [],
    );
  }

  /// `با تأیید این درخواست، اعتبار {amount} ریال ({months} ماهه) که به سپرده شما ({deposit}) منتقل شده بود، به سپرده حامی («{name}») بازگردانده می‌شود. آیا از بازگرداندن این اعتبار اطمینان دارید؟`
  String supportReportsReturnBody(
      String amount, String months, String deposit, String name) {
    return Intl.message(
      'با تأیید این درخواست، اعتبار $amount ریال ($months ماهه) که به سپرده شما ($deposit) منتقل شده بود، به سپرده حامی («$name») بازگردانده می‌شود. آیا از بازگرداندن این اعتبار اطمینان دارید؟',
      name: 'supportReportsReturnBody',
      desc: '',
      args: [amount, months, deposit, name],
    );
  }

  /// `مدیریت اعتبار سپرده`
  String get depositCreditMenu {
    return Intl.message(
      'مدیریت اعتبار سپرده',
      name: 'depositCreditMenu',
      desc: '',
      args: [],
    );
  }

  /// `گزارش حمایت`
  String get supportReportsMenu {
    return Intl.message(
      'گزارش حمایت',
      name: 'supportReportsMenu',
      desc: '',
      args: [],
    );
  }

  /// `مدیریت کسر اقساط`
  String get debitTitle {
    return Intl.message(
      'مدیریت کسر اقساط',
      name: 'debitTitle',
      desc: '',
      args: [],
    );
  }

  /// `سپرده‌های پشت وام من`
  String get debitMyLoansTab {
    return Intl.message(
      'سپرده‌های پشت وام من',
      name: 'debitMyLoansTab',
      desc: '',
      args: [],
    );
  }

  /// `سپرده‌های من پشت وام دیگری`
  String get debitOthersTab {
    return Intl.message(
      'سپرده‌های من پشت وام دیگری',
      name: 'debitOthersTab',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات سپرده‌های متصل به وام، بر اساس آخرین وضعیت تا روز گذشته نمایش داده می‌شود. تغییرات ثبت‌شده امروز، از فردا در این بخش قابل مشاهده خواهد بود.`
  String get debitOverviewIntro {
    return Intl.message(
      'اطلاعات سپرده‌های متصل به وام، بر اساس آخرین وضعیت تا روز گذشته نمایش داده می‌شود. تغییرات ثبت‌شده امروز، از فردا در این بخش قابل مشاهده خواهد بود.',
      name: 'debitOverviewIntro',
      desc: '',
      args: [],
    );
  }

  /// `مشاهده و ویرایش`
  String get debitViewEdit {
    return Intl.message(
      'مشاهده و ویرایش',
      name: 'debitViewEdit',
      desc: '',
      args: [],
    );
  }

  /// `اقساط باقی‌مانده:`
  String get debitRemainingLabel {
    return Intl.message(
      'اقساط باقی‌مانده:',
      name: 'debitRemainingLabel',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ هر قسط:`
  String get debitInstallmentLabel {
    return Intl.message(
      'مبلغ هر قسط:',
      name: 'debitInstallmentLabel',
      desc: '',
      args: [],
    );
  }

  /// `تعداد سپرده پشت وام:`
  String get debitBackingCount {
    return Intl.message(
      'تعداد سپرده پشت وام:',
      name: 'debitBackingCount',
      desc: '',
      args: [],
    );
  }

  /// `سپرده اول شما:`
  String get debitYourFirstDeposit {
    return Intl.message(
      'سپرده اول شما:',
      name: 'debitYourFirstDeposit',
      desc: '',
      args: [],
    );
  }

  /// `سپرده دوم شما:`
  String get debitYourSecondDeposit {
    return Intl.message(
      'سپرده دوم شما:',
      name: 'debitYourSecondDeposit',
      desc: '',
      args: [],
    );
  }

  /// `شماره پرونده وام:`
  String get debitLoanNumberLabel {
    return Intl.message(
      'شماره پرونده وام:',
      name: 'debitLoanNumberLabel',
      desc: '',
      args: [],
    );
  }

  /// `نام صاحب وام:`
  String get debitBorrowerLabel {
    return Intl.message(
      'نام صاحب وام:',
      name: 'debitBorrowerLabel',
      desc: '',
      args: [],
    );
  }

  /// `سپرده‌های پشت وام`
  String get debitDetailsTitle {
    return Intl.message(
      'سپرده‌های پشت وام',
      name: 'debitDetailsTitle',
      desc: '',
      args: [],
    );
  }

  /// `سپرده‌های پشت وام دیگری`
  String get debitOtherDetailsTitle {
    return Intl.message(
      'سپرده‌های پشت وام دیگری',
      name: 'debitOtherDetailsTitle',
      desc: '',
      args: [],
    );
  }

  /// `ویرایش سپرده‌های پشت وام`
  String get debitEditTitle {
    return Intl.message(
      'ویرایش سپرده‌های پشت وام',
      name: 'debitEditTitle',
      desc: '',
      args: [],
    );
  }

  /// `ویرایش اولویت سپرده‌ها`
  String get debitEditOthersTitle {
    return Intl.message(
      'ویرایش اولویت سپرده‌ها',
      name: 'debitEditOthersTitle',
      desc: '',
      args: [],
    );
  }

  /// `تغییر اولویت سپرده‌ها برای هر پرونده وام، تنها یکبار در روز امکان‌پذیر است.\nبرای جابه‌جایی اولویت، دستگیره (≡) در سمت راست هر کارت را نگه دارید و به بالا یا پایین بکشید.`
  String get debitOwnEditIntro {
    return Intl.message(
      'تغییر اولویت سپرده‌ها برای هر پرونده وام، تنها یکبار در روز امکان‌پذیر است.\nبرای جابه‌جایی اولویت، دستگیره (≡) در سمت راست هر کارت را نگه دارید و به بالا یا پایین بکشید.',
      name: 'debitOwnEditIntro',
      desc: '',
      args: [],
    );
  }

  /// `تغییر اولویت سپرده‌ها برای هر پرونده وام، تنها یکبار در روز امکان‌پذیر است.\nبرای تغییر جایگاه، دستگیره (≡) کنار سپرده‌های خود را نگه دارید و به جایگاه‌های مجاز (قبل یا بعد از سپرده‌های صاحب وام) بکشید.`
  String get debitOtherEditIntro {
    return Intl.message(
      'تغییر اولویت سپرده‌ها برای هر پرونده وام، تنها یکبار در روز امکان‌پذیر است.\nبرای تغییر جایگاه، دستگیره (≡) کنار سپرده‌های خود را نگه دارید و به جایگاه‌های مجاز (قبل یا بعد از سپرده‌های صاحب وام) بکشید.',
      name: 'debitOtherEditIntro',
      desc: '',
      args: [],
    );
  }

  /// `سپرده شما`
  String get debitYourDeposit {
    return Intl.message(
      'سپرده شما',
      name: 'debitYourDeposit',
      desc: '',
      args: [],
    );
  }

  /// `صاحب وام`
  String get debitBorrowerBadge {
    return Intl.message(
      'صاحب وام',
      name: 'debitBorrowerBadge',
      desc: '',
      args: [],
    );
  }

  /// `شماره سپرده:`
  String get debitDepositNumber {
    return Intl.message(
      'شماره سپرده:',
      name: 'debitDepositNumber',
      desc: '',
      args: [],
    );
  }

  /// `سپرده اول:`
  String get debitFirstDeposit {
    return Intl.message(
      'سپرده اول:',
      name: 'debitFirstDeposit',
      desc: '',
      args: [],
    );
  }

  /// `سپرده دوم:`
  String get debitSecondDeposit {
    return Intl.message(
      'سپرده دوم:',
      name: 'debitSecondDeposit',
      desc: '',
      args: [],
    );
  }

  /// `سپرده جاری`
  String get debitCurrentDeposit {
    return Intl.message(
      'سپرده جاری',
      name: 'debitCurrentDeposit',
      desc: '',
      args: [],
    );
  }

  /// `سپرده قرض‌الحسنه`
  String get debitInterestFreeDeposit {
    return Intl.message(
      'سپرده قرض‌الحسنه',
      name: 'debitInterestFreeDeposit',
      desc: '',
      args: [],
    );
  }

  /// `ویرایش اولویت سپرده‌ها`
  String get debitEditPriority {
    return Intl.message(
      'ویرایش اولویت سپرده‌ها',
      name: 'debitEditPriority',
      desc: '',
      args: [],
    );
  }

  /// `تأیید و ثبت تغییرات`
  String get debitSubmitChanges {
    return Intl.message(
      'تأیید و ثبت تغییرات',
      name: 'debitSubmitChanges',
      desc: '',
      args: [],
    );
  }

  /// `حذف موقت از لیست`
  String get debitDeleteTitle {
    return Intl.message(
      'حذف موقت از لیست',
      name: 'debitDeleteTitle',
      desc: '',
      args: [],
    );
  }

  /// `حذف از لیست`
  String get debitDeleteConfirm {
    return Intl.message(
      'حذف از لیست',
      name: 'debitDeleteConfirm',
      desc: '',
      args: [],
    );
  }

  /// `آیا از حذف سپرده شماره {numbers} به نام «{name}» اطمینان دارید؟ این تغییر پس از تأیید نهایی اعمال خواهد شد.`
  String debitDeleteOtherBody(String numbers, String name) {
    return Intl.message(
      'آیا از حذف سپرده شماره $numbers به نام «$name» اطمینان دارید؟ این تغییر پس از تأیید نهایی اعمال خواهد شد.',
      name: 'debitDeleteOtherBody',
      desc: '',
      args: [numbers, name],
    );
  }

  /// `آیا از حذف سپرده خود با شماره {numbers} اطمینان دارید؟ این تغییر پس از تأیید نهایی اعمال خواهد شد.`
  String debitDeleteMineBody(String numbers) {
    return Intl.message(
      'آیا از حذف سپرده خود با شماره $numbers اطمینان دارید؟ این تغییر پس از تأیید نهایی اعمال خواهد شد.',
      name: 'debitDeleteMineBody',
      desc: '',
      args: [numbers],
    );
  }

  /// `در انتظار حذف`
  String get debitPendingRemoval {
    return Intl.message(
      'در انتظار حذف',
      name: 'debitPendingRemoval',
      desc: '',
      args: [],
    );
  }

  /// `درخواست ویرایش سپرده‌های این وام ثبت شده است و تغییرات از فردا اعمال خواهد شد. (امکان ثبت تغییر جدید تنها یکبار در روز وجود دارد.)`
  String get debitPendingNotice {
    return Intl.message(
      'درخواست ویرایش سپرده‌های این وام ثبت شده است و تغییرات از فردا اعمال خواهد شد. (امکان ثبت تغییر جدید تنها یکبار در روز وجود دارد.)',
      name: 'debitPendingNotice',
      desc: '',
      args: [],
    );
  }

  /// `امروز برای این وام تغییر اولویت ثبت شده است. ثبت تغییر جدید از روز بعد امکان‌پذیر است.`
  String get debitDailyLimit {
    return Intl.message(
      'امروز برای این وام تغییر اولویت ثبت شده است. ثبت تغییر جدید از روز بعد امکان‌پذیر است.',
      name: 'debitDailyLimit',
      desc: '',
      args: [],
    );
  }

  /// `سپرده خود را فقط قبل یا بعد از سپرده‌های صاحب وام قرار دهید.`
  String get debitInvalidPosition {
    return Intl.message(
      'سپرده خود را فقط قبل یا بعد از سپرده‌های صاحب وام قرار دهید.',
      name: 'debitInvalidPosition',
      desc: '',
      args: [],
    );
  }

  /// `جابه‌جایی اولویت سپرده`
  String get debitDragHandle {
    return Intl.message(
      'جابه‌جایی اولویت سپرده',
      name: 'debitDragHandle',
      desc: '',
      args: [],
    );
  }

  /// `افزودن سپرده به پشت وام`
  String get debitAddAction {
    return Intl.message(
      'افزودن سپرده به پشت وام',
      name: 'debitAddAction',
      desc: '',
      args: [],
    );
  }

  /// `افزودن سپرده به پشت وام`
  String get debitAddTitle {
    return Intl.message(
      'افزودن سپرده به پشت وام',
      name: 'debitAddTitle',
      desc: '',
      args: [],
    );
  }

  /// `برای افزودن سپرده به پشت وام، شماره پرونده وام و کد ملی صاحب وام را استعلام بگیرید و سپس سپرده یا سپرده‌های مدنظر خود را انتخاب کنید. تغییرات ثبت‌شده از فردا اعمال خواهد شد.`
  String get debitAddIntro {
    return Intl.message(
      'برای افزودن سپرده به پشت وام، شماره پرونده وام و کد ملی صاحب وام را استعلام بگیرید و سپس سپرده یا سپرده‌های مدنظر خود را انتخاب کنید. تغییرات ثبت‌شده از فردا اعمال خواهد شد.',
      name: 'debitAddIntro',
      desc: '',
      args: [],
    );
  }

  /// `شماره پرونده وام*`
  String get debitLoanNumberRequired {
    return Intl.message(
      'شماره پرونده وام*',
      name: 'debitLoanNumberRequired',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی صاحب وام*`
  String get debitNationalIdRequired {
    return Intl.message(
      'کد ملی صاحب وام*',
      name: 'debitNationalIdRequired',
      desc: '',
      args: [],
    );
  }

  /// `شماره پرونده وام را وارد کنید`
  String get debitLoanNumberHint {
    return Intl.message(
      'شماره پرونده وام را وارد کنید',
      name: 'debitLoanNumberHint',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی صاحب وام را وارد کنید`
  String get debitNationalIdHint {
    return Intl.message(
      'کد ملی صاحب وام را وارد کنید',
      name: 'debitNationalIdHint',
      desc: '',
      args: [],
    );
  }

  /// `شماره پرونده وام معتبر نیست.`
  String get debitLoanNumberInvalid {
    return Intl.message(
      'شماره پرونده وام معتبر نیست.',
      name: 'debitLoanNumberInvalid',
      desc: '',
      args: [],
    );
  }

  /// `پاک کردن شماره پرونده وام`
  String get debitClearLoanNumber {
    return Intl.message(
      'پاک کردن شماره پرونده وام',
      name: 'debitClearLoanNumber',
      desc: '',
      args: [],
    );
  }

  /// `پاک کردن کد ملی صاحب وام`
  String get debitClearNationalId {
    return Intl.message(
      'پاک کردن کد ملی صاحب وام',
      name: 'debitClearNationalId',
      desc: '',
      args: [],
    );
  }

  /// `استعلام اطلاعات`
  String get debitInquire {
    return Intl.message(
      'استعلام اطلاعات',
      name: 'debitInquire',
      desc: '',
      args: [],
    );
  }

  /// `سپرده با اولویت اول*`
  String get debitFirstPriorityRequired {
    return Intl.message(
      'سپرده با اولویت اول*',
      name: 'debitFirstPriorityRequired',
      desc: '',
      args: [],
    );
  }

  /// `سپرده با اولویت اول خود را انتخاب کنید`
  String get debitFirstPriorityHint {
    return Intl.message(
      'سپرده با اولویت اول خود را انتخاب کنید',
      name: 'debitFirstPriorityHint',
      desc: '',
      args: [],
    );
  }

  /// `سپرده با اولویت دوم`
  String get debitSecondPriority {
    return Intl.message(
      'سپرده با اولویت دوم',
      name: 'debitSecondPriority',
      desc: '',
      args: [],
    );
  }

  /// `سپرده با اولویت دوم خود را انتخاب کنید`
  String get debitSecondPriorityHint {
    return Intl.message(
      'سپرده با اولویت دوم خود را انتخاب کنید',
      name: 'debitSecondPriorityHint',
      desc: '',
      args: [],
    );
  }

  /// `بدون سپرده دوم`
  String get debitNoSecondPriority {
    return Intl.message(
      'بدون سپرده دوم',
      name: 'debitNoSecondPriority',
      desc: '',
      args: [],
    );
  }

  /// `سپردهٔ قابل افزودن برای این وام وجود ندارد.`
  String get debitNoEligibleDeposits {
    return Intl.message(
      'سپردهٔ قابل افزودن برای این وام وجود ندارد.',
      name: 'debitNoEligibleDeposits',
      desc: '',
      args: [],
    );
  }

  /// `وامی برای نمایش وجود ندارد.`
  String get debitEmpty {
    return Intl.message(
      'وامی برای نمایش وجود ندارد.',
      name: 'debitEmpty',
      desc: '',
      args: [],
    );
  }

  /// `تغییرات سپرده‌های پشت وام ثبت شد و از فردا اعمال خواهد شد. وضعیت این درخواست را می‌توانید در بخش «گزارش درخواست‌های من» دنبال کنید.`
  String get debitOwnReceipt {
    return Intl.message(
      'تغییرات سپرده‌های پشت وام ثبت شد و از فردا اعمال خواهد شد. وضعیت این درخواست را می‌توانید در بخش «گزارش درخواست‌های من» دنبال کنید.',
      name: 'debitOwnReceipt',
      desc: '',
      args: [],
    );
  }

  /// `تغییرات سپرده‌های شما پشت وام {loan} به نام «{name}» ثبت شد و از فردا اعمال خواهد شد. وضعیت این درخواست را می‌توانید در بخش «گزارش درخواست‌های من» دنبال کنید.`
  String debitOtherReceipt(String loan, String name) {
    return Intl.message(
      'تغییرات سپرده‌های شما پشت وام $loan به نام «$name» ثبت شد و از فردا اعمال خواهد شد. وضعیت این درخواست را می‌توانید در بخش «گزارش درخواست‌های من» دنبال کنید.',
      name: 'debitOtherReceipt',
      desc: '',
      args: [loan, name],
    );
  }

  /// `سپرده‌های شما پشت وام {loan} به نام «{name}» از فردا اعمال خواهد شد. وضعیت این درخواست را می‌توانید در بخش «گزارش درخواست‌های من» دنبال کنید.`
  String debitAddReceipt(String loan, String name) {
    return Intl.message(
      'سپرده‌های شما پشت وام $loan به نام «$name» از فردا اعمال خواهد شد. وضعیت این درخواست را می‌توانید در بخش «گزارش درخواست‌های من» دنبال کنید.',
      name: 'debitAddReceipt',
      desc: '',
      args: [loan, name],
    );
  }

  /// `حمایت مستمر`
  String get continuousTitle {
    return Intl.message(
      'حمایت مستمر',
      name: 'continuousTitle',
      desc: '',
      args: [],
    );
  }

  /// `گزارش حمایت مستمر`
  String get continuousReportsTitle {
    return Intl.message(
      'گزارش حمایت مستمر',
      name: 'continuousReportsTitle',
      desc: '',
      args: [],
    );
  }

  /// `جزئیات حمایت مستمر`
  String get continuousDetailsTitle {
    return Intl.message(
      'جزئیات حمایت مستمر',
      name: 'continuousDetailsTitle',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب مبدا و مقصد`
  String get continuousIdentityStep {
    return Intl.message(
      'انتخاب مبدا و مقصد',
      name: 'continuousIdentityStep',
      desc: '',
      args: [],
    );
  }

  /// `تنظیم جزئیات حمایت`
  String get continuousScheduleStep {
    return Intl.message(
      'تنظیم جزئیات حمایت',
      name: 'continuousScheduleStep',
      desc: '',
      args: [],
    );
  }

  /// `تایید و ثبت`
  String get continuousReviewStep {
    return Intl.message(
      'تایید و ثبت',
      name: 'continuousReviewStep',
      desc: '',
      args: [],
    );
  }

  /// `بعدی: تنظیم جزئیات حمایت`
  String get continuousNextSchedule {
    return Intl.message(
      'بعدی: تنظیم جزئیات حمایت',
      name: 'continuousNextSchedule',
      desc: '',
      args: [],
    );
  }

  /// `بعدی: تایید و ثبت`
  String get continuousNextReview {
    return Intl.message(
      'بعدی: تایید و ثبت',
      name: 'continuousNextReview',
      desc: '',
      args: [],
    );
  }

  /// `برای شروع حمایت مستمر، ابتدا سپرده مبدا خود را انتخاب کنید.`
  String get continuousIdentityIntro {
    return Intl.message(
      'برای شروع حمایت مستمر، ابتدا سپرده مبدا خود را انتخاب کنید.',
      name: 'continuousIdentityIntro',
      desc: '',
      args: [],
    );
  }

  /// `سپرده حامی*`
  String get continuousSource {
    return Intl.message(
      'سپرده حامی*',
      name: 'continuousSource',
      desc: '',
      args: [],
    );
  }

  /// `سپرده خود را انتخاب کنید`
  String get continuousSourceHint {
    return Intl.message(
      'سپرده خود را انتخاب کنید',
      name: 'continuousSourceHint',
      desc: '',
      args: [],
    );
  }

  /// `مشخصات دریافت‌کننده حمایت را وارد کنید.`
  String get continuousRecipientIntro {
    return Intl.message(
      'مشخصات دریافت‌کننده حمایت را وارد کنید.',
      name: 'continuousRecipientIntro',
      desc: '',
      args: [],
    );
  }

  /// `نوع دریافت کننده حمایت*`
  String get continuousRecipientKind {
    return Intl.message(
      'نوع دریافت کننده حمایت*',
      name: 'continuousRecipientKind',
      desc: '',
      args: [],
    );
  }

  /// `سپرده عادی: سپرده دیگران`
  String get continuousOrdinary {
    return Intl.message(
      'سپرده عادی: سپرده دیگران',
      name: 'continuousOrdinary',
      desc: '',
      args: [],
    );
  }

  /// `سپرده خاص: حامیان فرهنگ قرض الحسنه`
  String get continuousOrganization {
    return Intl.message(
      'سپرده خاص: حامیان فرهنگ قرض الحسنه',
      name: 'continuousOrganization',
      desc: '',
      args: [],
    );
  }

  /// `شماره سپرده دریافت‌کننده*`
  String get continuousRecipientDeposit {
    return Intl.message(
      'شماره سپرده دریافت‌کننده*',
      name: 'continuousRecipientDeposit',
      desc: '',
      args: [],
    );
  }

  /// `شماره سپرده دریافت‌کننده را وارد کنید`
  String get continuousRecipientDepositHint {
    return Intl.message(
      'شماره سپرده دریافت‌کننده را وارد کنید',
      name: 'continuousRecipientDepositHint',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی دریافت‌کننده حمایت*`
  String get continuousNationalId {
    return Intl.message(
      'کد ملی دریافت‌کننده حمایت*',
      name: 'continuousNationalId',
      desc: '',
      args: [],
    );
  }

  /// `کد ملی گیرنده را وارد کنید`
  String get continuousNationalIdHint {
    return Intl.message(
      'کد ملی گیرنده را وارد کنید',
      name: 'continuousNationalIdHint',
      desc: '',
      args: [],
    );
  }

  /// `سازمان حمایت شونده*`
  String get continuousOrganizationLabel {
    return Intl.message(
      'سازمان حمایت شونده*',
      name: 'continuousOrganizationLabel',
      desc: '',
      args: [],
    );
  }

  /// `سازمان حمایت شونده را انتخاب کنید`
  String get continuousOrganizationHint {
    return Intl.message(
      'سازمان حمایت شونده را انتخاب کنید',
      name: 'continuousOrganizationHint',
      desc: '',
      args: [],
    );
  }

  /// `دریافت کننده حمایت:`
  String get continuousRecipientName {
    return Intl.message(
      'دریافت کننده حمایت:',
      name: 'continuousRecipientName',
      desc: '',
      args: [],
    );
  }

  /// `نوع انتقال*`
  String get continuousTransferType {
    return Intl.message(
      'نوع انتقال*',
      name: 'continuousTransferType',
      desc: '',
      args: [],
    );
  }

  /// `همه اعتبار`
  String get continuousAll {
    return Intl.message(
      'همه اعتبار',
      name: 'continuousAll',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ اعتبار انتقالی*`
  String get continuousAmount {
    return Intl.message(
      'مبلغ اعتبار انتقالی*',
      name: 'continuousAmount',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ اعتبار را وارد کنید.`
  String get continuousAmountHint {
    return Intl.message(
      'مبلغ اعتبار را وارد کنید.',
      name: 'continuousAmountHint',
      desc: '',
      args: [],
    );
  }

  /// `مدت بازپرداخت*`
  String get continuousMonths {
    return Intl.message(
      'مدت بازپرداخت*',
      name: 'continuousMonths',
      desc: '',
      args: [],
    );
  }

  /// `مدت بازپرداخت را وارد کنید`
  String get continuousMonthsHint {
    return Intl.message(
      'مدت بازپرداخت را وارد کنید',
      name: 'continuousMonthsHint',
      desc: '',
      args: [],
    );
  }

  /// `دوره انتقال*`
  String get continuousInterval {
    return Intl.message(
      'دوره انتقال*',
      name: 'continuousInterval',
      desc: '',
      args: [],
    );
  }

  /// `هر`
  String get continuousEvery {
    return Intl.message(
      'هر',
      name: 'continuousEvery',
      desc: '',
      args: [],
    );
  }

  /// `روز یک‌بار`
  String get continuousDays {
    return Intl.message(
      'روز یک‌بار',
      name: 'continuousDays',
      desc: '',
      args: [],
    );
  }

  /// `تعداد دفعات حمایت*`
  String get continuousCount {
    return Intl.message(
      'تعداد دفعات حمایت*',
      name: 'continuousCount',
      desc: '',
      args: [],
    );
  }

  /// `تعداد دفعات تکرار را وارد کنید.`
  String get continuousCountHint {
    return Intl.message(
      'تعداد دفعات تکرار را وارد کنید.',
      name: 'continuousCountHint',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ شروع*`
  String get continuousStartDate {
    return Intl.message(
      'تاریخ شروع*',
      name: 'continuousStartDate',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ شروع حمایت را انتخاب کنید.`
  String get continuousDateHint {
    return Intl.message(
      'تاریخ شروع حمایت را انتخاب کنید.',
      name: 'continuousDateHint',
      desc: '',
      args: [],
    );
  }

  /// `ساعت انتقال*`
  String get continuousTime {
    return Intl.message(
      'ساعت انتقال*',
      name: 'continuousTime',
      desc: '',
      args: [],
    );
  }

  /// `ساعت انتقال حمایت را انتخاب کنید`
  String get continuousTimeHint {
    return Intl.message(
      'ساعت انتقال حمایت را انتخاب کنید',
      name: 'continuousTimeHint',
      desc: '',
      args: [],
    );
  }

  /// `نیمه‌شب (۰۰:۰۰)`
  String get continuousMidnight {
    return Intl.message(
      'نیمه‌شب (۰۰:۰۰)',
      name: 'continuousMidnight',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ پایان حمایت:`
  String get continuousEndDate {
    return Intl.message(
      'تاریخ پایان حمایت:',
      name: 'continuousEndDate',
      desc: '',
      args: [],
    );
  }

  /// `مقدار واردشده در محدوده مجاز نیست.`
  String get continuousNumberInvalid {
    return Intl.message(
      'مقدار واردشده در محدوده مجاز نیست.',
      name: 'continuousNumberInvalid',
      desc: '',
      args: [],
    );
  }

  /// `زمان شروع حمایت باید در آینده باشد.`
  String get continuousFutureRequired {
    return Intl.message(
      'زمان شروع حمایت باید در آینده باشد.',
      name: 'continuousFutureRequired',
      desc: '',
      args: [],
    );
  }

  /// `ساعت معتبر با قالب HH:MM وارد کنید.`
  String get continuousTimeInvalid {
    return Intl.message(
      'ساعت معتبر با قالب HH:MM وارد کنید.',
      name: 'continuousTimeInvalid',
      desc: '',
      args: [],
    );
  }

  /// `تایید`
  String get continuousApply {
    return Intl.message(
      'تایید',
      name: 'continuousApply',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات ثبت‌شده را بررسی کرده و در صورت تایید، درخواست حمایت مستمر را نهایی کنید.`
  String get continuousReviewIntro {
    return Intl.message(
      'اطلاعات ثبت‌شده را بررسی کرده و در صورت تایید، درخواست حمایت مستمر را نهایی کنید.',
      name: 'continuousReviewIntro',
      desc: '',
      args: [],
    );
  }

  /// `سپرده حامی`
  String get continuousReviewSource {
    return Intl.message(
      'سپرده حامی',
      name: 'continuousReviewSource',
      desc: '',
      args: [],
    );
  }

  /// `سپرده دریافت کننده حمایت`
  String get continuousReviewRecipient {
    return Intl.message(
      'سپرده دریافت کننده حمایت',
      name: 'continuousReviewRecipient',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ اعتبار انتقالی`
  String get continuousReviewAmount {
    return Intl.message(
      'مبلغ اعتبار انتقالی',
      name: 'continuousReviewAmount',
      desc: '',
      args: [],
    );
  }

  /// `مدت بازپرداخت`
  String get continuousReviewMonths {
    return Intl.message(
      'مدت بازپرداخت',
      name: 'continuousReviewMonths',
      desc: '',
      args: [],
    );
  }

  /// `دوره انتقال`
  String get continuousReviewInterval {
    return Intl.message(
      'دوره انتقال',
      name: 'continuousReviewInterval',
      desc: '',
      args: [],
    );
  }

  /// `تعداد دفعات حمایت`
  String get continuousReviewCount {
    return Intl.message(
      'تعداد دفعات حمایت',
      name: 'continuousReviewCount',
      desc: '',
      args: [],
    );
  }

  /// `زمان شروع حمایت`
  String get continuousReviewStart {
    return Intl.message(
      'زمان شروع حمایت',
      name: 'continuousReviewStart',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ پایان حمایت`
  String get continuousReviewEnd {
    return Intl.message(
      'تاریخ پایان حمایت',
      name: 'continuousReviewEnd',
      desc: '',
      args: [],
    );
  }

  /// `بار`
  String get continuousTimes {
    return Intl.message(
      'بار',
      name: 'continuousTimes',
      desc: '',
      args: [],
    );
  }

  /// `مایل هستم در هر نوبت انتقال اعتبار، پیامک اطلاع‌رسانی برای من و دریافت‌کننده حمایت ارسال شود.`
  String get continuousSms {
    return Intl.message(
      'مایل هستم در هر نوبت انتقال اعتبار، پیامک اطلاع‌رسانی برای من و دریافت‌کننده حمایت ارسال شود.',
      name: 'continuousSms',
      desc: '',
      args: [],
    );
  }

  /// `اگر توضیحی در مورد این درخواست دارید، بنویسید...`
  String get continuousDescriptionHint {
    return Intl.message(
      'اگر توضیحی در مورد این درخواست دارید، بنویسید...',
      name: 'continuousDescriptionHint',
      desc: '',
      args: [],
    );
  }

  /// `درخواست حمایت مستمر شما ثبت شد. وضعیت این درخواست را می‌توانید در بخش «گزارش درخواست‌های من» دنبال کنید.`
  String get continuousReceipt {
    return Intl.message(
      'درخواست حمایت مستمر شما ثبت شد. وضعیت این درخواست را می‌توانید در بخش «گزارش درخواست‌های من» دنبال کنید.',
      name: 'continuousReceipt',
      desc: '',
      args: [],
    );
  }

  /// `در این بخش، فهرست طرح‌های حمایت مستمر ثبت‌شده و وضعیت سررسیدهای آن‌ها را مشاهده و مدیریت کنید.`
  String get continuousReportsIntro {
    return Intl.message(
      'در این بخش، فهرست طرح‌های حمایت مستمر ثبت‌شده و وضعیت سررسیدهای آن‌ها را مشاهده و مدیریت کنید.',
      name: 'continuousReportsIntro',
      desc: '',
      args: [],
    );
  }

  /// `در ۳ ماه گذشته، هیچ حمایت مستمری ثبت نکرده‌اید.`
  String get continuousReportsEmpty {
    return Intl.message(
      'در ۳ ماه گذشته، هیچ حمایت مستمری ثبت نکرده‌اید.',
      name: 'continuousReportsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `سپرده شما:`
  String get continuousMyDeposit {
    return Intl.message(
      'سپرده شما:',
      name: 'continuousMyDeposit',
      desc: '',
      args: [],
    );
  }

  /// `سپرده دریافت‌کننده:`
  String get continuousRecipientDepositLabel {
    return Intl.message(
      'سپرده دریافت‌کننده:',
      name: 'continuousRecipientDepositLabel',
      desc: '',
      args: [],
    );
  }

  /// `دریافت‌کننده:`
  String get continuousRecipientLabel {
    return Intl.message(
      'دریافت‌کننده:',
      name: 'continuousRecipientLabel',
      desc: '',
      args: [],
    );
  }

  /// `مبلغ و مدت اعتبار:`
  String get continuousCreditPeriod {
    return Intl.message(
      'مبلغ و مدت اعتبار:',
      name: 'continuousCreditPeriod',
      desc: '',
      args: [],
    );
  }

  /// `دوره انتقال:`
  String get continuousPeriodLabel {
    return Intl.message(
      'دوره انتقال:',
      name: 'continuousPeriodLabel',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ شروع:`
  String get continuousStartLabel {
    return Intl.message(
      'تاریخ شروع:',
      name: 'continuousStartLabel',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ پایان:`
  String get continuousEndLabel {
    return Intl.message(
      'تاریخ پایان:',
      name: 'continuousEndLabel',
      desc: '',
      args: [],
    );
  }

  /// `تعداد دفعات حمایت:`
  String get continuousCountLabel {
    return Intl.message(
      'تعداد دفعات حمایت:',
      name: 'continuousCountLabel',
      desc: '',
      args: [],
    );
  }

  /// `نام دریافت‌کننده:`
  String get continuousRecipientNameLabel {
    return Intl.message(
      'نام دریافت‌کننده:',
      name: 'continuousRecipientNameLabel',
      desc: '',
      args: [],
    );
  }

  /// `لغو حمایت`
  String get continuousCancelOne {
    return Intl.message(
      'لغو حمایت',
      name: 'continuousCancelOne',
      desc: '',
      args: [],
    );
  }

  /// `بله، لغو شود`
  String get continuousCancelOneConfirm {
    return Intl.message(
      'بله، لغو شود',
      name: 'continuousCancelOneConfirm',
      desc: '',
      args: [],
    );
  }

  /// `لغو کل حمایت`
  String get continuousCancelPlan {
    return Intl.message(
      'لغو کل حمایت',
      name: 'continuousCancelPlan',
      desc: '',
      args: [],
    );
  }

  /// `لغو کل حمایت مستمر`
  String get continuousCancelPlanTitle {
    return Intl.message(
      'لغو کل حمایت مستمر',
      name: 'continuousCancelPlanTitle',
      desc: '',
      args: [],
    );
  }

  /// `بله، کامل لغو شود`
  String get continuousCancelPlanConfirm {
    return Intl.message(
      'بله، کامل لغو شود',
      name: 'continuousCancelPlanConfirm',
      desc: '',
      args: [],
    );
  }

  /// `در انتظار`
  String get continuousWaiting {
    return Intl.message(
      'در انتظار',
      name: 'continuousWaiting',
      desc: '',
      args: [],
    );
  }

  /// `ثبت خودکار`
  String get continuousTransferred {
    return Intl.message(
      'ثبت خودکار',
      name: 'continuousTransferred',
      desc: '',
      args: [],
    );
  }

  /// `لغو شده`
  String get continuousCancelled {
    return Intl.message(
      'لغو شده',
      name: 'continuousCancelled',
      desc: '',
      args: [],
    );
  }

  /// `وضعیت:`
  String get continuousStatusLabel {
    return Intl.message(
      'وضعیت:',
      name: 'continuousStatusLabel',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ انتقال:`
  String get continuousTransferredAt {
    return Intl.message(
      'تاریخ انتقال:',
      name: 'continuousTransferredAt',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ لغو:`
  String get continuousCancelledAt {
    return Intl.message(
      'تاریخ لغو:',
      name: 'continuousCancelledAt',
      desc: '',
      args: [],
    );
  }

  /// `با تایید این درخواست، نوبت انتقال {credit} در تاریخ {date} از سپرده شما ({source}) به سپرده «{recipient}» لغو می‌شود. آیا از لغو این نوبت اطمینان دارید؟`
  String continuousCancelOneBody(
      String credit, String date, String source, String recipient) {
    return Intl.message(
      'با تایید این درخواست، نوبت انتقال $credit در تاریخ $date از سپرده شما ($source) به سپرده «$recipient» لغو می‌شود. آیا از لغو این نوبت اطمینان دارید؟',
      name: 'continuousCancelOneBody',
      desc: '',
      args: [credit, date, source, recipient],
    );
  }

  /// `با تایید این درخواست، طرح حمایت مستمر از سپرده شما ({source}) به سپرده «{recipient}» متوقف شده و تمام سررسیدهای آینده آن لغو می‌شود. آیا از لغو کامل این حمایت اطمینان دارید؟`
  String continuousCancelPlanBody(String source, String recipient) {
    return Intl.message(
      'با تایید این درخواست، طرح حمایت مستمر از سپرده شما ($source) به سپرده «$recipient» متوقف شده و تمام سررسیدهای آینده آن لغو می‌شود. آیا از لغو کامل این حمایت اطمینان دارید؟',
      name: 'continuousCancelPlanBody',
      desc: '',
      args: [source, recipient],
    );
  }

  /// `اعتبار {amount} ریال ({months} ماهه)`
  String continuousCreditDescription(String amount, String months) {
    return Intl.message(
      'اعتبار $amount ریال ($months ماهه)',
      name: 'continuousCreditDescription',
      desc: '',
      args: [amount, months],
    );
  }

  /// `پاک کردن شماره سپرده`
  String get continuousClearDeposit {
    return Intl.message(
      'پاک کردن شماره سپرده',
      name: 'continuousClearDeposit',
      desc: '',
      args: [],
    );
  }

  /// `مقدار واردشده معتبر نیست.`
  String get invoiceInvalidField {
    return Intl.message(
      'مقدار واردشده معتبر نیست.',
      name: 'invoiceInvalidField',
      desc: '',
      args: [],
    );
  }

  /// `درخواست باز دیگری برای صورتحساب دارید؛ ابتدا وضعیت آن را پیگیری کنید.`
  String get invoiceOpenRequest {
    return Intl.message(
      'درخواست باز دیگری برای صورتحساب دارید؛ ابتدا وضعیت آن را پیگیری کنید.',
      name: 'invoiceOpenRequest',
      desc: '',
      args: [],
    );
  }

  /// `برای ثبت درخواست دوباره وارد حساب کاربری شوید.`
  String get invoiceAuthenticationRequired {
    return Intl.message(
      'برای ثبت درخواست دوباره وارد حساب کاربری شوید.',
      name: 'invoiceAuthenticationRequired',
      desc: '',
      args: [],
    );
  }

  /// `پاسخ معتبر ثبت درخواست دریافت نشد؛ وضعیت درخواست را پیش از ارسال مجدد بررسی کنید.`
  String get invoiceInvalidResponse {
    return Intl.message(
      'پاسخ معتبر ثبت درخواست دریافت نشد؛ وضعیت درخواست را پیش از ارسال مجدد بررسی کنید.',
      name: 'invoiceInvalidResponse',
      desc: '',
      args: [],
    );
  }

  /// `درخواست صورتحساب توسط بانک پذیرفته نشد.`
  String get invoiceRejected {
    return Intl.message(
      'درخواست صورتحساب توسط بانک پذیرفته نشد.',
      name: 'invoiceRejected',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب تاریخ`
  String get calendarSingleTitle {
    return Intl.message(
      'انتخاب تاریخ',
      name: 'calendarSingleTitle',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب بازه زمانی`
  String get calendarRangeTitle {
    return Intl.message(
      'انتخاب بازه زمانی',
      name: 'calendarRangeTitle',
      desc: '',
      args: [],
    );
  }

  /// `تاریخ مورد نظر را انتخاب کنید`
  String get calendarDescription {
    return Intl.message(
      'تاریخ مورد نظر را انتخاب کنید',
      name: 'calendarDescription',
      desc: '',
      args: [],
    );
  }

  /// `امروز`
  String get calendarToday {
    return Intl.message(
      'امروز',
      name: 'calendarToday',
      desc: '',
      args: [],
    );
  }

  /// `پاک کردن`
  String get calendarClear {
    return Intl.message(
      'پاک کردن',
      name: 'calendarClear',
      desc: '',
      args: [],
    );
  }

  /// `ثبت`
  String get calendarConfirm {
    return Intl.message(
      'ثبت',
      name: 'calendarConfirm',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب`
  String get calendarSelect {
    return Intl.message(
      'انتخاب',
      name: 'calendarSelect',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب ماه`
  String get calendarMonth {
    return Intl.message(
      'انتخاب ماه',
      name: 'calendarMonth',
      desc: '',
      args: [],
    );
  }

  /// `انتخاب سال`
  String get calendarYear {
    return Intl.message(
      'انتخاب سال',
      name: 'calendarYear',
      desc: '',
      args: [],
    );
  }

  /// `قبلی`
  String get calendarPrevious {
    return Intl.message(
      'قبلی',
      name: 'calendarPrevious',
      desc: '',
      args: [],
    );
  }

  /// `بعدی`
  String get calendarNext {
    return Intl.message(
      'بعدی',
      name: 'calendarNext',
      desc: '',
      args: [],
    );
  }

  /// `فروردین`
  String get calendarFarvardin {
    return Intl.message(
      'فروردین',
      name: 'calendarFarvardin',
      desc: '',
      args: [],
    );
  }

  /// `اردیبهشت`
  String get calendarOrdibehesht {
    return Intl.message(
      'اردیبهشت',
      name: 'calendarOrdibehesht',
      desc: '',
      args: [],
    );
  }

  /// `خرداد`
  String get calendarKhordad {
    return Intl.message(
      'خرداد',
      name: 'calendarKhordad',
      desc: '',
      args: [],
    );
  }

  /// `تیر`
  String get calendarTir {
    return Intl.message(
      'تیر',
      name: 'calendarTir',
      desc: '',
      args: [],
    );
  }

  /// `مرداد`
  String get calendarMordad {
    return Intl.message(
      'مرداد',
      name: 'calendarMordad',
      desc: '',
      args: [],
    );
  }

  /// `شهریور`
  String get calendarShahrivar {
    return Intl.message(
      'شهریور',
      name: 'calendarShahrivar',
      desc: '',
      args: [],
    );
  }

  /// `مهر`
  String get calendarMehr {
    return Intl.message(
      'مهر',
      name: 'calendarMehr',
      desc: '',
      args: [],
    );
  }

  /// `آبان`
  String get calendarAban {
    return Intl.message(
      'آبان',
      name: 'calendarAban',
      desc: '',
      args: [],
    );
  }

  /// `آذر`
  String get calendarAzar {
    return Intl.message(
      'آذر',
      name: 'calendarAzar',
      desc: '',
      args: [],
    );
  }

  /// `دی`
  String get calendarDey {
    return Intl.message(
      'دی',
      name: 'calendarDey',
      desc: '',
      args: [],
    );
  }

  /// `بهمن`
  String get calendarBahman {
    return Intl.message(
      'بهمن',
      name: 'calendarBahman',
      desc: '',
      args: [],
    );
  }

  /// `اسفند`
  String get calendarEsfand {
    return Intl.message(
      'اسفند',
      name: 'calendarEsfand',
      desc: '',
      args: [],
    );
  }

  /// `شنبه`
  String get calendarSaturday {
    return Intl.message(
      'شنبه',
      name: 'calendarSaturday',
      desc: '',
      args: [],
    );
  }

  /// `ش`
  String get calendarSaturdayShort {
    return Intl.message(
      'ش',
      name: 'calendarSaturdayShort',
      desc: '',
      args: [],
    );
  }

  /// `یکشنبه`
  String get calendarSunday {
    return Intl.message(
      'یکشنبه',
      name: 'calendarSunday',
      desc: '',
      args: [],
    );
  }

  /// `ی`
  String get calendarSundayShort {
    return Intl.message(
      'ی',
      name: 'calendarSundayShort',
      desc: '',
      args: [],
    );
  }

  /// `دوشنبه`
  String get calendarMonday {
    return Intl.message(
      'دوشنبه',
      name: 'calendarMonday',
      desc: '',
      args: [],
    );
  }

  /// `د`
  String get calendarMondayShort {
    return Intl.message(
      'د',
      name: 'calendarMondayShort',
      desc: '',
      args: [],
    );
  }

  /// `سه‌شنبه`
  String get calendarTuesday {
    return Intl.message(
      'سه‌شنبه',
      name: 'calendarTuesday',
      desc: '',
      args: [],
    );
  }

  /// `س`
  String get calendarTuesdayShort {
    return Intl.message(
      'س',
      name: 'calendarTuesdayShort',
      desc: '',
      args: [],
    );
  }

  /// `چهارشنبه`
  String get calendarWednesday {
    return Intl.message(
      'چهارشنبه',
      name: 'calendarWednesday',
      desc: '',
      args: [],
    );
  }

  /// `چ`
  String get calendarWednesdayShort {
    return Intl.message(
      'چ',
      name: 'calendarWednesdayShort',
      desc: '',
      args: [],
    );
  }

  /// `پنجشنبه`
  String get calendarThursday {
    return Intl.message(
      'پنجشنبه',
      name: 'calendarThursday',
      desc: '',
      args: [],
    );
  }

  /// `پ`
  String get calendarThursdayShort {
    return Intl.message(
      'پ',
      name: 'calendarThursdayShort',
      desc: '',
      args: [],
    );
  }

  /// `جمعه`
  String get calendarFriday {
    return Intl.message(
      'جمعه',
      name: 'calendarFriday',
      desc: '',
      args: [],
    );
  }

  /// `ج`
  String get calendarFridayShort {
    return Intl.message(
      'ج',
      name: 'calendarFridayShort',
      desc: '',
      args: [],
    );
  }

  /// `اطلاعات لازم برای ثبت درخواست از سرویس‌های اولیه دریافت نشده است. اطلاعات حساب و نشانی را به‌روز کنید.`
  String get invoiceDataUnavailable {
    return Intl.message(
      'اطلاعات لازم برای ثبت درخواست از سرویس‌های اولیه دریافت نشده است. اطلاعات حساب و نشانی را به‌روز کنید.',
      name: 'invoiceDataUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `خروج از حساب کاربری`
  String get logoutLabel {
    return Intl.message(
      'خروج از حساب کاربری',
      name: 'logoutLabel',
      desc: '',
      args: [],
    );
  }

  /// `خروج`
  String get logoutConfirmLabel {
    return Intl.message(
      'خروج',
      name: 'logoutConfirmLabel',
      desc: '',
      args: [],
    );
  }

  /// `آیا از خروج از حساب کاربری اطمینان دارید؟`
  String get logoutConfirmation {
    return Intl.message(
      'آیا از خروج از حساب کاربری اطمینان دارید؟',
      name: 'logoutConfirmation',
      desc: '',
      args: [],
    );
  }

  /// `نسخه {version}`
  String appVersion(String version) {
    return Intl.message(
      'نسخه $version',
      name: 'appVersion',
      desc: '',
      args: [version],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'fa'),
      Locale.fromSubtags(languageCode: 'ar'),
      Locale.fromSubtags(languageCode: 'en'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
