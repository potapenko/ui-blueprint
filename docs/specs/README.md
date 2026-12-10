# Specification registry
- Node type: root; contract: `UIB.ROUTING@1`; registry revision: 97 (large runtime capacity and result-only measurement).
- Authority: Active; stability: Evolving; accepted local implementation: `a0265843634fce8bc6a942fc1f276391a51c54c6`, [I02 matrix/versions/recipe](../development/distribution.md), [Native Q01 acceptance52930eb](../plans/ui-blueprint/receipts/Q01-integrated-acceptance.md#current-native-final-reconciliation--bounded-acceptance-2026-10-10); released implementation: none.
- Read when: selecting product/development contracts or recovering uncertain routes; skip when a fully read, current selected closure already governs the task.
- Requires: select only the route below; branch summaries do not replace leaves.
## Authority and precedence
`UIB.ROUTING.AUTHORITY`: user confirmation on 2026-10-06 made [UIB.TZ@1.4](../ui-blueprint-spec.md) and
[UIB.DRAWING@1.1](../engineering-blueprint-guide.md) Active / Evolving on that date.
Current DRAWING@1.2 follows the explicit 2026-10-10 HBP-HUMAN-001 evolution below. General specification governs product boundaries; drawing guide governs export
within them. Neither overrides global safety. Active does not mean implemented,
accepted or released. D01–D07, preliminary names and future phases retain their scope.
`UIB.ROUTING.FIDELITY`: C00 leaves are faithful restatements of those sources,
with stable clause IDs and semantic revision 1, not new product decisions.
If a difference is found, the original Active norm prevails; repair transcription
without inventing a product choice. [Inverse source map](reference/source-map.md)
connects every source section to its routed owner. Source links are provenance,
not a requirement to reread both full originals for each task. Read selected
leaves completely and follow explicit `Requires`; follow additional task routes
only when their trigger applies. Catalog/reference links do not authorize work
in another project or import all upstream contracts.
`UIB.ROUTING.SCOPE`: [PLAN.UIB@1](../plans/ui-blueprint-development.md) was
approved and launched; exact approval and original commit are preserved in the
[task registry](../plans/ui-blueprint/task-registry.md). Root is coordination-only;
finite workers implement/review within packets. Approval covers P0–P7, not F1–F4,
mobile implementations or unrelated products. Plan status is not runtime evidence.
Historical authority delta `UIB-AUTH-001`: Draft 1.3 / Draft 1.0 → Active 1.4 / 1.1
on user confirmation; no wire schema or released behavior changed. Field-level
`draft` and historical statements remain meaningful. C00 adds routing only.
C01 engineering choices under ROADMAP D01–D07 are registered in [UIB.DECISIONS@1](development/decisions/README.md). `C01-DEC-001` selects development
policy (`DEV.RUST@2`) and initial candidate interfaces/gates; it does not accept
product runtime or alter existing CONTENT@1 requirements. The linked direct user
clarification preserves explicit request-driven collection, without periodic polling.
`D05-RET-002` originally selected [retained memory policy](development/decisions/d05-memory.md)
under D05@2/ROADMAP before K01 storage; that decision left D02/wire unchanged.
Working-memory implementation and live acceptance remain open.
`L01-ANALYSIS-001` registers [D03@2](development/decisions/d03-data.md) and
[ANALYSIS@1](product/analysis.md) under delegated ROADMAP representation authority,
using accepted handoff8fdf608. Local analysis0.2 reuses protected core0.1 data;
registration precedes implementation and does not accept runtime or new arithmetic.
`ANALYSIS-FLOAT-001` records [D07@3](development/decisions/d07-reuse.md)'s verified
need for the same pinned serde_json runtime float_roundtrip feature, preserving
source-number fidelity without new dependencies, tolerance or core wire changes.
`W01-TRANSPORT-001` records [D07@4](development/decisions/d07-reuse.md)'s narrow
numeric-loopback ws codec/log-boundary adoption before Web transport source work.
All source-audit guards apply; runtime float_roundtrip and open D05 gates remain.
`D02-WORKER-001` / `D05-WORK-001` / `D05-PARTITION-001` register reviewed designdb629fc:
[D02@2](development/decisions/d02-boundaries.md), [D05@3](development/decisions/d05-limits.md),
[D05-MEMORY@2](development/decisions/d05-memory.md), [D05-WORK@1](development/decisions/d05-working-memory.md).
Delegated technical registration is not runtime acceptance; D07@4, wire meanings
and all implementation/platform/positive D06 gates remain protected.
`H01-PROCESS-001` registers [D07@5](development/decisions/d07-reuse.md)'s exact libc
OS-binding use at the host boundary from Core's root-accepted source/license request.
Existing locked version/policies remain; registration does not accept unsafe/runtime proof.
`D05-NATIVE-ACQUISITION-001` registers [D05@4](development/decisions/d05-limits.md) and [Native acquisition@1](development/decisions/d05-native-acquisition.md) under [root's ROADMAP/D05 selection](../plans/ui-blueprint/packets/M01-acquisition-registration.md) of45c2667.
Native-only metrics/ceilings/admissions add no pure Rust Swift dependency; common quotas/wire/permissions/F02/D06 and implementation/live gates remain unchanged.
`D05-NATIVE-IMAGE-002`: [Native acquisition@2](development/decisions/d05-native-acquisition.md) reconciles explicit user system-temp/no-image-deletion authority via [M03 packet](../plans/ui-blueprint/packets/M03-popup-capture.md); staging/partial/final images remain, descriptors/helpers retire, incomplete/stale payloads stay unpublished. Non-image cleanup, quotas/privacy/wire/positive gates unchanged.
`G03-NATIVE-AX-001`: [NATIVE@2](product/native.md)/[CLI@7](product/cli.md) adds explicit read-only ordinary-process AXFocusedWindow geometry; observation-scoped identity, no fixture files/CG mapping/capture/action authority; canonical formats and old providers unchanged.
`G09-EXPORT-INPUT-001`: [CLI@8](product/cli.md)/[CLI-EXPORT@1](product/cli-export.md) adds explicit Snapshot or observed ChannelResponse plus caller metadata to document export under delegated P6; existing --brief, compiler versions, numerical/privacy/status contracts and other CLI commands preserved.
`G10-NEIGHBORS-001`: [CLI@9](product/cli.md)/[CLI-NEIGHBORS@1](product/cli-neighbors.md) exposes accepted G02 relation selection with explicit cap/source attribution under P3/P6; no engine/wire or existing-command change.
`A04-CLI-001`: [CLI@10](product/cli.md)/[CLI-ACTIONS@2](product/cli-actions.md) connects Web Focus/Type to explicit canonical Expectation input under P5/P6; legacy SetChecked, geometry, authority/effect/ACK and canonical versions unchanged.
`A05-CLI-001`: [CLI@11](product/cli.md)/[CLI-ACTIONS@3](product/cli-actions.md) adds the compiling Web native-button Activate port with explicit independently held public result identity under P5/P6; existing transport/permissions/canonical versions and other commands preserved.
`G11-COMPONENT-001`: [CLI@12](product/cli.md) extends compact design inspect with reported component members/properties and attributed context under [G11 packet](../plans/ui-blueprint/packets/G02-scope.md#g11-component-parts-through-existing-design-inspect--2026-10-08). Existing JSON1.0.0/graph/identity/neighbor meaning unchanged; registration precedes source acceptance.
`G12-GEOMETRY-DIFF-001`: [CLI@13](product/cli.md)/[CLI-GEOMETRY-DIFF@1](product/cli-geometry-diff.md) adds explicit selected-space rect comparison under [G12](../plans/ui-blueprint/packets/G02-recorded-diff.md#g12-geometry-comparison-in-a-selected-space--2026-10-08), preserving raw JSON1.0.0/core/analysis/arithmetic/cache.
`M05-COMPOSITION-001`: [EXCHANGE@2](product/exchange.md#uibexchangecomposition--explicit-axprobe-design-response)/[D03@3](development/decisions/d03-data.md) registers probe-wrapper/design/exact AX+probe observations and per-nested-channel request/session Supported-or-Partial authorization under [S01-native-proof M05](../plans/ui-blueprint/packets/S01-native-proof.md); homogeneous replies/126goldens/wire preserved.
`G13-GRAPH-DIFF-001`: [CLI@14](product/cli.md)/[CLI-GRAPH-DIFF@1](product/cli-graph-diff.md) registers additive saved structure/relations/components/metadata/focus comparison under [G13](../plans/ui-blueprint/packets/autonomous-tasks-2026-10-08.md#g13--сравнение-структуры-связей-и-фокуса), preserving raw JSON1.0.0, G12, canonical sources and cache.
`E03-EXPORT-COMPARE-001`: [CLI@15](product/cli.md)/[CLI-EXPORT@2](product/cli-export.md) connects saved pairs to engine-attributed six-file compare export under [E03](../plans/ui-blueprint/packets/E03-observed-compare.md); comparison packages0.2, other exports/core/raw diff unchanged.
`M02-N-SESSION-001`: [NATIVE-SESSION@1](product/native-session.md)/[CLI@16](product/cli.md) registers bounded attached Native form refs/private exchange/CLI under the assigned [M02-N packet](../plans/ui-blueprint/packets/M02-native-workflow.md). Existing wire, Web and ordinary AX behavior remain protected; runtime/review acceptance separate.
`V02-PROTECTED-001`: [NATIVE-SESSION@2](product/native-session.md)/[D03@4](development/decisions/d03-data.md) reuses existing FillSecret through a private one-use Native delivery source under [V02](../plans/ui-blueprint/packets/V02-protected-input.md). No core/analysis/wire/legacy change; actual capability and privacy acceptance separate.
`N03-POPUP-001`: [NATIVE-SESSION@3](product/native-session.md)/[NATIVE-POPUP@1](product/native-session-popup.md) registers explicit held popup/parent composition under [N03](../plans/ui-blueprint/packets/N03-native-popup-e2e.md), before source edits. Ordinary forms, PROTECTED same-Surface policy, canonical wire, nonce and consumers stay unchanged; independent acceptance remains separate.
`HBP-HUMAN-001`: user-launched [human blueprint goal](../plans/ui-blueprint/human-blueprints.md) evolves DRAWING@1.2 and EXPORT/DRAWING leaves@2: concise selected prompt, rounded display labels, blue/white outline-only drawings and engine-derived anchored gap/inset dimensions. Exact source facts, identity, privacy, model-free CLI and limits remain protected. Image acceptance requires both continuing critics; registration is not acceptance.
## Select a route
`GPUI-PROBE-001`: direct2026-11-14 approval of the finite GPUI package and
explicit parallel-execution correction register [GPUI-PROBE@1](product/gpui-probe.md).
One opt-in native producer reuses canonical core0.1; consumer B0/runtime proof
remain separate. Existing SwiftUI, Web, Compose, core and release scope are protected.
`SOURCE-RELEASE-001`: direct2026-11-06 user correction selects [RELEASES@2](development/releases.md): MIT, verified source tags, prompt-driven local installation, no binary attachments or Apple release gate. Exact publication confirmation remains.
`RELEASES-001`: explicit2026-11-06 plan approval registers [RELEASES@1](development/releases.md): one numeric product version, CLI version output, changelog and manual GitHub workflow; local preparation only, remote publication separately authorized.
`WEB-BROWSER-SESSION-001`: explicit2026-11-05 repair/execution approval registers [WEB-BROWSER-SESSION@1](product/web-browser-session.md): browser-scoped flat CDP sessions and separate permission wait, preserving Rust collection and old direct-page inputs; installation/live proof required.
`NATIVE-FIRST-USE-001`: verified human Kotlin comparison directive registers [NATIVE-FIRST-USE@1](product/native-first-use.md), optional bounded PID/expected-bundle preparer; unchanged AX/permissions/core, manifest4 adds its file.
`KC-REVIEW-002`: approved Compose outcome repair registers [MAC-DISTRIBUTION@5](development/macos-distribution.md), per-recorded-format validation and verified installed-version rollback; source facts, ownership and existing archive guards preserved.
`KC-COMPOSE-001`: human-approved2026-10-23 Kotlin plan registers [COMPOSE@2](product/compose.md), CLI@21 and AGENT-SKILL@5 for explicit bounded opt-in Desktop/macOS and Android probe → canonical Rust analysis; existing core/Web/native meanings and public release boundary remain.
`GEOMETRY-SHEET-001`: direct user correction2026-10-14 registers [PROMPT-A@3](product/drawing-prompt-a.md#geometry-sheet--direct-user-correction-2026-10-14): library-generated single-sheet AX geometry map and measured relationships, no media tracing or manual prompt substitution; existing density/explicit-detail boundaries remain.
`USE-OBS-DIAGNOSTICS-001`: user-requested safe refusal reasons, root finite packet selects [OBSERVE-DIAGNOSTICS@3](product/cli-observe-diagnostics.md)/CLI@20: opt-in bounded fixed stderr report from validated Host facts; legacy NDJSON/default errors/limits/cleanup/wire preserved, real Director acceptance separate. USE-WEB-RECT2 registers [GEOMETRY@2](product/geometry.md) per-property unknown for equal CSSOM endpoints with incompatible IO bounds; diagnostic@3 code1 becomes A≠C, old pins retain old meaning.
`USE-WEB-BOOTSTRAP-001`: explicit user URL+component outcome and root-selected connection policy register [WEB-FIRST-USE@11](product/web-first-use.md): optional Node24+ caller on an already-authorized loopback CDP browser connection, exact URL/global uniqueness; user 2026-12-10 removes implicit selection visit/depth/ordinal ceilings, source-derived identity and existing Rust Observe/geometry; USE-WEB-EXPORT1 adds opt-in original canonical stdout after cleanup. Core/low-level Web remain Node-free; no launch/app integration or new wire; acceptance separate.
`USE-MAC-COMPARE-001`: user-requested external comparison, root USE-MAC-COMPARE2 selects [CLI-COMPARE@2](product/cli-compare.md)/CLI@19: declared pairs, reported mapped-child order, independent scalar measurements and safe diagnostics; old diff/identity/cache/actions/wire preserved, consumer acceptance separate.
`CA8-STATIC-TEXT-001`: root's explicit CA8 Evolve packet after CA6/CA7 registers [NATIVE@5](product/native.md)/[static-text@1](product/native-static-text.md): explicit visible_text from safely admitted AXStaticText string AXValue only; old fields, raw Value/Title privacy, quotas and wire unchanged; implementation/live/independent acceptance separate.
`CA5-NATIVE-VISIBLE-001`: root selected and actual [source feasibility](../plans/ui-blueprint/receipts/corpus-native-visible-children.md) supports [NATIVE@4 AX-VISIBLE](product/native.md#uibnativeax-visible--explicit-source-visible-collection-children)/[CLI@18](product/cli.md): explicit reported-visible collection children, unchanged ordinary/popup modes and quotas; runtime product/independent acceptance separate.
`CP4-SHEETS-001`: explicit CP4 packet registers [SHEET-PROMPTS@1](product/drawing-sheet-prompts.md), DRAWING-PACKAGE@3/CLI-EXPORT@3: single-view detail plans add independently usable prompts and export0.4 ownership manifest; old inputs/base files and exact machine truth preserved, visual acceptance separate.
`USE-AUTO-DETAIL1`: direct user approval2026-10-13 of plan02219e9 registers [SHEET-PROMPTS@2 AUTO-TAIL](product/drawing-sheet-prompts.md#uibsheet-promptsauto-tail--use-auto-detail1). A narrowly qualified unknown-only final automatic chunk stays in full G01/scene without its own D sheet. Explicit details, density, exact source/dimensions, required owners and useful RegisterD03 stay; fields/package0.4 unchanged. [Approval and verification](../plans/ui-blueprint/receipts/consumer-auto-detail1.md#implementation-after-direct-user-approval) distinguish registration from acceptance.
`CA3-NATIVE-POPOVER-001`: root shipping authorization after [CA2](../plans/ui-blueprint/receipts/corpus-native-acquisition-gap.md) registers [NATIVE@3 AX-POPOVER](product/native.md#uibnativeax-popover--explicitly-selected-focused-popup)/[CLI@17](product/cli.md): opt-in focused popup within held-window authority, bounded charged parent binding/revalidation; default/wire/quotas unchanged, implementation/live/review acceptance separate.
`RELATIONS-001`: explicit user execution approval2026-10-11 registers [DESIGN-ANALYSIS@1](product/design-analysis.md): optional bound composition/check/pattern inputs and export0.3 for opted-in packages. Old no-request behavior, core0.1/analysis0.2, source fidelity and model-free CLI remain protected; acceptance pending.
`N05-NATIVE-FIDELITY-002`: [Native request-only@2](development/decisions/d06-native-request.md) registers root-selected Q01 reconciliation under ROADMAP D06: keep logical controls/all available source data, require same-call proof for anonymous topology variation, preserve numerical/sample/field/privacy limits and old failures. Prospective diagnostic quality plus separately attributed unchanged shipping numeric evidence; no collector policy or product-source change. Registration itself was not acceptance; current bounded acceptance is recorded above.
`W06-FIDELITY-001`: [WEB-DOCUMENTS@1](product/web-documents.md) registers raw AX focusability and explicit bounded whole-document selection under [W06](../plans/ui-blueprint/packets/W06-web-fidelity.md), preserving core0.1/analysis0.2/ordinary Web scopes/D06; registration is not runtime acceptance.
`Q02-NATIVE-REQUEST-001`: [D06@2](development/decisions/d06-performance.md)/[Native request-only@1](development/decisions/d06-native-request.md) registers honest76-node input and fresh direct baseline under explicit user benchmark authorization, same100/200/300/750ms gates and unchanged historical75 records; acquisition@3.PROOF reference reconciled, no candidate pass.
`L01-INSPECT-001` / `L01-OBSERVE-001` / `L01-DIFF-001/002`: [CLI@6](product/cli.md) preserves inspect/observe and reconciles [recorded diff@2](product/cli-diff.md) under [selected L01 packet](../plans/ui-blueprint/packets/L01-recorded-diff.md); distinct environments stay attributed, CACHE/Delta/core0.1/analysis0.2 and live gates unchanged.
`L01-ACTIONS-001`: [CLI-ACTIONS@1](product/cli-actions.md)/CLI@6 registers first single-step Prepare/Execute syntax, exact trusted target authority, canonical compact/JSON outcome and truthful exits under [selected packet](../plans/ui-blueprint/packets/L01-actions-contract.md). Registration precedes implementation; core0.1/analysis0.2/connection1.0.0 and existing commands unchanged, private producer metadata and CLI runtime acceptance pending.
`L01-GEOMETRY-INPUT-001`: [ANALYSIS@2](product/analysis.md) adds direct observed ChannelResponse input to local measure/check under root's selected read-only geometry goal. Original Snapshot/evidence, TYPES/VALIDATION@1, core0.1/analysis0.2, output/arithmetic and inspect/diff/transport unchanged; source/runtime acceptance separate.
| Task | Entry | Authority / selection |
| --- | --- | --- |
| Local SwiftUI TV capture in isolated Simulators | [TVOS-RUNTIME@1](product/tvos-runtime-probe.md) | Direct user27Nov; local capture qualification and reusable app |
| Mounted SwiftUI font resolution | [FONT-RESOLUTION@1](product/swiftui-font-resolution.md) | TV tool capture; explicit Debug environment probe |
| Explicit UIKit popup hierarchy | [UIKIT-RUNTIME@4](product/uikit-runtime-probe.md) | User26Nov general UIKit capture and release instruction |
| Local SwiftUI Phone capture in Simulator | [SWIFTUI-SIMULATOR@2](product/swiftui-simulator-probe.md) | User26Nov diagnostic integration; local first Search/More qualification |
| In-process fresh SwiftUI queries and CLI preparation | [SWIFTUI-RUNTIME@9](product/swiftui-runtime-probe.md) | PLAN.UIB.SWIFTUI-GEOMETRY@3; user-authorized experimental release before full native/matrix acceptance |
| C04 source-selected parent/popover candidate | [SWIFTUI-CAPTURE-PAIR@1](product/swiftui-capture-pair.md) | Approved offline implementation; donor unchanged, no capture/admission |
| External SwiftUI debug-layout candidate | [SWIFTUI-DEBUG-CAPTURE@14](product/swiftui-debug-capture.md) | Product admission withdrawn after real Settings failure; retained owner recovery |
| Independent lossless native PNG | [NATIVE-CAPTURE@3](product/native-capture.md) | Explicit exact process/window capture; donor code unchanged |
| Explicit GPUI runtime geometry | [GPUI-PROBE@4](product/gpui-probe.md) | Registered window root, dynamic marked occurrences and explicit subtree; no client implementation |
| Explicit real-app SwiftUI geometry | [SWIFTUI-PROBE@4](product/swiftui-probe.md) | Debug producer, mounted subtree and explicit subset, real app proof required |
| Ordinary SwiftUI Search with localhost | [NORMAL-SEARCH@1](product/swiftui-normal-search.md) | Real API/media, normal workspace geometry and same-session resize; no artificial error scenario |
| Useful window-root geometry and coverage | [WINDOW-PROBE@1](product/window-probe.md) | Direct 2026-11-14 completion command; mounted marked descendants and explicit surface gaps |
| Product behavior/schema/engine/plugin/CLI/export | [Product tree](product/README.md) | Current norms; select the smallest applicable leaf closure |
| R01 browser / R02 native / R03 core research | [Exact research routes](reference/research-routes.md) | Pinned source-reading scopes; no design decision D01–D07 by C00 |
| Fixtures, GOLDEN01, pilots, integration or performance | [Acceptance tree](acceptance/README.md) | Positive/negative evidence requirements, not claimed results |
| Source borrowing or provenance | [Reference tree](reference/README.md) | Select mechanism; historical catalog is not a fresh code/license audit |
| Rust source | [RUST.md](../../RUST.md) plus selected product leaf | Local engineering rules, no product authority by themselves |
| Toolchain, Cargo, dependencies, targets/features/checks | [DEV.RUST@5](development/rust.md) | Workspace feature matrix and optional SwiftUI/GPUI source checks; runtime acceptance separate |
| Agent skill and prompt installation | [AGENT-SKILL@9](development/agent-skill.md) | Root-first geometry, complete installed platform recipes, drawing and cold-use checks |
| D01–D07 decisions, T01/S01 implementation handoff | [Decision route](development/decisions/README.md) | Active / Evolving; delegated ROADMAP choices and explicit unresolved proof obligations |
| New product contract | [Feature template](templates/feature-spec.md) | Register authority/revision/dependencies before implementation; template grants none |
## Routing invariants
`UIB.ROUTING.NODES`: every new node is at most 100 physical lines. Stable clause IDs identify meaning; source line ranges aid fidelity checks and do not replace IDs. Original imported documents remain unchanged. Leaf `CONTENT` clauses retain normative distinctions and source-local examples; example numbers are not defaults.
Explicit `Requires` links name semantic dependencies; navigation/provenance links are not automatic preload. Local acceptance above does not promote every routed contract or establish a release; historical/future evidence retains its original status.
`UIB.ROUTING.PROVENANCE`: repository instruction/development separation is adapted from ai-friendly-search-engine; routing/revision and authority-vs-release structure also draws on swiftui-semantic-audit. These references import no product dependencies. [Repository instructions](../../AGENTS.md) retain local routing only.
