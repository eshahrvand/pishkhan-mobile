import 'package:pishkhan_mobile/generated/l10n.dart';
import 'package:pishkhan_mobile/core/result/failure.dart';

/// Prepared request-error text; no State publication or UI effects.
String getRequestErrorMessage(Failure failure) {
  switch (failure.code) {
    case 'invoice.open_request':
      return S.current.invoiceOpenRequest;
    case 'invoice.authentication_required':
      return S.current.invoiceAuthenticationRequired;
    case 'invoice.invalid_response':
      return S.current.invoiceInvalidResponse;
    case 'invoice.rejected':
      return S.current.invoiceRejected;
    case 'invoice.data_unavailable':
      return S.current.invoiceDataUnavailable;
    case 'continuous.inquiry.unavailable':
      return 'اطلاعات سپرده و کد ملی دریافت‌کننده تطبیق ندارد.';
    case 'continuous.inquiry.expired':
      return 'اعتبار استعلام پایان یافته است؛ دوباره استعلام بگیرید.';
    case 'continuous.request.identity_changed':
      return 'اطلاعات حمایت تغییر کرده است؛ اطلاعات را دوباره بررسی کنید.';
    case 'continuous.request.invalid':
      return 'اطلاعات مبلغ، مدت یا زمان‌بندی حمایت معتبر نیست.';
    case 'continuous.request.duplicate':
      return 'این طرح حمایت مستمر قبلاً ثبت شده است.';
    case 'continuous.cancel.unavailable':
      return 'این حمایت تغییر کرده یا سررسید آن گذشته است؛ گزارش را به‌روز کنید.';
    case 'debit.inquiry.unavailable':
      return 'شماره پرونده و کد ملی صاحب وام مطابقت ندارند یا وام قابل استعلام نیست.';
    case 'debit.inquiry.identity_changed':
    case 'debit.inquiry.expired':
      return 'اعتبار استعلام پایان یافته یا اطلاعات وام تغییر کرده است. دوباره استعلام بگیرید.';
    case 'debit.priority.daily_limit':
      return 'ثبت تغییر اولویت برای هر وام تنها یک‌بار در روز امکان‌پذیر است.';
    case 'debit.priority.invalid':
      return 'ترتیب یا حذف سپرده‌ها مجاز نیست. سپرده‌های محافظت‌شده را حفظ کنید.';
    case 'debit.backing.invalid':
    case 'debit.backing.duplicate':
      return 'سپرده انتخاب‌شده قابل افزودن نیست یا قبلاً برای این وام ثبت شده است.';
    case 'debit.request.identity_changed':
      return 'اطلاعات درخواست تغییر کرده است. فهرست وام‌ها را به‌روزرسانی کنید.';
    case 'support-report.return.unavailable':
      return 'این اعتبار در حال حاضر قابل بازگرداندن نیست. گزارش‌ها را به‌روزرسانی کنید.';
    case 'support-report.return.identity_changed':
      return 'اطلاعات حمایت تغییر کرده است. گزارش‌ها را به‌روزرسانی کنید.';
    case 'supporter.csv.invalid':
      return 'فایل CSV معتبر با حداکثر حجم ۱۰۰ کیلوبایت و مطابق فایل نمونه انتخاب کنید.';
    case 'supporter.csv.unavailable':
      return 'خواندن فایل امکان‌پذیر نیست. فایل CSV با حداکثر حجم ۱۰۰ کیلوبایت انتخاب کنید.';
    case 'supporter.csv.download_unavailable':
      return 'ذخیره فایل نمونه در این دستگاه در دسترس نیست.';
    case 'supporter.recipient.unavailable':
      return 'شماره سپرده و کد ملی مقصد مطابقت ندارند یا مقصد در دسترس نیست.';
    case 'supporter.recipient.duplicate':
      return 'مقصد تکراری یا برابر با سپرده مبدا در فایل وجود دارد.';
    case 'supporter.credit.insufficient':
      return 'اعتبار قابل انتقال کافی نیست. اطلاعات را به‌روزرسانی کنید.';
    case 'supporter.request.invalid':
    case 'supporter.request.identity_changed':
      return 'اطلاعات درخواست معتبر نیست یا تغییر کرده است. دوباره بررسی کنید.';
    case 'platform.share.unavailable':
      return 'اشتراک‌گذاری در این دستگاه در دسترس نیست.';
    case 'platform.browser.unavailable':
      return 'باز کردن مرورگر در این دستگاه امکان‌پذیر نیست.';
    case 'wallet.recipient.not-found':
      return 'کیف مقصد یافت نشد.';
    case 'wallet.recipient.self':
      return 'کیف مقصد باید با کیف مبدأ متفاوت باشد.';
    case 'wallet.amount.invalid':
      return 'مبلغ تراکنش معتبر نیست.';
    case 'wallet.deposit.invalid':
      return 'سپرده انتخاب‌شده برای اتصال به کیف پول معتبر نیست.';

    case 'wallet.otp.invalid':
    case 'profile.otp.invalid':
      return 'رمز تأیید صحیح نیست.';
    case 'wallet.otp.expired':
    case 'profile.otp.expired':
      return 'اعتبار رمز تأیید تمام شده است. دوباره درخواست دهید.';
    case 'wallet.balance.insufficient':
    case 'profile.wallet.insufficient':
    case 'deposit-restriction.wallet-insufficient':
    case 'card-restriction.wallet-insufficient':
      return 'موجودی کیف پول کافی نیست.';
    case 'card-restriction.ineligible':
      return 'کارت انتخاب‌شده برای این عملیات در دسترس نیست. اطلاعات را به‌روزرسانی کنید.';
    case 'card-restriction.quote-expired':
      return 'اطلاعات یا هزینه درخواست تغییر کرده است. اطلاعات را به‌روزرسانی کنید.';
    case 'cheque.not-found':
      return 'چک موردنظر یافت نشد.';
    case 'transfer.file.invalid':
      return 'فایل انتخاب‌شده معتبر نیست. دوباره انتخاب کنید.';
    case 'profile.address.required':
    case 'chequebook.address.last-or-unavailable':
      return 'حداقل یک آدرس باید باقی بماند.';
    case 'profile.occupation.required':
      return 'حداقل یک شغل باید باقی بماند.';
    case 'proxy.already-registered':
      return 'این نمایندگی قبلاً ثبت شده است.';
    case 'guarantee.document.not_found':
      return 'سند موردنظر یافت نشد. شناسه سند را بررسی کنید.';
    case 'guarantee.inquiry.expired':
      return 'اعتبار استعلام تمام شده است. سند را دوباره استعلام بگیرید.';
    case 'guarantee.request.unavailable':
      return 'این سند در حال حاضر شرایط ثبت درخواست عودت را ندارد.';
    case 'guarantee.request.identity_changed':
      return 'مشخصات درخواست تغییر کرده است. دوباره تلاش کنید.';
    case 'password.request.ineligible':
      return 'شرایط ثبت این درخواست فراهم نیست.';
    case final code when code.startsWith('network.'):
      return 'ارتباط با سرور برقرار نشد. دوباره تلاش کنید.';
    default:
      return 'درخواست انجام نشد. دوباره تلاش کنید.';
  }
}
