# Invoice service reference and UI preservation review

## Current status — integration is not ready for live use

The original deposit selector/bottom sheet, empty-account surface, address
selector/add/delete UI, financial-certificate UI, spacing and date direction
are preserved. Only the owner-requested package date-range picker is connected.
Changing deposit resets language, turnover and dates as before. No additional
applicant, geographic-code, Latin-name or passport form is inserted.

**Still blocked:** the existing login DTO ignores the top-level `deposits` array.
The known fixture contains an empty array, so the nonempty account-item schema
is not known. No account parser, endpoint, manual-account fallback or fabricated
route account is invented. Production DI currently supplies no accounts; the
screen therefore shows its original empty-account surface. The selector code is
restored, but it is **not yet populated from login**. A redacted nonempty login
response is required to complete that connection and its end-to-end regression.

The real source of numeric province/city codes and English/passport details is
also not supplied. These initial values are represented as optional invoice
metadata, never gathered through invented controls or guessed from postal mock
IDs. Missing metadata returns `invoice.data_unavailable` before any bank POST.

## Operations and flow

| Operation | Owner | Trigger |
| --- | --- | --- |
| Catalog | `AverageBalanceCubit.fetchCatalog` | Screen Provider / catalog Retry |
| Calendar | `requestDateRangePicker` / `applyDateRangeSelection` | Existing date fields / raw package result |
| Submission | `AverageBalanceCubit.submitCertificate` | Confirmation primary action via `continueFlow` |

| Step | Reads | Navigation / lifetime |
| --- | --- | --- |
| Conditions | Catalog accounts, selected account, language, turnover, dates | Delivery; Back confirms edits; same Cubit |
| Delivery | Initial/local addresses, optional recipient and agent | Confirmation / Conditions; retains data |
| Confirmation | Original summary/invoice and submission status | Receipt / Delivery; locks repeated submission |
| Receipt | Bank request ID | Home; Provider disposes Cubit |

The package owns calendar drafts, month/year sheets and assets. The screen
consumes the typed request before awaiting `showAppDateRangePicker`, then forwards
the nullable result to Cubit. Confirmation publishes both UTC dates and validity
together; Back/dismissal keeps committed dates. Labels use `S.current` in fa/en/ar.
Domain dates remain Gregorian UTC; only Data serializes Jalali bank wire values.

## Dependency path

```text
Screen → AverageBalanceCubit → registered UseCase → Domain Repository
       → RemoteDepositCertificatesRepository → Retrofit source → shared bank Dio
```

Cubit owns explicit actions, request construction and operation statuses. It
resolves final registered UseCases, never repositories, transport or stores.
The existing submission UseCase remains a thin Result/exception boundary; it does
not repeat form validators. Independent failure listeners and receipt/effect
listeners keep their status-driven behavior and retained-error policy.

The actual endpoint is `POST https://apii.rqbank.ir/v2/request/invoice`.
[Data source](../../lib/features/deposits/data/datasources/invoice_remote_data_source.dart),
[DTO declarations](../../lib/features/deposits/data/models/invoice_dto.dart),
[request mapper](../../lib/features/deposits/data/mappers/invoice_request_mapper.dart),
[response mapper](../../lib/features/deposits/data/mappers/invoice_response_mapper.dart)
and [Repository](../../lib/features/deposits/data/repositories/remote_deposit_certificates_repository.dart)
stay under Data. DTOs are provisional declarations from the owner's supplied
samples, not an official OpenAPI generation. Their JSON/Retrofit `.g.dart` files
are generated with `dart run build_runner build` and never manually edited.

## Initial data and body fields

Successful validated login now retains first name, surname, national code and
the OTP challenge's mobile in the memory-only `CustomerSessionStore`, owned by
the active `AccessTokenStore`. Token saving must succeed before publishing that
profile. Successful token replacement/deletion and token-only restoration clear
it; failed storage transitions retain the previous credential/profile pair.
Only the token persists. Login UI and requests are unchanged.

Invoice catalog loading prepares `InvoiceInitialData` from that current profile.
Other initial metadata is retained only when it belongs to the same national
code. Submission checks that the reviewed applicant still belongs to the active
session; stale identity or missing initial data cannot cause a POST.

| Bank field | Source / encoding |
| --- | --- |
| `deposits[].depositNumber` | Selected actual catalog account, not local ID or free text; actual login-item mapping pending |
| `firstName`, `lastName`, `nationalCode`, `mobile` | Validated login/customer-session data; no extra form |
| `lang` | Existing selector → `FA` / `EN` |
| `turnOverType` | Both → `BOTH`, withdrawal → `BED`, deposit → `BES`, average → `AVG` |
| `dateFrom`, `dateTo` | Confirmed calendar range → Jalali YYYY/MM/DD, ASCII digits |
| `receiveType` | `Post`, the delivery mode supplied in the contract |
| `address`, `postalCode` | Existing selected or newly authored address |
| `province`, `city` | Initial geographic metadata associated with selected address ID; real source pending |
| Latin names/address and passport fields | Initial English metadata for EN requests; real source pending; omitted for FA |
| `passportExp` | Gregorian YYYY/MM/DD, not Jalali |

The existing local addresses, fees and wallet balance remain illustrative until
their services are supplied. Their existing UI is retained. An address without
real geographic metadata is not given invented codes. Agent lookup and optional
second-recipient backend mapping remain unavailable; their existing UI data is
not converted into invented bank request keys. No wallet debit, certificate
file issuance/download or request-history service is implemented.

## Result handling

- `status: 0` plus positive integer `request.id`: real receipt (`isMock: false`).
- HTTP 200 plus `THERE_IS_ANOTHER_OPEN_REQUEST` and nonzero status:
  `invoice.open_request`, prepared localized feedback, no receipt.
- Other business failure: `invoice.rejected`; malformed success: Failure.
- Missing credentials: `invoice.authentication_required`, no POST.
- Missing/current-user-mismatched initial metadata: `invoice.data_unavailable`,
  no POST. This is a local integration condition, not an invented bank error.
- Network/HTTP errors use the existing Failure mapper. There is no automatic POST
  retry, refresh or replay.

Unchanged Domain requests retain their local retry key. The bank has not supplied
an idempotency header, so that key is not transmitted or described as server
idempotency. A lost response can leave bank outcome unknown until a real tracking
service is supplied.

## Local review provenance and findings

Reviewed working tree (staged: none; unstaged and untracked source included)
against HEAD `9ebfd750f250ee8f77e8b52e4dcc0f48bd083ec0`; default remote branch
`origin/main`. No branch comparison or merge-base assumption is used. Existing
owner changes in `doc/main-app-integration-guide.md` are preserved.

Corrected findings:

1. Manual account input replaced the bottom sheet; restore `CertificateSelect`
   and remove manual/fabricated-account actions and route fallback.
2. Added applicant/English/geographic forms changed composition; remove them and
   their edit actions/flags. Keep API metadata behind the existing UI.
3. Deposit changes retained dates; restore the original dependent clears and
   date validity invalidation. These clears have actual readers.
4. Date-field direction changed to LTR; restore original RTL instance style.
5. UseCase repeated form validation; restore the original thin operation owner.

Initial metadata/contact values are not exposed by model `toString` or newly
persisted. Existing owner-approved API diagnostics are unchanged.

GitNexus context, change detection, upstream impacts and PDG/taint queries were
combined with raw baseline diff/source review and focused tests. Generated files
were separated from authored changes; untracked invoice DTO/source/mapper/repo,
identity/rules/calendar-request/labels, customer-session store and test files were
read directly. Graph finding absence does not prove safety; callback/field-flow
limits and bounded process coverage remain. Final index freshness and verification
results are recorded below when the review completes.

**Verdict:** UI restoration is ready; account/geo/English integration is NOT READY
until the actual initial-data contracts are supplied. A passing mocked UI test is
not evidence that the production login account source is connected.

## Verification of the restored candidate

```sh
flutter test --no-pub test/deposits/average_balance_calendar_test.dart test/deposits/average_balance_cubit_test.dart test/deposits/average_balance_screen_test.dart test/deposits/invoice_service_test.dart test/deposits/financial_certificate_screen_test.dart test/deposits/certificate_submission_ui_test.dart test/deposits/certificate_navigation_test.dart test/deposits/phase_7_notifications_test.dart
# 70 passed before adding two further session-prefill/stale-identity regressions.
flutter test --no-pub test/deposits/invoice_service_test.dart test/deposits/average_balance_screen_test.dart
# 33 passed, including those two new regressions and the original two-date-field composition check.
flutter test --no-pub test/auth/data/remote_auth_repository_test.dart test/core/security/access_token_store_test.dart test/core/router/router_session_test.dart
# 54 passed.
flutter test --no-pub test/core/di/injection_container_test.dart test/flow_exit_contract_test.dart --name 'certificate|login|customer session|average balance'
# 4 passed. Total distinct scoped tests: 130.
flutter analyze --no-pub lib/features/deposits lib/core/di/injection_container.dart lib/core/presentation/mappers/request_error_message_mapper.dart test/deposits/average_balance_calendar_test.dart test/deposits/average_balance_cubit_test.dart test/deposits/average_balance_screen_test.dart test/deposits/invoice_service_test.dart
# No issues found (84.9s); auth/store scoped analysis also reported no issues.
```

No test sent a request to the bank. Existing mock/UI tests are explicitly not
claimed as a successful production account-source integration. The web-specific
credential test was inspected but not executed in a browser in this review.

The final `--pdg --index-only` refresh completed in 47.8s at HEAD above
(43,858 nodes / 72,173 edges). MCP reports the same repository/storage/head,
but its concrete repository/PDG line anchors still reflected an older version
(e.g. the old 56-line repository rather than the current longer implementation).
Thus those graph queries establish leads, not complete fresh coverage of the new
session-data guards. Source inspection plus positive/negative transport tests
verify those guards; a complete graph-backed taint proof is not claimed. The
persisted explain pass returned zero findings for auth/invoice, subject to the
same snapshot and field/callback-flow limitations.

Contract/duplication review removed the duplicate form-validation block from the
UseCase and the unnecessary long boolean override/edit-field structure. Each real
request retains one owner/await/Result switch. No habitual failure/message clears
were added or removed; the original two date clears were restored because they
have concrete UI/eligibility readers. Financial/delivery/content source is back
to the original composition; conditions differ only for authorized calendar
wiring and date validation. `git diff --check` passed. No commit was created.
