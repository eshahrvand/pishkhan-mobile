# Deposit credit management

Implemented in the loan feature at `/loans/deposit-credit`. The existing
`loan-consolidate` service entry is used by the loan catalog, drawer and favorites.
Its owner-approved menu label is «مدیریت اعتبار سپرده». The destination and
drawer opening behavior remain unchanged.

## User flow and ownership

| Step | State consumed | Actions and continuation |
| --- | --- | --- |
| Destination | catalog, destination, canContinue | Select a destination; clear incompatible source selections when changing it. Next opens source selection. |
| Sources | sourceDeposits, allocations, totalRial, allSourcesSelected, canContinue | Destination is excluded. Select deposits independently, adjust each selected amount, or transfer every source's complete available credit. At least one source enables review. |
| Review | destination, allocations, totalRial, description, termsAccepted, canSubmit | Inspect the source sheet, enter an optional description, accept terms and submit. Back preserves entered amounts and description. |
| Result | receipt, effect | Copy tracking number, return home or open request reports. The report can be cancelled through the existing report flow. |

Owner clarification, 2026-11-30: description is **optional**; acceptance of terms
is **always visible** in review. Submission is enabled after acceptance even
when description is empty. This intentionally resolves the difference between
the empty and filled review reference frames.

`DepositCreditScreen` directly owns `DepositCreditCubit` and calls
`fetchDeposits` from `BlocProvider.create`. UI owns/disposes the ScrollController,
executes Flutter effects and passes raw receipt/exit results to Cubit. Domain
owns amount rounding, bounds and currency conversion. Cubit owns selection,
totals, source exclusion, steps, requests and effect/result interpretation.
State remains plain Freezed data, part of its Cubit.

| Request operation | Cubit owner | Registered UseCase |
| --- | --- | --- |
| Catalog | fetchDeposits | FetchDepositCreditCatalogUseCase |
| Submission | submitRequest | SubmitDepositCreditUseCase |

Each operation has an independent RequestStatus. Failures publish status,
Failure and a prepared message together; listeners observe terminal status
transitions. Retry/success preserves the latest recorded failure text. Typed
effects are independent of request errors. UI blocks Back/editing during
submission and blocks catalog Back while catalog loading is pending.

## Reuse and Figma mapping

File: `nYQNyZdSs98lwymCpt5Sag`.

| Node | Implemented state | Preview |
| --- | --- | --- |
| 29161:48691 | Unselected destination | deposit-credit-01-destination.png |
| 29161:48723 | Selected destination | deposit-credit-02-selected.png |
| 29161:48771 | Unselected sources | deposit-credit-03-sources.png |
| 29161:49651 | Selected source and amount slider | deposit-credit-04-partial.png |
| 29161:49680 | All available source credit | deposit-credit-05-all.png |
| 29161:49709 | Review, empty optional description | deposit-credit-06-review.png |
| 29161:50126 | Source details sheet | deposit-credit-07-source-details.png |
| 29161:50075 | Description and consent | deposit-credit-08-consent.png |
| 29161:50209 | Success receipt | deposit-credit-09-success.png |

Reuse includes LoanSelectionCard, LoanMoney, LoanValueRow, LoanRadioChoice,
AppSlider, AppStepper, AppCheckbox, AppToggle, AppBadge, AppTextField,
DepositRequestFooter, AppBottomSheetHeader, AppTopBar, AppAssistantButton,
LoanInformationSheet, LoanServiceResultSheet and the existing service/exit sheets.
Optional slots/metrics on app-owned shared components retain their previous
defaults; only this new flow opts into the new settings. The installed avp_ui
package and dependencies are unchanged. Selection cards retain transparent
hover/highlight feedback and NoSplash.

The new local SVG files are `deposit_credit_card_divider.svg`,
`deposit_credit_chevron.svg`, `deposit_credit_deposit.svg`,
`deposit_credit_info.svg`, `deposit_credit_review_divider.svg` and
`deposit_credit_section_divider.svg`. They are downloaded Figma exports used
through AvpImage and AppConstants.baseImage. The money and success artwork
matched existing assets byte-for-byte and were reused. No temporary Figma URL
is used by the application.

The all-selected reference has a 946px height; its preview uses that height.
Other reference previews use 375×812 including simulated native top/bottom
insets. The native OS bars are not redrawn by Flutter. Account numbers and
totals consistently use the selected data: reference examples contain different
source account numbers between the selection and details frames, and the
4-billion review example represents a different allocation from the 5-billion
all-selected example. The implementation does not hardcode those inconsistencies.

## Demo boundary and safeguards

Like the existing loan service flows, the registered repository is an in-memory
demo adapter. It records an application/request, **never transfers bank credit
or changes a balance**. Real bank integration still needs catalog, authorization,
eligibility, consent text/version and submission contracts.

Demo amounts are integer rial with a 1,000,000 rial minimum/increment. Source
selection initially uses that source's maximum. The slider returns normalized
positions; Domain calculates the rounded bounded amount and its display position.
Total credit excludes the destination's pre-existing credit.

Submission carries the destination, canonical catalog-ordered source amounts,
trimmed optional description, consent version and an idempotency key. Retry
reuses the same key for unchanged input; changed payload receives a new key.
The adapter rejects self-transfers, duplicate sources, forged deposits,
out-of-range/non-increment amounts, conflicting key reuse and a source already
covered by a non-cancelled pending demo request. Idempotency lookup, pending
check and journal commit are synchronous after the simulated await so concurrent
submissions cannot record the same source twice. Cancellation frees the demo
source for another request. Terms are unavailable until an approved bank text
is supplied; the information action uses the existing unavailable feedback.

## Verification

Scoped feature and direct-consumer commands:

```sh
CAPTURE_LOAN_PREVIEWS=1 flutter test --no-pub test/loans/deposit_credit_test.dart test/loans/loan_deferral_test.dart test/loans/loan_correction_test.dart test/loans/guarantee_documents_test.dart test/loans/loan_estimate_test.dart test/requests/request_reports_cubit_test.dart test/requests/request_reports_screen_test.dart test/deposits/agent_settings_screen_test.dart test/shared/widgets/app_service_sheet_animation_test.dart
```

Previews are written under `build/previews/loans/`. Coverage includes selection,
partial amounts/select-all, Back retention, optional empty description and
mandatory consent, catalog retry, lost-response retry, request/report creation,
cancellation, invalid/concurrent submissions, compact 320px layout at 1.3 text
scale, keyboard insets, pending-request Back gates and duplicate-tap blocking.
Previews are manually inspected against the nine Figma screenshots; this is not
an automated pixel-equality claim or a physical-device performance measurement.

Results, 2026-11-30: the scoped command above passed **80 tests**. After the
final step-scroll adjustment, the six feature tests were rerun successfully;
the final run also opens the real request-report route from the receipt and
verifies the shared request journal. Scoped Flutter analysis of the new flow,
Domain/Data, changed shared widgets, routes, DI, reports and its test file
completed with **No issues found**. `git diff --check` also passed.

Final focused command:

```sh
flutter test --no-pub test/loans/deposit_credit_test.dart
```

Duplication review: one repeated source-continuation predicate was extracted
into `_canContinueSources`. Catalog/submission each have one dependency call,
one await and one Result switch. Independent selection/select-all events keep
their explicit emits and share pure calculations. Flow review: no cleanup
clears were removed; changing destination invalidates the source selection,
totals and select-all display, while Back retains review inputs. Interaction
consumption clears only the executed reusable effect.
