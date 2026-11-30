# Supporter (حامی باش)

Implemented 2026-11-30. The existing Loans service `loan-introduce` opens
`/loans/supporter`; the menu's existing «معرفی وام» label is retained. An optional
source deposit from the caller is resolved by the initial catalog fetch.

## Flow and ownership

One screen-owned `SupporterCubit` serves source selection → recipients → review.
Its constructor preserves State. GetIt registers the Repository and four UseCases;
Cubit resolves the UseCases in final fields and never accesses a Repository.

| Operation | Owner | Trigger |
| --- | --- | --- |
| Catalog | `fetchDeposits` | Provider entry / explicit retry |
| Manual identity | `inquireRecipient` | Inquiry button |
| CSV validation and batch identity | `reviewCsv` | Review list button |
| Submission | `submitRequest` | Accepted terms + submit |
| File selection/read | `requestCsvPicker` + raw platform callbacks | File field |
| Template export | `requestTemplate` + raw platform result | Template link |

Flutter resource operations remain in the typed interaction listener. It is a
specialized `BlocListener` inside the same `MultiBlocListener` as independent
request-feedback listeners. It consumes commands before opening a sheet or
awaiting platform work. Modal results return to Cubit for interpretation.

| Step | Read data | Back / draft behavior |
| --- | --- | --- |
| Source | catalog, selected source, available credit | Exit confirmation once selected |
| Recipients | committed recipients, remaining credit, continuation availability | Preserve recipients when returning to the same source; a different source clears incompatible allocations |
| Manual identity | own field validity and prepared errors, inquiry status | Cancel does not add a recipient |
| Manual allocation / edit | verified identity, available credit, amount, months, transfer mode | Save commits atomically; Cancel leaves committed recipients unchanged |
| CSV sheet | actual name/size/read progress, bytes, import status | Removing a file invalidates outstanding read callbacks; Cancel cannot dismiss a pending read/import |
| Review | source, totals by duration, overall total, optional description, consent | Back preserves recipients and description; terms are always visible |
| Receipt | tracking ID, reports/home commands | Submit disabled after success; report navigation releases the flow |

All monetary calculations, field validation, CSV parsing, modal-result decisions
and request/idempotency construction live in Cubit/Domain. Each request operation
has one dependency call and one result switch. Independent add/edit/delete/import
emits retain their own explicit fields and share pure total/grouping predicates.
Failures publish terminal status + Failure + prepared message together. Loading,
success and commands retain previously recorded failure text.

## Existing components reused

- `AppStepper`, `CertificateSelect<CreditDeposit>`, `CertificateInput`.
- `LoanSelectionCard`, `LoanValueRow`, `LoanMoney`, `LoanRadioChoice`, `LoanTextLink`.
- `AppFileUploadBase` for empty/reading/ready file states.
- `DepositRequestFooter`, `AppDecisionSheet`, `LoanServiceResultSheet`,
  `LoanInformationSheet`, `showAppServiceSheet`, existing top bar/assistant.
  `LoanServiceResultSheet.backLabel` is optional; existing consumers retain their
  original default, while the CSV limit sheet displays «انصراف».
- The former `DepositCreditAmount` was extracted into the shared
  `LoanCreditAmountControls`. Existing deposit-credit consumers use unchanged
  default layout values; Supporter supplies its authored slider insets/spacing.
- `LoanAmountControls` was inspected: it combines assessment credit bands and both
  assessment sliders, so Supporter does not manufacture an assessment to use it.
  Its duration control composes existing `LoanValueRow` and `AppSlider` instead.
- Original CSV upload, notice and blocked-result assets matched existing
  `onsite_transfer_upload.svg`, `loan_correction_info.svg` and
  `loan_correction_blocked.svg` byte-for-byte. Only the unmatched plus/edit/trash
  exports and the two unmatched card-divider exports were added.

### Stepper identity: direct answer to the owner

Supporter's Figma instance `29161:48717` points to component **`29069:28964`**
(`lev=first`), in set **`29069:28963`**, named `stepper`. The existing `AppStepper`
is documented against set **`27984:8986`**, first variant **`27984:8987`**.
They are **different Figma component identities**, rather than the very same
instance/component reference.

Their resolved visuals match: 343×42 frame, 42×42 ring, 277×42 text frame,
24px horizontal gap, matching font weights/sizes/line heights, colors and zero
letter spacing. The exported ring SVGs are byte-for-byte identical (2319 bytes).
Supporting-text style IDs differ, but their resolved values match. Therefore
production uses the existing **`AppStepper`**, with three steps and the Supporter
copy; no second stepper was created and the shared stepper was not modified.

## Figma state mapping

All nodes use file `nYQNyZdSs98lwymCpt5Sag`.

| Node | Implemented state |
| --- | --- |
| 29161:48708 | Empty source selection |
| 29161:48740 | Selected source and transferable credit |
| 29161:48799 | Empty recipients, manual/CSV actions and template |
| 29161:49152 | Empty manual identity sheet |
| 29161:49246 | Filled identity, inquiry enabled |
| 29161:49343 | Verified identity, specified amount/months |
| 29161:49519 | All remaining credit, fixed ten-month duration |
| 29161:48829 | One editable recipient and remaining credit |
| 29161:48951 | Edit draft, original identity retained |
| 29161:49097 | Delete confirmation, including deletion from editor |
| 29161:48877 | Multiple recipients |
| 29161:49750 | Source, totals by duration, review and optional description |
| 29161:49957 | Read-only recipient details sheet |
| 29161:49811 | Accepted terms / filled description on the same review |
| 29161:49862 | Request receipt, tracking/copy and reports |
| 29161:49201 | Empty CSV upload sheet |
| 29161:49295 | Actual file-read progress |
| 29161:49471 | Completed read, review enabled |
| 29161:49603 | Sum exceeds credit, retry or cancel |

The review copy in node 49811 contains deposit-credit-consolidation text from the
previous service. Supporter keeps its own source/recipient summary consistently.
Prototype duplicate accounts, invalid example national codes and inconsistent
arithmetic are not treated as banking rules.

## Owner-approved arithmetic and CSV contract

Until a bank conversion contract is supplied, **sum amounts only**, independently
of repayment duration. Group totals by months for review and retain each duration
in the request. Do not derive a weighted ten-month conversion from Figma's
inconsistent example numbers. “All credit” fills the available amount with a
fixed ten-month duration; editing includes the recipient's own committed amount
in the available draft credit. Description is optional; consent remains visible.

CSV is strict UTF-8, with optional BOM, CRLF/LF and escaped quoted fields. Maximum
size is **102400 bytes (100 KiB)**, enforced on native reads and again at the
application boundary; the design's 16 MB placeholder is not used. Numeric
identifiers remain strings, preserving leading zeroes. Columns must be exactly:

```csv
deposit_number,national_id,amount_rial,months
10.234567.1,0081234562,1000000000,10
10.234567.2,0081234570,1000000000,12
```

Amounts are Rial integers (or correctly grouped quoted thousands); minimum and
step are 1,000,000 Rial. Duration is 1–60 months. Account format, central national
ID checksum, duplicate recipients and source-as-recipient are validated before
batch inquiry. Import is atomic: a failed identity or invalid row adds nothing.
An excessive sum is a typed business outcome opening the dedicated error sheet,
without an additional failure toast. Review is disabled after a successful import
while the sheet exits, preventing another import tap.

The template uses the two demo identities supported by the mock. Unknown account/
national-ID pairs fail inquiry; arbitrary names are never invented. Bank endpoints,
production identity data, consent text and real credit conversion remain unconnected.

## Platform and demo boundaries

Dedicated `pishkhan/csv_documents` adapters support:

- Android Storage Access Framework open/create-document, bounded reads and actual
  read-byte progress, without a new permission or package.
- iOS document picker copy/import and export, bounded read and temporary-export
  cleanup. No user-selected export destination is deleted.
- Web file input/FileReader progress and Blob download; no upload to a server.

The existing XLS picker and transfer flow are unchanged. A small local CSV may
finish before an intermediate progress frame is visible; no artificial 40% delay
is introduced. File data is memory-only and not logged/persisted by this feature.
Removing a file permits another selection; its actual read ID prevents the older
read's progress/result from replacing that selection.

The mock registers requests in `SubmittedRequestStore`, never transfers bank
credit. It checks identity/consent/amounts/durations at its independent server-like
boundary, reserves pending credit, prevents concurrent overspending and reuses the
same receipt for the same idempotency key/payload. Cancellation releases the mock
reservation. Catalog credit reflects those pending reservations. Reports recognize
`loan-introduce` as Supporter and support the existing cancellation path.

## Verification

All commands were scoped to changed flows and direct shared consumers. No full
application test suite was run.

```sh
CAPTURE_LOAN_PREVIEWS=1 flutter test --no-pub test/loans/supporter_test.dart test/loans/supporter_csv_platform_test.dart test/loans/deposit_credit_test.dart --reporter expanded
```

Result: **38 passed** (final flow/platform/amount-control run).

```sh
CAPTURE_LOAN_PREVIEWS=1 flutter test --no-pub test/loans/supporter_test.dart test/loans/loan_deferral_test.dart test/loans/loan_correction_test.dart test/loans/guarantee_documents_test.dart --reporter expanded
```

Result: **69 passed** after final recipient layout and optional result-sheet label.
The earlier combined flow/platform/deposit-credit/report run also passed **49**:

```sh
CAPTURE_LOAN_PREVIEWS=1 flutter test --no-pub test/loans/supporter_test.dart test/loans/supporter_csv_platform_test.dart test/loans/deposit_credit_test.dart test/requests/request_reports_cubit_test.dart test/requests/request_reports_screen_test.dart --reporter expanded
```

Final scoped analysis:

```sh
flutter analyze --no-pub lib/features/loans lib/features/requests lib/core/platform/csv_documents.dart lib/core/platform/csv_documents_native.dart lib/core/platform/csv_documents_web.dart lib/core/router lib/core/flow/service_registry.dart lib/core/di/injection_container.dart lib/core/presentation/mappers/request_error_message_mapper.dart test/loans/supporter_test.dart test/loans/supporter_csv_platform_test.dart
```

Result: **No issues found**. `git diff --check` also passed.

- `flutter build web --no-pub`: succeeded, including the Wasm dry run.
- `./gradlew :app:compileDebugKotlin --offline` in `android`: **BUILD SUCCESSFUL**.
- `swiftc -parse ios/Runner/AppDelegate.swift`: passed after the bounded-read loop.
- `flutter build ios --simulator --no-codesign --no-pub`: could not run the build;
  Flutter returned **Application not configured for iOS**. The project configuration
  was not expanded as part of this feature. iOS type/link/runtime behavior remains
  unverified beyond the Swift syntax check.

Screenshots of all 19 states were saved under `build/previews/loans/supporter-*`.
Visual review corrected the stepper/copy, compact layout, grouped allocation
controls, card divider/action order, remaining-credit position and CSV cancellation
label. Small-screen coverage uses 320×640 at text scale 1.3 with keyboard insets.
Tests also cover valid/invalid/checksummed identity, mixed-duration sums, edit
refunds, cancel/delete, atomic CSV import, actual 40%/100% progress, late read
invalidation, 100KB boundaries, retained error feedback, lost-response idempotency,
concurrent credit reservations, cancellation release and receipt-to-report routing.

Physical-device document-provider behavior has not been exercised; native
compilation and channel tests do not replace it.

Duplication review: 3 repeated blocks found, 3 resolved (deposit-valid predicate,
current-file-read predicate, close-editor command owner). Independent add/edit/
delete/import publications remain explicit; catalog, inquiry, import and submit
have one awaited UseCase call/result switch each. Flow review: 1 redundant effect
clear removed; file removal and new-identity draft resets remain because their
visible consumers require them.
