# Support reports

Implementation inventory, 2026-11-30. The project UI/Cubit/State contract applies.

| Operation | Owner | Triggers |
| --- | --- | --- |
| Fetch report catalog | `fetchReports` | Provider entry, retry, pull to refresh |
| Return received support | `submitReturn` | Confirm button in the selected report's sheet |
| Change direction | `selectTab` (local Domain filtering) | Received/sent tabs |

| Step | Readers | Back / lifetime |
| --- | --- | --- |
| Reports | catalog, selected direction, visible reports, independent request statuses | Back exits; refresh retains selected direction |
| Confirmation | selected report snapshot, return loading/availability | Cancel/Back discards confirmation; pending return blocks dismissal |
| Returned row | server-confirmed returned report in catalog | Same Cubit stays alive; refresh/re-entry retain mock result |

The initial action fetches actual repository data. Cubit resolves registered
UseCases; no Repository is passed into or imported by Cubit. The confirmation
borrows that same Cubit across the root modal boundary. No optimistic return or
manufactured credit conversion is applied.

## Entry and delivered states

The existing Loans menu service `loan-report` now opens
`AppRoutes.supportReports` (`/loans/support-reports`). Its existing menu label
«گزارش معرفی وام» is retained; the screen title is «گزارش حمایت‌ها».

| Figma node | Delivered behavior |
| --- | --- |
| 29161:45590 | Received tab, explanation and empty illustration/message |
| 29161:48588 | Received support cards, sender/own deposits, amount, duration and date |
| 29161:48620 | Confirmation to return the selected received credit |
| 29161:48604 | Canonical returned status badge; other rows remain actionable |
| 29161:48532 | Sent tab, explanation and empty illustration/message |
| 29161:48572 | Sent support cards, returned badge where applicable, no return action |

Design file: `nYQNyZdSs98lwymCpt5Sag`. The copied guarantee-document title in the
confirmation prototype is replaced by the report screen's own title. Explanations
use the direction-specific text from the design context. Dates and amounts remain
dynamic rather than screenshot placeholders; dates use the existing Jalali
formatter and bank UTC+03:30 time convention.

## Reuse and UI boundaries

- The existing `LoanEmptyDocumentsIllustration` supplies all three empty-state
  layers, at their original geometry. Each downloaded layer matched the existing
  `loan_correction_empty_a/b/c.svg` file byte-for-byte.
- The design's section separator matched `card_features_separator.png` (also
  `wallet_receipt_outer_divider.png`) byte-for-byte and uses its original 1px slot.
- Existing `LoanSelectionCard`, `AppRequestReportCardDetailRow`, `LoanMoney`,
  `LoanTextLink`, `AppBadge`, top bar and assistant compose the report cards/page.
- `LoanServiceTabButton` extracts the existing guarantee-tab button surface.
  `GuaranteeDocumentTabs` now composes it with the same labels, colors, 40px height,
  font style, selection and callbacks. Support Reports authors two explicit tabs
  and supplies its own 12px semibold copy and 1px inactive underline. The filled
  outgoing design uses its white rounded tab background.
- `LoanSelectionCard` gains optional content padding and divider paint height;
  defaults preserve existing consumers. Reports use 16px horizontal/12px vertical
  padding and the provided 311×0.5px divider in a zero-height layout slot.
- `LoanMoney.unitImage` optionally supplies the exact design currency export.
  Existing currency assets and geometry remain the defaults. The new export is
  rendered in the design's 16px unit slot with its inner inset geometry.
- `AppDecisionSheet` owns the existing confirmation layout. Optional loading,
  button availability, width ratio and horizontal padding support the pending
  return operation; old defaults are unchanged. The return sheet uses a 187:136
  confirm/cancel ratio and the destructive confirmation button.
- New assets are the original, unmatched send/received icons, thin card divider
  and currency export. No screenshot, temporary Figma URL or redrawn image is used
  in application code. Card surfaces retain the existing transparent hover/
  highlight and `NoSplash` behavior.

UI owns its scroll controller and disposal. A focused listener synchronizes the
list when the selected tab changes. Builders render supplied State; no filtering,
amount calculation, request construction, repository lookup or modal-result flow
choice lives in UI. The two request listeners observe independent terminal status
transitions and the typed effect listener executes independently of retained text.

## Data and banking boundary

`SupportReportCatalog` carries the server's bank time and eligible interval.
Domain filtering includes both supplied endpoints, separates directions and sorts
newest first. Device time is not used to decide which reports to display.

The mock supplies completed transfer fixtures separately from Supporter's request
journal: an unapproved transfer request must not appear as completed credit.
The demo uses a rolling 90-day approximation for the copy's three-month lower
bound and excludes the latest three hours. **Production must supply the bank's
actual calendar bounds and authoritative return permissions.** No real bank API,
credit movement, balance mutation or disk persistence is connected.

Returning credit requires an authoritative eligible received record. The mock
resolves the stored record by ID and checks the complete snapshot, direction,
permission, status and current bank window before its atomic update. Sent,
expired, altered, already-returned and unknown records cannot be returned.
Idempotency keys bind to one payload and replay the same result, including a
retry after a lost response. A different payload cannot reuse that key; concurrent
requests with different keys cannot return the same credit twice.

The UseCase checks the returned identity/accounts/amount/months and returned
status before Cubit updates the catalog. Loading blocks repeated confirmation,
Cancel, system Back and outside dismissal. Failure keeps the same request and
selected snapshot for retry. Success alone marks that record returned and closes
the confirmation; the rest of the report stays visible. Refresh and tab changes
preserve the chosen direction and confirmed mock results. No artificial request
ID, cleanup of failure/message, effect counter or optimistic return is used.

## Verification

Initial scoped regression run:

```sh
CAPTURE_LOAN_PREVIEWS=1 flutter test --no-pub test/loans/support_reports_test.dart test/loans/guarantee_documents_test.dart test/loans/loan_deferral_test.dart test/loans/loan_correction_test.dart test/loans/supporter_test.dart test/loans/deposit_credit_test.dart test/loans/loan_request_screen_test.dart test/loans/loan_estimate_test.dart test/shared/widgets/app_service_sheet_animation_test.dart --reporter expanded
```

Result: **117 passed**. The command covers the new flow and direct consumers of
its shared card/money/tab/confirmation changes; no complete application suite was
run. Final focused check after spacing, asset geometry and tab-background adjustments:

```sh
CAPTURE_LOAN_PREVIEWS=1 flutter test --no-pub test/loans/support_reports_test.dart test/loans/guarantee_documents_test.dart --reporter expanded
```

Result: **28 passed**. Final analysis: **No issues found**. `git diff --check`
passed. The new feature remains backed by the demo repository; no bank endpoint
or physical-device financial operation was exercised.

Analysis command:

```sh
flutter analyze --no-pub lib/features/loans lib/core/di/injection_container.dart lib/core/flow/service_registry.dart lib/core/router lib/core/presentation/mappers/request_error_message_mapper.dart lib/shared/widgets/app_decision_sheet.dart test/loans/support_reports_test.dart
```

Checks cover interval boundaries and sorting, local tab switching, selected-tab
refresh, cancellation without mutation, exact-row updates, stale/altered/outgoing
returns, expiry, concurrent requests, mismatched server response, retained failure
feedback, lost-response retries, pending-operation navigation gates and a compact
320×640 viewport at text scale 1.3. Screenshots of all six designs plus compact
layout are under `build/previews/loans/support-reports-*` and were visually reviewed
against the Figma renders and asset slots.

Duplication review: 0 repeated request/State-publication blocks found; the two
UseCases each have one awaited call and result switch. Shared filtering/replacement
are pure Domain calculations. Flow review: 0 redundant clears introduced; the only
nullable command reset consumes an executed effect and the success availability
reset prevents another confirmation while its sheet exits.
