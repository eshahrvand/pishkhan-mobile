// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(percentage) => "${percentage}%";

  static String m1(version) => "Version ${version}";

  static String m2(credit, date, source, recipient) =>
      "Confirming cancels the transfer of ${credit} scheduled for ${date} from your deposit (${source}) to ${recipient}. Cancel this transfer?";

  static String m3(source, recipient) =>
      "Confirming stops the continuous support plan from your deposit (${source}) to ${recipient} and cancels every future transfer. Cancel the entire plan?";

  static String m4(amount, months) =>
      "${amount} rial credit (${months} months)";

  static String m5(loan, name) =>
      "Your deposits backing loan ${loan} for ${name} take effect tomorrow. Track the request in My request reports.";

  static String m6(numbers) =>
      "Remove your deposit(s) ${numbers}? This change only applies after final confirmation.";

  static String m7(numbers, name) =>
      "Remove deposit(s) ${numbers} belonging to ${name}? This change only applies after final confirmation.";

  static String m8(loan, name) =>
      "Changes to your deposits backing loan ${loan} for ${name} were registered and take effect tomorrow. Track them in My request reports.";

  static String m9(amount) => "${amount} million tomans";

  static String m10(amount) => "${amount} tomans";

  static String m11(number) => "Remove card ${number}";

  static String m12(count) => "Selected cards (${count})";

  static String m13(current, total, title) =>
      "Step ${current} of ${total}, ${title}";

  static String m14(number) =>
      "You have an active loan application, number ⁦${number}⁩. Resolve its status before submitting an installment correction request.";

  static String m15(name, nationalId, loanNumber, count) =>
      "I, ${name}, national ID ${nationalId}, as the borrower for loan ⁦${loanNumber}⁩, request assistance to reschedule this loan into a maximum of ${count} installments. I hereby waive any claim or objection against Resalat Qard al-Hasan Bank concerning this loan.";

  static String m16(count) => "${count} months";

  static String m17(loanNumber) =>
      "The rescheduling request for loan ⁦${loanNumber}⁩ was submitted for bank review. You can follow its status in My requests.";

  static String m18(amount) =>
      "برای دریافت این مبلغ به ضامن نیاز دارید. شما و ضامن هر کدام باید یک فقره سفته الکترونیک به مبلغ ۱۲۰٪ مبلغ وام درخواستی، به ارزش ${amount} از سامانه آی‌کاپ خریداری یا چک الکترونیک در وجه بانک قرض‌الحسنه رسالت ثبت نمایید.";

  static String m19(amount) =>
      "برای ضمانت وام خود، لازم است سفته یا چک الکترونیک معادل ۱۲۰٪ مبلغ وام به ارزش ${amount} تهیه کنید.";

  static String m20(phone) =>
      "کد OTP ارسال شده به شماره ${phone} را وارد کنید.";

  static String m21(amount) =>
      "برای دریافت این مبلغ به ضامن نیاز ندارید. کافیست یک فقره سفته الکترونیک به مبلغ ۱۲۰٪ مبلغ وام خود به ارزش ${amount} از سامانه آی‌کاپ خریداری یا چک الکترونیک در وجه بانک قرض‌الحسنه رسالت ثبت نمایید.";

  static String m22(page) => "Step ${page} of 4";

  static String m23(amount) => "Maximum daily transfer: ${amount} rials";

  static String m24(amount) => "${amount} tomans";

  static String m25(phone) => "Enter the dynamic code sent to ${phone}.";

  static String m26(occupation) =>
      "Are you sure you want to delete your occupation (${occupation})?";

  static String m27(selected, existing) =>
      "The selected occupation (${selected}) is incompatible with your existing occupation (${existing}).";

  static String m28(previous, selected) =>
      "Changing from ${previous} to ${selected} requires operator review. Changes will be visible after approval.";

  static String m29(amount, months, deposit, name) =>
      "Confirming returns the ${amount} Rial credit (${months} months), transferred to your deposit (${deposit}), to the supporter (${name}). Are you sure you want to return this credit?";

  static String m30(max) => "The card count must be between 1 and ${max}.";

  static String m31(amount) => "The issuance fee per card is ${amount}";

  static String m32(amount) => "${amount} toman";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
        "agentAddNext":
            MessageLookupByLibrary.simpleMessage("Add another agent"),
        "agentCancel": MessageLookupByLibrary.simpleMessage("Cancel"),
        "agentChequeBook":
            MessageLookupByLibrary.simpleMessage("Cheque book issuance"),
        "agentDeposit": MessageLookupByLibrary.simpleMessage("Select deposit"),
        "agentDepositHint":
            MessageLookupByLibrary.simpleMessage("Select your deposit"),
        "agentDepositShort": MessageLookupByLibrary.simpleMessage("Deposit"),
        "agentKind": MessageLookupByLibrary.simpleMessage("Authorization type"),
        "agentMockComplete": MessageLookupByLibrary.simpleMessage(
            "Demo request recorded. No banking authority has been granted."),
        "agentNationalId":
            MessageLookupByLibrary.simpleMessage("Agent national ID"),
        "agentNationalIdHint":
            MessageLookupByLibrary.simpleMessage("Enter agent national ID"),
        "agentNewPerson": MessageLookupByLibrary.simpleMessage("New agent"),
        "agentOperation":
            MessageLookupByLibrary.simpleMessage("Operation type"),
        "agentOperationHint": MessageLookupByLibrary.simpleMessage(
            "Select the agent’s permitted operation"),
        "agentPreliminarySave":
            MessageLookupByLibrary.simpleMessage("Add to pending list"),
        "agentRemove": MessageLookupByLibrary.simpleMessage("Remove agent"),
        "agentSave": MessageLookupByLibrary.simpleMessage("Save"),
        "agentSettingsActive": MessageLookupByLibrary.simpleMessage("Active"),
        "agentSettingsAdd": MessageLookupByLibrary.simpleMessage("Add agent"),
        "agentSettingsCancel":
            MessageLookupByLibrary.simpleMessage("Cancel agent"),
        "agentSettingsClearChequeRecord":
            MessageLookupByLibrary.simpleMessage("Clear cheque record"),
        "agentSettingsConfirmers":
            MessageLookupByLibrary.simpleMessage("Approver details"),
        "agentSettingsDelegated":
            MessageLookupByLibrary.simpleMessage("Me as agent"),
        "agentSettingsDepositLabel":
            MessageLookupByLibrary.simpleMessage("Deposit number:"),
        "agentSettingsDepositRelation":
            MessageLookupByLibrary.simpleMessage("Deposit owner and signatory"),
        "agentSettingsDetails":
            MessageLookupByLibrary.simpleMessage("Agent details"),
        "agentSettingsEmpty": MessageLookupByLibrary.simpleMessage(
            "No agents match these filters."),
        "agentSettingsExpired": MessageLookupByLibrary.simpleMessage("Expired"),
        "agentSettingsExpiryLabel":
            MessageLookupByLibrary.simpleMessage("Expires:"),
        "agentSettingsIntroducedLabel":
            MessageLookupByLibrary.simpleMessage("Introduced:"),
        "agentSettingsIntroducer":
            MessageLookupByLibrary.simpleMessage("Introducer"),
        "agentSettingsKindLabel":
            MessageLookupByLibrary.simpleMessage("Authorization type:"),
        "agentSettingsLoanReferral":
            MessageLookupByLibrary.simpleMessage("Loan referral"),
        "agentSettingsMine": MessageLookupByLibrary.simpleMessage("My agents"),
        "agentSettingsNameLabel":
            MessageLookupByLibrary.simpleMessage("Agent:"),
        "agentSettingsNationalIdLabel":
            MessageLookupByLibrary.simpleMessage("National ID:"),
        "agentSettingsSelectAll":
            MessageLookupByLibrary.simpleMessage("(Select all)"),
        "agentSettingsShare": m0,
        "agentSettingsWaiting":
            MessageLookupByLibrary.simpleMessage("Awaiting approval"),
        "agentTitle":
            MessageLookupByLibrary.simpleMessage("Introduce a new agent"),
        "agentValidity": MessageLookupByLibrary.simpleMessage("Valid until"),
        "agentValidityError": MessageLookupByLibrary.simpleMessage(
            "Enter a valid date from today onward in Jalali YYYY/MM/DD format."),
        "agentValidityHint":
            MessageLookupByLibrary.simpleMessage("Enter expiry date"),
        "appTitle":
            MessageLookupByLibrary.simpleMessage("Resalat Virtual Counter"),
        "appVersion": m1,
        "assetReport": MessageLookupByLibrary.simpleMessage("Asset report"),
        "authChangePhoneUnavailable": MessageLookupByLibrary.simpleMessage(
            "The phone number change service is not connected yet."),
        "authInvalidCaptcha": MessageLookupByLibrary.simpleMessage(
            "Enter the 6-digit security code"),
        "authInvalidNationalId": MessageLookupByLibrary.simpleMessage(
            "Enter a 10-digit national ID"),
        "authInvalidPhone": MessageLookupByLibrary.simpleMessage(
            "Enter an 11-digit mobile number starting with 09"),
        "authNetworkError": MessageLookupByLibrary.simpleMessage(
            "Could not connect to the server. Please try again."),
        "authOtpRejected": MessageLookupByLibrary.simpleMessage(
            "The verification code is incorrect or has expired."),
        "authRequestFailed": MessageLookupByLibrary.simpleMessage(
            "The request failed. Check your information and try again."),
        "automaticCompleted":
            MessageLookupByLibrary.simpleMessage("Completed automatically"),
        "backLabel": MessageLookupByLibrary.simpleMessage("Back"),
        "balanceAverageStatement":
            MessageLookupByLibrary.simpleMessage("Balance average statement"),
        "blockCard": MessageLookupByLibrary.simpleMessage("Block card"),
        "calendarAban": MessageLookupByLibrary.simpleMessage("Aban"),
        "calendarAzar": MessageLookupByLibrary.simpleMessage("Azar"),
        "calendarBahman": MessageLookupByLibrary.simpleMessage("Bahman"),
        "calendarClear": MessageLookupByLibrary.simpleMessage("Clear"),
        "calendarConfirm": MessageLookupByLibrary.simpleMessage("Confirm"),
        "calendarDescription":
            MessageLookupByLibrary.simpleMessage("Select the required date"),
        "calendarDey": MessageLookupByLibrary.simpleMessage("Dey"),
        "calendarEsfand": MessageLookupByLibrary.simpleMessage("Esfand"),
        "calendarFarvardin": MessageLookupByLibrary.simpleMessage("Farvardin"),
        "calendarFriday": MessageLookupByLibrary.simpleMessage("Friday"),
        "calendarFridayShort": MessageLookupByLibrary.simpleMessage("Fri"),
        "calendarKhordad": MessageLookupByLibrary.simpleMessage("Khordad"),
        "calendarMehr": MessageLookupByLibrary.simpleMessage("Mehr"),
        "calendarMonday": MessageLookupByLibrary.simpleMessage("Monday"),
        "calendarMondayShort": MessageLookupByLibrary.simpleMessage("Mon"),
        "calendarMonth": MessageLookupByLibrary.simpleMessage("Select month"),
        "calendarMordad": MessageLookupByLibrary.simpleMessage("Mordad"),
        "calendarNext": MessageLookupByLibrary.simpleMessage("Next"),
        "calendarOrdibehesht":
            MessageLookupByLibrary.simpleMessage("Ordibehesht"),
        "calendarPrevious": MessageLookupByLibrary.simpleMessage("Previous"),
        "calendarRangeTitle":
            MessageLookupByLibrary.simpleMessage("Select date range"),
        "calendarSaturday": MessageLookupByLibrary.simpleMessage("Saturday"),
        "calendarSaturdayShort": MessageLookupByLibrary.simpleMessage("Sat"),
        "calendarSelect": MessageLookupByLibrary.simpleMessage("Select"),
        "calendarShahrivar": MessageLookupByLibrary.simpleMessage("Shahrivar"),
        "calendarSingleTitle":
            MessageLookupByLibrary.simpleMessage("Select date"),
        "calendarSunday": MessageLookupByLibrary.simpleMessage("Sunday"),
        "calendarSundayShort": MessageLookupByLibrary.simpleMessage("Sun"),
        "calendarThursday": MessageLookupByLibrary.simpleMessage("Thursday"),
        "calendarThursdayShort": MessageLookupByLibrary.simpleMessage("Thu"),
        "calendarTir": MessageLookupByLibrary.simpleMessage("Tir"),
        "calendarToday": MessageLookupByLibrary.simpleMessage("Today"),
        "calendarTuesday": MessageLookupByLibrary.simpleMessage("Tuesday"),
        "calendarTuesdayShort": MessageLookupByLibrary.simpleMessage("Tue"),
        "calendarWednesday": MessageLookupByLibrary.simpleMessage("Wednesday"),
        "calendarWednesdayShort": MessageLookupByLibrary.simpleMessage("Wed"),
        "calendarYear": MessageLookupByLibrary.simpleMessage("Select year"),
        "captchaHint": MessageLookupByLibrary.simpleMessage("Enter the code"),
        "cardBlockConfirm":
            MessageLookupByLibrary.simpleMessage("Yes, block the card"),
        "cardBlockConfirmation": MessageLookupByLibrary.simpleMessage(
            "Once blocked, the card cannot be used until it is unblocked. Are you sure you want to block it?"),
        "cardBlockIntro": MessageLookupByLibrary.simpleMessage(
            "Select the card and the reason for blocking it"),
        "cardFeatureActive": MessageLookupByLibrary.simpleMessage("Active"),
        "cardFeatureAll": MessageLookupByLibrary.simpleMessage("All"),
        "cardFeatureApplyFilter":
            MessageLookupByLibrary.simpleMessage("Apply filter"),
        "cardFeatureBlocked": MessageLookupByLibrary.simpleMessage("Blocked"),
        "cardFeatureCardStatus":
            MessageLookupByLibrary.simpleMessage("Card status"),
        "cardFeatureCoupon": MessageLookupByLibrary.simpleMessage("Bon card"),
        "cardFeatureDeposit":
            MessageLookupByLibrary.simpleMessage("Linked deposit"),
        "cardFeatureDepositType":
            MessageLookupByLibrary.simpleMessage("Deposit type"),
        "cardFeatureDetails":
            MessageLookupByLibrary.simpleMessage("Card details"),
        "cardFeatureExpired": MessageLookupByLibrary.simpleMessage("Expired"),
        "cardFeatureExpiry":
            MessageLookupByLibrary.simpleMessage("Expiry date"),
        "cardFeatureFamily":
            MessageLookupByLibrary.simpleMessage("Family card"),
        "cardFeatureFilter": MessageLookupByLibrary.simpleMessage("Filter"),
        "cardFeatureGift": MessageLookupByLibrary.simpleMessage("Gift card"),
        "cardFeatureGiftTransfer": MessageLookupByLibrary.simpleMessage(
            "Transfer expired gift card balance"),
        "cardFeatureIban": MessageLookupByLibrary.simpleMessage("IBAN"),
        "cardFeatureNoResults":
            MessageLookupByLibrary.simpleMessage("No matching cards"),
        "cardFeatureNumber":
            MessageLookupByLibrary.simpleMessage("Card number"),
        "cardFeatureQarz":
            MessageLookupByLibrary.simpleMessage("Qarz al-Hasan"),
        "cardFeatureRemoveFilter":
            MessageLookupByLibrary.simpleMessage("Remove filter"),
        "cardFeatureResalat":
            MessageLookupByLibrary.simpleMessage("Resalat card"),
        "cardFeatureStatus": MessageLookupByLibrary.simpleMessage("Status"),
        "cardFeatureUnavailable": MessageLookupByLibrary.simpleMessage(
            "This service is currently unavailable."),
        "cardFeatureVirtualRequest":
            MessageLookupByLibrary.simpleMessage("Request virtual card"),
        "cardPasswordIssue":
            MessageLookupByLibrary.simpleMessage("Issue first / second PIN"),
        "cardRestrictionFound":
            MessageLookupByLibrary.simpleMessage("Card recovered"),
        "cardRestrictionLinkedDeposit":
            MessageLookupByLibrary.simpleMessage("Linked deposit"),
        "cardRestrictionLost":
            MessageLookupByLibrary.simpleMessage("Lost card"),
        "cardRestrictionOther": MessageLookupByLibrary.simpleMessage("Other"),
        "cardRestrictionRefresh":
            MessageLookupByLibrary.simpleMessage("Refresh details and fee"),
        "cardRestrictionStolen":
            MessageLookupByLibrary.simpleMessage("Stolen card"),
        "cardServiceCard": MessageLookupByLibrary.simpleMessage("Card"),
        "cardServiceCardHint":
            MessageLookupByLibrary.simpleMessage("Select your card"),
        "cardServiceComplete": MessageLookupByLibrary.simpleMessage(
            "Request submitted successfully."),
        "cardServiceCurrentDeposit":
            MessageLookupByLibrary.simpleMessage("Current deposit"),
        "cardServiceEmpty":
            MessageLookupByLibrary.simpleMessage("No items available."),
        "cardServiceFromDeposit":
            MessageLookupByLibrary.simpleMessage("From deposit"),
        "cardServiceMockComplete": MessageLookupByLibrary.simpleMessage(
            "Demo request recorded; no bank operation was performed."),
        "cardServiceQarzDeposit":
            MessageLookupByLibrary.simpleMessage("Qarz al-Hasan deposit"),
        "cardServiceSubmit":
            MessageLookupByLibrary.simpleMessage("Confirm and submit request"),
        "cardServiceSubmitError": MessageLookupByLibrary.simpleMessage(
            "The request could not be submitted. Try again."),
        "cardServiceToDeposit":
            MessageLookupByLibrary.simpleMessage("To deposit"),
        "cardServiceToDepositHint": MessageLookupByLibrary.simpleMessage(
            "Select the deposit to link to this card"),
        "cardServices": MessageLookupByLibrary.simpleMessage("Card services"),
        "cardUnblockIntro": MessageLookupByLibrary.simpleMessage(
            "Select the card and the reason for unblocking it"),
        "cardsBuyGift": MessageLookupByLibrary.simpleMessage("Buy gift card"),
        "cardsChangeFirst":
            MessageLookupByLibrary.simpleMessage("Change first PIN"),
        "cardsCopyIban": MessageLookupByLibrary.simpleMessage("Copy IBAN"),
        "cardsCopyNumber":
            MessageLookupByLibrary.simpleMessage("Copy card number"),
        "cardsCurrent":
            MessageLookupByLibrary.simpleMessage("Resalat card (current)"),
        "cardsEmpty": MessageLookupByLibrary.simpleMessage("No cards yet"),
        "cardsExpiry": MessageLookupByLibrary.simpleMessage("Expiry:"),
        "cardsForgotFirst":
            MessageLookupByLibrary.simpleMessage("Forgot first PIN"),
        "cardsForgotSecond":
            MessageLookupByLibrary.simpleMessage("Forgot second PIN"),
        "cardsGiftBalance":
            MessageLookupByLibrary.simpleMessage("Transfer gift card balance"),
        "cardsHideDetails":
            MessageLookupByLibrary.simpleMessage("Hide card details"),
        "cardsMore": MessageLookupByLibrary.simpleMessage("Card options"),
        "cardsMyTitle": MessageLookupByLibrary.simpleMessage("My cards"),
        "cardsOperations":
            MessageLookupByLibrary.simpleMessage("Card operations"),
        "cardsPinOperations":
            MessageLookupByLibrary.simpleMessage("PIN operations"),
        "cardsQarz":
            MessageLookupByLibrary.simpleMessage("Resalat card (Qarz)"),
        "cardsQuickAccess":
            MessageLookupByLibrary.simpleMessage("Quick access"),
        "cardsReissue": MessageLookupByLibrary.simpleMessage("Reissue card"),
        "cardsSetSecond":
            MessageLookupByLibrary.simpleMessage("Set second PIN"),
        "cardsShowDetails":
            MessageLookupByLibrary.simpleMessage("Show card details"),
        "cardsVirtual": MessageLookupByLibrary.simpleMessage("Virtual card"),
        "certificateAddressHint": MessageLookupByLibrary.simpleMessage(
            "Select the certificate delivery address"),
        "certificateAgentIdentifier":
            MessageLookupByLibrary.simpleMessage("Agent national ID or phone"),
        "certificateAgentNotice": MessageLookupByLibrary.simpleMessage(
            "If you know a bank agent, enter their national ID or phone number."),
        "certificateAgentUnavailable": MessageLookupByLibrary.simpleMessage(
            "Agent verification requires bank integration."),
        "certificateAverageBalance":
            MessageLookupByLibrary.simpleMessage("Average balance"),
        "certificateAverageTitle": MessageLookupByLibrary.simpleMessage(
            "Statement | Average balance request"),
        "certificateBothTurnovers":
            MessageLookupByLibrary.simpleMessage("Deposits | Withdrawals"),
        "certificateCheckAgent": MessageLookupByLibrary.simpleMessage("Check"),
        "certificateConditionsPrompt": MessageLookupByLibrary.simpleMessage(
            "Select the conditions to include on the certificate."),
        "certificateConditionsStep": MessageLookupByLibrary.simpleMessage(
            "Select deposit and request conditions"),
        "certificateDeleteAddressPrompt":
            MessageLookupByLibrary.simpleMessage("Delete this address?"),
        "certificateDeliveryStep": MessageLookupByLibrary.simpleMessage(
            "Certificate delivery information"),
        "certificateDepositsOnly":
            MessageLookupByLibrary.simpleMessage("Deposits"),
        "certificateEnglish": MessageLookupByLibrary.simpleMessage("English"),
        "certificateFromDate":
            MessageLookupByLibrary.simpleMessage("From date"),
        "certificateFromDateHint":
            MessageLookupByLibrary.simpleMessage("Select start date"),
        "certificateLanguage": MessageLookupByLibrary.simpleMessage("Language"),
        "certificateMockComplete": MessageLookupByLibrary.simpleMessage(
            "Demo request recorded; no certificate issued and no wallet debit."),
        "certificateNextPrefix": MessageLookupByLibrary.simpleMessage("Next:"),
        "certificateOptional": MessageLookupByLibrary.simpleMessage("Optional"),
        "certificatePersian": MessageLookupByLibrary.simpleMessage("Persian"),
        "certificatePrintingNotice": MessageLookupByLibrary.simpleMessage(
            "Printing fees depend on the number of pages."),
        "certificateRecipientName":
            MessageLookupByLibrary.simpleMessage("Full name"),
        "certificateRecipientNameHint":
            MessageLookupByLibrary.simpleMessage("Enter recipient full name"),
        "certificateRecipientNationalIdHint":
            MessageLookupByLibrary.simpleMessage("Enter recipient national ID"),
        "certificateRecipientNotice": MessageLookupByLibrary.simpleMessage(
            "The package is delivered to you. If unavailable, provide the second recipient details."),
        "certificateStatementLanguageHint":
            MessageLookupByLibrary.simpleMessage("Select statement language"),
        "certificateToDate": MessageLookupByLibrary.simpleMessage("To date"),
        "certificateToDateHint":
            MessageLookupByLibrary.simpleMessage("Select end date"),
        "certificateTurnover":
            MessageLookupByLibrary.simpleMessage("Transaction type"),
        "certificateTurnoverHint": MessageLookupByLibrary.simpleMessage(
            "Select deposit transaction type"),
        "certificateWithdrawalsOnly":
            MessageLookupByLibrary.simpleMessage("Withdrawals"),
        "changeCardDeposit":
            MessageLookupByLibrary.simpleMessage("Change linked deposit"),
        "changeCardDepositIntro": MessageLookupByLibrary.simpleMessage(
            "Select a card, then choose the deposit to link to it."),
        "changeCardDepositTitle":
            MessageLookupByLibrary.simpleMessage("Change linked card deposit"),
        "changeInstallmentDeposit":
            MessageLookupByLibrary.simpleMessage("Change installment deposit"),
        "changeMobileDescription": MessageLookupByLibrary.simpleMessage(
            "Enter the following information to access the counter and change your mobile number"),
        "changeMobileService":
            MessageLookupByLibrary.simpleMessage("Change mobile number"),
        "changeMobileTitle":
            MessageLookupByLibrary.simpleMessage("Change mobile number"),
        "changeNationalIdHint": MessageLookupByLibrary.simpleMessage(
            "Enter your national ID or identity number"),
        "changePhoneAction":
            MessageLookupByLibrary.simpleMessage("Change mobile number"),
        "changePhoneHint": MessageLookupByLibrary.simpleMessage(
            "Enter your new mobile number"),
        "chequeBookAddressesNoticeEnd":
            MessageLookupByLibrary.simpleMessage("."),
        "chequeBookAddressesNoticeStart": MessageLookupByLibrary.simpleMessage(
            "To change an address, open Profile, "),
        "chequeBookChecking": MessageLookupByLibrary.simpleMessage(
            "Checking the housing registry…"),
        "chequeBookDeleteContinue":
            MessageLookupByLibrary.simpleMessage("Delete and continue"),
        "chequeBookDeletePrompt": MessageLookupByLibrary.simpleMessage(
            "Are you sure you want to delete this address?"),
        "chequeBookDeliveryStep":
            MessageLookupByLibrary.simpleMessage("Delivery details"),
        "chequeBookDepositHint":
            MessageLookupByLibrary.simpleMessage("Select a deposit"),
        "chequeBookFiftyLeavesNotice": MessageLookupByLibrary.simpleMessage(
            "For individuals, a 50-leaf cheque book is available after the third year."),
        "chequeBookIssueFee":
            MessageLookupByLibrary.simpleMessage("Cheque book issuance fee"),
        "chequeBookLeafCount":
            MessageLookupByLibrary.simpleMessage("Number of leaves"),
        "chequeBookLeafCountHint": MessageLookupByLibrary.simpleMessage(
            "Select the number of cheque leaves"),
        "chequeBookLegalRecipientPrompt": MessageLookupByLibrary.simpleMessage(
            "Enter the cheque book recipient’s details"),
        "chequeBookLinkUnavailable": MessageLookupByLibrary.simpleMessage(
            "A browser could not be opened on this device."),
        "chequeBookMissingNotice": MessageLookupByLibrary.simpleMessage(
            "If this address is correct, register it in the housing registry before requesting a cheque book."),
        "chequeBookMockComplete": MessageLookupByLibrary.simpleMessage(
            "Demo request recorded. No real cheque book was issued and no payment was taken."),
        "chequeBookMultipleMissingNotice": MessageLookupByLibrary.simpleMessage(
            "Register your correct address in the housing registry or remove your extra addresses."),
        "chequeBookMyAddresses":
            MessageLookupByLibrary.simpleMessage("My addresses"),
        "chequeBookNextConfirmation": MessageLookupByLibrary.simpleMessage(
            "Next: Confirm details and pay fees"),
        "chequeBookNextDelivery":
            MessageLookupByLibrary.simpleMessage("Next: Delivery details"),
        "chequeBookNextResidency": MessageLookupByLibrary.simpleMessage(
            "Next: Housing registry check"),
        "chequeBookNotRegistered":
            MessageLookupByLibrary.simpleMessage("Not registered"),
        "chequeBookOpenedAt":
            MessageLookupByLibrary.simpleMessage("Account opening date:"),
        "chequeBookRecipientName":
            MessageLookupByLibrary.simpleMessage("Full name"),
        "chequeBookRecipientNameHint": MessageLookupByLibrary.simpleMessage(
            "Enter the recipient’s full name"),
        "chequeBookRecipientNameInvalid":
            MessageLookupByLibrary.simpleMessage("Enter a full name."),
        "chequeBookRecipientNationalId":
            MessageLookupByLibrary.simpleMessage("National ID"),
        "chequeBookRecipientNationalIdHint":
            MessageLookupByLibrary.simpleMessage(
                "Enter the recipient’s national ID"),
        "chequeBookRegistered":
            MessageLookupByLibrary.simpleMessage("Registered"),
        "chequeBookRegistryHost":
            MessageLookupByLibrary.simpleMessage("amlak.mrud.ir"),
        "chequeBookRegistryName":
            MessageLookupByLibrary.simpleMessage("housing registry"),
        "chequeBookRegistryUrlLabel":
            MessageLookupByLibrary.simpleMessage("Housing registry website:"),
        "chequeBookResidence":
            MessageLookupByLibrary.simpleMessage("Your residential address:"),
        "chequeBookResidences":
            MessageLookupByLibrary.simpleMessage("Your residential addresses:"),
        "chequeBookResidencyStep":
            MessageLookupByLibrary.simpleMessage("Housing registry check"),
        "chequeBookResidencyWarningEnd":
            MessageLookupByLibrary.simpleMessage("."),
        "chequeBookResidencyWarningStart": MessageLookupByLibrary.simpleMessage(
            "Your residential address is not verified in the "),
        "chequeBookSelectionPrompt": MessageLookupByLibrary.simpleMessage(
            "Select your current account and number of cheque leaves."),
        "chequeBookSelectionStep":
            MessageLookupByLibrary.simpleMessage("Cheque book details"),
        "chequeBookTitle":
            MessageLookupByLibrary.simpleMessage("Request a cheque book"),
        "chequeBookUsedLeavesNotice": MessageLookupByLibrary.simpleMessage(
            "At least 80% of your previous cheque book leaves must have been returned to the bank."),
        "chequeCancelAllReasons":
            MessageLookupByLibrary.simpleMessage("Apply one reason to all"),
        "chequeCancelAllReasonsTitle":
            MessageLookupByLibrary.simpleMessage("Select a reason for all"),
        "chequeCancelChequesPrompt": MessageLookupByLibrary.simpleMessage(
            "Select the cheques to cancel"),
        "chequeCancelChequesStep":
            MessageLookupByLibrary.simpleMessage("Select cheques"),
        "chequeCancelChoose": MessageLookupByLibrary.simpleMessage("Select"),
        "chequeCancelConfirmationStep":
            MessageLookupByLibrary.simpleMessage("Download letter and submit"),
        "chequeCancelDamaged":
            MessageLookupByLibrary.simpleMessage("Damaged — unused"),
        "chequeCancelDepositHint":
            MessageLookupByLibrary.simpleMessage("Select a deposit"),
        "chequeCancelDigital": MessageLookupByLibrary.simpleMessage("Digital"),
        "chequeCancelDownload": MessageLookupByLibrary.simpleMessage(
            "Save letter for postal delivery"),
        "chequeCancelEmpty":
            MessageLookupByLibrary.simpleMessage("No results found"),
        "chequeCancelJudicial":
            MessageLookupByLibrary.simpleMessage("Judicial authority order"),
        "chequeCancelLetterPrompt": MessageLookupByLibrary.simpleMessage(
            "To cancel the cheques, download the letter below, then submit your request."),
        "chequeCancelMailInstruction": MessageLookupByLibrary.simpleMessage(
            "Print the downloaded letter and deliver it with the listed cheques to an authorized post office for cancellation."),
        "chequeCancelMockComplete": MessageLookupByLibrary.simpleMessage(
            "Demo cancellation request recorded. No bank cheque was cancelled."),
        "chequeCancelNumber":
            MessageLookupByLibrary.simpleMessage("Cheque number"),
        "chequeCancelPaper": MessageLookupByLibrary.simpleMessage("Paper"),
        "chequeCancelReason":
            MessageLookupByLibrary.simpleMessage("Cancellation reason"),
        "chequeCancelReasonHint":
            MessageLookupByLibrary.simpleMessage("Select cancellation reason"),
        "chequeCancelReasonsPrompt": MessageLookupByLibrary.simpleMessage(
            "Select the cancellation reasons"),
        "chequeCancelReasonsStep":
            MessageLookupByLibrary.simpleMessage("Select cancellation reasons"),
        "chequeCancelRemove":
            MessageLookupByLibrary.simpleMessage("Yes, remove"),
        "chequeCancelRemovePrompt": MessageLookupByLibrary.simpleMessage(
            "Remove this cheque from the cancellation list?"),
        "chequeCancelReview":
            MessageLookupByLibrary.simpleMessage("Selected cheques"),
        "chequeCancelSayad": MessageLookupByLibrary.simpleMessage("Sayad ID"),
        "chequeCancelSearchHint": MessageLookupByLibrary.simpleMessage(
            "Search by cheque number or Sayad ID"),
        "chequeCancelSelectionNotice": MessageLookupByLibrary.simpleMessage(
            "Each request can include cheques from one deposit and one type (digital or paper)."),
        "chequeCancelSelectionPrompt": MessageLookupByLibrary.simpleMessage(
            "Select the deposit and type of cheques to cancel."),
        "chequeCancelSelectionStep": MessageLookupByLibrary.simpleMessage(
            "Select deposit and cheque type"),
        "chequeCancelTitle":
            MessageLookupByLibrary.simpleMessage("Cancel cheques"),
        "chequeCancelType": MessageLookupByLibrary.simpleMessage("Cheque type"),
        "chequeCancelTypeHint":
            MessageLookupByLibrary.simpleMessage("Select cheque type"),
        "chequeCityHint": MessageLookupByLibrary.simpleMessage("Select a city"),
        "chequeCityLabel": MessageLookupByLibrary.simpleMessage("City*"),
        "chequeCitySummary": MessageLookupByLibrary.simpleMessage("City"),
        "chequeClearanceIntro": MessageLookupByLibrary.simpleMessage(
            "Enter the cheque number, linked deposit and request reason."),
        "chequeClearanceTitle":
            MessageLookupByLibrary.simpleMessage("Clear cheque record"),
        "chequeConsentConditions":
            MessageLookupByLibrary.simpleMessage("View conditions"),
        "chequeConsentNotes": MessageLookupByLibrary.simpleMessage("Notes"),
        "chequeConsentNotice": MessageLookupByLibrary.simpleMessage(
            "The notarized consent must exactly match the attached conditions; otherwise it cannot be accepted."),
        "chequeConsentSample": MessageLookupByLibrary.simpleMessage(
            "Sample notarized consent text:"),
        "chequeContentUnavailable": MessageLookupByLibrary.simpleMessage(
            "This content is not ready yet."),
        "chequeDepositHint": MessageLookupByLibrary.simpleMessage(
            "Select the deposit linked to the cheque"),
        "chequeDepositLabel": MessageLookupByLibrary.simpleMessage("Deposit"),
        "chequeDocumentConsent":
            MessageLookupByLibrary.simpleMessage("Original notarized consent"),
        "chequeDocumentJudicial":
            MessageLookupByLibrary.simpleMessage("Original judicial letter"),
        "chequeDocumentOriginal":
            MessageLookupByLibrary.simpleMessage("Original cheque"),
        "chequeDocumentsTitle": MessageLookupByLibrary.simpleMessage(
            "Documents to deliver to the post office:"),
        "chequeDownloadSample":
            MessageLookupByLibrary.simpleMessage("Download sample"),
        "chequeJudicialNumber":
            MessageLookupByLibrary.simpleMessage("Judicial letter number"),
        "chequeJudicialNumberHint": MessageLookupByLibrary.simpleMessage(
            "Enter the judicial letter number"),
        "chequeJudicialNumberInvalid": MessageLookupByLibrary.simpleMessage(
            "Enter the judicial letter number using digits."),
        "chequeMailingAddressTitle": MessageLookupByLibrary.simpleMessage(
            "Address to write on the envelope for postal delivery:"),
        "chequeMailingInstruction": MessageLookupByLibrary.simpleMessage(
            "The post office will package the documents on delivery."),
        "chequeMockComplete": MessageLookupByLibrary.simpleMessage(
            "Demo request submitted; no real cheque record has been cleared."),
        "chequeNoPostRequired": MessageLookupByLibrary.simpleMessage(
            "No postal delivery is required."),
        "chequeNumberHint":
            MessageLookupByLibrary.simpleMessage("Enter the cheque number"),
        "chequeNumberInvalid": MessageLookupByLibrary.simpleMessage(
            "Enter the cheque number using digits and an optional /."),
        "chequeNumberLabel":
            MessageLookupByLibrary.simpleMessage("Cheque number"),
        "chequeNumberNotFound": MessageLookupByLibrary.simpleMessage(
            "The entered number is not in your cheque list"),
        "chequePostalAction": MessageLookupByLibrary.simpleMessage(
            "Find an authorized post office"),
        "chequePostalEmpty": MessageLookupByLibrary.simpleMessage(
            "No post office is available for this city in the demo data."),
        "chequePostalFailure": MessageLookupByLibrary.simpleMessage(
            "Could not retrieve post offices. Try again."),
        "chequePostalSearch": MessageLookupByLibrary.simpleMessage("Search"),
        "chequePostalSearchAgain":
            MessageLookupByLibrary.simpleMessage("Search again"),
        "chequePostalShare": MessageLookupByLibrary.simpleMessage("Share"),
        "chequePostalTitle": MessageLookupByLibrary.simpleMessage(
            "Nearest authorized post office"),
        "chequeProvinceHint":
            MessageLookupByLibrary.simpleMessage("Select a province"),
        "chequeProvinceLabel":
            MessageLookupByLibrary.simpleMessage("Province*"),
        "chequeProvinceSummary":
            MessageLookupByLibrary.simpleMessage("Province"),
        "chequeReasonConsent":
            MessageLookupByLibrary.simpleMessage("Notarized consent"),
        "chequeReasonDepositAndBlock": MessageLookupByLibrary.simpleMessage(
            "Deposit funds and block the amount"),
        "chequeReasonHint":
            MessageLookupByLibrary.simpleMessage("Select a request reason"),
        "chequeReasonJudicial":
            MessageLookupByLibrary.simpleMessage("Judicial letter"),
        "chequeReasonLabel":
            MessageLookupByLibrary.simpleMessage("Request reason"),
        "chequeReasonOlderThanThreeYears": MessageLookupByLibrary.simpleMessage(
            "Cheque record older than three years"),
        "chequeReasonOriginal":
            MessageLookupByLibrary.simpleMessage("Provide the original cheque"),
        "chequeReasonPartialPayment": MessageLookupByLibrary.simpleMessage(
            "Certificate of partial non-payment"),
        "chequeRequestComplete":
            MessageLookupByLibrary.simpleMessage("Request submitted."),
        "chequeShareUnavailable": MessageLookupByLibrary.simpleMessage(
            "Sharing is unavailable on this device."),
        "chequeSubmit":
            MessageLookupByLibrary.simpleMessage("Confirm and submit request"),
        "chequeSubmitFailure": MessageLookupByLibrary.simpleMessage(
            "The request could not be submitted. Try again."),
        "chequeTerms":
            MessageLookupByLibrary.simpleMessage("Terms and conditions"),
        "chequeTermsPrompt": MessageLookupByLibrary.simpleMessage(
            "I have read and accept this request."),
        "closeLabel": MessageLookupByLibrary.simpleMessage("Close"),
        "consolidateDepositCredit":
            MessageLookupByLibrary.simpleMessage("Consolidate deposit credit"),
        "continuousAll": MessageLookupByLibrary.simpleMessage("All credit"),
        "continuousAmount":
            MessageLookupByLibrary.simpleMessage("Credit transfer amount*"),
        "continuousAmountHint":
            MessageLookupByLibrary.simpleMessage("Enter the credit amount."),
        "continuousApply": MessageLookupByLibrary.simpleMessage("Confirm"),
        "continuousCancelOne":
            MessageLookupByLibrary.simpleMessage("Cancel support"),
        "continuousCancelOneBody": m2,
        "continuousCancelOneConfirm":
            MessageLookupByLibrary.simpleMessage("Yes, cancel"),
        "continuousCancelPlan":
            MessageLookupByLibrary.simpleMessage("Cancel entire plan"),
        "continuousCancelPlanBody": m3,
        "continuousCancelPlanConfirm":
            MessageLookupByLibrary.simpleMessage("Yes, cancel all"),
        "continuousCancelPlanTitle": MessageLookupByLibrary.simpleMessage(
            "Cancel continuous support plan"),
        "continuousCancelled":
            MessageLookupByLibrary.simpleMessage("Cancelled"),
        "continuousCancelledAt":
            MessageLookupByLibrary.simpleMessage("Cancellation date:"),
        "continuousClearDeposit":
            MessageLookupByLibrary.simpleMessage("Clear deposit number"),
        "continuousCount": MessageLookupByLibrary.simpleMessage(
            "Number of support transfers*"),
        "continuousCountHint": MessageLookupByLibrary.simpleMessage(
            "Enter the number of transfers."),
        "continuousCountLabel":
            MessageLookupByLibrary.simpleMessage("Number of transfers:"),
        "continuousCreditDescription": m4,
        "continuousCreditPeriod":
            MessageLookupByLibrary.simpleMessage("Credit amount and period:"),
        "continuousDateHint": MessageLookupByLibrary.simpleMessage(
            "Select the support start date."),
        "continuousDays": MessageLookupByLibrary.simpleMessage("days"),
        "continuousDescriptionHint": MessageLookupByLibrary.simpleMessage(
            "Add any comments about this request…"),
        "continuousDetailsTitle":
            MessageLookupByLibrary.simpleMessage("Continuous support details"),
        "continuousEndDate":
            MessageLookupByLibrary.simpleMessage("Support end date:"),
        "continuousEndLabel": MessageLookupByLibrary.simpleMessage("End date:"),
        "continuousEvery": MessageLookupByLibrary.simpleMessage("Every"),
        "continuousFutureRequired": MessageLookupByLibrary.simpleMessage(
            "The support start time must be in the future."),
        "continuousIdentityIntro": MessageLookupByLibrary.simpleMessage(
            "To start continuous support, select your source deposit."),
        "continuousIdentityStep":
            MessageLookupByLibrary.simpleMessage("Select source and recipient"),
        "continuousInterval":
            MessageLookupByLibrary.simpleMessage("Transfer interval*"),
        "continuousMidnight":
            MessageLookupByLibrary.simpleMessage("Midnight (00:00)"),
        "continuousMonths":
            MessageLookupByLibrary.simpleMessage("Repayment period*"),
        "continuousMonthsHint":
            MessageLookupByLibrary.simpleMessage("Enter the repayment period"),
        "continuousMyDeposit":
            MessageLookupByLibrary.simpleMessage("Your deposit:"),
        "continuousNationalId":
            MessageLookupByLibrary.simpleMessage("Recipient national ID*"),
        "continuousNationalIdHint": MessageLookupByLibrary.simpleMessage(
            "Enter the recipient national ID"),
        "continuousNextReview":
            MessageLookupByLibrary.simpleMessage("Next: review and submit"),
        "continuousNextSchedule":
            MessageLookupByLibrary.simpleMessage("Next: support details"),
        "continuousNumberInvalid": MessageLookupByLibrary.simpleMessage(
            "The value is outside the allowed range."),
        "continuousOrdinary": MessageLookupByLibrary.simpleMessage(
            "Regular deposit: another person"),
        "continuousOrganization": MessageLookupByLibrary.simpleMessage(
            "Special deposit: Qard al-Hasan supporters"),
        "continuousOrganizationHint": MessageLookupByLibrary.simpleMessage(
            "Select the supported organization"),
        "continuousOrganizationLabel":
            MessageLookupByLibrary.simpleMessage("Supported organization*"),
        "continuousPeriodLabel":
            MessageLookupByLibrary.simpleMessage("Transfer interval:"),
        "continuousReceipt": MessageLookupByLibrary.simpleMessage(
            "Your continuous support request was registered. Track it in My requests."),
        "continuousRecipientDeposit":
            MessageLookupByLibrary.simpleMessage("Recipient deposit number*"),
        "continuousRecipientDepositHint": MessageLookupByLibrary.simpleMessage(
            "Enter the recipient deposit number"),
        "continuousRecipientDepositLabel":
            MessageLookupByLibrary.simpleMessage("Recipient deposit:"),
        "continuousRecipientIntro": MessageLookupByLibrary.simpleMessage(
            "Enter the support recipient details."),
        "continuousRecipientKind":
            MessageLookupByLibrary.simpleMessage("Recipient type*"),
        "continuousRecipientLabel":
            MessageLookupByLibrary.simpleMessage("Recipient:"),
        "continuousRecipientName":
            MessageLookupByLibrary.simpleMessage("Support recipient:"),
        "continuousRecipientNameLabel":
            MessageLookupByLibrary.simpleMessage("Recipient name:"),
        "continuousReportsEmpty": MessageLookupByLibrary.simpleMessage(
            "You have not registered continuous support in the past three months."),
        "continuousReportsIntro": MessageLookupByLibrary.simpleMessage(
            "View registered continuous support plans and manage their scheduled transfers."),
        "continuousReportsTitle":
            MessageLookupByLibrary.simpleMessage("Continuous support reports"),
        "continuousReviewAmount":
            MessageLookupByLibrary.simpleMessage("Credit transfer amount"),
        "continuousReviewCount":
            MessageLookupByLibrary.simpleMessage("Number of transfers"),
        "continuousReviewEnd":
            MessageLookupByLibrary.simpleMessage("Support end date"),
        "continuousReviewInterval":
            MessageLookupByLibrary.simpleMessage("Transfer interval"),
        "continuousReviewIntro": MessageLookupByLibrary.simpleMessage(
            "Review the information and confirm your continuous support request."),
        "continuousReviewMonths":
            MessageLookupByLibrary.simpleMessage("Repayment period"),
        "continuousReviewRecipient":
            MessageLookupByLibrary.simpleMessage("Recipient deposit"),
        "continuousReviewSource":
            MessageLookupByLibrary.simpleMessage("Supporter deposit"),
        "continuousReviewStart":
            MessageLookupByLibrary.simpleMessage("Support start time"),
        "continuousReviewStep":
            MessageLookupByLibrary.simpleMessage("Review and submit"),
        "continuousScheduleStep":
            MessageLookupByLibrary.simpleMessage("Configure support details"),
        "continuousSms": MessageLookupByLibrary.simpleMessage(
            "Send an SMS notification to me and the recipient for each credit transfer."),
        "continuousSource":
            MessageLookupByLibrary.simpleMessage("Supporter deposit*"),
        "continuousSourceHint":
            MessageLookupByLibrary.simpleMessage("Select your deposit"),
        "continuousStartDate":
            MessageLookupByLibrary.simpleMessage("Start date*"),
        "continuousStartLabel":
            MessageLookupByLibrary.simpleMessage("Start date:"),
        "continuousStatusLabel":
            MessageLookupByLibrary.simpleMessage("Status:"),
        "continuousTime":
            MessageLookupByLibrary.simpleMessage("Transfer time*"),
        "continuousTimeHint": MessageLookupByLibrary.simpleMessage(
            "Select the support transfer time"),
        "continuousTimeInvalid": MessageLookupByLibrary.simpleMessage(
            "Enter a valid time in HH:MM format."),
        "continuousTimes": MessageLookupByLibrary.simpleMessage("times"),
        "continuousTitle":
            MessageLookupByLibrary.simpleMessage("Continuous support"),
        "continuousTransferType":
            MessageLookupByLibrary.simpleMessage("Transfer type*"),
        "continuousTransferred":
            MessageLookupByLibrary.simpleMessage("Automatically registered"),
        "continuousTransferredAt":
            MessageLookupByLibrary.simpleMessage("Transfer date:"),
        "continuousWaiting": MessageLookupByLibrary.simpleMessage("Pending"),
        "dashboardAddFavorites":
            MessageLookupByLibrary.simpleMessage("Add favorite services"),
        "dashboardAddService":
            MessageLookupByLibrary.simpleMessage("Add a new service"),
        "dashboardAddresses":
            MessageLookupByLibrary.simpleMessage("Manage addresses"),
        "dashboardAgentSettings":
            MessageLookupByLibrary.simpleMessage("Agent settings"),
        "dashboardAllServices":
            MessageLookupByLibrary.simpleMessage("All services"),
        "dashboardAssistant":
            MessageLookupByLibrary.simpleMessage("AI assistant"),
        "dashboardBankServices":
            MessageLookupByLibrary.simpleMessage("Resalat Bank services"),
        "dashboardBlockDeposit":
            MessageLookupByLibrary.simpleMessage("Block deposit"),
        "dashboardCancel": MessageLookupByLibrary.simpleMessage("Cancel"),
        "dashboardCancelCheque":
            MessageLookupByLibrary.simpleMessage("Cancel cheque"),
        "dashboardCardsList":
            MessageLookupByLibrary.simpleMessage("Cards list"),
        "dashboardCardsTab": MessageLookupByLibrary.simpleMessage("Cards"),
        "dashboardChangeIdentity":
            MessageLookupByLibrary.simpleMessage("Change identity details"),
        "dashboardChangePhone":
            MessageLookupByLibrary.simpleMessage("Change mobile number"),
        "dashboardChequeServices":
            MessageLookupByLibrary.simpleMessage("Cheques"),
        "dashboardClearCheque":
            MessageLookupByLibrary.simpleMessage("Clear cheque record"),
        "dashboardCloseExtras":
            MessageLookupByLibrary.simpleMessage("Close surplus deposits"),
        "dashboardConfirm": MessageLookupByLibrary.simpleMessage("Confirm"),
        "dashboardCorrectInstallments":
            MessageLookupByLibrary.simpleMessage("Correct paid installments"),
        "dashboardCustomize":
            MessageLookupByLibrary.simpleMessage("Customize services"),
        "dashboardDeferLoan":
            MessageLookupByLibrary.simpleMessage("Defer loan"),
        "dashboardDepositsList":
            MessageLookupByLibrary.simpleMessage("Deposits list"),
        "dashboardDepositsTab":
            MessageLookupByLibrary.simpleMessage("Deposits"),
        "dashboardEdit": MessageLookupByLibrary.simpleMessage("Edit"),
        "dashboardEmpty":
            MessageLookupByLibrary.simpleMessage("No information to display"),
        "dashboardEstimateCredit":
            MessageLookupByLibrary.simpleMessage("Estimate loan credit"),
        "dashboardExpiredGift": MessageLookupByLibrary.simpleMessage(
            "Transfer expired gift card balance"),
        "dashboardFavoritesLimit": MessageLookupByLibrary.simpleMessage(
            "You can select up to 8 services."),
        "dashboardGreeting":
            MessageLookupByLibrary.simpleMessage("Good morning, Mani"),
        "dashboardIdentityServices":
            MessageLookupByLibrary.simpleMessage("Personal information"),
        "dashboardJobInformation":
            MessageLookupByLibrary.simpleMessage("Manage occupation"),
        "dashboardLoadError": MessageLookupByLibrary.simpleMessage(
            "Could not load your information"),
        "dashboardLoading": MessageLookupByLibrary.simpleMessage("Loading…"),
        "dashboardLoanReport":
            MessageLookupByLibrary.simpleMessage("Loan referral report"),
        "dashboardLoansTab": MessageLookupByLibrary.simpleMessage("Loans"),
        "dashboardLocalTransfer":
            MessageLookupByLibrary.simpleMessage("On-site transfer"),
        "dashboardManageInstallments": MessageLookupByLibrary.simpleMessage(
            "Manage installment deductions"),
        "dashboardModernBanking":
            MessageLookupByLibrary.simpleMessage("Modern banking"),
        "dashboardMyLoans": MessageLookupByLibrary.simpleMessage("My loans"),
        "dashboardNoServices":
            MessageLookupByLibrary.simpleMessage("No services found"),
        "dashboardOpenCurrent":
            MessageLookupByLibrary.simpleMessage("Open current account"),
        "dashboardPhoneBank":
            MessageLookupByLibrary.simpleMessage("Phone banking"),
        "dashboardPromptCard": MessageLookupByLibrary.simpleMessage(
            "How do I get a Resalat card?"),
        "dashboardPromptCertificate": MessageLookupByLibrary.simpleMessage(
            "I need a financial certificate…"),
        "dashboardPromptHint":
            MessageLookupByLibrary.simpleMessage("Write your question..."),
        "dashboardRemoveService":
            MessageLookupByLibrary.simpleMessage("Remove"),
        "dashboardRequestDate":
            MessageLookupByLibrary.simpleMessage("2024/09/16 | 12:45"),
        "dashboardRequestNumber":
            MessageLookupByLibrary.simpleMessage("137/487567"),
        "dashboardRequestServices":
            MessageLookupByLibrary.simpleMessage("My requests"),
        "dashboardRequestTitle": MessageLookupByLibrary.simpleMessage(
            "Request to change the installment deposit"),
        "dashboardRequests":
            MessageLookupByLibrary.simpleMessage("My requests"),
        "dashboardResetConfirm":
            MessageLookupByLibrary.simpleMessage("Reset settings"),
        "dashboardResetDescription": MessageLookupByLibrary.simpleMessage(
            "Resetting settings removes your changes and restores the original configuration.\nAre you sure you want to reset?"),
        "dashboardResetTitle":
            MessageLookupByLibrary.simpleMessage("Reset settings"),
        "dashboardResoDescription": MessageLookupByLibrary.simpleMessage(
            "Reso does more than answer; it takes action."),
        "dashboardResoTitle":
            MessageLookupByLibrary.simpleMessage("Leave it to Reso!"),
        "dashboardRetry": MessageLookupByLibrary.simpleMessage("Try again"),
        "dashboardSearchHint": MessageLookupByLibrary.simpleMessage("Search"),
        "dashboardSendPrompt":
            MessageLookupByLibrary.simpleMessage("Send question"),
        "dashboardTab": MessageLookupByLibrary.simpleMessage("Dashboard"),
        "dashboardTransferServices":
            MessageLookupByLibrary.simpleMessage("Transfers"),
        "dashboardUnblockCard":
            MessageLookupByLibrary.simpleMessage("Unblock card"),
        "dashboardUnblockDeposit":
            MessageLookupByLibrary.simpleMessage("Unblock deposit"),
        "dashboardViewAll": MessageLookupByLibrary.simpleMessage("View all"),
        "dashboardVirtualCard":
            MessageLookupByLibrary.simpleMessage("Request virtual card"),
        "dashboardWalletBalance":
            MessageLookupByLibrary.simpleMessage("1,200,000"),
        "dashboardWalletCharge":
            MessageLookupByLibrary.simpleMessage("Add funds"),
        "dashboardWalletDeposit": MessageLookupByLibrary.simpleMessage(
            "Change linked wallet deposit"),
        "dashboardWalletHistory":
            MessageLookupByLibrary.simpleMessage("Wallet history"),
        "dashboardWalletInfo":
            MessageLookupByLibrary.simpleMessage("Wallet information"),
        "dashboardWalletServices":
            MessageLookupByLibrary.simpleMessage("Wallet"),
        "dashboardWalletTransfer":
            MessageLookupByLibrary.simpleMessage("Wallet to wallet transfer"),
        "dashboardWalletWithdraw":
            MessageLookupByLibrary.simpleMessage("Withdraw funds"),
        "dashboardWelcomeMessage": MessageLookupByLibrary.simpleMessage(
            "Welcome to the Resalat Virtual Counter"),
        "dashboardYourFavorites":
            MessageLookupByLibrary.simpleMessage("Your favorites"),
        "debitAddAction":
            MessageLookupByLibrary.simpleMessage("Add backing deposit"),
        "debitAddIntro": MessageLookupByLibrary.simpleMessage(
            "Inquire using the loan file number and borrower national ID, then choose your backing deposits. Registered changes take effect tomorrow."),
        "debitAddReceipt": m5,
        "debitAddTitle":
            MessageLookupByLibrary.simpleMessage("Add loan backing deposits"),
        "debitBackingCount":
            MessageLookupByLibrary.simpleMessage("Backing deposits:"),
        "debitBorrowerBadge": MessageLookupByLibrary.simpleMessage("Borrower"),
        "debitBorrowerLabel":
            MessageLookupByLibrary.simpleMessage("Borrower name:"),
        "debitClearLoanNumber":
            MessageLookupByLibrary.simpleMessage("Clear loan number"),
        "debitClearNationalId":
            MessageLookupByLibrary.simpleMessage("Clear national ID"),
        "debitCurrentDeposit":
            MessageLookupByLibrary.simpleMessage("Current deposit"),
        "debitDailyLimit": MessageLookupByLibrary.simpleMessage(
            "A priority change was registered for this loan today. Another change is available next bank day."),
        "debitDeleteConfirm":
            MessageLookupByLibrary.simpleMessage("Remove from list"),
        "debitDeleteMineBody": m6,
        "debitDeleteOtherBody": m7,
        "debitDeleteTitle":
            MessageLookupByLibrary.simpleMessage("Remove from draft list"),
        "debitDepositNumber":
            MessageLookupByLibrary.simpleMessage("Deposit number:"),
        "debitDetailsTitle":
            MessageLookupByLibrary.simpleMessage("Loan backing deposits"),
        "debitDragHandle":
            MessageLookupByLibrary.simpleMessage("Move deposit priority"),
        "debitEditOthersTitle":
            MessageLookupByLibrary.simpleMessage("Edit deposit priorities"),
        "debitEditPriority":
            MessageLookupByLibrary.simpleMessage("Edit deposit priorities"),
        "debitEditTitle":
            MessageLookupByLibrary.simpleMessage("Edit loan backing deposits"),
        "debitEmpty":
            MessageLookupByLibrary.simpleMessage("No loans to display."),
        "debitFirstDeposit":
            MessageLookupByLibrary.simpleMessage("First deposit:"),
        "debitFirstPriorityHint": MessageLookupByLibrary.simpleMessage(
            "Choose your first-priority deposit"),
        "debitFirstPriorityRequired":
            MessageLookupByLibrary.simpleMessage("First-priority deposit*"),
        "debitInquire":
            MessageLookupByLibrary.simpleMessage("Inquire information"),
        "debitInstallmentLabel":
            MessageLookupByLibrary.simpleMessage("Each installment:"),
        "debitInterestFreeDeposit":
            MessageLookupByLibrary.simpleMessage("Interest-free deposit"),
        "debitInvalidPosition": MessageLookupByLibrary.simpleMessage(
            "Place your deposits only before or after borrower deposits."),
        "debitLoanNumberHint":
            MessageLookupByLibrary.simpleMessage("Enter loan file number"),
        "debitLoanNumberInvalid":
            MessageLookupByLibrary.simpleMessage("Invalid loan file number."),
        "debitLoanNumberLabel":
            MessageLookupByLibrary.simpleMessage("Loan file number:"),
        "debitLoanNumberRequired":
            MessageLookupByLibrary.simpleMessage("Loan file number*"),
        "debitMyLoansTab":
            MessageLookupByLibrary.simpleMessage("Deposits backing my loans"),
        "debitNationalIdHint":
            MessageLookupByLibrary.simpleMessage("Enter borrower national ID"),
        "debitNationalIdRequired":
            MessageLookupByLibrary.simpleMessage("Borrower national ID*"),
        "debitNoEligibleDeposits": MessageLookupByLibrary.simpleMessage(
            "No eligible deposit can be added to this loan."),
        "debitNoSecondPriority":
            MessageLookupByLibrary.simpleMessage("No second deposit"),
        "debitOtherDetailsTitle": MessageLookupByLibrary.simpleMessage(
            "Deposits backing another loan"),
        "debitOtherEditIntro": MessageLookupByLibrary.simpleMessage(
            "Priorities can be changed once per loan per day.\nDrag only your own deposits to allowed positions before or after borrower deposits."),
        "debitOtherReceipt": m8,
        "debitOthersTab":
            MessageLookupByLibrary.simpleMessage("My deposits backing others"),
        "debitOverviewIntro": MessageLookupByLibrary.simpleMessage(
            "Linked deposit information reflects the latest state through yesterday. Changes registered today take effect tomorrow."),
        "debitOwnEditIntro": MessageLookupByLibrary.simpleMessage(
            "Priorities can be changed once per loan per day.\nDrag the handle (≡) on the right of a card to reorder it."),
        "debitOwnReceipt": MessageLookupByLibrary.simpleMessage(
            "Your backing deposit changes were registered and take effect tomorrow. Track the request in My request reports."),
        "debitPendingNotice": MessageLookupByLibrary.simpleMessage(
            "A change request is registered and takes effect tomorrow. A new priority request is allowed once per day."),
        "debitPendingRemoval":
            MessageLookupByLibrary.simpleMessage("Pending removal"),
        "debitRemainingLabel":
            MessageLookupByLibrary.simpleMessage("Remaining installments:"),
        "debitSecondDeposit":
            MessageLookupByLibrary.simpleMessage("Second deposit:"),
        "debitSecondPriority":
            MessageLookupByLibrary.simpleMessage("Second-priority deposit"),
        "debitSecondPriorityHint": MessageLookupByLibrary.simpleMessage(
            "Choose your second-priority deposit"),
        "debitSubmitChanges":
            MessageLookupByLibrary.simpleMessage("Confirm changes"),
        "debitTitle": MessageLookupByLibrary.simpleMessage(
            "Installment debit management"),
        "debitViewEdit": MessageLookupByLibrary.simpleMessage("View and edit"),
        "debitYourDeposit":
            MessageLookupByLibrary.simpleMessage("Your deposit"),
        "debitYourFirstDeposit":
            MessageLookupByLibrary.simpleMessage("Your first deposit:"),
        "debitYourSecondDeposit":
            MessageLookupByLibrary.simpleMessage("Your second deposit:"),
        "depositBlockIntro": MessageLookupByLibrary.simpleMessage(
            "Select a deposit and the reason for blocking it"),
        "depositBlockTitle":
            MessageLookupByLibrary.simpleMessage("Block deposit"),
        "depositBlockedDate":
            MessageLookupByLibrary.simpleMessage("Date blocked"),
        "depositBlockedReason":
            MessageLookupByLibrary.simpleMessage("Blocking reason"),
        "depositCreditBalance":
            MessageLookupByLibrary.simpleMessage("10-month credit:"),
        "depositCreditContinue":
            MessageLookupByLibrary.simpleMessage("Confirm and continue"),
        "depositCreditCurrent":
            MessageLookupByLibrary.simpleMessage("Current deposit"),
        "depositCreditDescription":
            MessageLookupByLibrary.simpleMessage("Description"),
        "depositCreditDescriptionHint":
            MessageLookupByLibrary.simpleMessage("Enter a description..."),
        "depositCreditDestinationIntro": MessageLookupByLibrary.simpleMessage(
            "Your deposits and their current credit are listed below. Select the destination deposit where you want to consolidate credit."),
        "depositCreditDestinationLabel":
            MessageLookupByLibrary.simpleMessage("Destination deposit:"),
        "depositCreditDestinationStep":
            MessageLookupByLibrary.simpleMessage("Select destination deposit"),
        "depositCreditEmpty": MessageLookupByLibrary.simpleMessage(
            "No deposits are available for credit management."),
        "depositCreditEnd": MessageLookupByLibrary.simpleMessage("Finish"),
        "depositCreditInterestFree":
            MessageLookupByLibrary.simpleMessage("Interest-free deposit"),
        "depositCreditMenu":
            MessageLookupByLibrary.simpleMessage("Deposit credit management"),
        "depositCreditNext": MessageLookupByLibrary.simpleMessage("Next step"),
        "depositCreditNextReview":
            MessageLookupByLibrary.simpleMessage("Next: review and submit"),
        "depositCreditNextSources": MessageLookupByLibrary.simpleMessage(
            "Next: select source deposits"),
        "depositCreditNoAmount": MessageLookupByLibrary.simpleMessage("- rial"),
        "depositCreditNoSources": MessageLookupByLibrary.simpleMessage(
            "No source deposits have transferable credit."),
        "depositCreditReceipt": MessageLookupByLibrary.simpleMessage(
            "Your deposit credit transfer request was submitted. Follow its status in My request reports."),
        "depositCreditReports":
            MessageLookupByLibrary.simpleMessage("My request reports"),
        "depositCreditReviewIntro": MessageLookupByLibrary.simpleMessage(
            "Review the information and confirm your credit consolidation request."),
        "depositCreditReviewStep":
            MessageLookupByLibrary.simpleMessage("Review and submit"),
        "depositCreditSelectedTotal":
            MessageLookupByLibrary.simpleMessage("Total selected credit:"),
        "depositCreditSourceDetails":
            MessageLookupByLibrary.simpleMessage("Source deposit details"),
        "depositCreditSourcesIntro": MessageLookupByLibrary.simpleMessage(
            "Select source deposits and specify the credit amount to transfer from each deposit."),
        "depositCreditSourcesStep":
            MessageLookupByLibrary.simpleMessage("Select source deposits"),
        "depositCreditTitle": MessageLookupByLibrary.simpleMessage(
            "My deposit credit management"),
        "depositCreditTomanAmount": m9,
        "depositCreditTotalTransfer": MessageLookupByLibrary.simpleMessage(
            "Total transferred credit (10 months):"),
        "depositCreditTransferAll": MessageLookupByLibrary.simpleMessage(
            "Transfer all available credit from all deposits"),
        "depositCreditTransferAmount": MessageLookupByLibrary.simpleMessage(
            "Credit to transfer (10 months)"),
        "depositCreditTransferredAmount": MessageLookupByLibrary.simpleMessage(
            "Transferred amount (10 months):"),
        "depositCreditTypeLabel":
            MessageLookupByLibrary.simpleMessage("Deposit type:"),
        "depositListAccountDetails":
            MessageLookupByLibrary.simpleMessage("Account details"),
        "depositListAccountType":
            MessageLookupByLibrary.simpleMessage("Account type"),
        "depositListBlock":
            MessageLookupByLibrary.simpleMessage("Deposit blocking"),
        "depositListBlocked": MessageLookupByLibrary.simpleMessage("Blocked"),
        "depositListClosed": MessageLookupByLibrary.simpleMessage("Closed"),
        "depositListCurrent":
            MessageLookupByLibrary.simpleMessage("Personal current account"),
        "depositListCustomerInformation":
            MessageLookupByLibrary.simpleMessage("Customer information"),
        "depositListLinkedCards":
            MessageLookupByLibrary.simpleMessage("Cards linked to account"),
        "depositListNationalId":
            MessageLookupByLibrary.simpleMessage("National ID"),
        "depositListNoMatches": MessageLookupByLibrary.simpleMessage(
            "No deposits match these filters."),
        "depositListNoOwners": MessageLookupByLibrary.simpleMessage(
            "Account owner information is unavailable."),
        "depositListNumber":
            MessageLookupByLibrary.simpleMessage("Deposit number"),
        "depositListOpen": MessageLookupByLibrary.simpleMessage("Open"),
        "depositListOwner":
            MessageLookupByLibrary.simpleMessage("Deposit owner"),
        "depositListOwnerAndSignatory":
            MessageLookupByLibrary.simpleMessage("Owner and signatory"),
        "depositListOwnerName": MessageLookupByLibrary.simpleMessage("Name"),
        "depositListOwnerPercent":
            MessageLookupByLibrary.simpleMessage("Share"),
        "depositListOwnerRole": MessageLookupByLibrary.simpleMessage("Role"),
        "depositListSavings":
            MessageLookupByLibrary.simpleMessage("Personal savings"),
        "depositListServiceUnavailable": MessageLookupByLibrary.simpleMessage(
            "This service will be available after bank integration."),
        "depositListSignatory":
            MessageLookupByLibrary.simpleMessage("Signatory"),
        "depositListSms":
            MessageLookupByLibrary.simpleMessage("SMS delivery settings"),
        "depositListStatement":
            MessageLookupByLibrary.simpleMessage("Statement | Average balance"),
        "depositListStatus": MessageLookupByLibrary.simpleMessage("Status"),
        "depositMandate":
            MessageLookupByLibrary.simpleMessage("Deposit mandate"),
        "depositMandateAmount": MessageLookupByLibrary.simpleMessage("Amount"),
        "depositMandateAmountToman": m10,
        "depositMandateBroker": MessageLookupByLibrary.simpleMessage("Broker"),
        "depositMandateCompany":
            MessageLookupByLibrary.simpleMessage("Company"),
        "depositMandateCompanyHint":
            MessageLookupByLibrary.simpleMessage("Select a company"),
        "depositMandateHint":
            MessageLookupByLibrary.simpleMessage("Select your deposit"),
        "depositMandateMockComplete": MessageLookupByLibrary.simpleMessage(
            "The deposit mandate request was simulated. No real mandate or balance reservation was created."),
        "depositMandateSubject":
            MessageLookupByLibrary.simpleMessage("Subject"),
        "depositMandateSubjectHint": MessageLookupByLibrary.simpleMessage(
            "Select a deposit mandate subject"),
        "depositRestrictionDescription":
            MessageLookupByLibrary.simpleMessage("Description"),
        "depositRestrictionDescriptionHint":
            MessageLookupByLibrary.simpleMessage(
                "Enter a description if needed"),
        "depositRestrictionManagement":
            MessageLookupByLibrary.simpleMessage("Deposit management"),
        "depositRestrictionMockComplete": MessageLookupByLibrary.simpleMessage(
            "The request was simulated. No real deposit or wallet has changed."),
        "depositRestrictionReason":
            MessageLookupByLibrary.simpleMessage("Request reason"),
        "depositRestrictionReasonHint":
            MessageLookupByLibrary.simpleMessage("Select the request reason"),
        "depositServices":
            MessageLookupByLibrary.simpleMessage("Deposit services"),
        "depositUnblockIntro": MessageLookupByLibrary.simpleMessage(
            "Select a deposit and the reason for unblocking it"),
        "depositUnblockReason":
            MessageLookupByLibrary.simpleMessage("Unblocking reason"),
        "depositUnblockTitle":
            MessageLookupByLibrary.simpleMessage("Unblock deposit"),
        "depositsAgent": MessageLookupByLibrary.simpleMessage("Agent settings"),
        "depositsChequeOperations":
            MessageLookupByLibrary.simpleMessage("Cheque operations"),
        "depositsCopyNumber":
            MessageLookupByLibrary.simpleMessage("Copy deposit number"),
        "depositsEmpty":
            MessageLookupByLibrary.simpleMessage("No deposits yet"),
        "depositsLinkedCards":
            MessageLookupByLibrary.simpleMessage("Linked cards"),
        "depositsLinkedLoans":
            MessageLookupByLibrary.simpleMessage("Linked loan status"),
        "depositsLocalTransfer":
            MessageLookupByLibrary.simpleMessage("On-site transfer"),
        "depositsMobileBank":
            MessageLookupByLibrary.simpleMessage("Mobile banking"),
        "depositsMyTitle": MessageLookupByLibrary.simpleMessage("My deposits"),
        "depositsOperations":
            MessageLookupByLibrary.simpleMessage("Deposit operations"),
        "enterDashboard":
            MessageLookupByLibrary.simpleMessage("Enter the counter"),
        "financialAuthority": MessageLookupByLibrary.simpleMessage("Authority"),
        "financialAuthorityHint": MessageLookupByLibrary.simpleMessage(
            "Enter the exact authority name"),
        "financialAverageBalanceCondition":
            MessageLookupByLibrary.simpleMessage("Include average balance"),
        "financialCertificate":
            MessageLookupByLibrary.simpleMessage("Financial certificate"),
        "financialCertificateTitle": MessageLookupByLibrary.simpleMessage(
            "Financial solvency certificate request"),
        "financialCurrency":
            MessageLookupByLibrary.simpleMessage("Equivalent currency"),
        "financialCurrencyHint": MessageLookupByLibrary.simpleMessage(
            "Select currency for the solvency certificate"),
        "financialDebitCredit": MessageLookupByLibrary.simpleMessage(
            "Include debit and credit turnover"),
        "financialDeliveryStep": MessageLookupByLibrary.simpleMessage(
            "Certificate delivery information"),
        "financialEmbassy": MessageLookupByLibrary.simpleMessage("Embassy"),
        "financialEmbassyHint":
            MessageLookupByLibrary.simpleMessage("Select embassy"),
        "financialEur": MessageLookupByLibrary.simpleMessage("Euro"),
        "financialExchangeRate": MessageLookupByLibrary.simpleMessage(
            "Include current exchange rate"),
        "financialExpiryHint": MessageLookupByLibrary.simpleMessage(
            "Passport expiry date (YYYY/MM/DD)"),
        "financialFatherHint": MessageLookupByLibrary.simpleMessage(
            "Father\'s name in English as shown on passport"),
        "financialHomeAddress":
            MessageLookupByLibrary.simpleMessage("Home address"),
        "financialIrr": MessageLookupByLibrary.simpleMessage("Iranian rial"),
        "financialLatinAddress":
            MessageLookupByLibrary.simpleMessage("Address"),
        "financialLatinAddressHint": MessageLookupByLibrary.simpleMessage(
            "Unit, No, Alley, St, City, Province, Country, Postal code"),
        "financialLatinAddressPrompt": MessageLookupByLibrary.simpleMessage(
            "Enter your address in English for the solvency certificate, following the sample format."),
        "financialLatinExpiry":
            MessageLookupByLibrary.simpleMessage("Date of Expiry"),
        "financialLatinFather":
            MessageLookupByLibrary.simpleMessage("Father\'s name"),
        "financialLatinName": MessageLookupByLibrary.simpleMessage("Name"),
        "financialLatinPassport":
            MessageLookupByLibrary.simpleMessage("Passport No"),
        "financialLatinStep": MessageLookupByLibrary.simpleMessage(
            "Personal information in Latin letters"),
        "financialLatinSurname":
            MessageLookupByLibrary.simpleMessage("Surname"),
        "financialMaturityDate":
            MessageLookupByLibrary.simpleMessage("Deposit maturity date"),
        "financialNameHint": MessageLookupByLibrary.simpleMessage(
            "Name in English as shown on passport"),
        "financialOpenedAt": MessageLookupByLibrary.simpleMessage(
            "Include original deposit opening date"),
        "financialOtherAuthority":
            MessageLookupByLibrary.simpleMessage("Other authorities"),
        "financialPassportHint":
            MessageLookupByLibrary.simpleMessage("Passport number in English"),
        "financialPassportNumberCondition":
            MessageLookupByLibrary.simpleMessage(
                "Passport number / registration number"),
        "financialPassportPrompt": MessageLookupByLibrary.simpleMessage(
            "Enter the following information as shown on your passport."),
        "financialRecipient": MessageLookupByLibrary.simpleMessage("Recipient"),
        "financialRecipientHint": MessageLookupByLibrary.simpleMessage(
            "Select certificate recipient"),
        "financialRecipientPrompt": MessageLookupByLibrary.simpleMessage(
            "Select the certificate recipient and equivalent currency"),
        "financialRecipientStep": MessageLookupByLibrary.simpleMessage(
            "Certificate recipient and currency"),
        "financialSurnameHint": MessageLookupByLibrary.simpleMessage(
            "Surname in English as shown on passport"),
        "financialUsd": MessageLookupByLibrary.simpleMessage("US dollar"),
        "financialWithdrawalRules": MessageLookupByLibrary.simpleMessage(
            "Withdrawal conditions for joint / corporate deposits"),
        "flowExitTitle":
            MessageLookupByLibrary.simpleMessage("Leave this operation?"),
        "giftBalanceCount":
            MessageLookupByLibrary.simpleMessage("Expired gift card count"),
        "giftBalanceDepositHint":
            MessageLookupByLibrary.simpleMessage("Select destination deposit"),
        "giftBalanceDestination":
            MessageLookupByLibrary.simpleMessage("Select destination deposit"),
        "giftBalanceEnd": MessageLookupByLibrary.simpleMessage("End"),
        "giftBalanceIntro":
            MessageLookupByLibrary.simpleMessage("Select expired gift cards"),
        "giftBalanceNext": MessageLookupByLibrary.simpleMessage("Next step"),
        "giftBalanceNextDestination": MessageLookupByLibrary.simpleMessage(
            "Next: select destination deposit"),
        "giftBalanceRemaining":
            MessageLookupByLibrary.simpleMessage("Remaining balance (rial)"),
        "giftBalanceRemoveCard": m11,
        "giftBalanceSearch":
            MessageLookupByLibrary.simpleMessage("Search by card number"),
        "giftBalanceSelectAll":
            MessageLookupByLibrary.simpleMessage("Select all"),
        "giftBalanceSelectedList": m12,
        "giftBalanceSelection":
            MessageLookupByLibrary.simpleMessage("Select cards"),
        "giftBalanceSubmit":
            MessageLookupByLibrary.simpleMessage("Submit request"),
        "giftBalanceTitle": MessageLookupByLibrary.simpleMessage(
            "Transfer expired gift card balance"),
        "giftBalanceTotal":
            MessageLookupByLibrary.simpleMessage("Total amount (rial)"),
        "giftBalanceTransferTo":
            MessageLookupByLibrary.simpleMessage("Transfer to"),
        "guaranteeActiveIntro": MessageLookupByLibrary.simpleMessage(
            "These documents secure active loans and are not yet eligible for return."),
        "guaranteeActiveTab":
            MessageLookupByLibrary.simpleMessage("Active loan documents"),
        "guaranteeCheque": MessageLookupByLibrary.simpleMessage("Sayad cheque"),
        "guaranteeClearIdentifier":
            MessageLookupByLibrary.simpleMessage("Clear document identifier"),
        "guaranteeDetailsTitle": MessageLookupByLibrary.simpleMessage(
            "Guarantee document information"),
        "guaranteeDigitalNote":
            MessageLookupByLibrary.simpleMessage("Digital note"),
        "guaranteeEdit": MessageLookupByLibrary.simpleMessage("Edit document"),
        "guaranteeElectronicCheque":
            MessageLookupByLibrary.simpleMessage("Electronic cheque"),
        "guaranteeEligible": MessageLookupByLibrary.simpleMessage(
            "The document is eligible for return."),
        "guaranteeEmpty": MessageLookupByLibrary.simpleMessage(
            "No released guarantee documents are available."),
        "guaranteeEmptyIntro": MessageLookupByLibrary.simpleMessage(
            "Eligible guarantee documents are listed below. Select a document to request its return."),
        "guaranteeHistoryTab":
            MessageLookupByLibrary.simpleMessage("History and tracking"),
        "guaranteeIdentifier":
            MessageLookupByLibrary.simpleMessage("Document number / ID:"),
        "guaranteeIdentifierInvalid": MessageLookupByLibrary.simpleMessage(
            "Enter a valid document identifier."),
        "guaranteeInUse": MessageLookupByLibrary.simpleMessage("In progress"),
        "guaranteeInquire":
            MessageLookupByLibrary.simpleMessage("Check document"),
        "guaranteeLoanNumber":
            MessageLookupByLibrary.simpleMessage("Loan case number:"),
        "guaranteeManualAction":
            MessageLookupByLibrary.simpleMessage("Enter details manually"),
        "guaranteeManualTitle":
            MessageLookupByLibrary.simpleMessage("Manual document entry"),
        "guaranteeMissing":
            MessageLookupByLibrary.simpleMessage("Cannot find your document?"),
        "guaranteeNotEligible": MessageLookupByLibrary.simpleMessage(
            "This document is not currently eligible for return."),
        "guaranteeNote":
            MessageLookupByLibrary.simpleMessage("Electronic promissory note"),
        "guaranteeReadyIntro": MessageLookupByLibrary.simpleMessage(
            "Guarantee documents whose obligations have ended or which have been released are listed below. Select one or more documents to request their return or release."),
        "guaranteeReadyList": MessageLookupByLibrary.simpleMessage(
            "Guarantee documents eligible for return:"),
        "guaranteeReadyTab":
            MessageLookupByLibrary.simpleMessage("Ready for return"),
        "guaranteeReceipt": MessageLookupByLibrary.simpleMessage(
            "Your guarantee document return request was submitted. You can follow its status in My requests."),
        "guaranteeRejected": MessageLookupByLibrary.simpleMessage("Rejected"),
        "guaranteeReports":
            MessageLookupByLibrary.simpleMessage("View my requests"),
        "guaranteeReturnable":
            MessageLookupByLibrary.simpleMessage("Returnable"),
        "guaranteeReturned": MessageLookupByLibrary.simpleMessage("Returned"),
        "guaranteeSayadHint": MessageLookupByLibrary.simpleMessage(
            "Enter the 16-digit Sayad identifier"),
        "guaranteeSayadLabel":
            MessageLookupByLibrary.simpleMessage("Sayad identifier*"),
        "guaranteeStatus": MessageLookupByLibrary.simpleMessage("Status:"),
        "guaranteeSubmitManual":
            MessageLookupByLibrary.simpleMessage("Submit for expert review"),
        "guaranteeSuccess": MessageLookupByLibrary.simpleMessage(
            "Your request was submitted successfully."),
        "guaranteeTitle":
            MessageLookupByLibrary.simpleMessage("Guarantee documents"),
        "guaranteeTreasuryHint": MessageLookupByLibrary.simpleMessage(
            "Enter the note treasury number"),
        "guaranteeTreasuryLabel": MessageLookupByLibrary.simpleMessage(
            "Promissory note treasury number*"),
        "guaranteeType": MessageLookupByLibrary.simpleMessage("Document type:"),
        "guaranteeUnderReview":
            MessageLookupByLibrary.simpleMessage("Under review"),
        "guestServices": MessageLookupByLibrary.simpleMessage(
            "Services available without signing in"),
        "inheritance":
            MessageLookupByLibrary.simpleMessage("Inheritance monopoly"),
        "internetBank":
            MessageLookupByLibrary.simpleMessage("Internet banking"),
        "internetBankSettings":
            MessageLookupByLibrary.simpleMessage("Internet bank settings"),
        "introduceAgent":
            MessageLookupByLibrary.simpleMessage("Introduce agent"),
        "introduceLoan": MessageLookupByLibrary.simpleMessage("Introduce loan"),
        "invoiceAuthenticationRequired": MessageLookupByLibrary.simpleMessage(
            "Sign in again to submit your request."),
        "invoiceDataUnavailable": MessageLookupByLibrary.simpleMessage(
            "Required initial data is unavailable. Refresh account and address information."),
        "invoiceInvalidField":
            MessageLookupByLibrary.simpleMessage("Enter a valid value."),
        "invoiceInvalidResponse": MessageLookupByLibrary.simpleMessage(
            "No valid submission response was received. Check your request status before submitting again."),
        "invoiceOpenRequest": MessageLookupByLibrary.simpleMessage(
            "Another statement request is open. Check its status first."),
        "invoiceRejected": MessageLookupByLibrary.simpleMessage(
            "The bank did not accept the statement request."),
        "issuanceAddAddress":
            MessageLookupByLibrary.simpleMessage("Add a new address"),
        "issuanceAddress": MessageLookupByLibrary.simpleMessage("Address"),
        "issuanceAddressDetail":
            MessageLookupByLibrary.simpleMessage("Full address"),
        "issuanceAddressHint": MessageLookupByLibrary.simpleMessage(
            "Select the card delivery address"),
        "issuanceAddressInvalid": MessageLookupByLibrary.simpleMessage(
            "Enter a label, full address and a 10-digit postal code."),
        "issuanceAddressTitle":
            MessageLookupByLibrary.simpleMessage("Address label"),
        "issuanceAgentCode": MessageLookupByLibrary.simpleMessage("Agent code"),
        "issuanceAgentName":
            MessageLookupByLibrary.simpleMessage("Agent full name"),
        "issuanceComplete":
            MessageLookupByLibrary.simpleMessage("Request submitted."),
        "issuanceConfirmTitle": MessageLookupByLibrary.simpleMessage(
            "Confirm information and pay fees"),
        "issuanceCurrentCard":
            MessageLookupByLibrary.simpleMessage("Current card number"),
        "issuanceDeleteAddress":
            MessageLookupByLibrary.simpleMessage("Delete address"),
        "issuanceDeliveryFee":
            MessageLookupByLibrary.simpleMessage("Delivery fee"),
        "issuanceDeliveryTitle":
            MessageLookupByLibrary.simpleMessage("Card delivery information"),
        "issuanceDeposit":
            MessageLookupByLibrary.simpleMessage("Select account"),
        "issuanceDepositHint": MessageLookupByLibrary.simpleMessage(
            "Select the account you want to use"),
        "issuanceDepositNumber":
            MessageLookupByLibrary.simpleMessage("Account number"),
        "issuanceDone": MessageLookupByLibrary.simpleMessage("Back"),
        "issuanceEmpty": MessageLookupByLibrary.simpleMessage(
            "No eligible account is available for card issuance."),
        "issuanceEnd": MessageLookupByLibrary.simpleMessage("End"),
        "issuanceExistingNumber": MessageLookupByLibrary.simpleMessage(
            "Issue a card with the current number"),
        "issuanceExpiry": MessageLookupByLibrary.simpleMessage("Expiry date"),
        "issuanceIdentityFee":
            MessageLookupByLibrary.simpleMessage("Identity verification fee"),
        "issuanceIncludeAgent":
            MessageLookupByLibrary.simpleMessage("Enter bank agent details"),
        "issuanceMockComplete": MessageLookupByLibrary.simpleMessage(
            "Request preview completed; no payment or card issuance was performed."),
        "issuanceNationalId":
            MessageLookupByLibrary.simpleMessage("Recipient national ID"),
        "issuanceNewNumber": MessageLookupByLibrary.simpleMessage(
            "Issue a card with a new number"),
        "issuanceNext": MessageLookupByLibrary.simpleMessage("Next step"),
        "issuanceNextConfirm":
            MessageLookupByLibrary.simpleMessage("Next: confirmation and fees"),
        "issuanceNextDelivery": MessageLookupByLibrary.simpleMessage(
            "Next: card delivery information"),
        "issuanceNoPhysical": MessageLookupByLibrary.simpleMessage(
            "I do not need a physical card"),
        "issuanceOperation":
            MessageLookupByLibrary.simpleMessage("Operation type"),
        "issuanceOtherRecipient": MessageLookupByLibrary.simpleMessage(
            "Receive through another person"),
        "issuancePayable":
            MessageLookupByLibrary.simpleMessage("Amount payable"),
        "issuancePostalCode":
            MessageLookupByLibrary.simpleMessage("Postal code"),
        "issuancePrintFee":
            MessageLookupByLibrary.simpleMessage("Report printing fee"),
        "issuanceRecipientMobile":
            MessageLookupByLibrary.simpleMessage("Recipient mobile number"),
        "issuanceRecipientName":
            MessageLookupByLibrary.simpleMessage("Recipient full name"),
        "issuanceSaveAddress":
            MessageLookupByLibrary.simpleMessage("Save address"),
        "issuanceSelectAddress":
            MessageLookupByLibrary.simpleMessage("Select address"),
        "issuanceSelectionTitle": MessageLookupByLibrary.simpleMessage(
            "Select account and issuance type"),
        "issuanceStepSemantic": m13,
        "issuanceSubmit":
            MessageLookupByLibrary.simpleMessage("Confirm and submit request"),
        "issuanceSubmitError": MessageLookupByLibrary.simpleMessage(
            "The request could not be submitted. Try again."),
        "issuanceSummary":
            MessageLookupByLibrary.simpleMessage("Information summary"),
        "issuanceTerms":
            MessageLookupByLibrary.simpleMessage("Terms and conditions"),
        "issuanceTermsPrompt": MessageLookupByLibrary.simpleMessage(
            "I have read and accept the request terms."),
        "issuanceTermsUnavailable": MessageLookupByLibrary.simpleMessage(
            "Official terms will be provided by the service integration."),
        "issuanceTitle":
            MessageLookupByLibrary.simpleMessage("Resalat card issuance"),
        "issuanceType":
            MessageLookupByLibrary.simpleMessage("Card issuance type"),
        "issuanceTypeHint":
            MessageLookupByLibrary.simpleMessage("Select an issuance type"),
        "issuanceWallet":
            MessageLookupByLibrary.simpleMessage("Wallet balance"),
        "issuanceWalletInsufficient": MessageLookupByLibrary.simpleMessage(
            "Wallet balance is insufficient"),
        "issuanceWalletSufficient": MessageLookupByLibrary.simpleMessage(
            "Wallet balance is sufficient"),
        "issueChequeBook":
            MessageLookupByLibrary.simpleMessage("Issue cheque book"),
        "issueResalatCard":
            MessageLookupByLibrary.simpleMessage("Issue Resalat card"),
        "latestUpdatedRequests":
            MessageLookupByLibrary.simpleMessage("Latest updated requests"),
        "loanCorrectionAmount":
            MessageLookupByLibrary.simpleMessage("Payment amount:"),
        "loanCorrectionBlockedBody": m14,
        "loanCorrectionBlockedTitle": MessageLookupByLibrary.simpleMessage(
            "The request cannot be submitted"),
        "loanCorrectionCondition": MessageLookupByLibrary.simpleMessage(
            "You must have no active loan application to use this service."),
        "loanCorrectionDate":
            MessageLookupByLibrary.simpleMessage("Payment date:"),
        "loanCorrectionDeposit":
            MessageLookupByLibrary.simpleMessage("Linked deposit:"),
        "loanCorrectionEmpty": MessageLookupByLibrary.simpleMessage(
            "No excess or advance installment payments were found for your loans."),
        "loanCorrectionIntro": MessageLookupByLibrary.simpleMessage(
            "Excess payments (installments paid in advance) are listed below. Select the payments you want corrected and refunded. Only fully paid installments are eligible."),
        "loanCorrectionReceipt": MessageLookupByLibrary.simpleMessage(
            "Your installment correction and refund request was submitted. You can follow its status in My requests."),
        "loanCorrectionSubmit":
            MessageLookupByLibrary.simpleMessage("Confirm and submit request"),
        "loanCorrectionTitle":
            MessageLookupByLibrary.simpleMessage("Paid installment correction"),
        "loanCorrectionViewActive": MessageLookupByLibrary.simpleMessage(
            "View active loan application"),
        "loanDeferralCancel": MessageLookupByLibrary.simpleMessage("Cancel"),
        "loanDeferralConfirm":
            MessageLookupByLibrary.simpleMessage("Confirm and submit"),
        "loanDeferralConsent": m15,
        "loanDeferralConsentTitle":
            MessageLookupByLibrary.simpleMessage("Undertaking confirmation"),
        "loanDeferralCopy":
            MessageLookupByLibrary.simpleMessage("Copy tracking code"),
        "loanDeferralDeposit":
            MessageLookupByLibrary.simpleMessage("Deposit number:"),
        "loanDeferralDetails":
            MessageLookupByLibrary.simpleMessage("Loan information"),
        "loanDeferralDuration":
            MessageLookupByLibrary.simpleMessage("Repayment period:"),
        "loanDeferralEmpty": MessageLookupByLibrary.simpleMessage(
            "No eligible loans are available."),
        "loanDeferralInstallment":
            MessageLookupByLibrary.simpleMessage("Installment amount:"),
        "loanDeferralIntro": MessageLookupByLibrary.simpleMessage(
            "Eligible loans for rescheduling are listed below. Select a loan and accept the terms to send your request to the bank for review. You can follow the outcome in My requests."),
        "loanDeferralLast":
            MessageLookupByLibrary.simpleMessage("Last installment:"),
        "loanDeferralMonths": m16,
        "loanDeferralNotYetDue":
            MessageLookupByLibrary.simpleMessage("After maturity:"),
        "loanDeferralNumber":
            MessageLookupByLibrary.simpleMessage("Loan number:"),
        "loanDeferralOverdue":
            MessageLookupByLibrary.simpleMessage("Past due:"),
        "loanDeferralProduct": MessageLookupByLibrary.simpleMessage(
            "Standard interest-free loan without fees"),
        "loanDeferralReceipt": m17,
        "loanDeferralReceived":
            MessageLookupByLibrary.simpleMessage("Disbursement date:"),
        "loanDeferralRemaining":
            MessageLookupByLibrary.simpleMessage("Remaining debt:"),
        "loanDeferralReports":
            MessageLookupByLibrary.simpleMessage("My requests"),
        "loanDeferralRetry": MessageLookupByLibrary.simpleMessage("Try again"),
        "loanDeferralSubmit":
            MessageLookupByLibrary.simpleMessage("Submit rescheduling request"),
        "loanDeferralSuccess": MessageLookupByLibrary.simpleMessage(
            "Your request was submitted successfully"),
        "loanDeferralTerms":
            MessageLookupByLibrary.simpleMessage("Terms and conditions"),
        "loanDeferralTermsPrompt": MessageLookupByLibrary.simpleMessage(
            "I have read and accept the request terms."),
        "loanDeferralTotal":
            MessageLookupByLibrary.simpleMessage("Total loan:"),
        "loanDeferralTracking":
            MessageLookupByLibrary.simpleMessage("Tracking code"),
        "loanDeferralType": MessageLookupByLibrary.simpleMessage("Loan type:"),
        "loanEstimate": MessageLookupByLibrary.simpleMessage("Loan estimate"),
        "loanEstimateAdvanced":
            MessageLookupByLibrary.simpleMessage("برآورد اعتبار پیشرفته"),
        "loanEstimateAdvancedBody": MessageLookupByLibrary.simpleMessage(
            " امکان شبیه‌سازی مبالغ دلخواه و بررسی موانع (مانند نیاز به ضامن یا اعتبار تکمیلی)."),
        "loanEstimateAdvancedLabel":
            MessageLookupByLibrary.simpleMessage("حالت پیشرفته:"),
        "loanEstimateAmountAllowed": MessageLookupByLibrary.simpleMessage(
            "مبلغ انتخابی در محدوده مجاز دریافت وام است."),
        "loanEstimateConditions":
            MessageLookupByLibrary.simpleMessage("وضعیت شرایط دریافت وام"),
        "loanEstimateContinue":
            MessageLookupByLibrary.simpleMessage("ادامه و درخواست وام"),
        "loanEstimateDeposit": MessageLookupByLibrary.simpleMessage("سپرده"),
        "loanEstimateDepositHint":
            MessageLookupByLibrary.simpleMessage("انتخاب سپرده"),
        "loanEstimateDisclaimer": MessageLookupByLibrary.simpleMessage(
            "بانک برای پرداخت وام هیچگونه شرط و تعهدی نداشته و متقابلا از مشتریان محترم هم شرطی را نخواهد پذیرفت. پرداخت وام بر اساس آیین نامه و ضوابط داخلی بانک می باشد."),
        "loanEstimateDisclaimerTitle":
            MessageLookupByLibrary.simpleMessage("ضوابط پرداخت وام"),
        "loanEstimateGuideBody": MessageLookupByLibrary.simpleMessage(
            "حالت عادی: محاسبه سریع بر اساس اعتبار موجود و قطعی سپرده شما.\nحالت پیشرفته: امکان شبیه‌سازی مبالغ دلخواه و بررسی موانع (مانند نیاز به ضامن یا اعتبار تکمیلی)."),
        "loanEstimateGuideTitle": MessageLookupByLibrary.simpleMessage(
            "راهنمای حالت‌های برآورد اعتبار وام"),
        "loanEstimateLimit": MessageLookupByLibrary.simpleMessage(
            "سقف وام قرض الحسنه برای افراد حقیقی حداکثر پانصد میلیون تومان و اشخاص حقیقی دارای مدرک صنفی، حداکثر یک میلیارد تومان با حداکثر مدت بازپرداخت ۶۰ ماه می باشد."),
        "loanEstimateMonths":
            MessageLookupByLibrary.simpleMessage("مدت بازپرداخت"),
        "loanEstimateNoCollateral": MessageLookupByLibrary.simpleMessage(
            "دریافت این مبلغ بدون نیاز به ضامن و وثیقه امکان‌پذیر است."),
        "loanEstimateNormalBody": MessageLookupByLibrary.simpleMessage(
            " محاسبه سریع بر اساس اعتبار موجود و قطعی سپرده شما."),
        "loanEstimateNormalLabel":
            MessageLookupByLibrary.simpleMessage("حالت عادی:"),
        "loanEstimateScoreEnough": MessageLookupByLibrary.simpleMessage(
            "امتیاز سپرده شما برای این مبلغ کافی است."),
        "loanEstimateUnderstood":
            MessageLookupByLibrary.simpleMessage("متوجه شدم"),
        "loanRequestAmount": MessageLookupByLibrary.simpleMessage("مبلغ وام"),
        "loanRequestApproved":
            MessageLookupByLibrary.simpleMessage("تایید شد."),
        "loanRequestAssessment":
            MessageLookupByLibrary.simpleMessage("اعتبارسنجی و تعیین مبلغ وام"),
        "loanRequestAvailability": MessageLookupByLibrary.simpleMessage(
            "مانده وام قابل دریافت مجاز می‌باشد."),
        "loanRequestAwaitingCollateral":
            MessageLookupByLibrary.simpleMessage("در انتظار سفته"),
        "loanRequestAwaitingSignature":
            MessageLookupByLibrary.simpleMessage("در انتظار امضا"),
        "loanRequestBankDebt":
            MessageLookupByLibrary.simpleMessage("بدهی بانکی"),
        "loanRequestBothAssessmentHint": m18,
        "loanRequestCancel": MessageLookupByLibrary.simpleMessage("انصراف"),
        "loanRequestCancelPrompt": MessageLookupByLibrary.simpleMessage(
            "از انصراف از درخواست جاری مطمئن هستید؟"),
        "loanRequestCapacityDeficit":
            MessageLookupByLibrary.simpleMessage("کسری توان بازپرداخت:"),
        "loanRequestCheck": MessageLookupByLibrary.simpleMessage("بررسی"),
        "loanRequestCheque":
            MessageLookupByLibrary.simpleMessage("چک الکترونیک"),
        "loanRequestChequeHint": MessageLookupByLibrary.simpleMessage(
            "شناسه چک الکترونیک را وارد کنید"),
        "loanRequestChequeNumber":
            MessageLookupByLibrary.simpleMessage("شناسه چک الکترونیک"),
        "loanRequestCollateral":
            MessageLookupByLibrary.simpleMessage("چک / سفته الکترونیک"),
        "loanRequestCollateralAfter":
            MessageLookupByLibrary.simpleMessage(" تهیه کنید."),
        "loanRequestCollateralAmount":
            MessageLookupByLibrary.simpleMessage("مبلغ تضمین مورد نیاز:"),
        "loanRequestCollateralBefore": MessageLookupByLibrary.simpleMessage(
            "برای ضمانت وام خود، لازم است سند الکترونیک معادل ۱۲۰٪ مبلغ وام، به ارزش "),
        "loanRequestCollateralDetails": m19,
        "loanRequestContinue":
            MessageLookupByLibrary.simpleMessage("ادامه فرآیند"),
        "loanRequestContract":
            MessageLookupByLibrary.simpleMessage("امضاء قرارداد"),
        "loanRequestContractAccept":
            MessageLookupByLibrary.simpleMessage("تایید قوانین و مقررات"),
        "loanRequestContractContinue":
            MessageLookupByLibrary.simpleMessage("مشاهده قرارداد و ادامه"),
        "loanRequestCreditEnough":
            MessageLookupByLibrary.simpleMessage("اعتبار مورد نیاز کافی است."),
        "loanRequestCreditInfo": MessageLookupByLibrary.simpleMessage(
            "طبقه اعتباری از ارزیابی توان مالی مرآت شما به دست می‌آید و مشخص‌کننده توان بازپرداخت اقساط وام توسط شماست. این طبقه اعتباری شامل سه بازه است.\n\n• ممتاز: در این بازه شما نیاز به ضامن ندارید و می‌توانید بدون گذاشتن چک یا سفته الکترونیک درخواست وام نمایید.\n\n• کاملاً متناسب: در این بازه شما نیاز به ضامن ندارید و خودتان می‌توانید با گذاشتن چک یا سفته الکترونیک درخواست وام نمایید.\n\n• متناسب: در این بازه شما نیاز به ضامن دارید و هم شما و هم ضامن باید معادل ۱۲۰٪ مبلغ وام درخواستی چک یا سفته الکترونیک تهیه کنید."),
        "loanRequestCurrent":
            MessageLookupByLibrary.simpleMessage("درخواست جاری"),
        "loanRequestCurrentHeader":
            MessageLookupByLibrary.simpleMessage("درخواست جاری"),
        "loanRequestCurrentStage":
            MessageLookupByLibrary.simpleMessage("مرحله جاری:"),
        "loanRequestCurrentTotal":
            MessageLookupByLibrary.simpleMessage("مجموع وام‌های جاری"),
        "loanRequestDeposit": MessageLookupByLibrary.simpleMessage("سپرده*"),
        "loanRequestDepositHint":
            MessageLookupByLibrary.simpleMessage("سپرده خود را انتخاب کنید"),
        "loanRequestDetails":
            MessageLookupByLibrary.simpleMessage("مشاهده جزئیات"),
        "loanRequestDownloadContract":
            MessageLookupByLibrary.simpleMessage("دانلود قرارداد"),
        "loanRequestEnd": MessageLookupByLibrary.simpleMessage("پایان"),
        "loanRequestEnterBoth": MessageLookupByLibrary.simpleMessage(
            "کد خزانه‌داری سفته خود و سفته ضامن را وارد کنید."),
        "loanRequestExcellent": MessageLookupByLibrary.simpleMessage("ممتاز"),
        "loanRequestFee": MessageLookupByLibrary.simpleMessage("کارمزد"),
        "loanRequestFullySuitable":
            MessageLookupByLibrary.simpleMessage("کاملاً متناسب"),
        "loanRequestGuarantorCollateralHint": MessageLookupByLibrary.simpleMessage(
            "شما و ضامن هر کدام باید چک یا سفته الکترونیک معادل ۱۲۰٪ مبلغ وام تهیه و شناسه آن را وارد کنید."),
        "loanRequestGuarantorDetails": MessageLookupByLibrary.simpleMessage(
            "همچنین ضامن شما باید همین مبلغ سند ضمانت تهیه کند. سفته را از سامانه آی‌کاپ خریداری و شماره خزانه‌داری آن را وارد کنید."),
        "loanRequestGuarantorFull": MessageLookupByLibrary.simpleMessage(
            "ضامن معرفی‌شده سقف ضمانت کافی ندارد. لطفاً فرد دیگری معرفی کنید."),
        "loanRequestGuarantorId":
            MessageLookupByLibrary.simpleMessage("کد ملی ضامن"),
        "loanRequestGuarantorIdHint":
            MessageLookupByLibrary.simpleMessage("کد ملی ضامن را وارد کنید"),
        "loanRequestGuarantorInfo":
            MessageLookupByLibrary.simpleMessage("اطلاعات ضامن:"),
        "loanRequestGuarantorName":
            MessageLookupByLibrary.simpleMessage("نام ضامن"),
        "loanRequestGuarantorNotCustomer": MessageLookupByLibrary.simpleMessage(
            "ضامن معرفی‌شده مشتری بانک قرض‌الحسنه رسالت نیست. لطفاً فرد دیگری معرفی کنید."),
        "loanRequestIcup":
            MessageLookupByLibrary.simpleMessage("سامانه آی‌کاپ"),
        "loanRequestIcupAfter": MessageLookupByLibrary.simpleMessage(
            ", or register an electronic cheque payable to Resalat Bank, then enter its identifier."),
        "loanRequestIcupBefore": MessageLookupByLibrary.simpleMessage(
            "Buy the promissory note through "),
        "loanRequestIncomeExplanation": MessageLookupByLibrary.simpleMessage(
            "در صورت داشتن شرایط، با ارائه اسناد شغلی در سامانه مرآت می‌توانید درخواست افزایش توان مالی ثبت کنید."),
        "loanRequestIncomeSolution": MessageLookupByLibrary.simpleMessage(
            "بالا بردن توان بازپرداخت با ارائه اسناد درآمدی در مرآت"),
        "loanRequestInquiries":
            MessageLookupByLibrary.simpleMessage("استعلامات"),
        "loanRequestInstallment": MessageLookupByLibrary.simpleMessage("قسط"),
        "loanRequestInstallments": MessageLookupByLibrary.simpleMessage("قسطی"),
        "loanRequestInstrumentInvalid":
            MessageLookupByLibrary.simpleMessage("شماره واردشده صحیح نیست."),
        "loanRequestInsurance":
            MessageLookupByLibrary.simpleMessage("پوشش بیمه عمر وام"),
        "loanRequestInsuranceAmount":
            MessageLookupByLibrary.simpleMessage("مبلغ بیمه"),
        "loanRequestInsuranceDetails":
            MessageLookupByLibrary.simpleMessage("جزئیات بیمه عمر وام"),
        "loanRequestInsuranceHint": MessageLookupByLibrary.simpleMessage(
            "این تسهیلات دارای پوشش بیمه عمر است."),
        "loanRequestInsuranceOptional":
            MessageLookupByLibrary.simpleMessage("بیمه عمر وام"),
        "loanRequestInsuranceOptionalHint":
            MessageLookupByLibrary.simpleMessage(
                "با انتخاب این گزینه، وام شما تحت پوشش بیمه عمر قرار می‌گیرد."),
        "loanRequestLumpSum": MessageLookupByLibrary.simpleMessage("یکجا"),
        "loanRequestMerat":
            MessageLookupByLibrary.simpleMessage("اعتبارسنجی مرآت"),
        "loanRequestMeratLink": MessageLookupByLibrary.simpleMessage("مرآت"),
        "loanRequestMilitary":
            MessageLookupByLibrary.simpleMessage("نظام وظیفه"),
        "loanRequestMissingInsurance": MessageLookupByLibrary.simpleMessage(
            "متن نهایی پوشش و قرارداد بیمه باید توسط بانک ارائه شود. این صفحه صرفاً نمونه آزمایشی است."),
        "loanRequestMockContract": MessageLookupByLibrary.simpleMessage(
            "پیش‌نمایش آزمایشی قرارداد درخواست تسهیلات. متن نهایی قرارداد مورد تایید بانک هنوز ارائه نشده است. تایید این نمونه فقط برای آزمایش جریان برنامه است و امضای بانکی ایجاد نمی‌کند."),
        "loanRequestMockContractBody": MessageLookupByLibrary.simpleMessage(
            "پیش‌نمایش آزمایشی — طرفین قرارداد\nاطلاعات متقاضی، بانک و مشخصات سپرده در این قسمت از قرارداد نهایی قرار می‌گیرد. این متن نمونه جایگزین قرارداد بانک نیست.\n\nپیش‌نمایش آزمایشی — مبلغ و شرایط تسهیلات\nمبلغ تسهیلات، روش بازپرداخت، تعداد اقساط و سررسیدها باید از قرارداد رسمی و نتیجه بررسی درخواست دریافت شوند. مبالغ و تاریخ‌های نسخه Mock صرفاً برای آزمون رابط هستند.\n\nپیش‌نمایش آزمایشی — تضامین\nمشخصات اسناد ضمانت و ضامن، در صورت نیاز، پس از بررسی و تطبیق توسط بانک به قرارداد افزوده می‌شود. نمایش این بخش به معنی تأیید ضمانت نیست.\n\nپیش‌نمایش آزمایشی — پوشش بیمه\nشرح پوشش، شرایط و مبلغ بیمه باید از متن مصوب بانک دریافت شود. تغییر انتخاب بیمه در این نسخه فقط یک سناریوی آزمایشی است و خرید بیمه انجام نمی‌دهد.\n\nپیش‌نمایش آزمایشی — تعهدات و مقررات\nحقوق و تعهدات طرفین، مقررات بازپرداخت و سایر شرایط در متن نهایی مصوب بانک درج خواهد شد. برای نمایش و آزمون اسکرول، این قسمت نمونه‌ای از فضای متن قرارداد است.\n\nپیش‌نمایش آزمایشی — تأیید و امضا\nانتخاب تأیید و واردکردن کد آزمایشی صرفاً مسیر رابط را آزمایش می‌کند. این نسخه امضای الکترونیک یا قرارداد لازم‌الاجرا ایجاد نمی‌کند."),
        "loanRequestMonthUnit": MessageLookupByLibrary.simpleMessage("ماه"),
        "loanRequestMonthly":
            MessageLookupByLibrary.simpleMessage("مبلغ قسط ماهانه"),
        "loanRequestMonths":
            MessageLookupByLibrary.simpleMessage("مدت زمان بازپرداخت"),
        "loanRequestNeededCapacity": MessageLookupByLibrary.simpleMessage(
            "توان بازپرداخت ماهانه مورد نیاز:"),
        "loanRequestNext": MessageLookupByLibrary.simpleMessage("مرحله بعد"),
        "loanRequestNextPrefix": MessageLookupByLibrary.simpleMessage("بعدی: "),
        "loanRequestNoCollateral": MessageLookupByLibrary.simpleMessage(
            "برای دریافت این مبلغ وام به ضامن و اسناد ضمانتی نیاز ندارید."),
        "loanRequestNote":
            MessageLookupByLibrary.simpleMessage("سفته الکترونیک"),
        "loanRequestNoteAmount":
            MessageLookupByLibrary.simpleMessage("مبلغ سفته مورد نیاز:"),
        "loanRequestNoteHint": MessageLookupByLibrary.simpleMessage(
            "شماره خزانه‌داری سفته را وارد کنید"),
        "loanRequestNoteNumber": MessageLookupByLibrary.simpleMessage(
            "شماره خزانه‌داری سفته الکترونیک"),
        "loanRequestOtpHint": MessageLookupByLibrary.simpleMessage(
            "کد تایید ارسال‌شده به شماره زیر را وارد کنید."),
        "loanRequestOtpInvalid": MessageLookupByLibrary.simpleMessage(
            "کد تایید صحیح نیست یا منقضی شده است."),
        "loanRequestOtpMessage": m20,
        "loanRequestOtpTitle":
            MessageLookupByLibrary.simpleMessage("کد تایید را وارد کنید"),
        "loanRequestOutstandingDebt":
            MessageLookupByLibrary.simpleMessage("مانده بدهی"),
        "loanRequestOwnAssessmentHint": m21,
        "loanRequestOwnCollateralHint": MessageLookupByLibrary.simpleMessage(
            "برای ضمانت وام خود، چک یا سفته الکترونیک معادل ۱۲۰٪ مبلغ وام در وجه بانک تهیه و شناسه آن را وارد کنید."),
        "loanRequestOwnDetails": MessageLookupByLibrary.simpleMessage(
            "سفته را از سامانه آی‌کاپ خریداری کنید یا چک الکترونیک در وجه بانک قرض‌الحسنه رسالت ثبت نمایید و شناسه آن را وارد کنید."),
        "loanRequestOwnInfo":
            MessageLookupByLibrary.simpleMessage("اطلاعات شما:"),
        "loanRequestProcessing":
            MessageLookupByLibrary.simpleMessage("در حال بررسی ..."),
        "loanRequestRaiseCollateral": MessageLookupByLibrary.simpleMessage(
            "برای دریافت این مبلغ به ضامن نیاز دارید. شما و ضامن هر کدام باید اسناد ضمانت معادل ۱۲۰٪ مبلغ وام تهیه کنید."),
        "loanRequestReady": MessageLookupByLibrary.simpleMessage("آماده واریز"),
        "loanRequestRejected": MessageLookupByLibrary.simpleMessage(
            "استعلام تایید نشد. پس از رفع مشکل تلاش مجدد کنید."),
        "loanRequestRepayment":
            MessageLookupByLibrary.simpleMessage("نوع بازپرداخت:"),
        "loanRequestReports":
            MessageLookupByLibrary.simpleMessage("گزارش درخواست‌ها"),
        "loanRequestRequestDate":
            MessageLookupByLibrary.simpleMessage("تاریخ درخواست:"),
        "loanRequestRequestNumber":
            MessageLookupByLibrary.simpleMessage("شماره درخواست:"),
        "loanRequestRequestedAmount":
            MessageLookupByLibrary.simpleMessage("مبلغ وام درخواستی:"),
        "loanRequestResend": MessageLookupByLibrary.simpleMessage("ارسال مجدد"),
        "loanRequestReturnedCheque":
            MessageLookupByLibrary.simpleMessage("چک برگشتی"),
        "loanRequestReviewed": MessageLookupByLibrary.simpleMessage(
            "استعلام‌ها توسط سیستم بررسی شد."),
        "loanRequestReviewing":
            MessageLookupByLibrary.simpleMessage("سیستم درحال بررسی استعلامات"),
        "loanRequestScheduleTitle":
            MessageLookupByLibrary.simpleMessage("جدول اقساط"),
        "loanRequestScore":
            MessageLookupByLibrary.simpleMessage("امتیاز ۱۰ ماهه"),
        "loanRequestSettle":
            MessageLookupByLibrary.simpleMessage("تسویه وام‌های قبلی"),
        "loanRequestSettleExplanation": MessageLookupByLibrary.simpleMessage(
            "با تسویه وام‌های جاری می‌توانید برای ارزیابی مجدد توان بازپرداخت خود اقدام کنید."),
        "loanRequestSocialCore":
            MessageLookupByLibrary.simpleMessage("هسته اعتماد اجتماعی"),
        "loanRequestSolution": MessageLookupByLibrary.simpleMessage("راهکارها"),
        "loanRequestStatusCheck":
            MessageLookupByLibrary.simpleMessage("بررسی وضعیت:"),
        "loanRequestSubmit": MessageLookupByLibrary.simpleMessage("ثبت"),
        "loanRequestSuccess": MessageLookupByLibrary.simpleMessage(
            "درخواست تسهیلات شما با موفقیت ثبت شد. پرونده شما جهت بررسی در صف پردازش قرار دارد. نتیجه نهایی متعاقباً اعلام خواهد شد."),
        "loanRequestSuitable": MessageLookupByLibrary.simpleMessage("متناسب"),
        "loanRequestTable":
            MessageLookupByLibrary.simpleMessage("مشاهده جدول اقساط"),
        "loanRequestTerms": MessageLookupByLibrary.simpleMessage(
            "قوانین و مقررات درخواست را مطالعه و تایید می‌نمایم."),
        "loanRequestTier": MessageLookupByLibrary.simpleMessage("طبقه اعتباری"),
        "loanRequestTitle": MessageLookupByLibrary.simpleMessage("درخواست وام"),
        "loanRequestTracking":
            MessageLookupByLibrary.simpleMessage("کد پیگیری عملیات:"),
        "loanRequestUnavailable": MessageLookupByLibrary.simpleMessage(
            "محتوا یا سرویس مورد تایید بانک هنوز متصل نشده است."),
        "loanRequestUnknown": MessageLookupByLibrary.simpleMessage("نامشخص"),
        "loanRequestUnknownHint": MessageLookupByLibrary.simpleMessage(
            "ارزیابی توان مالی شما در سامانه مرآت انجام نشده است. تا تعیین توان بازپرداخت ماهانه، امکان درخواست وام وجود ندارد."),
        "loanRequestUnsuitable":
            MessageLookupByLibrary.simpleMessage("نامتناسب"),
        "loanRequestUnsuitableHint": MessageLookupByLibrary.simpleMessage(
            "توان بازپرداخت برای مبلغ انتخاب‌شده کافی نیست. مبلغ وام را کاهش دهید یا مدت بازپرداخت را افزایش دهید."),
        "loanRequestVideoHint": MessageLookupByLibrary.simpleMessage(
            "پیشنهاد می‌کنیم پیش از درخواست وام ویدئوی راهنما را تماشا کنید."),
        "loanRequestViewContract":
            MessageLookupByLibrary.simpleMessage("مشاهده قرارداد"),
        "loanRequestYourCapacity":
            MessageLookupByLibrary.simpleMessage("توان بازپرداخت ماهانه شما:"),
        "loanServices": MessageLookupByLibrary.simpleMessage("Loan services"),
        "loansChangeDeposit": MessageLookupByLibrary.simpleMessage(
            "Change installment debit deposit"),
        "loansDefaultName": MessageLookupByLibrary.simpleMessage(
            "Standard Qarz al-Hasaneh loan (no fee)"),
        "loansEmpty": MessageLookupByLibrary.simpleMessage("No loans yet"),
        "loansOperations":
            MessageLookupByLibrary.simpleMessage("Loan operations"),
        "loansPayInstallments":
            MessageLookupByLibrary.simpleMessage("Pay installments"),
        "loansRelationships":
            MessageLookupByLibrary.simpleMessage("Family relationships"),
        "loginDescription": MessageLookupByLibrary.simpleMessage(
            "Enter the following information to sign in to your account"),
        "loginNationalIdHint": MessageLookupByLibrary.simpleMessage(
            "National ID | Identity number | Foreigner code"),
        "loginPhoneHint":
            MessageLookupByLibrary.simpleMessage("Enter your mobile number"),
        "loginTitle":
            MessageLookupByLibrary.simpleMessage("Sign in with national ID"),
        "logoutConfirmLabel": MessageLookupByLibrary.simpleMessage("Sign out"),
        "logoutConfirmation": MessageLookupByLibrary.simpleMessage(
            "Are you sure you want to sign out?"),
        "logoutLabel": MessageLookupByLibrary.simpleMessage("Sign out"),
        "memberContactCenter":
            MessageLookupByLibrary.simpleMessage("Member contact center"),
        "mobileBank": MessageLookupByLibrary.simpleMessage("Mobile banking"),
        "mobileBankSettings":
            MessageLookupByLibrary.simpleMessage("Mobile bank settings"),
        "modernActivate":
            MessageLookupByLibrary.simpleMessage("Activate mobile banking"),
        "modernActivationIntro": MessageLookupByLibrary.simpleMessage(
            "Activate Resalat mobile banking before signing in."),
        "modernAwaitingIdentity": MessageLookupByLibrary.simpleMessage(
            "Awaiting identity verification"),
        "modernCompromised":
            MessageLookupByLibrary.simpleMessage("Suspected compromise"),
        "modernDeactivate": MessageLookupByLibrary.simpleMessage("Deactivate"),
        "modernDeactivationIntro": MessageLookupByLibrary.simpleMessage(
            "Select the reason for deactivating mobile banking."),
        "modernDeactivationSaved": MessageLookupByLibrary.simpleMessage(
            "Deactivation was recorded in the prototype. No real banking service was changed."),
        "modernDeactivationTitle":
            MessageLookupByLibrary.simpleMessage("Deactivate mobile banking"),
        "modernEdit": MessageLookupByLibrary.simpleMessage("Edit"),
        "modernGuideLogin": MessageLookupByLibrary.simpleMessage(
            "To change your password, first sign in to mobile banking."),
        "modernGuideOther": MessageLookupByLibrary.simpleMessage(
            "Select Change password under Other."),
        "modernGuidePage": m22,
        "modernGuidePassword": MessageLookupByLibrary.simpleMessage(
            "Enter your current password, then enter and repeat your new password."),
        "modernIdentityNotice": MessageLookupByLibrary.simpleMessage(
            "Your national ID and mobile number must match for identity verification."),
        "modernInternal":
            MessageLookupByLibrary.simpleMessage("Within the bank"),
        "modernKycStep":
            MessageLookupByLibrary.simpleMessage("Identity verification"),
        "modernLimitError": MessageLookupByLibrary.simpleMessage(
            "Enter an amount greater than zero and within the allowed limit."),
        "modernLimitsEditIntro": MessageLookupByLibrary.simpleMessage(
            "Set the daily limits for each mobile banking transfer type."),
        "modernLimitsIntro": MessageLookupByLibrary.simpleMessage(
            "Your current daily mobile banking transfer limits are shown below."),
        "modernLimitsSaved": MessageLookupByLibrary.simpleMessage(
            "Transfer limits were saved in the prototype. No bank account was changed."),
        "modernLimitsTitle":
            MessageLookupByLibrary.simpleMessage("Change transfer limits"),
        "modernMaximumLimit": m23,
        "modernOperations":
            MessageLookupByLibrary.simpleMessage("Mobile banking services"),
        "modernOtherReason": MessageLookupByLibrary.simpleMessage("Other"),
        "modernPasswordFee":
            MessageLookupByLibrary.simpleMessage("Password issuance fee"),
        "modernPaya": MessageLookupByLibrary.simpleMessage("Interbank PAYA"),
        "modernPaymentStep":
            MessageLookupByLibrary.simpleMessage("Service fee"),
        "modernPreviewNotice": MessageLookupByLibrary.simpleMessage(
            "This is a sample of the post-recording screen. No video is currently recorded or uploaded."),
        "modernReason": MessageLookupByLibrary.simpleMessage("Request reason"),
        "modernReasonHint":
            MessageLookupByLibrary.simpleMessage("Select a reason"),
        "modernRecoveryTitle": MessageLookupByLibrary.simpleMessage(
            "Recover mobile banking password"),
        "modernRefundNotice": MessageLookupByLibrary.simpleMessage(
            "If identity verification fails, the deducted fee will be returned to your wallet within 72 hours."),
        "modernRegistryFee":
            MessageLookupByLibrary.simpleMessage("Civil registry fee"),
        "modernRejected": MessageLookupByLibrary.simpleMessage(
            "Identity verification was declined. You can submit a new request."),
        "modernRequestStatus":
            MessageLookupByLibrary.simpleMessage("Request status"),
        "modernSatna": MessageLookupByLibrary.simpleMessage("Interbank SATNA"),
        "modernSerialStep":
            MessageLookupByLibrary.simpleMessage("National ID card serial"),
        "modernTermsUnavailable": MessageLookupByLibrary.simpleMessage(
            "The terms for this service have not been provided yet."),
        "modernToman": m24,
        "modernUsername": MessageLookupByLibrary.simpleMessage("Username"),
        "modernUsernameNotice": MessageLookupByLibrary.simpleMessage(
            "Your default username is your customer number, printed above your bank card number."),
        "notificationEmpty":
            MessageLookupByLibrary.simpleMessage("No messages"),
        "notificationFiveDays":
            MessageLookupByLibrary.simpleMessage("5 days ago"),
        "notificationInvestmentSubtitle": MessageLookupByLibrary.simpleMessage(
            "Easy, fast gold trading with instant settlement"),
        "notificationInvestmentTitle":
            MessageLookupByLibrary.simpleMessage("Invest in gold"),
        "notificationLoanSubtitle":
            MessageLookupByLibrary.simpleMessage("Secured loan"),
        "notificationLoanTitle":
            MessageLookupByLibrary.simpleMessage("Borrow against your savings"),
        "notificationNew": MessageLookupByLibrary.simpleMessage("New messages"),
        "notificationRead":
            MessageLookupByLibrary.simpleMessage("Read messages"),
        "notificationReadAll": MessageLookupByLibrary.simpleMessage("Read all"),
        "notificationSampleDate":
            MessageLookupByLibrary.simpleMessage("16 Shahrivar 1405"),
        "notificationSecurityAdvice": MessageLookupByLibrary.simpleMessage(
            "To avoid scams and keep your account safe, remember:"),
        "notificationSecurityClosing": MessageLookupByLibrary.simpleMessage(
            "If you notice anything suspicious, let us know so we can check it promptly."),
        "notificationSecurityCode": MessageLookupByLibrary.simpleMessage(
            "Never share your login code: our support team will never ask for your password or verification code."),
        "notificationSecurityIntro": MessageLookupByLibrary.simpleMessage(
            "Hi! You may receive messages from scammers pretending to be our support team. Keep these tips in mind to protect your account:"),
        "notificationSecurityLinks": MessageLookupByLibrary.simpleMessage(
            "Do not open suspicious links: avoid unknown links claiming your account is blocked or that you won a prize."),
        "notificationSecurityOfficial": MessageLookupByLibrary.simpleMessage(
            "Use official channels: make sure messages come from our official numbers or accounts."),
        "notificationSecuritySubtitle": MessageLookupByLibrary.simpleMessage(
            "Tips to keep your account secure"),
        "notificationSecurityTitle":
            MessageLookupByLibrary.simpleMessage("Watch out for scammers ⚠️"),
        "notificationSevenDays":
            MessageLookupByLibrary.simpleMessage("7 days ago"),
        "notificationSubject": MessageLookupByLibrary.simpleMessage("Subject"),
        "notificationTitle":
            MessageLookupByLibrary.simpleMessage("Notifications"),
        "notificationToday": MessageLookupByLibrary.simpleMessage("Today"),
        "notificationYesterday":
            MessageLookupByLibrary.simpleMessage("Yesterday"),
        "notificationsLabel":
            MessageLookupByLibrary.simpleMessage("Notifications"),
        "otpHint": MessageLookupByLibrary.simpleMessage("Enter the code"),
        "otpSentMessage": m25,
        "otpSentTitle": MessageLookupByLibrary.simpleMessage("Code sent."),
        "passwordApprovedBody": MessageLookupByLibrary.simpleMessage(
            "An SMS containing mobile banking credentials will be sent. You can sign in using the credentials in that message."),
        "passwordApprovedTitle": MessageLookupByLibrary.simpleMessage(
            "Your request was completed successfully"),
        "passwordCameraNotice": MessageLookupByLibrary.simpleMessage(
            "This step requires a camera and microphone."),
        "passwordCardNumber":
            MessageLookupByLibrary.simpleMessage("Card number"),
        "passwordCardNumberHint":
            MessageLookupByLibrary.simpleMessage("Select the card number"),
        "passwordCardType": MessageLookupByLibrary.simpleMessage("Card type"),
        "passwordCardTypeHint":
            MessageLookupByLibrary.simpleMessage("Select your card type"),
        "passwordChange":
            MessageLookupByLibrary.simpleMessage("Change password"),
        "passwordChangePrompt": MessageLookupByLibrary.simpleMessage(
            "Enter your current password and your chosen new password."),
        "passwordChangeSubmit":
            MessageLookupByLibrary.simpleMessage("Submit request"),
        "passwordChangeSuccessBody": MessageLookupByLibrary.simpleMessage(
            "Your password change was successful."),
        "passwordConfirmMock":
            MessageLookupByLibrary.simpleMessage("Confirm demo preview"),
        "passwordConfirmationHint":
            MessageLookupByLibrary.simpleMessage("Repeat password"),
        "passwordCurrentHint":
            MessageLookupByLibrary.simpleMessage("Current password"),
        "passwordDateRule": MessageLookupByLibrary.simpleMessage(
            "Avoid meaningful dates (birth date, card expiry)"),
        "passwordDemoVideo": MessageLookupByLibrary.simpleMessage(
            "Demo video: Big Buck Bunny — Blender Foundation (CC BY 3.0)"),
        "passwordExit": MessageLookupByLibrary.simpleMessage("Leave"),
        "passwordExitBody": MessageLookupByLibrary.simpleMessage(
            "Entered information will be cleared."),
        "passwordExitTitle":
            MessageLookupByLibrary.simpleMessage("Leave password setup?"),
        "passwordFirst": MessageLookupByLibrary.simpleMessage("First PIN"),
        "passwordFirstDescription": MessageLookupByLibrary.simpleMessage(
            "For in-person ATM and point-of-sale transactions."),
        "passwordForgot":
            MessageLookupByLibrary.simpleMessage("Forgot password"),
        "passwordHide": MessageLookupByLibrary.simpleMessage("Hide password"),
        "passwordInstructionPrompt": MessageLookupByLibrary.simpleMessage(
            "After watching the instructional video, identity verification begins."),
        "passwordLengthRule":
            MessageLookupByLibrary.simpleMessage("Use 4 to 6 digits"),
        "passwordMismatch":
            MessageLookupByLibrary.simpleMessage("Passwords do not match."),
        "passwordMockKyc": MessageLookupByLibrary.simpleMessage(
            "Demo recording and KYC: no video of you is captured."),
        "passwordMockReceipt": MessageLookupByLibrary.simpleMessage(
            "Demo result: no bank password has been set and no SMS is sent."),
        "passwordNewConfirmationHint":
            MessageLookupByLibrary.simpleMessage("Confirm new password"),
        "passwordNewHint": MessageLookupByLibrary.simpleMessage("New password"),
        "passwordOperation": MessageLookupByLibrary.simpleMessage("Operation"),
        "passwordOperationHint":
            MessageLookupByLibrary.simpleMessage("Select an operation"),
        "passwordPatternRule": MessageLookupByLibrary.simpleMessage(
            "Avoid sequential or repeating numbers"),
        "passwordPause": MessageLookupByLibrary.simpleMessage("Pause video"),
        "passwordPendingBody": MessageLookupByLibrary.simpleMessage(
            "• After validation, if identity is confirmed, an SMS containing password information will be sent.\n• During the validation period, other counter services requiring verification can be used without paying again."),
        "passwordPendingTitle": MessageLookupByLibrary.simpleMessage(
            "You have an open validation request"),
        "passwordPlay": MessageLookupByLibrary.simpleMessage("Play video"),
        "passwordPrompt": MessageLookupByLibrary.simpleMessage(
            "Enter your preferred second password."),
        "passwordRecordAgain":
            MessageLookupByLibrary.simpleMessage("Record again"),
        "passwordRecordingPrompt": MessageLookupByLibrary.simpleMessage(
            "Confirm the video and submit your request."),
        "passwordSecond":
            MessageLookupByLibrary.simpleMessage("Second password"),
        "passwordSecondDescription": MessageLookupByLibrary.simpleMessage(
            "For online transactions below 100,000 tomans."),
        "passwordSeek":
            MessageLookupByLibrary.simpleMessage("Playback position"),
        "passwordSelectionPrompt": MessageLookupByLibrary.simpleMessage(
            "Select the card and password type"),
        "passwordSerialError": MessageLookupByLibrary.simpleMessage(
            "Enter digits and exactly one Latin letter."),
        "passwordSerialHelper": MessageLookupByLibrary.simpleMessage(
            "Contains digits and one Latin letter"),
        "passwordSerialHint": MessageLookupByLibrary.simpleMessage(
            "National ID serial | receipt tracking code"),
        "passwordSerialPrompt": MessageLookupByLibrary.simpleMessage(
            "Enter the serial on the back of your national ID card or its receipt tracking code."),
        "passwordSetSecond":
            MessageLookupByLibrary.simpleMessage("Set second password"),
        "passwordShow": MessageLookupByLibrary.simpleMessage("Show password"),
        "passwordStartKyc":
            MessageLookupByLibrary.simpleMessage("Start identity verification"),
        "passwordStatusRegisteredTitle": MessageLookupByLibrary.simpleMessage(
            "Your request was registered successfully."),
        "passwordStay": MessageLookupByLibrary.simpleMessage("Continue setup"),
        "passwordSubmit":
            MessageLookupByLibrary.simpleMessage("Send and submit request"),
        "passwordSubmittedBody": MessageLookupByLibrary.simpleMessage(
            "After validation and identity approval, an SMS containing mobile banking credentials will be sent. You can then sign in using those credentials."),
        "passwordSubmittedTitle":
            MessageLookupByLibrary.simpleMessage("Your request was sent"),
        "passwordTitle":
            MessageLookupByLibrary.simpleMessage("Password services"),
        "passwordTracking":
            MessageLookupByLibrary.simpleMessage("Tracking code"),
        "passwordType": MessageLookupByLibrary.simpleMessage("Password type"),
        "passwordTypeHint":
            MessageLookupByLibrary.simpleMessage("Select the password type"),
        "passwordUnderstood":
            MessageLookupByLibrary.simpleMessage("Understood"),
        "passwordUnsupported": MessageLookupByLibrary.simpleMessage(
            "This operation is unavailable for the selected card."),
        "passwordValueHint": MessageLookupByLibrary.simpleMessage("Password"),
        "passwordVideoUnavailable":
            MessageLookupByLibrary.simpleMessage("Video unavailable"),
        "phoneOwnershipNotice": MessageLookupByLibrary.simpleMessage(
            "The number must match the account holder\'s national ID"),
        "profileAddAddress":
            MessageLookupByLibrary.simpleMessage("Add new address"),
        "profileAddJobInformation":
            MessageLookupByLibrary.simpleMessage("Add new occupation"),
        "profileAddressType":
            MessageLookupByLibrary.simpleMessage("Address type"),
        "profileAddressesEmpty":
            MessageLookupByLibrary.simpleMessage("No addresses yet"),
        "profileChangePhone":
            MessageLookupByLibrary.simpleMessage("Change mobile number"),
        "profileCurrentPhone":
            MessageLookupByLibrary.simpleMessage("Current number"),
        "profileDeleteAddress":
            MessageLookupByLibrary.simpleMessage("Delete address"),
        "profileDeleteJobInformation":
            MessageLookupByLibrary.simpleMessage("Delete occupation"),
        "profileDeleteJobInformationPrompt": m26,
        "profileDescription":
            MessageLookupByLibrary.simpleMessage("Description"),
        "profileDescriptionRequired": MessageLookupByLibrary.simpleMessage(
            "Enter an occupation description"),
        "profileDesigner": MessageLookupByLibrary.simpleMessage("Designer"),
        "profileEditAddress":
            MessageLookupByLibrary.simpleMessage("Edit address"),
        "profileEditJobInformation":
            MessageLookupByLibrary.simpleMessage("Edit occupation"),
        "profileHome": MessageLookupByLibrary.simpleMessage("Home"),
        "profileHomemaker": MessageLookupByLibrary.simpleMessage("Homemaker"),
        "profileJobInformation":
            MessageLookupByLibrary.simpleMessage("Occupation"),
        "profileJobInformationConflict": m27,
        "profileJobInformationDescription":
            MessageLookupByLibrary.simpleMessage("Occupation description"),
        "profileJobInformationDescriptionHint":
            MessageLookupByLibrary.simpleMessage(
                "Enter your occupation description"),
        "profileJobInformationEmpty":
            MessageLookupByLibrary.simpleMessage("No occupations yet"),
        "profileJobInformationHint":
            MessageLookupByLibrary.simpleMessage("Select your occupation"),
        "profileJobInformationNotice": MessageLookupByLibrary.simpleMessage(
            "Your new occupation will be visible within 3 hours after submitting the request."),
        "profileJobInformationQueued": MessageLookupByLibrary.simpleMessage(
            "Your occupation request was submitted and will appear after review."),
        "profileJobInformationReview": m28,
        "profileLabel": MessageLookupByLibrary.simpleMessage("Profile"),
        "profileMinimumAddress": MessageLookupByLibrary.simpleMessage(
            "At least one home address is required. Register another home address before changing this address to work or deleting it."),
        "profileMinimumJobInformation": MessageLookupByLibrary.simpleMessage(
            "At least one registered occupation is required. You can edit this occupation instead of deleting it."),
        "profileMissingResidence":
            MessageLookupByLibrary.simpleMessage("Not in residence registry"),
        "profileNewPhone": MessageLookupByLibrary.simpleMessage("New number"),
        "profileNewPhoneHint": MessageLookupByLibrary.simpleMessage(
            "Enter your new mobile number"),
        "profileOperationError": MessageLookupByLibrary.simpleMessage(
            "The operation failed. Please try again."),
        "profileOtpExpired": MessageLookupByLibrary.simpleMessage(
            "The code has expired. Request another code."),
        "profileOtpHint": MessageLookupByLibrary.simpleMessage("Enter code"),
        "profileOtpInvalid":
            MessageLookupByLibrary.simpleMessage("The code is incorrect."),
        "profilePhoneNotice": MessageLookupByLibrary.simpleMessage(
            "The number must belong to the account holder’s national ID."),
        "profilePhoneSubmitted": MessageLookupByLibrary.simpleMessage(
            "Your mobile number change request was submitted."),
        "profilePostalAddress":
            MessageLookupByLibrary.simpleMessage("Postal code:"),
        "profileProfessor": MessageLookupByLibrary.simpleMessage("Professor"),
        "profileQuerying": MessageLookupByLibrary.simpleMessage("Checking…"),
        "profileRequestOtp":
            MessageLookupByLibrary.simpleMessage("Request OTP"),
        "profileResidenceNotice": MessageLookupByLibrary.simpleMessage(
            "To request services such as a cheque book or current account, your residential address must be registered in the"),
        "profileResidenceRegistered": MessageLookupByLibrary.simpleMessage("."),
        "profileResidenceRegistry": MessageLookupByLibrary.simpleMessage(
            " residence and property registry"),
        "profileResidenceStatus":
            MessageLookupByLibrary.simpleMessage("Residence registry status"),
        "profileReview": MessageLookupByLibrary.simpleMessage("Review"),
        "profileReviewError": MessageLookupByLibrary.simpleMessage(
            "The inquiry failed. Please retry."),
        "profileSecondPassword":
            MessageLookupByLibrary.simpleMessage("Second password"),
        "profileShahkarFee":
            MessageLookupByLibrary.simpleMessage("Shahkar inquiry fee"),
        "profileSubmit": MessageLookupByLibrary.simpleMessage("Submit request"),
        "profileTeacher": MessageLookupByLibrary.simpleMessage("Teacher"),
        "profileTelephone": MessageLookupByLibrary.simpleMessage("Telephone:"),
        "profileTitle": MessageLookupByLibrary.simpleMessage("Title"),
        "profileValid": MessageLookupByLibrary.simpleMessage("Valid"),
        "profileWork": MessageLookupByLibrary.simpleMessage("Work"),
        "refreshCaptcha":
            MessageLookupByLibrary.simpleMessage("Refresh security code"),
        "relatedLinks": MessageLookupByLibrary.simpleMessage("Related links"),
        "reportApplyFilter":
            MessageLookupByLibrary.simpleMessage("Apply filter"),
        "reportCancelError": MessageLookupByLibrary.simpleMessage(
            "Cancellation failed. Retry or refresh the reports."),
        "reportCancelPrompt": MessageLookupByLibrary.simpleMessage(
            "Are you sure you want to cancel this request?"),
        "reportCancelRequest":
            MessageLookupByLibrary.simpleMessage("Cancel request"),
        "reportConfirmCancel":
            MessageLookupByLibrary.simpleMessage("Yes, cancel"),
        "reportDate": MessageLookupByLibrary.simpleMessage("Date"),
        "reportDateLastMonth":
            MessageLookupByLibrary.simpleMessage("Last month"),
        "reportDateLastThreeMonths":
            MessageLookupByLibrary.simpleMessage("Last 3 months"),
        "reportDateLastWeek": MessageLookupByLibrary.simpleMessage("Last week"),
        "reportDateToday": MessageLookupByLibrary.simpleMessage("Today"),
        "reportDetails": MessageLookupByLibrary.simpleMessage("Details"),
        "reportDetailsTitle":
            MessageLookupByLibrary.simpleMessage("Request details"),
        "reportIdentifier": MessageLookupByLibrary.simpleMessage("Identifier"),
        "reportLoadError": MessageLookupByLibrary.simpleMessage(
            "Unable to load request reports."),
        "reportNoResults":
            MessageLookupByLibrary.simpleMessage("No matching requests found."),
        "reportNoTypes":
            MessageLookupByLibrary.simpleMessage("No request types found."),
        "reportRequestDate":
            MessageLookupByLibrary.simpleMessage("Request date"),
        "reportRequestStatus":
            MessageLookupByLibrary.simpleMessage("Request status"),
        "reportRequestType":
            MessageLookupByLibrary.simpleMessage("Request type"),
        "reportSearchIdentifier":
            MessageLookupByLibrary.simpleMessage("Payment identifier"),
        "reportSearchTypes":
            MessageLookupByLibrary.simpleMessage("Search request types"),
        "reportSelectAll": MessageLookupByLibrary.simpleMessage("(Select all)"),
        "reportStatus": MessageLookupByLibrary.simpleMessage("Status"),
        "reportStatusAwaitingApproval":
            MessageLookupByLibrary.simpleMessage("Awaiting approval"),
        "reportStatusAwaitingReview":
            MessageLookupByLibrary.simpleMessage("Awaiting review"),
        "reportStatusCancelled":
            MessageLookupByLibrary.simpleMessage("Cancelled"),
        "reportStatusCompleted":
            MessageLookupByLibrary.simpleMessage("Completed automatically"),
        "reportStatusProcessingError":
            MessageLookupByLibrary.simpleMessage("Processing error"),
        "reportStatusRejected":
            MessageLookupByLibrary.simpleMessage("Rejected"),
        "reportStatusSystemError":
            MessageLookupByLibrary.simpleMessage("System error"),
        "reportTitle": MessageLookupByLibrary.simpleMessage("Request reports"),
        "reportTypeBlockDeposit":
            MessageLookupByLibrary.simpleMessage("Block deposit"),
        "reportTypeChequeBook":
            MessageLookupByLibrary.simpleMessage("Issue cheque book"),
        "reportTypeChequeClearance":
            MessageLookupByLibrary.simpleMessage("Cheque record clearance"),
        "reportTypeCurrentDeposit":
            MessageLookupByLibrary.simpleMessage("Open current deposit"),
        "reportTypeInstallmentDeposit": MessageLookupByLibrary.simpleMessage(
            "Change installment repayment deposit"),
        "reportTypeInternetPassword": MessageLookupByLibrary.simpleMessage(
            "Change internet banking password"),
        "reportTypeMobilePassword": MessageLookupByLibrary.simpleMessage(
            "Change mobile banking password"),
        "reportTypeOnSiteTransfer":
            MessageLookupByLibrary.simpleMessage("On-site transfer"),
        "reportTypeUnblockDeposit":
            MessageLookupByLibrary.simpleMessage("Unblock deposit"),
        "requestIdentifier":
            MessageLookupByLibrary.simpleMessage("Request identifier"),
        "requestOtp":
            MessageLookupByLibrary.simpleMessage("Request verification code"),
        "requestStatus": MessageLookupByLibrary.simpleMessage("Request status"),
        "requestTwoFactorCode":
            MessageLookupByLibrary.simpleMessage("Request two-factor code"),
        "resalatApp": MessageLookupByLibrary.simpleMessage("Resalat app"),
        "resendOtp": MessageLookupByLibrary.simpleMessage("Resend"),
        "rialCurrency": MessageLookupByLibrary.simpleMessage("Rial"),
        "securityTips": MessageLookupByLibrary.simpleMessage("Security tips"),
        "selectedServices":
            MessageLookupByLibrary.simpleMessage("Selected services"),
        "servicesList": MessageLookupByLibrary.simpleMessage("Services list"),
        "servicesMenuLabel":
            MessageLookupByLibrary.simpleMessage("Services menu"),
        "smsSettings": MessageLookupByLibrary.simpleMessage("SMS settings"),
        "submitRequest": MessageLookupByLibrary.simpleMessage("Submit request"),
        "supportReportsAmountPeriod":
            MessageLookupByLibrary.simpleMessage("Amount and period:"),
        "supportReportsConfirmReturn":
            MessageLookupByLibrary.simpleMessage("Yes, return credit"),
        "supportReportsDate":
            MessageLookupByLibrary.simpleMessage("Transfer date:"),
        "supportReportsMenu":
            MessageLookupByLibrary.simpleMessage("Support reports"),
        "supportReportsMonthSuffix":
            MessageLookupByLibrary.simpleMessage("months"),
        "supportReportsMyDeposit":
            MessageLookupByLibrary.simpleMessage("Your deposit:"),
        "supportReportsReceived":
            MessageLookupByLibrary.simpleMessage("Support received"),
        "supportReportsReceivedEmpty": MessageLookupByLibrary.simpleMessage(
            "No credit was transferred to your deposit by others in the last three months."),
        "supportReportsReceivedIntro": MessageLookupByLibrary.simpleMessage(
            "Credit transferred to your deposit by others between three months and three hours ago appears here."),
        "supportReportsRecipientDeposit":
            MessageLookupByLibrary.simpleMessage("Recipient deposit:"),
        "supportReportsReturn":
            MessageLookupByLibrary.simpleMessage("Return credit"),
        "supportReportsReturnBody": m29,
        "supportReportsReturnTitle":
            MessageLookupByLibrary.simpleMessage("Return support credit"),
        "supportReportsReturned":
            MessageLookupByLibrary.simpleMessage("Returned"),
        "supportReportsSent":
            MessageLookupByLibrary.simpleMessage("Support sent"),
        "supportReportsSentEmpty": MessageLookupByLibrary.simpleMessage(
            "You have not transferred credit to others in the last three months."),
        "supportReportsSentIntro": MessageLookupByLibrary.simpleMessage(
            "Credit you transferred to others between three months and three hours ago appears here."),
        "supportReportsSupporterDeposit":
            MessageLookupByLibrary.simpleMessage("Supporter deposit:"),
        "supportReportsTitle":
            MessageLookupByLibrary.simpleMessage("Support reports"),
        "supporterAccount":
            MessageLookupByLibrary.simpleMessage("Recipient deposit number"),
        "supporterAccountHint":
            MessageLookupByLibrary.simpleMessage("Enter deposit number"),
        "supporterAccountInvalid":
            MessageLookupByLibrary.simpleMessage("Invalid deposit number."),
        "supporterAddNew":
            MessageLookupByLibrary.simpleMessage("Add another recipient"),
        "supporterAll":
            MessageLookupByLibrary.simpleMessage("All remaining credit"),
        "supporterAmount":
            MessageLookupByLibrary.simpleMessage("Transfer amount"),
        "supporterAvailable":
            MessageLookupByLibrary.simpleMessage("Transferable credit"),
        "supporterCancel": MessageLookupByLibrary.simpleMessage("Cancel"),
        "supporterCsv": MessageLookupByLibrary.simpleMessage("Upload CSV file"),
        "supporterCsvLimitBody": MessageLookupByLibrary.simpleMessage(
            "The file total exceeds available credit. Adjust amounts and upload again or add recipients manually."),
        "supporterCsvLimitTitle": MessageLookupByLibrary.simpleMessage(
            "This file cannot be submitted."),
        "supporterCsvRequirements":
            MessageLookupByLibrary.simpleMessage("CSV (maximum 100 KB)"),
        "supporterCsvTitle":
            MessageLookupByLibrary.simpleMessage("Upload recipients file"),
        "supporterDelete":
            MessageLookupByLibrary.simpleMessage("Delete recipient"),
        "supporterDeleteBody":
            MessageLookupByLibrary.simpleMessage("Delete this recipient?"),
        "supporterDeposit": MessageLookupByLibrary.simpleMessage("Deposit"),
        "supporterDepositHint":
            MessageLookupByLibrary.simpleMessage("Select a deposit"),
        "supporterDetails":
            MessageLookupByLibrary.simpleMessage("Recipient details"),
        "supporterDuplicate": MessageLookupByLibrary.simpleMessage(
            "This recipient is already added."),
        "supporterDuration":
            MessageLookupByLibrary.simpleMessage("Repayment period"),
        "supporterEdit": MessageLookupByLibrary.simpleMessage("Edit recipient"),
        "supporterInquire": MessageLookupByLibrary.simpleMessage("Inquire"),
        "supporterManual":
            MessageLookupByLibrary.simpleMessage("Add recipient manually"),
        "supporterMonths": MessageLookupByLibrary.simpleMessage("months"),
        "supporterNationalId":
            MessageLookupByLibrary.simpleMessage("National ID"),
        "supporterNationalIdHint": MessageLookupByLibrary.simpleMessage(
            "Enter deposit owner national ID"),
        "supporterNationalIdInvalid":
            MessageLookupByLibrary.simpleMessage("Invalid national ID."),
        "supporterOwner": MessageLookupByLibrary.simpleMessage("Deposit owner"),
        "supporterReceipt": MessageLookupByLibrary.simpleMessage(
            "Your credit transfer request was registered. Track it in request reports."),
        "supporterRecipients":
            MessageLookupByLibrary.simpleMessage("Add recipients"),
        "supporterRecipientsIntro": MessageLookupByLibrary.simpleMessage(
            "Add credit recipients manually or upload a CSV file."),
        "supporterRecipientsStep":
            MessageLookupByLibrary.simpleMessage("Choose recipients"),
        "supporterRemaining":
            MessageLookupByLibrary.simpleMessage("Remaining credit"),
        "supporterRetryCsv":
            MessageLookupByLibrary.simpleMessage("Upload again"),
        "supporterReview":
            MessageLookupByLibrary.simpleMessage("Review and submit"),
        "supporterReviewCsv":
            MessageLookupByLibrary.simpleMessage("Review list"),
        "supporterReviewIntro": MessageLookupByLibrary.simpleMessage(
            "Review and confirm your request."),
        "supporterSave": MessageLookupByLibrary.simpleMessage("Add recipient"),
        "supporterSaveChanges":
            MessageLookupByLibrary.simpleMessage("Save changes"),
        "supporterSelf": MessageLookupByLibrary.simpleMessage(
            "Recipient must differ from source."),
        "supporterSource":
            MessageLookupByLibrary.simpleMessage("Select source deposit"),
        "supporterSourceIntro": MessageLookupByLibrary.simpleMessage(
            "Select your source deposit to view transferable credit."),
        "supporterSpecified":
            MessageLookupByLibrary.simpleMessage("Specified amount"),
        "supporterTemplate":
            MessageLookupByLibrary.simpleMessage("Download CSV template"),
        "supporterTemplateHint": MessageLookupByLibrary.simpleMessage(
            "Download the template before uploading recipients."),
        "supporterTenMonthCredit":
            MessageLookupByLibrary.simpleMessage("10-month credit"),
        "supporterTitle":
            MessageLookupByLibrary.simpleMessage("Be a supporter"),
        "supporterTotal":
            MessageLookupByLibrary.simpleMessage("Total transfer credit"),
        "supporterTransferType":
            MessageLookupByLibrary.simpleMessage("Transfer type:"),
        "supporterUploadAction":
            MessageLookupByLibrary.simpleMessage("upload a file"),
        "supporterUploadPrompt": MessageLookupByLibrary.simpleMessage("To"),
        "supporterUploadSuffix":
            MessageLookupByLibrary.simpleMessage("click here."),
        "surplusDepositsDescription": MessageLookupByLibrary.simpleMessage(
            "Select the deposit you want to keep as your primary deposit. Your surplus deposits will be closed, and their balances and associated items will be transferred to your selected deposit."),
        "surplusDepositsEmptyBody": MessageLookupByLibrary.simpleMessage(
            "You have no surplus individual Qard al-Hasan savings deposits."),
        "surplusDepositsEmptyTitle":
            MessageLookupByLibrary.simpleMessage("No results found"),
        "surplusDepositsMockComplete": MessageLookupByLibrary.simpleMessage(
            "The deposit closure request was simulated. No real deposit or balance has changed."),
        "surplusDepositsReviewTitle":
            MessageLookupByLibrary.simpleMessage("Your surplus deposits"),
        "surplusDepositsSubmit":
            MessageLookupByLibrary.simpleMessage("Confirm and submit request"),
        "surplusDepositsTitle":
            MessageLookupByLibrary.simpleMessage("Close surplus deposits"),
        "surplusPrimaryDeposit":
            MessageLookupByLibrary.simpleMessage("Primary deposit"),
        "surplusPrimaryDepositHint":
            MessageLookupByLibrary.simpleMessage("Select your primary deposit"),
        "transferAddDestination":
            MessageLookupByLibrary.simpleMessage("Add destination"),
        "transferAddManual":
            MessageLookupByLibrary.simpleMessage("Add destination manually"),
        "transferAddNext":
            MessageLookupByLibrary.simpleMessage("Add another destination"),
        "transferAddressHint": MessageLookupByLibrary.simpleMessage(
            "Select the expert visit address"),
        "transferAmount": MessageLookupByLibrary.simpleMessage("Amount"),
        "transferAmountError": MessageLookupByLibrary.simpleMessage(
            "Enter a valid positive amount."),
        "transferAmountHint":
            MessageLookupByLibrary.simpleMessage("Enter the amount"),
        "transferAmountRial":
            MessageLookupByLibrary.simpleMessage("Amount (rial)"),
        "transferConfirmNext":
            MessageLookupByLibrary.simpleMessage("Confirm and continue"),
        "transferConfirmationStep": MessageLookupByLibrary.simpleMessage(
            "Final confirmation and service fee"),
        "transferCutoffNotice": MessageLookupByLibrary.simpleMessage(
            "Today can only be selected before 10 am."),
        "transferDate": MessageLookupByLibrary.simpleMessage("Transfer date"),
        "transferDateError": MessageLookupByLibrary.simpleMessage(
            "Enter an eligible date; today is available before 10 am."),
        "transferDateHint": MessageLookupByLibrary.simpleMessage(
            "Enter a Solar Hijri date: YYYY/MM/DD"),
        "transferDeleteDestination":
            MessageLookupByLibrary.simpleMessage("Remove destination"),
        "transferDeleteFile":
            MessageLookupByLibrary.simpleMessage("Remove file"),
        "transferDescription": MessageLookupByLibrary.simpleMessage(
            "Deposit reference / description"),
        "transferDescriptionHint": MessageLookupByLibrary.simpleMessage(
            "Enter a reference or description"),
        "transferDestinationPrompt":
            MessageLookupByLibrary.simpleMessage("Enter destination details."),
        "transferDestinationsStep":
            MessageLookupByLibrary.simpleMessage("Enter destinations"),
        "transferFileAccepted": MessageLookupByLibrary.simpleMessage(
            "Destination file accepted; spreadsheet content review is deferred."),
        "transferFileInvalid": MessageLookupByLibrary.simpleMessage(
            "Choose a nonempty XLS file up to 100 KB."),
        "transferFileRequirements": MessageLookupByLibrary.simpleMessage(
            "Format: XLS  |  Maximum size: 100 KB"),
        "transferHolidayNotice": MessageLookupByLibrary.simpleMessage(
            "The selected date must not be a public holiday."),
        "transferIbanError":
            MessageLookupByLibrary.simpleMessage("Enter a valid Iranian IBAN."),
        "transferIbanHint":
            MessageLookupByLibrary.simpleMessage("Enter IBAN digits"),
        "transferIdentifier":
            MessageLookupByLibrary.simpleMessage("Deposit reference"),
        "transferInternal": MessageLookupByLibrary.simpleMessage("Internal"),
        "transferMethod": MessageLookupByLibrary.simpleMessage("Transfer type"),
        "transferMethodHint":
            MessageLookupByLibrary.simpleMessage("Select transfer type"),
        "transferMethodRow":
            MessageLookupByLibrary.simpleMessage("Transfer method"),
        "transferMockComplete": MessageLookupByLibrary.simpleMessage(
            "Demo request recorded. No money or service fee was transferred at the bank."),
        "transferPaya": MessageLookupByLibrary.simpleMessage("PAYA"),
        "transferPurpose": MessageLookupByLibrary.simpleMessage("Purpose"),
        "transferPurposeHint":
            MessageLookupByLibrary.simpleMessage("Select the transfer purpose"),
        "transferReview": MessageLookupByLibrary.simpleMessage("Review"),
        "transferSalary":
            MessageLookupByLibrary.simpleMessage("Salary payment"),
        "transferSampleLink":
            MessageLookupByLibrary.simpleMessage("the template"),
        "transferSamplePrefix":
            MessageLookupByLibrary.simpleMessage("The Excel file must match "),
        "transferSampleSuffix": MessageLookupByLibrary.simpleMessage("."),
        "transferSatna": MessageLookupByLibrary.simpleMessage("SATNA"),
        "transferSave": MessageLookupByLibrary.simpleMessage("Save"),
        "transferServiceFee":
            MessageLookupByLibrary.simpleMessage("On-site service fee"),
        "transferSourcePrompt": MessageLookupByLibrary.simpleMessage(
            "Select the source deposit and transfer date"),
        "transferSourceStep": MessageLookupByLibrary.simpleMessage(
            "Deposit and request conditions"),
        "transferUploadAction":
            MessageLookupByLibrary.simpleMessage("upload a file, click here"),
        "transferUploadAfter": MessageLookupByLibrary.simpleMessage(""),
        "transferUploadBefore": MessageLookupByLibrary.simpleMessage("To"),
        "transferUploadExcel":
            MessageLookupByLibrary.simpleMessage("Upload Excel file"),
        "transferVisitDate": MessageLookupByLibrary.simpleMessage("Visit date"),
        "transferVisitDateError": MessageLookupByLibrary.simpleMessage(
            "The visit must be on a working day between today and the transfer date."),
        "transferVisitDateHint": MessageLookupByLibrary.simpleMessage(
            "Enter the visit date: YYYY/MM/DD"),
        "transferVisitPrompt": MessageLookupByLibrary.simpleMessage(
            "Select the expert visit address and date."),
        "transferVisitStep": MessageLookupByLibrary.simpleMessage(
            "Expert visit address and date"),
        "updateGuide": MessageLookupByLibrary.simpleMessage("Update guide"),
        "virtualRequestCount":
            MessageLookupByLibrary.simpleMessage("Number of virtual cards"),
        "virtualRequestCountError": m30,
        "virtualRequestCountHint": MessageLookupByLibrary.simpleMessage(
            "Enter the number of virtual cards you need"),
        "virtualRequestDepositHint":
            MessageLookupByLibrary.simpleMessage("Select a deposit"),
        "virtualRequestDepositLabel":
            MessageLookupByLibrary.simpleMessage("Deposit"),
        "virtualRequestEmpty": MessageLookupByLibrary.simpleMessage(
            "No deposits are available for virtual card issuance."),
        "virtualRequestFeeNotice": m31,
        "virtualRequestMockReceipt": MessageLookupByLibrary.simpleMessage(
            "Demo request registered. No virtual cards were created and no payment was made."),
        "virtualRequestNotice": MessageLookupByLibrary.simpleMessage(
            "A virtual card has no physical form. It is only a number that accepts incoming transfers; withdrawals and purchases are unavailable."),
        "virtualRequestPrompt": MessageLookupByLibrary.simpleMessage(
            "Select the deposit and number of virtual cards, then continue."),
        "virtualRequestQuoting":
            MessageLookupByLibrary.simpleMessage("Getting the request quote…"),
        "virtualRequestReceipt":
            MessageLookupByLibrary.simpleMessage("Request reference:"),
        "virtualRequestSubmit":
            MessageLookupByLibrary.simpleMessage("Confirm and submit request"),
        "virtualRequestSubmitted":
            MessageLookupByLibrary.simpleMessage("Request registered"),
        "virtualRequestTitle":
            MessageLookupByLibrary.simpleMessage("Virtual card request"),
        "virtualRequestUnitFee":
            MessageLookupByLibrary.simpleMessage("Issuance fee per card"),
        "walletAmount": MessageLookupByLibrary.simpleMessage("Amount"),
        "walletAmountFilter": MessageLookupByLibrary.simpleMessage("Amount"),
        "walletAmountHint":
            MessageLookupByLibrary.simpleMessage("Enter amount"),
        "walletAmountInvalid": MessageLookupByLibrary.simpleMessage(
            "Enter a valid amount within the available balance."),
        "walletApplyFilter":
            MessageLookupByLibrary.simpleMessage("Apply filter"),
        "walletBalanceAfter":
            MessageLookupByLibrary.simpleMessage("Balance after transaction"),
        "walletBalanceTitle":
            MessageLookupByLibrary.simpleMessage("Wallet balance"),
        "walletCancel": MessageLookupByLibrary.simpleMessage("Cancel"),
        "walletCharge": MessageLookupByLibrary.simpleMessage("Charge"),
        "walletChargeAmount":
            MessageLookupByLibrary.simpleMessage("Charge amount"),
        "walletChargeComplete": MessageLookupByLibrary.simpleMessage(
            "Your wallet was charged successfully."),
        "walletChargeSuccess":
            MessageLookupByLibrary.simpleMessage("Charge successful"),
        "walletChargeTitle":
            MessageLookupByLibrary.simpleMessage("Charge wallet"),
        "walletConfirmPayment":
            MessageLookupByLibrary.simpleMessage("Confirm and pay"),
        "walletConfirmTransfer":
            MessageLookupByLibrary.simpleMessage("Confirm transfer"),
        "walletCopied":
            MessageLookupByLibrary.simpleMessage("Tracking number copied."),
        "walletCurrentBalance":
            MessageLookupByLibrary.simpleMessage("Current wallet balance"),
        "walletCustomDate":
            MessageLookupByLibrary.simpleMessage("Custom dates"),
        "walletDateFilter": MessageLookupByLibrary.simpleMessage("Date"),
        "walletDateInvalid": MessageLookupByLibrary.simpleMessage(
            "Enter a valid Jalali date as YYYY/MM/DD."),
        "walletDateSelection":
            MessageLookupByLibrary.simpleMessage("Select date"),
        "walletDepositChanged":
            MessageLookupByLibrary.simpleMessage("Linked deposit changed."),
        "walletDepositHint":
            MessageLookupByLibrary.simpleMessage("Select deposit"),
        "walletDestination":
            MessageLookupByLibrary.simpleMessage("Destination wallet"),
        "walletDestinationHint": MessageLookupByLibrary.simpleMessage(
            "Wallet number or owner mobile number"),
        "walletEmptyTransactions":
            MessageLookupByLibrary.simpleMessage("No matching transactions."),
        "walletEndDate": MessageLookupByLibrary.simpleMessage("End date"),
        "walletFromDate": MessageLookupByLibrary.simpleMessage("From date"),
        "walletFromDeposit":
            MessageLookupByLibrary.simpleMessage("From deposit"),
        "walletInquiryRetry":
            MessageLookupByLibrary.simpleMessage("Retry recipient inquiry"),
        "walletLastMonth": MessageLookupByLibrary.simpleMessage("Last month"),
        "walletLastThreeMonths":
            MessageLookupByLibrary.simpleMessage("Last three months"),
        "walletLastWeek": MessageLookupByLibrary.simpleMessage("Last week"),
        "walletLinkedDepositIntro": MessageLookupByLibrary.simpleMessage(
            "Select the deposit to link to your wallet."),
        "walletLinkedDepositShort":
            MessageLookupByLibrary.simpleMessage("Change linked deposit"),
        "walletLinkedDepositTitle":
            MessageLookupByLibrary.simpleMessage("Change linked deposit"),
        "walletMaxAmount":
            MessageLookupByLibrary.simpleMessage("Maximum amount"),
        "walletMinAmount":
            MessageLookupByLibrary.simpleMessage("Minimum amount"),
        "walletOperations":
            MessageLookupByLibrary.simpleMessage("Wallet operations"),
        "walletOtpHint": MessageLookupByLibrary.simpleMessage("Enter code"),
        "walletRangeInvalid": MessageLookupByLibrary.simpleMessage(
            "The start of the range must not exceed the end."),
        "walletReceiptDestination": MessageLookupByLibrary.simpleMessage("To"),
        "walletReceiptSource": MessageLookupByLibrary.simpleMessage("From"),
        "walletReceiptTitle":
            MessageLookupByLibrary.simpleMessage("Transaction receipt"),
        "walletRecipientInvalid": MessageLookupByLibrary.simpleMessage(
            "Enter a valid wallet or mobile number."),
        "walletRecipientName":
            MessageLookupByLibrary.simpleMessage("Owner name"),
        "walletRequestOtp":
            MessageLookupByLibrary.simpleMessage("Request dynamic code"),
        "walletResendOtp": MessageLookupByLibrary.simpleMessage("Resend code"),
        "walletRetry": MessageLookupByLibrary.simpleMessage("Retry"),
        "walletSecondPassword":
            MessageLookupByLibrary.simpleMessage("Second password"),
        "walletSelectAll": MessageLookupByLibrary.simpleMessage("Select all"),
        "walletShareReceipt":
            MessageLookupByLibrary.simpleMessage("Share receipt"),
        "walletShopping": MessageLookupByLibrary.simpleMessage("Purchase"),
        "walletStartDate": MessageLookupByLibrary.simpleMessage("Start date"),
        "walletTerms":
            MessageLookupByLibrary.simpleMessage("Terms and conditions"),
        "walletTermsAcceptance": MessageLookupByLibrary.simpleMessage(
            "I have read and accept the request."),
        "walletTitle": MessageLookupByLibrary.simpleMessage("Wallet"),
        "walletToDate": MessageLookupByLibrary.simpleMessage("To date"),
        "walletToDeposit": MessageLookupByLibrary.simpleMessage("To deposit"),
        "walletToday": MessageLookupByLibrary.simpleMessage("Today"),
        "walletTomanAmount": m32,
        "walletTrackingId":
            MessageLookupByLibrary.simpleMessage("Tracking number"),
        "walletTransactionDate":
            MessageLookupByLibrary.simpleMessage("Transaction date"),
        "walletTransactionType":
            MessageLookupByLibrary.simpleMessage("Transaction type"),
        "walletTransactionsTitle":
            MessageLookupByLibrary.simpleMessage("Wallet transactions"),
        "walletTransfer":
            MessageLookupByLibrary.simpleMessage("Wallet transfer"),
        "walletTransferAmount":
            MessageLookupByLibrary.simpleMessage("Transfer amount"),
        "walletTransferComplete": MessageLookupByLibrary.simpleMessage(
            "Transfer to the destination wallet completed successfully."),
        "walletTransferSuccess":
            MessageLookupByLibrary.simpleMessage("Transfer successful"),
        "walletTransferTitle":
            MessageLookupByLibrary.simpleMessage("Wallet transfer"),
        "walletViewTransactions":
            MessageLookupByLibrary.simpleMessage("View wallet transactions"),
        "walletWithdraw": MessageLookupByLibrary.simpleMessage("Withdrawal"),
        "walletWithdrawAmount":
            MessageLookupByLibrary.simpleMessage("Withdrawal amount"),
        "walletWithdrawComplete": MessageLookupByLibrary.simpleMessage(
            "Your withdrawal completed successfully."),
        "walletWithdrawSuccess":
            MessageLookupByLibrary.simpleMessage("Withdrawal successful"),
        "walletWithdrawTitle":
            MessageLookupByLibrary.simpleMessage("Withdraw from wallet")
      };
}
