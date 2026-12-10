# Web URL and selected-component first use
- Node type: leaf; domain: `uib.web.first-use`; contract: `UIB.WEB-FIRST-USE@11`.
- Authority: Active; Stability: Evolving; accepted/released: none.
- Authority source: explicit URL+component request and USE-WEB-BOOTSTRAP1; USE-WEB-DIRECTOR2 authorizes safe diagnostics. @2 added typed diagnostics; @3 selects the measured component profile under USE-WEB-DIRECTOR2, before code. @4 adds root-selected exact canonical stdout under USE-WEB-EXPORT1. @5 adds only terminal integer nth-of-type under root-approved USE-WEB-ADDRESS2 and supplied whole-list source examples. @6 root-approved USE-WEB-SCOPE2 changes only URL collector.max_nodes16→32 for a supplied24-element whole chooser; source counts are not runtime proof. @7 root-approved USE-WEB-SCOPE3 explicitly grants109 URL collector methods alongside32 nodes; prior@6 failed preflight and was not shipped.
- Read when: shipped Web helper URL/component preparation and external Observe/geometry.
- Do not read when: unchanged exact-ID mode, Native, actions or saved comparison.
- Requires: [Observe diagnostics@3](cli-observe-diagnostics.md), [CLI OBSERVE](cli.md), [BOUNDARIES@1](boundaries.md), [IDENTITY@1](identity.md), [MODEL@1](model.md), [EXCHANGE@2](exchange.md), [PRIVACY@1](privacy.md), [LIFECYCLE@1](lifecycle.md), [PROJECTIONS@1](projections.md), [GEOMETRY@2](geometry.md), [D02@2](../development/decisions/d02-boundaries.md), [D05@4](../development/decisions/d05-limits.md), [D07@5](../development/decisions/d07-reuse.md).
- Conditional requires: [CLI-EXPORT@3 INPUT/BOUNDS](cli-export.md) and its drawing closure when consuming machine output for export.
- Current connection override: [WEB-BROWSER-SESSION@1](web-browser-session.md) for URL-mode browser sessions and permission waits; legacy exact-ID and collection limits remain.
- @8 selection delta: on 2026-12-10 the user requested removal of built-in limits after the verified 0.16.1 large-document refusal. Remove default visit, depth and sibling ordinal ceilings on both URL selection passes. Retain explicit caller budgets, global ambiguity, identity, privacy, deadlines and original Rust output in this first revision.
## UIB.WEB-FIRST-USE.INPUT
Shipped Node24+ web-geometry.cjs adds this mode; the existing full exact-ID invocation
remains compatible. No Rust CLI command, wire/schema, dependency or collector change.
`node web-geometry.cjs --connection WS --url URL --component SELECTOR [--json]`
Node24+ is required ONLY for this optional shipped caller; core and low-level guarded
Web CLI/worker stay Node-free. No package/runtime installation or browser setup.
CLI/worker default to sibling uiblueprint/session-worker in the verified bundle;
existing --cli/--worker may explicitly override both with matching absolute binaries.
No manual connection/request JSON or runtime target/frame/loader/backend IDs.
Help/-h alone is offline; missing connection reports connection_required plus a fixed
prerequisite hint before file/network activity. Unknown/duplicate/mixed-mode flags refuse.

WS is an already-authorized numeric-loopback ws browser DevTools endpoint with explicit
port and `/devtools/browser/ID` path, no credentials/query/fragment. It grants metadata
access to that caller-selected browser, not authority from the page URL. No guessed
port/default browser, registry, process/profile scan, launch, navigation or reconfiguration.
Unavailable connection is an explicit prerequisite failure, never an app-integration request.
URL is a caller-authorized existing http(s) page URL, at most4096 UTF-8 bytes, without
credentials/control characters or known credential query keys. Compare WHATWG URL.href
serializations exactly, INCLUDING query and fragment (SPA route); no substring/title/
query-order match. Scheme/host casing/default ports follow that standard serialization.
Only page targets qualify; zero exact matches→target_unresolved, multiple→ambiguous_target.

SELECTOR is explicit data, at most512 UTF-8 bytes: one compound CSS selector consisting
of optional type or *, followed by #id, .class and/or [attribute] / [attribute="value"]
terms, optionally ONE terminal :nth-of-type(N), canonical positive decimal integer exactly representable as a JavaScript safe integer. No leading zero/sign/space, An+B, keywords, repeated/nonterminal suffix, other pseudo classes/elements, escapes, combinators, selector lists, :has, script or guessed labels.
Simple ASCII CSS identifiers; quoted Unicode attribute values and literal colons remain data. Base compound must be nonempty. N counts same expanded element name (namespace URI/local name) siblings within its own parent, never globally or only among compound matches; text/comments do not count.
Unsupported syntax refuses explicitly; never silently broaden or choose the first match.
Scope is the selected page's ROOT DOCUMENT light DOM only. Do not enter frame/shadow/
template content; a selected iframe/frame/template/slot or authored open/closed shadow host is unsupported.
CDP shadowRoots boundary metadata is checked too; user-agent internals of ordinary controls are not traversed and do not exclude their public host.
No app DOM IDs or other source-app changes are required.
## UIB.WEB-FIRST-USE.BINDING
Enumerate bounded Target.getTargets metadata on the authorized browser connection.
Read the uniquely selected target's actual ID/URL; form its page endpoint on that SAME
loopback DevTools origin and verify Target.getTargetInfo again on the actual page socket.
Obtain actual root frame/loader and document backend IDs via Page.getFrameTree and
DOM.getDocument(depth0,piercefalse). No source key is manufactured from URL/selector.
Caller session/generation nonces remain observation-scoped bookkeeping only.
Use a named isolated read-only world and an owned object group. Traverse light DOM iteratively under
the selection deadline and any explicit visit budget; native Element.matches receives only the compound part as JSON data. The parsed ordinal is checked with per-parent namespace/local-name counts during that SAME walk, with no previousSibling/whole-parent scan, fullgraph query or native nth matching. Exactly one match must be proved after the
complete bounded traversal; one found before exhaustion is NOT unique. No full DOM dump,
querySelectorAll-then-truncate or browser-side geometry calculation.
Retain original document/root/parent objects and obtain its real backend ID. Recheck
page URL, target, frame/loader/document and root membership before handing off. Reuse
existing RootSeed/WebSelection, canonical connection/request and actual Rust Observe.
After Observe, before helper stdout/Inspect/Measure, revalidate exact URL/page uniqueness,
frame/loader/document, original connected root/parent and unique selector matching that
SAME root. Navigation/remount/reparent/changed selection refuses, never reacquires a node
or repairs an old ref. Sibling insert/remove/reorder that changes the original node’s ordinal must refuse, including when another node now matches. Identity checks do not assert atomicity or unchanged UI values.
Release owned remote handles/connections; never close the page/browser/application.
Only canonical Rust output supplies source facts, geometry, units, evidence and coverage.
No action rights, freshness beyond actual observations, full-page visibility or padding
is inferred. Partial/unknown/refusal meanings remain unchanged.
## UIB.WEB-FIRST-USE.BOUNDS
URL-mode bootstrap uses the browser-session deadlines and 64KiB per reply/256KiB cumulative ingress. @11 removes the duplicate 32-call, 128-target and 16-event admission rules under the user capacity instruction. Each event still consumes bytes before parsing and cannot satisfy a pending reply. A second exact page remains ambiguous. Check byte bounds before JSON parse. Native WebSocket/
browser allocations are opaque tooling/SDK costs, not a Rust allocator or browser RSS cap.
Each global uniqueness walk runs to completion, a proved refusal, its 1000ms deadline, or an explicitly supplied --max-visited-nodes budget (positive decimal safe integer). There is no default visit or depth ceiling. Ordinal bookkeeping has at most one type-counter increment per visited Element; parent, namespace and type-counter entries are each bounded by visited count; all nodes, including text/comments, still consume traversal quota. Multiple parents can produce ambiguity; an early match never bypasses exhaustion. Qualify large, deep and late-duplicate documents for IDs and classes, caller-limited visits and remounts after Observe.
@9 follows the same 2026-12-10 instruction after the 0.17.0 panel collection refusal. Before dispatch, count light-DOM nodes, Elements and maximum relative depth under the original held root. Transmit counts only, without names, values, styles or authored script. Refuse on identity loss, deadline, invalid counts or unrepresentable wire arithmetic.
For URL mode use those counts for visits, selected nodes and depth (minimum representable depth 1), and 3×Elements+14 methods including the mapped-viewport recheck and owned group release. Pass the remaining operation time to Observe. Use the negotiated host request-byte grant for the single canonical channel and preserve the independent CDP message budget. @10 applies [D05-WORK@2](../development/decisions/d05-working-memory.md) to the reproduced encode-stage refusal. Rooted reads may reference the existing held node container once per command; index order, original object identity, parent membership and declared relationship semantics must be identical. Calibrated sizes are budgets for that request; a mutation or resource error may still refuse. Preserve both identity passes, fields, provenance, exact bytes and cleanup. Legacy exact-ID inputs retain their previous values. Test an owned whole panel with more than32 Elements and 8 levels, the smaller node budget when explicitly supplied, a real late duplicate and post-Observe remount.
Every owned remote group/socket, child and temporary file has bounded cleanup; failed
cleanup exits1, never success. No idle polling or collection while awaiting commands.
## UIB.WEB-FIRST-USE.FAILURE
Help0; invalid/missing/unsupported arguments or quota2; missing/ambiguous target/root,
stale binding, unsupported source boundary or deadline4; IO/cleanup1. Existing Rust
exits retain their meaning; partial Observe4 can contain useful sourced dimensions.
Preparation/revalidation failures publish no helper result. URL mode requests --diagnostics-json with4096bytes and strictly validates the linked version/field/enum/count schema plus exit agreement; legacy mode stays compatible.
Render only validated enum/count facts on stderr, including partial observations; null Host detail stays unavailable. Invalid/missing reports fail safely without raw text or silent old-CLI fallback.
A limit/timeout category does not identify a particular budget or deeper cause; configured limits are context, not failure proof. No raw URI/selector/source/exception is emitted.
Metadata and temporary connection/request/observation files stay private task-temporary; no persistent config.
New explicit requests require current authority; no automatic retry or source stabilization.
## UIB.WEB-FIRST-USE.OUTPUT
URL mode --json is a unique valueless opt-in flag; default human Inspect/Measure and legacy mode stay unchanged.
Emit only the original canonical observed ChannelResponse bytes from Rust Observe, without reserialization, wrapping, added newline or human output. IDs/values/units/availability/privacy remain exact; no new schema, save-file API, cache or geometry adapter.
Publish only after observed-response/root admission, confirmed worker cleanup, final identity revalidation, remote close, child reaping and private temporary-file cleanup. Failed Observe, stale identity or cleanup failure emits no JSON. Useful observed exit4 retains its original bytes and exit4; empty refusal4 is not saved-data success.
Diagnostics stay validated safe stderr. Machine output skips Inspect/Measure. One stdout write has a5s bound; physical write failure/timeout is IO1 with a fixed diagnostic, may leave partial physical bytes and is never retried.
Shell redirection chooses a private caller-owned destination; use the unchanged response directly with CLI-EXPORT.INPUT/BOUNDS and explicit reviewed metadata. No state/environment/approval/reference is inferred.
## UIB.WEB-FIRST-USE.PROOF
Offline help/bad inputs cause no connection or temp IO; duplicate/missing pages and
components, selector eligibility, bounds/deadlines, stale loader/document/remount/parent,
credential/private diagnostics and release failure have focused proof. Owned F01 actual
URL+component→installed helper→canonical Rust Observe/Inspect/Measure checks independently
authored geometry, unchanged state, truthful coverage and owned cleanup. Consumer's real
Director retry remains independent acceptance. Machine proof adds exact-byte F01→validator/export and no-publication failure cases. @5 proof covers integer/quote/byte boundaries, namespaces and sibling types, multiple-parent ambiguity, exhaustion after a match, and ordinal mutation/remount/reparent refusal; one own F01 list→Observe/validator/measure/export, source-owner live acceptance separate. @7 proof: fixed inputs differ only URL nodes16→32/methods100→109; whole owned24-element chooser including STYLE→original Observe/validator/measure/export, boundary32/33, unchanged fixed legacy/≤16 behavior. Other bound failures remain dependencies, not permission to increase limits. No ImageGen, Native or source-app operation.
