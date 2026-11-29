# Loan deferral

Implemented from Figma file `nYQNyZdSs98lwymCpt5Sag`, nodes
`29161:45506`, `29161:51437`, `29161:51471`, `29161:51505`,
`29161:51610`, and `29161:51654`.

## Entry and behavior

The existing `loan-defer` service opens `/loans/deferral`. Dashboard loan actions
forward their loan number through the central router. It is preselected only if
the returned catalog contains an eligible loan with that number. A menu entry
starts without a selection.

Selecting a loan and accepting the terms enables submission. Opening details
does not change the selected loan. The confirmation sheet displays borrower
identity, the selected loan, and the catalog's maximum installment count. Cancel
does not submit. While submission is pending, confirm cannot submit again and
cancel, system Back, outside taps, and dragging cannot dismiss the sheet.

Success closes confirmation and opens a receipt. Copy uses the actual tracking
identifier. Reports opens the existing independent requests feature. Return or
dismissal goes home, disposing the completed form. Leaving an edited form asks
for confirmation; Back is disabled while the catalog is loading.

## Reuse

Reused `AppTopBar`, `AppTopBarAction`, `AppAssistantButton`,
`DepositRequestFooter`, `AppBottomSheetHeader`, `showAppServiceSheet`,
`FlowExitSheet`, `LoanInformationSheet`, `LoanRadioChoice`, `LoanTextLink`,
`LoanValueRow`, `LoanMoney`, and existing button, checkbox, typography and date
APIs from `avp_ui`. Existing coins, help, success and close artwork is reused.
Only the dashed divider and copy artwork required new SVG files.

The dashboard's `AppLoanCard` contains progress and installment controls and
does not match the compact selectable eligibility card. `LoanDeferralCard`
therefore composes existing controls in the new layout. The shared
`LoanSelectionCard` now owns its header, border and selection slot for deferral
and paid-installment correction. `LoanDetailsSheet` and `LoanServiceResultSheet`
share the details/result layouts between these flows, using the common immutable
`LoanDetails` entity. Details, confirmation
and receipt are public widgets with separate substantial responsibilities.

The shared footer accepts optional terms text while retaining its existing
defaults. The shared sheet launcher accepts optional `isDismissible`, defaulting
to the existing behavior. This permits a protected submission confirmation.

## Operation inventory and ownership

| Operation | Cubit owner | Trigger | Dependency |
| --- | --- | --- | --- |
| Fetch eligible loans | `fetchLoans` | Provider entry, retry | `FetchLoanDeferralCatalogUseCase` |
| Submit review request | `submitDeferral` | Confirmation, retry | `SubmitLoanDeferralUseCase` |

GetIt registers both UseCases and their Repository, never the Cubit. The screen
creates its Cubit directly. Each operation has one await/result switch and its
own status. Failures publish status, failure and prepared message together;
status listeners are independent of typed Flutter effects. Retained errors are
not cleared on retry or success.

State owns the actual selected/details loan, terms acceptance, enablement,
immutable confirmation request, receipt and effects. UI owns modal presentation,
clipboard access and navigation, forwarding raw results to Cubit. Local form
calculation needs no artificial UseCase.

The confirmation request binds the loan snapshot, consent version and maximum
installments to a secure random idempotency key. Retrying the same payload keeps
the key; changing its inputs creates another key. The mock adapter replays an
identical request, rejects changed content under an existing key, stale consent,
and another pending request for the same loan.

## Current integration boundary

This is a working demo flow with an in-memory `MockLoanDeferralRepository`.
There is no supplied loan-deferral API contract. No real loan, installment plan
or bank record is modified. Identity, amounts, dates and the 60-installment limit
are fixtures derived from the supplied design, not eligibility policy.

Both demo adapters receive `SubmittedRequestStore` from DI. A successful
deferral becomes an awaiting-approval report with the same tracking identifier.
Cancelling that report updates the shared journal and makes the fixture loan
eligible again. The loan feature does not import the reports feature. The journal
lasts for the app process; it is not durable storage or a banking integration.

The supplied screens do not include the full official terms. The catalog has an
optional terms body; its absence produces the existing explicit unavailable
message. The commitment text comes from the provided design. Production wiring
must supply authenticated identity, eligibility, consent version/text and limit,
server-side idempotency, submission and authoritative request/report state.

## Verification

The focused deferral tests cover empty/error/retry catalogs, menu and loan-context
entry, selection/consent enablement, details independence, cancellation,
idempotency after a lost response, stale consent, duplicate requests, pending
dismissal protection, receipt clipboard, report navigation and cancellation,
and a 320px viewport with 1.5× text. Router coverage includes authenticated
return to the new destination. Report search now includes deferral aliases.

Scoped regression command:

```sh
flutter test --no-pub test/loans test/requests test/core/router/app_router_test.dart test/core/di/injection_container_test.dart test/shared/widgets/app_service_sheet_animation_test.dart test/shared/widgets/flow_exit_sheet_test.dart test/dashboard/presentation/flows/banking_overview/screens/loans_screen_test.dart test/dashboard/presentation/flows/home/screens/dashboard_screen_test.dart --reporter expanded
```

Result: **142 tests passed**. The complete application suite was not run.

Scoped analysis:

```sh
flutter analyze --no-pub lib/features/loans lib/core/requests lib/core/di lib/core/router lib/core/flow/service_registry.dart lib/features/requests lib/features/dashboard/presentation/home/screens/dashboard_screen.dart lib/shared/widgets/app_service_sheet.dart lib/shared/widgets/app_service_sheet_route.dart lib/shared/widgets/deposit_request_footer.dart test/loans/loan_deferral_test.dart test/core/router/app_router_test.dart test/dashboard/presentation/flows/banking_overview/screens/loans_screen_test.dart test/requests/request_reports_cubit_test.dart
```

Analysis result: **No issues found**. `git diff --check` also passed.

Visual captures use the existing loan preview helper:

```sh
CAPTURE_LOAN_PREVIEWS=1 flutter test --no-pub test/loans/loan_deferral_test.dart --reporter expanded
```

The six captures under `build/previews/loans/deferral_*.png` were inspected against
the source frames: single, multiple, selected, details, confirmation and receipt.
They use 375×812 with test view insets and package fonts. Native status/navigation
bar contents are not painted by widget tests; text and sheet heights adapt to
real identity and accessibility settings. No physical-device or real-bank test
has been performed.

Review: two request owners, no Repository access in Cubit, plain Freezed State,
explicit effects and authored rows. Shared enablement calculation is owned by
`_canSubmit`; loan resolution is owned by `_resolveLoan`. Repeated failure field
groups belong to independent operations and remain explicit. The only effect
clear enables repeated commands; `canSubmit: false` prevents reuse beneath the
success receipt. No habitual failure/message clears were introduced or removed.
