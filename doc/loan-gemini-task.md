# گزارش تغییرات سشن — ذخیره نشست `check-sms`، سرویس صورتحساب، باتم‌شیت رسید و سازگاری TLS اندروید

> **اصلاحات پس از بازبینی، ۲۰۲۶-۱۲-۰۲:** این گزارش، وضعیت تاریخی کار Gemini
> را شرح می‌دهد. مالک ثابت ماندن جای فیلدها، رسید Bottom Sheet و کد موقت
> استان/شهر `1` را تأیید کرد. طبق انتخاب جدید مالک، اطلاعات مشتری فقط در RAM
> نگهداری می‌شود، ذخیره/بازیابی آن از SharedPreferences حذف شده و اجرای مجدد
> اپ ورود تازه می‌خواست. این تصمیم در درخواست بعدی مالک با نشست ۳۰ دقیقه‌ای
> و استثنای صریح ذخیرهٔ اطلاعات مشتری در SharedPreferences جایگزین شد.
> جزئیات رفتار جاری در `doc/auth/login-api-integration.md` ثبت شده است.


**تاریخ:** ۲۰۲۶-۱۲-۰۱  
**شاخه:** `feature/loan` (پس از کامیت محلی `b1fd9f7`)  
**محدودهٔ کار:** تغییرات منطقی/شبکه/ذخیره‌سازی و باتم‌شیت رسید در جریان درخواست صورتحساب/معدل موجودی، بدون تغییر در UI/UX فرم‌ها و بدون دست‌زدن به جریان گواهی تمکن مالی (به‌جز استفاده مشترک از الگوی باتم‌شیت رسید با حفظ رفتار قبلی آن).

---

## ۱. زمینهٔ اولیه (بررسی کامیت `b1fd9f7`)

در کامیت `b1fd9f7` (`feat(loans): implement invoice request and response handling with date range validation`):
- `CustomerSessionStore` داده‌های `check-sms` را فقط در حافظهٔ موقت (RAM) نگه می‌داشت و هنگام اجرای `AccessTokenStore.restore()` (شروع مجدد اپ با توکن ذخیره‌شدهٔ اندروید) پروفایل مشتری را پاک می‌کرد.
- در `AuthResponseDto` فقط بخش محدودی از `customer` و `depositNumber` پارس می‌شد.
- در `RemoteDepositCertificatesRepository.submitAverageBalance`:
  - `addressLocations` برای آدرس‌های نشست پر نمی‌شد، و آدرس‌های محلی جدید نیز `province`/`city` نداشتند.
  - درخواست `POST /v2/request/invoice` هدر `thirdparty: PWA` و کدهای `"province": "1"` / `"city": "1"` را نداشت و در تست واقعی روی دستگاه خطای `FormatException: Unexpected character (at offset 0)` (در کنار `ResponseType.json` که متن پاسخ غیرJSON را در لاگ پنهان می‌کرد) رخ می‌داد.
- رسید پایان ثبت درخواست صورتحساب با `AlertDialog` نمایش داده می‌شد.
- در تنظیمات شبکه (`dio_factory.dart`) هیچ `SecurityContext` سفارشی یا گواهی `Certum Trusted Root CA` برای اندروید ۱۳ و پایین‌تر وجود نداشت.

---

## ۲. ذخیره و بازیابی کامل داده‌های `check-sms` در `SharedPreferences`

هدف: حفظ کامل پاسخ `check-sms` در `SharedPreferences` (به‌جز `token` که در `FlutterSecureStorage` می‌ماند) و استفاده از آن پس از بستن و باز کردن مجدد اپ در بخش درخواست صورتحساب، بدون تغییر UI/UX.

### فایل‌های تغییریافته و اضافه‌شده
1. **`lib/features/auth/data/models/auth_requests.dart`** و **`lib/features/auth/data/models/auth_requests.g.dart`**
   - گسترش `AuthResponseDto` و DTOهای زیرمجموعه برای دیکد کامل فیلدهای `check-sms`:
     - `customer` (`AuthCustomerDto` شامل فیلدهایی مانند `customerCode`, `fatherName`, `birthday`, `customerType`, `gender`, `idNumber`, `idSerial`, `locIssue`, `locBirth`, `nationality`, `ostan`, `shahr`, `emergencyPhone`, `mobile`, `telephone`, `postalCode`, `address`, `email`, `shahabCode`, `cheque`, `ibank`, `mbank`, `tbank`, `cusJob`, `cusJobComment`, `isAlive`, `shahkarStatus`, `cellPhoneNo` و `addresses` از نوع `AuthAddressDto` شامل `postalCodeValidationState`)
     - `deposits` (`AuthDepositDto` شامل `iban`, `branchCode`, `branchName`, `ostan`, `shahr`, `codeDesk`, `nameDesk`, `codeTrend`, `nameTrend`, `codeKanoon`, `nameKanoon`, `isCommercial` و `customers` از نوع `AuthDepositCustomerDto`)
     - `depositsRelated` (`AuthRelatedDepositDto`)
     - `debitCards` (`AuthDebitCardDto`) و `relatedDebitCards`
     - `modernUsers` (`AuthModernUserDto`) و `relatedModernUsers`
     - `loans`, `relatedAddresses`, `relatedPhoneNumbers`, `lastRequestTimestamp`, `extendCount`, `apid`
   - بازتولید کد سریالایزر با `dart run build_runner build --delete-conflicting-outputs`.

2. **`lib/core/security/customer_session_data.dart`** (جدید)
   - تعریف مدل‌های `Equatable` و JSON-serializable (`toJson` / `fromJson`) برای نگهداری ساختار کامل `check-sms` در لایه `core/security` بدون وابستگی به لایه `features/auth`:
     - `CustomerSessionData`, `SessionCustomerProfile`, `SessionCustomerAddress`, `SessionDepositDetails`, `SessionRelatedDeposit`, `SessionDepositCustomer`, `SessionDebitCard`, `SessionModernUser`
   - همهٔ کلاس‌ها `stringify => false` دارند تا اطلاعات هویتی در `toString()` چاپ نشوند.

3. **`lib/core/security/customer_session_store.dart`**
   - افزودن `toJson` / `fromJson` به `SessionCustomer`, `SessionDeposit`, `SessionAddress` (با حفظ دقیق `props` و `stringify => false` قبلی).
   - افزودن قابلیت ذخیره، بازیابی و پاک‌سازی در `SharedPreferences` با کلید `auth.customer_session.v1` (`restore()`, `replace(customer, {data})`, `clear()`) و کارخانهٔ `createCustomerSessionStore()`.
   - در صورت خرابی JSON ذخیره‌شده، دادهٔ خراب پاک می‌شود تا راه‌اندازی اپ دچار خطا نشود.

4. **`lib/core/security/access_token_store.dart`**
   - در `restore()`: اگر توکن معتبر اندروید از `FlutterSecureStorage` بازیابی شد، `await customerSessionStore.restore()` را برای بازگرداندن اطلاعات کاربر از `SharedPreferences` صدا می‌زند؛ در غیر این صورت (فقدان توکن، خطای خواندن، یا پلتفرم غیراندرویدی) `await customerSessionStore.clear()` اجرا می‌شود.
   - در `replace()` و `clear()`: پس از موفقیت عملیات secure storage، `await customerSessionStore.clear()` حافظه و `SharedPreferences` را پاک می‌کند.

5. **`lib/core/di/injection_container.dart`**
   - تغییر ثبت `CustomerSessionStore` به `createCustomerSessionStore`.

6. **`lib/features/auth/data/mappers/login_response_mapper.dart`** و **`lib/features/auth/data/repositories/remote_auth_repository.dart`**
   - افزودن `mapLoginSessionData(AuthResponseDto)` و نگهداری `mapLoginSessionCustomer` با fallback `ostan`/`shahr` روی آدرس‌ها.
   - در `RemoteAuthRepository.verifyOtp`: پس از ذخیره موفق توکن، `customer` و `sessionData` با `tokens.customerSessionStore.replace(customer, data: sessionData)` ذخیره می‌شوند.

---

## ۳. هم‌ترازی درخواست `POST /v2/request/invoice` با نمونهٔ وب

بر اساس مقایسهٔ لاگ شکست‌خوردهٔ موبایل با درخواست موفق ثبت‌شده از پنل وب (`https://pishkhan.rqbank.ir`):
1. **`lib/features/deposits/data/datasources/invoice_remote_data_source.dart`** و **`invoice_remote_data_source.g.dart`**
   - افزودن هدرهای زیر به `submitInvoice`:
     - `Accept: application/json, text/plain, */*`
     - `thirdparty: PWA`
     - (در کنار `token` و `content-type: application/json`)
   - تغییر خروجی به `@DioResponseType(ResponseType.plain)` (`Future<String>`) تا در صورت بازگشت پاسخ غیرJSON از سرور/WAF، کد وضعیت HTTP و متن خام پاسخ در `ApiLoggingInterceptor` قابل مشاهده باشد.

2. **`lib/features/deposits/data/repositories/remote_deposit_certificates_repository.dart`**
   - در `load()`: نگاشت آدرس‌های نشست (`session-address-$index`) در `addressLocations` به کدهای `province: '1'` و `city: '1'` (با امکان override توسط `initialData?.addressLocations` در تست‌ها).
   - در `submitAverageBalance()`: دیکد `String` با `jsonDecode` و تبدیل به `InvoiceResponseDto.fromJson`؛ در صورت غیرJSON بودن پاسخ، بازگرداندن `Err(DataFailure('invoice.invalid_response'))`.

3. **`lib/features/deposits/presentation/average_balance/cubit/average_balance_cubit.dart`**
   - در `_createRequest`: اگر آدرس انتخاب‌شده (مانند آدرس محلی اضافه‌شده در UI با پیشوند `local-`) در `addressLocations` نباشد و `state.catalog!.invoiceData != null` باشد، مقدار `'1'` برای `province` و `city` ارسال می‌شود.

---

## ۴. تبدیل رسید پایان درخواست صورتحساب به باتم‌شیت مشترک

هدف: استفاده از باتم‌شیت موفقیت سایر بخش‌ها با عنوان وسط‌چین **«درخواست شما با موفقیت ثبت شد»** و حذف متن تکراری **«درخواست ثبت شد.»** در بخش صدور صورتحساب / معدل موجودی (بدون تغییر در بخش تسهیلات و بدون حذف متن آزمایشی گواهی تمکن مالی).

1. **`lib/shared/widgets/app_service_result_sheet.dart`** (جدید، منتقل‌شده از الگوی تسهیلات)
   - ویجت مشترک `AppServiceResultSheet` با پشتیبانی از:
     - `String? body` اختیاری (در صورت `null` رندر نمی‌شود)
     - `TextAlign? titleAlign` و `TextAlign bodyAlign` (با پیش‌فرض‌های قبلی `null` و `TextAlign.justify`)
     - `String? primaryLabel` و `VoidCallback? onPrimary` اختیاری (در صورت نبودن دکمهٔ دوم، یک دکمهٔ تمام‌عرض «بازگشت» رندر می‌شود)
     - کادر کد پیگیری (`trackingId`) همراه دکمه کپی (`onCopy`)

2. **`lib/features/loans/presentation/shared/widgets/loan_service_result_sheet.dart`**
   - تبدیل به `typedef LoanServiceResultSheet = AppServiceResultSheet;` تا همهٔ صفحات و تست‌های تسهیلات بدون تغییر کار کنند.

3. **`lib/features/deposits/presentation/shared/certificate_receipt_dialog.dart`**
   - جایگزینی `AlertDialog` با `showAppServiceSheet<void>` و `AppServiceResultSheet`:
     - `title: S.current.loanDeferralSuccess` («درخواست شما با موفقیت ثبت شد») با `titleAlign: TextAlign.center`
     - `bodyAlign: TextAlign.start`
     - پارامتر `hideIssuanceBody` (پیش‌فرض `false`) که در حالت `true` و `receipt.isMock == false` مقدار `body` را `null` می‌گذارد (متن «درخواست ثبت شد.» نمایش داده نمی‌شود).
     - `trackingId: receipt.reference` همراه `Clipboard.setData` روی `onCopy` و بستن شیت از `rootNavigator` روی `onBack`.

4. **`lib/features/deposits/presentation/average_balance/screens/average_balance_screen.dart`**
   - در `_handleReceipt`: فراخوانی `showCertificateReceiptDialog(context, state.receipt!, hideIssuanceBody: true)` (در حالی که `FinancialCertificateScreen` پیش‌فرض `false` را حفظ می‌کند).

---

## ۵. سازگاری گواهی TLS برای اندروید ۱۳ و پایین‌تر

بررسی کل ریپازیتوری (کد شبکه، `AndroidManifest.xml`، پوشه `assets/` و تاریخچه گیت) تایید کرد که هیچ فایل گواهی دستی یا `SecurityContext` سفارشی وجود نداشته است.

1. **`lib/core/network/data/bank_http_client_adapter_io.dart`** (جدید)
   - افزودن گواهی عمومی رسمی **`Certum Trusted Root CA` (Generation G2، اعتبار `2018-03-16` تا `2043-03-16 UTC`)** استخراج‌شده از Keychain رسمی سیستم با SHA-256:
     `FE:76:96:57:38:55:77:3E:37:A9:5E:7A:D4:D9:CC:96:C3:01:57:C1:5D:31:76:5B:A9:B1:57:04:E1:AE:78:FD`
   - تابع `createBankSecurityContext()`: ساخت `SecurityContext(withTrustedRoots: true)..setTrustedCertificatesBytes(...)` فقط برای کلاینت بانکی، بدون دست‌کاری `SecurityContext.defaultContext` و بدون نصب `badCertificateCallback` (اعتبارسنجی hostname، زنجیره و تاریخ اعتبار کاملاً فعال می‌ماند).
   - تابع `configureBankHttpClientAdapter(Dio)`: تنظیم `IOHttpClientAdapter` با `HttpClient(context: createBankSecurityContext())`.

2. **`lib/core/network/data/bank_http_client_adapter_stub.dart`** (جدید)
   - پیاده‌سازی خالی برای محیط Web تا بیلد وب خطای `dart:io` نگیرد.

3. **`lib/core/network/data/dio_factory.dart`**
   - اتصال `configureBankHttpClientAdapter(dio)` با conditional import (`dart.library.io`) در `createBankDio()`.

---

## ۶. تست‌ها و بررسی‌های انجام‌شده

### فایل‌های تست تغییریافته / اضافه‌شده
- `test/core/di/injection_container_test.dart`: تنظیم `SharedPreferences.setMockInitialValues({})` و `await` روی `replace`.
- `test/core/security/access_token_store_test.dart`: تست ذخیره و بازیابی `SessionCustomer` و `CustomerSessionData` در `SharedPreferences` همراه توکن اندروید، اطمینان از نبودن توکن در `SharedPreferences`، و پاک‌سازی در حالت JSON خراب یا نبود توکن.
- `test/core/router/router_session_test.dart`: تست بازیابی `CustomerSessionStore` هنگام `RouterSession.restore()` و پاک‌سازی در `signOut()`.
- `test/deposits/login_invoice_catalog_test.dart`: اصلاح فراخوانی `login()` در دو تست غیرتست‌ویجت، و افزودن تست end-to-end برای ذخیره کامل `check-sms` در `SharedPreferences`، شبیه‌سازی ری‌استارت با `RouterSession.restore()`، ارسال `POST /v2/request/invoice` با هدرهای `thirdparty: PWA` و `Accept` و `province: '1'` / `city: '1'`، و بررسی نمایش `AppServiceResultSheet` بدون متن `issuanceComplete`.
- `test/deposits/invoice_service_test.dart`: بررسی هدرهای جدید (`thirdparty: PWA`, `Accept`, `content-type: application/json`) و هندل پاسخ غیرJSON (`invoice.invalid_response`).
- `test/deposits/average_balance_screen_test.dart`: بررسی نمایش `AppServiceResultSheet` با عنوان وسط‌چین (`TextAlign.center`) و متن راست‌چین (`TextAlign.start`).
- `test/core/network/data/bank_security_context_test.dart` (جدید): تست بارگذاری `createBankSecurityContext()` و نصب `IOHttpClientAdapter` در `createBankDio()`.

### نتایج آخرین اجراهای محدودشده (Scoped) ثبت‌شده در این سشن

1. **بخش ذخیره نشست، DI، احراز هویت و صورتحساب:**
   - `flutter analyze --no-pub lib/core/security lib/core/di/injection_container.dart lib/core/router/router_session.dart lib/features/auth lib/features/deposits/data lib/features/deposits/presentation/average_balance test/core/security test/core/router/router_session_test.dart test/core/di/injection_container_test.dart test/auth/data/remote_auth_repository_test.dart test/deposits/login_invoice_catalog_test.dart test/deposits/invoice_service_test.dart` → `No issues found!`
   - `flutter test --no-pub test/core/security/access_token_store_test.dart test/core/router/router_session_test.dart test/core/di/injection_container_test.dart test/auth/data/remote_auth_repository_test.dart test/deposits/login_invoice_catalog_test.dart test/deposits/invoice_service_test.dart test/deposits/average_balance_cubit_test.dart test/deposits/average_balance_screen_test.dart test/deposits/average_balance_calendar_test.dart test/deposits/certificate_submission_ui_test.dart test/deposits/certificate_navigation_test.dart test/deposits/phase_7_notifications_test.dart` → **۱۲۵ تست پاس شد**.

2. **بخش شبکه و گواهی TLS:**
   - `flutter analyze --no-pub lib/core/network test/core/network` → `No issues found!`
   - `flutter test --no-pub test/core/network test/core/di/injection_container_test.dart test/auth/data/remote_auth_repository_test.dart test/deposits/invoice_service_test.dart test/deposits/login_invoice_catalog_test.dart` → **۸۶ تست پاس شد**.

3. **بخش باتم‌شیت رسید (پس از آخرین ویرایش UI رسید و حذف متن اضافی):**
   - `flutter analyze --no-pub lib/shared/widgets/app_service_result_sheet.dart lib/features/deposits/presentation/shared/certificate_receipt_dialog.dart lib/features/deposits/presentation/average_balance/screens/average_balance_screen.dart test/deposits/login_invoice_catalog_test.dart` → `No issues found!`
   - `flutter test --no-pub test/deposits/average_balance_screen_test.dart test/deposits/login_invoice_catalog_test.dart test/deposits/financial_certificate_screen_test.dart test/deposits/phase_7_notifications_test.dart test/loans/loan_deferral_test.dart` → **۵۴ تست پاس شد**.

### نکات باقی‌مانده برای بررسی نهایی
- تغییرات موجود در `pubspec.yaml` (`1.0.0+7` به `1.0.0+8`) و فایل‌های بازتولیدشده زیر `lib/generated/` خارج از ویرایش‌های این سشن در working tree حضور دارند.
- آزمایش اتصال زنده به `https://apii.rqbank.ir` با گواهی جدید روی دستگاه/شبیه‌ساز واقعی اندروید ۱۳ و پایین‌تر در این محیط اجرا نشده و نیازمند تست روی دستگاه هدف است.
