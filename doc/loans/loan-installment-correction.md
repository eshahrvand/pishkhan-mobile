# Paid installment correction

Implemented from Figma file `nYQNyZdSs98lwymCpt5Sag`, nodes
`29161:48644`, `29161:51081`, `29161:51323`, `29161:51126`,
`29161:51171`, and `29161:51260`.

## User flow and State consumers

| Step | Reads | Next action / lifetime |
| --- | --- | --- |
| Catalog loading/error | `catalogStatus`, prepared failure | Retry; Back disabled while fetching |
| Empty | Catalog with no payments, `showFooter: false` | Help or leave |
| Select payments | Catalog, `selectedPayments`, `termsAccepted`, `canSubmit` | Toggle independent documents; accept terms; submit |
| Details | `detailsPayment.loan` | Dismiss; selection remains unchanged |
| Submitting | `submissionStatus`, immutable `request` | Editing, duplicate submission and Back blocked |
| Active application blocks submission | `activeRequestNumber`, typed effect | Dismiss preserves selections; View opens the existing loan request flow |
| Registered | `receipt`, `canSubmit: false` | Copy tracking code; open reports or return home; form disposed |

`loan-correct-installments` opens `/loans/installment-correction`. The existing
dashboard loan context is forwarded through the service registry/router. Matching
eligible documents are preselected for a contextual entry; menu entry starts
without a selection. Multiple documents can be selected and submitted as one
batch. Details does not select or deselect a document.

The final button submits directly, matching the supplied screens; there is no
additional commitment or OTP step. Active application rejection is a typed
business outcome, distinct from a technical failure. Its primary button opens
the existing request screen using the same application adapter that supplied the
active identifier. Closing rejection retains the form. Closing a success receipt
leaves the form, preventing resubmission from underneath the result sheet.

## Reused components and scoped extraction

Reused the existing app header, help/back assets, assistant, service-sheet route,
sheet header, request footer and terms copy, information/exit sheets, `LoanMoney`,
`LoanValueRow`, `LoanTextLink`, and installed `avp_ui` controls and typography.

The details sheet previously written for deferral is now `LoanDetailsSheet` in
`presentation/shared/widgets`. Its immutable data is `LoanDetails` in its own
Domain file. Deferral explicitly supplies its orange remaining-debt highlight;
correction uses the ordinary amount color shown in its design.

`LoanSelectionCard` extracts the existing card header, dashed divider, selection
slot and border. Deferral supplies its radio and amount rows; correction supplies
a checkbox and explicit linked-deposit, payment-amount and payment-date rows.
Actual payment lists are rendered as data; the fixed rows are authored explicitly.

`LoanServiceResultSheet` extracts the existing deferral receipt layout. Deferral
keeps its feature receipt adapter. Correction uses the same result component for
success and active-application rejection, with the respective text/artwork and
raw button results. No parallel receipt, details or card-shell implementation was
created. Shared demo loan fixtures were also extracted for both adapters.

The exact source coins, help, back, divider, success and copy assets were checked
against the existing files. New assets are the 20px warning icon, full-width
divider, three original empty-illustration layers and 64px rejection artwork.
The installed checkbox and disabled-button metrics remain those of `avp_ui`;
the sibling design-system package was not changed.

## Request ownership and banking boundaries

| Operation | Single Cubit owner | Trigger | Registered UseCase |
| --- | --- | --- | --- |
| Fetch eligible payment documents | `fetchPayments` | Provider entry, retry | `FetchLoanCorrectionCatalogUseCase` |
| Submit correction batch | `submitCorrections` | Final button, retry | `SubmitLoanCorrectionUseCase` |

The screen directly creates its Cubit in Provider. Cubit resolves final UseCase
fields; DI supplies Repository dependencies. Domain has no GetIt/Flutter access.
Each operation owns one await/result switch and an independent status. Focused
failure-status listeners are independent of consumed typed effects. Retained
failure/message data is not cleared to deliver another event.

Each document binds its ID, loan details, linked deposit, amount, date and
eligibility flags. The request captures selected documents in canonical catalog
order and the consent version under a secure random idempotency key. Retrying
the same payload keeps the key; editing the batch changes it. The demo adapter
rejects incomplete/non-advance documents, mismatched snapshots, stale consent,
duplicate document IDs and another pending correction for a document. It replays
committed requests and rechecks idempotency/document availability after awaiting
the active-application lookup.

The mock adapter reads the existing `LoanApplicationRepository` at submission.
An unresolved draft or latest application record blocks registration. A failure
to obtain that eligibility result cannot register a correction. This is demo
integration with the existing request flow, not a new source of bank policy.

Successful batches enter the shared in-memory request journal and appear in the
existing reports with the same tracking ID and awaiting-approval status. Journal
item IDs identify the individual payment documents. Cancelling the report restores
their demo eligibility. Report type labels and Persian/English/Arabic search
aliases include this service. Features communicate through the shared Core
journal and central routing rather than importing each other's presentation code.

There is no supplied banking API for this operation. The current repository is
an in-memory demonstration: it registers review requests and never refunds money,
changes installments, or changes a real deposit. Documents, dates and amounts are
fixtures. Production must provide authoritative eligibility, active-application
state, official versioned terms, atomic batch validation/idempotency and durable
submission/report state. Missing official terms display the existing explicit
unavailable message; no legal text was fabricated.

## Verification

Scoped command:

```sh
flutter test --no-pub test/loans test/requests test/core/router/app_router_test.dart test/core/di/injection_container_test.dart test/dashboard/presentation/flows/banking_overview/screens/loans_screen_test.dart --reporter expanded
```

Result: **132 scoped tests passed**. Analysis reported **No issues found**.

The correction tests exercise independent multi-selection, terms gating, details
without selection changes, canonical batch identity after a lost response,
changed-payload keys, report/cancellation integration, eligibility failure,
active-application rejection and navigation, invalid documents, duplicate
submissions, pending editing/Back gates, clipboard, receipt dismissal, empty/error
catalogs and a 320px viewport with 1.5× text. Deferral regressions exercise the
shared entity/card/details/result extraction. Router tests include authenticated
return to the new destination; reports test the new search option.

```sh
flutter analyze --no-pub lib/features/loans lib/core/requests lib/core/di lib/core/router lib/core/flow/service_registry.dart lib/features/requests test/loans/loan_correction_test.dart test/loans/loan_deferral_test.dart test/core/router/app_router_test.dart test/requests/request_reports_cubit_test.dart
CAPTURE_LOAN_PREVIEWS=1 flutter test --no-pub test/loans/loan_correction_test.dart --reporter expanded
```

The six captures in `build/previews/loans/correction_*.png` were inspected against
the supplied frames: empty, list, details, selected, receipt and blocked. Captures
use 375×812 with test view insets/package fonts. Native status/navigation bar
contents are outside widget painting. No physical-device or real-bank test was
performed. The complete application suite was not run.

Completion review: each request has one owner; repeated selection resolution and
enablement calculations are centralized in `_resolveSelection` and `_canSubmit`.
Independent failure emits intentionally remain explicit. `effect: null` supports
repeated commands; success disables the underlay Submit until navigation. No
habitual failure/message cleanup or close-time cleanup was introduced.
