# Guarantee documents

Implemented from Figma file `nYQNyZdSs98lwymCpt5Sag`:

- Manual entry: `29161:45538`, `29161:50512`, `29161:50583`,
  `29161:50654`, `29161:50748`, `29161:50819`, `29161:50890`,
  `29161:50984`.
- Ready selection: `29161:50295`, `29161:50369`, `29161:50409`,
  `29161:50494`.
- Active documents/history: `29161:50335`, `29161:50351`.

## Entry and flow

The loan service catalog includes **مدیریت اسناد ضمانتی** with service ID
`loan-guarantee-documents`, routed to `/loans/guarantee-documents`. GoRouter
selects the screen; its Provider directly constructs the Cubit and fetches the
catalog. Authenticated return-location handling includes this destination.

| Step | State/data read | Next and retained data |
| --- | --- | --- |
| Ready tab | Catalog, visible/selected documents, terms, enablement | Select multiple documents or open manual entry |
| Empty ready tab | Empty ready list | Shared illustration and manual-entry action; no submission footer |
| Active tab | Active documents | Read-only loan identifiers and in-progress statuses |
| History tab | History documents | Read-only review, returnable, returned, rejected and in-progress statuses |
| Manual entry | Type, identifier, stored validity/error, inquiry status | Inquire; Cancel closes without submitting |
| Manual review | Bound inquiry, returnability, separate manual consent | Edit/Back returns to entry; submit uses that inquiry |
| Pending submission | Submission status and immutable request | Repeat taps, edits and Back blocked |
| Receipt | Tracking ID and typed result | Copy; open reports or return home; completed form disposed |

The three tabs share one catalog request. Tab changes filter prepared lists in
Cubit, preserve the ready selection and consent, and reset the UI-owned scroll
position. Tabs remain reachable while the document list scrolls. Active/history
cards cannot change the ready selection. Details shows the available document
fields through the existing sheet header and value-row components; the supplied
links do not specify an additional document-details design.

Manual entry supports electronic cheques and digital promissory notes in one
controlled form. Persian/Arabic digits are normalized by the existing package
input. Local cheque syntax uses the shared numeric-code validator at the
design's 16-digit length. Notes reuse the existing loan-instrument syntax
validator (8–20 digits); this is prototype syntax, not authoritative validation
of bank ownership or a treasury-number specification.

An inquiry binds the document type/identifier and returned status to an opaque
token and expiry. Editing does not submit. A new inquiry requires new manual
consent. Non-returnable, active, returned or already pending documents cannot be
submitted through the review UI. Cancel/dismissal does not register a request.
The manual modal has explicit close/cancel controls, blocks system Back while
inquiry/submission is pending, and uses a non-dismissible barrier to prevent
losing an outstanding operation. Keyboard insets remain scrollable.

## Operation inventory

| Operation | Single owner action | Triggers | Registered UseCase |
| --- | --- | --- | --- |
| Fetch catalog | `fetchDocuments` | Provider entry, retry | `FetchGuaranteeDocumentsUseCase` |
| Inquire document | `inquireDocument` | Manual inquiry button, requery after edit | `InquireGuaranteeDocumentUseCase` |
| Submit return | `_submitReturn` | `submitSelectedDocuments`, `submitManualDocument` | `SubmitGuaranteeReturnUseCase` |

Both submission paths delegate to the same request owner, await and Result
switch. DI wires Repository dependencies into UseCases; Cubit resolves final
UseCase fields. Neither UI nor Cubit imports/resolves a Repository. State is the
existing plain Freezed initial/part-of structure. Separate operation statuses
drive focused failure listeners, independent of typed effects. Failure/message
data is retained rather than cleared to trigger another notification.

Submission captures the documents, consent version, origin and inquiry token in
an immutable request with a secure random idempotency key. Document order is
canonical. An identical retry keeps the key, including after a lost response;
changing the payload or inquiry changes it. The adapter replays an identical
committed request and rejects changed content under a reused key, stale consent,
duplicate IDs, unavailable documents and expired/mismatched inquiry tokens.

Manual success first prepares closure of the modal, then its raw result returns
to Cubit to request the receipt. A successful list request opens the receipt
directly. Success disables both submission controls beneath the receipt. Typed
effects execute even after a retained failure. No requests run in builders or
lifecycle hooks; post-frame callbacks only schedule native modal/scroll work.

## Reuse and visual scope

Reused the app header/help/back, assistant, service-sheet route/header,
information/exit sheets, radio choice, checkbox, text input, buttons, badge,
value row, text link, request footer and existing loan result sheet. Cards retain
the previously requested transparent hover/press highlights and `NoSplash`.

`LoanSelectionCard` now accepts an authored title, optional selection/icon,
trailing edit action, radius and divider asset. Existing deferral/correction
callers retain their coins and numeric titles. Document cards use the same shell
with explicit identifier, loan-number and status rows. Divider geometry uses its
full source height so the SVG is not scaled to half its authored width.

The existing terms row was extracted as `RequestTermsConsent`; the existing
three-layer empty illustration was extracted as
`LoanEmptyDocumentsIllustration`. Their former consumers use the same extracted
widgets, preserving their behavior. No duplicate terms, empty-state, result or
card-shell implementation was added.

Existing empty layers were verified as exact source matches. Existing help,
back, close, radio, copy and success artwork is reused. Only the specific edit,
clear, green eligibility marker and 303px/311px divider SVGs required new files;
the installed package assets were also checked for matches. The package's
checkbox/badge/button metrics remain unchanged. Native status/navigation bars
are not painted by widget tests.

## Current backend boundary

`MockGuaranteeDocumentsRepository` is an in-memory demonstration. It never returns
a real cheque/note, releases collateral or changes a real loan. Ready, active
and historical documents are fixtures. An unknown syntactically valid manual ID
produces a demonstration document; known active/historical statuses are honored.
The five-minute inquiry expiry is demo metadata, not a bank policy.

Successful review requests enter the existing shared Core request journal with
document IDs and appear in the independent reports feature under the new return
type and the same tracking ID. Reopening this feature reflects pending documents
in history. Cancelling a report restores the fixture's eligibility. No
cross-feature presentation imports or application-wide state framework was added.

No official terms or bank API contract was supplied. Missing terms display the
existing explicit unavailable message. Production must provide authenticated
ownership, authoritative eligibility and statuses, official versioned terms,
inquiry token validation, atomic idempotent submission and durable reports.

## Verification

Main scoped regression command — **160 tests passed**:

```sh
flutter test --no-pub test/loans test/requests test/core/router/app_router_test.dart test/core/di/injection_container_test.dart test/dashboard/presentation/flows/banking_overview/screens/loans_screen_test.dart test/dashboard/presentation/flows/home/screens/dashboard_screen_test.dart --reporter expanded
```

Shared terms-row consumer regression — **19 tests passed**:

```sh
flutter test --no-pub test/deposits/financial_certificate_screen_test.dart --reporter expanded
```

Final feature/capture run — **14 tests passed** (overlaps the main regression):

```sh
CAPTURE_LOAN_PREVIEWS=1 flutter test --no-pub test/loans/guarantee_documents_test.dart --reporter expanded
```

The tests cover tabs without duplicated fetches, read-only behavior, selection,
consent, manual edit/requery, both document types, renewal of consent, lost-response
replay, invalid/expired/forged requests, reports and cancellation, repeated
failures, actual catalog navigation, pending-operation dismissal protection,
clipboard, receipt navigation, and a 320px viewport with 1.5× text/keyboard.

Thirteen captures under `build/previews/loans/guarantee_*.png` were inspected
against all supplied frame variants, including the duplicate edit/history
variants represented by the same implementation. Default captures use 375×812;
the full active/history capture uses 375×914. No physical-device or real-bank
test was performed. The complete application test suite was not run.

```sh
flutter analyze --no-pub lib/features/loans lib/features/requests lib/core/di lib/core/router lib/core/flow/service_registry.dart lib/features/dashboard/presentation/shared/dashboard_services.dart lib/shared/widgets/deposit_request_footer.dart lib/shared/widgets/request_terms_consent.dart lib/core/presentation/mappers/request_error_message_mapper.dart test/loans/guarantee_documents_test.dart test/core/router/app_router_test.dart
```

Analysis result: **No issues found**. `git diff --check` also passed.

Completion review: one request owner per operation, no Repository dependency in
Cubit, explicit independent failure emits, plain State, UI-owned scroll and
specific typed actions/results. Four repeated predicates are centralized in
`_canShowFooter`, `_canSubmit`, `_canReturn` and `_canSubmitManual`; repeated
selection and payload calculations also have single owners. Input-error clears,
renewed consent and disabled submission flags retain real visible consumers.
No habitual failure/message cleanup or close-time cleanup was added or removed.
