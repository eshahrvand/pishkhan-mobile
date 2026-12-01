# Dashboard Loans development and review

Support reports: [implementation, shared UI, bank boundaries and verification](support-reports.md).

Supporter: [implementation, CSV contract, stepper identity and verification](supporter.md).

Deposit credit consolidation: [implementation, design mapping and demo boundaries](deposit-credit.md).

Loan-request follow-up: [live assessment slider and Figma verification,
2026-11-14](loan-assessment-slider-2026-11-14.md).

Reviewed: 2026-11-01 — Cubit migration, phase 2.

LoansTab is a dashboard summary, not a standalone loan-request feature. It shares
HomeCubit/HomeState with Home, Cards and Deposits. The
[UI/Cubit/State contract](../ui-cubit-state-agent-rules-en.md) is authoritative;
[Dashboard development](../dashboard/development.md) records operation ownership,
flow readers, DI and phase validation.

## Ownership and integration

DashboardScreen owns the single BlocProvider, directly creates HomeCubit and
calls fetchDashboard. LoansTab takes only super.key. Screen/tab constructors do
not accept repositories, loan callbacks or dependency replacement parameters.
GetIt registers dependencies, never Cubits.

DI wires `LoadDashboardItemsUseCase<BankLoan>` to the existing dashboard loan
repository through the registered bundle. HomeCubit resolves that UseCase in a
final field; fetchLoans owns its loading emit, await and Result switch. It does
not construct a UseCase or pass a Repository. MockDashboardLoansRepository and
DashboardMockData still supply data; no loan API or payment is connected.

## User path and State

| Event | Behavior retained |
| --- | --- |
| Initial entry / retry | fetchLoans sets loansStatus loading before the Future; previous list/selection/actions are invalidated for the loading view. |
| Successful response | Reconcile prior selection by stable ID, otherwise first remaining item; update list, selected entity/index and action lists together. |
| Reorder / selected removal | Preserve a surviving selected loan; removal falls back to first item; empty input has no selected loan or operations. |
| Select carousel item | Pass the rendered BankLoan to selectLoan; Cubit records it and its index. |
| Operation / quick action | Cubit constructs LoanActionRequest from selected BankLoan; listener executes the prepared intent through the existing navigation adapter. |
| Copy / details | Copy effect carries the original loan number; details effect carries that BankLoan. Existing unavailable details feedback remains. |
| Failure / retry | Publish loansStatus failure, shared failure and prepared message; a status-transition listener notifies. Retry calls the same owner. |
| Switch tab / Back | Selection survives tab changes; Back returns to Dashboard. Pending requests gate Back in UI. |

Loan selection/index and availability use pure calculations shared with the other
banking tabs. Each action publishes its own explicit State changes. UI controls
whether an action can be invoked; no repeated Cubit guards, request-ID counters,
closed checks or generic State publisher are added.

The carousel owns its PageController, synchronization and safe post-frame
attachment behavior. These Flutter resources remain outside Cubit/State.

## Rendering and reference frames

| Frame | Figma node | Native card size |
| --- | --- | --- |
| Single loan | `27902:82623` | 335 × 236 |
| Multiple loans | `27902:82592` | 316 × 236 |

Reference file: nYQNyZdSs98lwymCpt5Sag. The existing RTL snapping carousel,
neighbor previews, indicators, four operation items and two quick actions are
retained. AppLoanCard, AppArrowButton, avp_ui AppProgressIndicator, AppTopBar,
service grids/artwork, assistant and primary navigation remain the shared visuals.
App-owned artwork uses AppConstants.baseImage; UI localization uses S.current.

BankLoan retains numeric paid/total counts. Its existing progress and installment
label derive from those counts; zero totals return zero progress. Fixtures use
40% for single and 30%/70%/90% for multiple loans. This refactor changes no amounts,
counts, formatting or progress policy. Live money/date mapping remains dependent
on a confirmed bank contract.

Historical shadow/header/arrow/navigation and large-text differences remain in
[Dashboard Section 13.6](../dashboard/development.md#136-loans--shared-component-comparison-and-retained-differences).
They were not corrected or freshly compared to Figma in this Cubit phase.

## Verification

Tests under test/dashboard/presentation/flows/banking_overview and the Home Cubit
suites cover retained selection, reorder/removal, empty/error/retry, immutable
snapshots, concurrent operations, context in action effects, copy/details,
carousel behavior, Back, small screens and text scale. Numeric progress tests
remain under test/dashboard/domain/entities. Dashboard development records the
commands/results; historical 119-app/102-package totals are not current claims.

## Loan application feature (2026-11-14)

A separate `/loans/request` flow is now reachable from the loan services catalog.
Its own screen-owned LoanRequestCubit and registered UseCases use the explicitly
approved in-memory mock. See [loan application implementation and Figma audit](loan-request.md)
for the supported stages, simulator inputs and tests. The subsequent
[Figma corrections](figma-corrections-2026-11-14.md) cover the reviewed visual
differences and the now-implemented social-credit-core mock path.
This does not connect the dashboard loan repository or any live bank endpoint.

## Drawer coverage audit — 2026-12-01

The actual `DashboardDrawer` Loans group contains all twelve catalog services once.
`dashboardDrawerGroups` reuses `DashboardService.loans`; no separate list needs
synchronizing. The rendered menu was tested through its real taps and router,
including scrolling to the lower entries and searching by each displayed label.
Installment-debit and continuous-support features add their destinations and use
the owner-requested service labels. Existing ordering and warm-up remain unchanged;
the two continuous-support entries are appended.

| Feature | Existing drawer label | Service | Destination/status |
| --- | --- | --- | --- |
| Loan request | درخواست وام | loan-request | /loans/request |
| Loan credit estimate | برآورد اعتبار وام | loan-estimate | /loans/estimate |
| Loan deferral | امهال وام | loan-defer | /loans/deferral |
| Paid installment correction | اصلاح اقساط پرداختی | loan-correct-installments | /loans/installment-correction |
| Guarantee documents | مدیریت اسناد ضمانتی | loan-guarantee-documents | /loans/guarantee-documents |
| Deposit credit management | مدیریت اعتبار سپرده | loan-consolidate | /loans/deposit-credit |
| Supporter | حامی باش | loan-introduce | /loans/supporter |
| Support reports | گزارش حمایت | loan-report | /loans/support-reports |
| My loans | وام‌های من | loan-list | Present; existing unavailable-service feedback, no standalone destination |
| Installment debit management | مدیریت کسر اقساط | loan-deposit | /loans/installment-debit |
| Continuous support | حمایت مستمر | loan-continuous-support | /loans/continuous-support |
| Continuous support reports | گزارش حمایت مستمر | loan-continuous-support-reports | /loans/continuous-support-reports |

The eleven implemented flows close the drawer and open their real screens. Only
«وام‌های من» remains an existing unavailable entry.

Verification:

```sh
CAPTURE_CERTIFICATE_PREVIEWS=1 flutter test --no-pub test/dashboard/loans_drawer_test.dart --reporter expanded
flutter analyze --no-pub test/dashboard/loans_drawer_test.dart
```

Tests: **14 passed** as part of the [132-test continuous-support scoped run](continuous-support.md#verification--2026-12-01). Analysis: **No issues found**. Drawer capture:
`build/previews/certificates/loans-drawer-complete.png`.
