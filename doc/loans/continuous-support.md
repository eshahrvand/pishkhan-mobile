# Continuous support and reports

Scope: owner-supplied 13 creation variants and 9 report variants, 2026-11-30.
Project UI/Cubit/State contract v1.24 controls the implementation.

| Operation | Cubit owner | Trigger |
| --- | --- | --- |
| Source/organization catalog | fetchCatalog | Provider and retry |
| Ordinary recipient inquiry | inquireRecipient | Identity form |
| Create support plan | submitRequest | Consented review |
| Report catalog | fetchReports | Provider, retry, refresh |
| Cancel one occurrence | submitOccurrenceCancellation | Occurrence confirmation |
| Cancel future plan occurrences | submitPlanCancellation | Whole-plan confirmation |

| Step | Readers | Back |
| --- | --- | --- |
| Identity | Source, recipient kind, ordinary identity/inquiry or organization | Confirm discard; exit |
| Schedule | Transfer mode, own field validity, interval/count/date/time, calculated end date | Identity, retaining inputs |
| Review | Bound recipient and source, canonical schedule, SMS, optional description, consent | Schedule; new review requires consent |
| Receipt | Tracking ID, request report action | Return or reports navigation |
| Reports | Three-month catalog/visible plans | Exit |
| Occurrences | Selected plan, occurrence statuses and permissions | Reports |
| Plan details | Selected plan and whole-plan permission | Close; optional cancellation confirmation |

Reuse inventory: AppStepper, CertificateSelect/Input, AppTextField/AppCheckbox,
RequestTermsConsent, LoanSelectionCard, LoanValueRow, report detail rows,
AppDecisionSheet, AppBottomSheetHeader, LoanServiceResultSheet, flow exit sheet,
top bar and assistant. Existing source/recipient value types are reused where
semantics match. Central digit, national-ID and Jalali-date validators remain
authoritative. Local date/time editors follow the existing Jalali input-sheet
pattern; no new calendar dependency is installed.

## Figma coverage

File `nYQNyZdSs98lwymCpt5Sag`; all node IDs have the `29161:` prefix.
Every node was fetched with full design context and screenshot before implementation.

| Path | Nodes | States |
| --- | --- | --- |
| Ordinary recipient | 45689, 46904, 46927 | Empty identity, filled identity, bound inquiry |
| Specific amount | 46960, 47025 | Empty and filled schedule |
| Ordinary review | 47116, 47339, 47418 | Review, SMS/consent, receipt |
| Organization | 46793, 46811, 46830, 47195, 47267 | Empty/selected organization, all-credit schedule, unchecked/accepted review |
| Reports | 45710, 45747, 45853 | Empty, plans, scheduled transfers |
| Cancel one | 46206, 45960 | Confirmation and cancelled occurrence |
| Plan details / cancel all | 46321, 46678, 46076, 46501 | Full details, confirmation, cancelled future transfers, read-only plan details |

The existing `AppStepper` is used directly, including its original track/progress
assets and clipped progress. The special-recipient step-2 prototype retains the
step-1 caption; the interactive flow correctly shows its schedule-step caption.

Captures: `build/previews/loans/continuous-<node>.png`. The schedule references
use natural heights 926/1016; review uses 922; other supplied frames use 812.
Smaller devices scroll rather than drawing a fixed-height canvas. Separate
320×640 / 1.3 text-scale captures verify forms, keyboard insets, details and
confirmation controls. Compact review rows stack the label above the value so
account numbers remain readable on one line. The OS system bars are not drawn
inside Flutter.

## Reuse and visual boundaries

- Existing source-deposit and transfer-mode value types are reused. This flow
  retains its own recurring schedule and recipient binding; it does not modify
  the one-time «حامی باش» request flow.
- Identity/select/date/time inputs compose the existing `CertificateInput` and
  `CertificateSelect`. Their existing suffix slot already renders the original
  48px fixed add-ons, so no input-widget or design-system change was required.
- `RequestTermsConsent` is composed directly in this flow's footer because this
  reference separates the floating consent surface from the white button strip.
- Cards reuse `LoanSelectionCard`, detail rows, `LoanValueRow`, `LoanMoney` and
  `LoanTextLink`; existing compact text links provide the 20px red cancel action.
- The empty illustration accepts two optional image slots for the supplied
  original exports; all existing default assets, dimensions and positions remain
  unchanged. Its third layer is an exact existing asset match.
- Original recurring-support currency/month/clock/info, connector/rule and
  illustration exports are local `continuous_*` assets. Existing exact clear,
  select, help, back, calendar, money, success and separator assets are reused.
  No runtime Figma URLs, new dependency, package edit or hand-drawn substitute
  was introduced.
- Shared card hover/highlight/splash behavior remains unchanged. Original service
  order and drawer warm-up remain unchanged; the two new entries are appended.

## Form and scheduling behavior

Source, recipient, field validity, step selection and all financial/schedule
calculations belong to Cubit/Domain. UI owns only Flutter resources, rendering,
modal work and input/tap gating. Shared local predicates and explicit
request-building actions preserve the existing plain Freezed State contract.

Ordinary support requires a source, recipient deposit and valid central national
ID, then an inquiry bound to all three values. Changing any identity input clears
the previous bound recipient and prevents Next. Inquiry replies are checked
against the requested identity. Organization support selects an authoritative
catalog recipient without a national-ID inquiry. A change of recipient kind
invalidates the previous selection.

Specific amount requires a valid rial amount and repayment duration. All-credit
mode is symbolic: hidden amount/month values are omitted from the request. It
means the bank determines available credit at each future transfer; registration
does not reserve or deduct the current balance. Limits are catalog supplied;
demo limits are 1,000,000–100,000,000,000 rial, 1–60 months, 1–365 interval days
and 1–120 occurrences. These are mock-adapter limits pending the bank contract.

Interval defaults to 30 days. Transfer count, Jalali start date and time are
required. Date input uses the central Jalali parser; time accepts valid HH:MM.
The selected bank-local time must be in the future. Draft date/time edits do not
change the accepted selection until Confirm. The end boundary follows the supplied
example: start + interval × count; 1405/09/01 + 30×12 days = 1406/08/26. Actual
occurrence dates are start + interval×index, with index 0 through count−1. Bank
local time is UTC+03:30 in the demo; the production adapter must supply the
bank-authoritative clock/timezone/scheduling contract.

SMS and description are optional and independent of required consent. Back keeps
authored inputs; returning to review requires consent again. Expired inquiry at
submission returns to identity for another inquiry while preserving the authored
schedule. Other failures retain the request for transport retry. An altered
payload gets a new key; an unchanged lost-response retry uses the original key
and returns the same receipt. The demo also rejects concurrent duplicate plans.

## Reports and cancellation

Registration and reports share one repository instance, so a newly registered
plan is visible immediately on re-entry. The existing request journal also
records its registration as completed under the new `continuousSupport` request
type. The receipt's «گزارش درخواست‌های من» action opens the existing request
report screen, exactly as shown. Ongoing support is managed separately through
the dedicated recurring-support report entry.

The report uses authoritative catalog bounds for registrations; the mock window
is the last 90 days, inclusively. Plans and occurrences are prepared/sorted in
Domain, never in widgets. Demo report fixtures are imported plan snapshots with
past transferred entries and three future entries; import/registration time is
recent while their occurrence history predates it. They are demonstration data.

One cancellation changes only the selected pending future occurrence. Whole-plan
cancellation stops its cancellable future occurrences and preserves transferred
and previously cancelled records. Confirmation/dismissal do not mutate anything.
Completed, forged, stale or at-deadline occurrences are rejected by the server
boundary. Responses must preserve plan identity, occurrence identity/count and
all unaffected histories; a same-ID response cannot erase or rewrite past records.
Both operations retain independent statuses and idempotent retry keys. Pending
requests block Back, Cancel and duplicate confirmation taps. Errors are published
with their operation status, Failure and prepared message; retained text never
blocks a later typed UI effect.

## Integration boundary

`MockContinuousSupportRepository` is in-memory and makes no real banking transfer
or SMS request. Production endpoints for catalog, inquiry, registration,
occurrence status and both cancellation operations remain to be connected.
The bank must enforce identity, eligibility, scheduling, concurrency, permissions,
consent, idempotency and all-credit semantics. Missing legal text uses the existing
terms-unavailable feedback instead of invented conditions.

Demo ordinary inquiry: source `10.10009753.1`, recipient `10.12345678.8`, national
ID `0081234562`, «ساسان پارسی». Organization options include «خیریه محک» and
«انجمن حمایت از زنان سرپرست خانواده».

Routes and stable service IDs:

| Entry | Service | Route |
| --- | --- | --- |
| حمایت مستمر | loan-continuous-support | /loans/continuous-support |
| گزارش حمایت مستمر | loan-continuous-support-reports | /loans/continuous-support-reports |

## Verification — 2026-12-01

```sh
CAPTURE_LOAN_PREVIEWS=1 flutter test --no-pub test/loans/continuous_support_test.dart test/loans/continuous_support_screen_test.dart test/dashboard/loans_drawer_test.dart test/dashboard/presentation/flows/home/cubit/home_service_picker_test.dart test/dashboard/presentation/flows/home/screens/dashboard_screen_test.dart test/loans/loan_correction_test.dart test/loans/guarantee_documents_test.dart test/loans/support_reports_test.dart test/loans/installment_debit_test.dart test/requests/request_reports_cubit_test.dart test/requests/request_reports_screen_test.dart test/requests/phase_8_report_notifications_test.dart --reporter expanded
CAPTURE_LOAN_PREVIEWS=1 flutter test --no-pub test/loans/continuous_support_screen_test.dart --reporter expanded
flutter analyze --no-pub lib/features/loans/presentation/continuous_support lib/features/loans/presentation/continuous_support_reports lib/features/loans/domain/entities/continuous_support.dart lib/features/loans/domain/repositories/continuous_support_repository.dart lib/features/loans/domain/usecases/continuous_support_rules.dart lib/features/loans/domain/usecases/continuous_support_usecase.dart lib/features/loans/data/repositories/mock_continuous_support_repository.dart lib/core/di/injection_container.dart lib/core/router lib/core/flow/service_registry.dart lib/core/requests/request_idempotency_key.dart lib/core/presentation/mappers/request_error_message_mapper.dart lib/features/dashboard/presentation/shared/dashboard_services.dart lib/features/requests lib/features/loans/presentation/shared/widgets/loan_empty_documents_illustration.dart test/loans/continuous_support_test.dart test/loans/continuous_test_support.dart test/loans/continuous_support_screen_test.dart test/dashboard/loans_drawer_test.dart
```

Result: **132 passed** (17 new logic tests, 10 new widget tests, 14 drawer tests,
91 directly related regression tests). The ten widget tests were also rerun
after the compact review-row correction and passed. Final analysis: **No issues found**.
All 22 supplied visual states and compact variants were inspected. No complete
application test suite was run.

Contract review: six registered UseCases and six explicit operation owners;
Cubit → UseCase → Repository throughout. Modal results return to Cubit; the
listeners execute prepared Flutter effects independently from failure messages.
No Cubit repository access, request in build, defensive entry guard, parallel
selection notifier, disposal guard or State publication helper was added.

Duplication review: five repeated calculations/predicates were centralized
(inquiry eligibility, identity eligibility, schedule eligibility, schedule error,
and shared key generation). Independent cancellation emits remain explicit.
Flow review: two unconditional schedule-error clears were replaced with freshly
prepared error values; failure/message text is retained across retry/success.
