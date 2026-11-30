# GPUI request admitted between paint and retirement

Owner: chat `01a22c30-4d3e-7d42-bf31-7ba3814917ef`, 2026-11-30.
Consumer: Phone Paywall `01a22927-7c9f-73f3-ba0a-196f62cad3f6`.
Authority: five-point plan approved by source chat `01a1e565-14f6-7be0-aa02-cd648a1b0423`
in its explicit continuation. Own fixtures only; no consumer source or window edits.

Basis: AGENTS → implementation/product-truth/QA governance → specs registry →
GPUI-PROBE@3 (ROOT/COLLECT/IDENTITY/LIMITS/ACCEPT), WINDOW-PROBE@1,
BOUNDARIES/MODEL/IDENTITY/PRIVACY@1, GEOMETRY/EXCHANGE@2, CLI@22;
RUST.md and DEV.RUST@5 with their development dependencies. Mode: Restore.
No semantic specification change, public API, wire, anchor, freshness or limit change.

Reported observation: catalog660c6786 (binary SHA256
31b1da4ed74c0f803c6e21bc8b9993d1d3845805da0100cd3b5a6e4aadfd27ab)
saved IncompleteScope. Its binary contains the helper's cfg-gated enabled::Markers
functions, excluding disabled helper blueprint/debug_assertions as the explanation.
The SDK source frame logic matches vendored a91a4e9. No direct root cause attribution
to that catalog is established by the following separate reproduction.

Own reproduction: defer a request from render, so it is admitted after paint but
before the Root decorator's retirement effect. Old seal consumes the new request
with zero samples and returns IncompleteScope. An ordinary delayed request with
priority1 deferred Sheet succeeds, both with registry GPUI and the consumer's
bottom-sheet-final-source vendored framework. Deferred Sheet alone is not the cause.

Correction: record the admission frame; only a newer collected frame may consume
the request. Existing complete-scope validation still runs unchanged. Regression
test fails with IncompleteScope when the guard is removed, passes with it.

Verification: all10 package tests, all-target Clippy -D warnings, fmt, diff check.
Native deferred_sheet runs without manual draw or UI input: after-paint request,
ordinary root and explicit surface component all succeed. Exact logical geometry:
root/content(0,0,390,797), surface(20,100,300,200), leaf(20,100,80,30).
Root4 nodes; component2 nodes, explicitly narrower. Same three runs and geometry
pass with the supplied b2c31ef0 snapshot's vendored framework dependencies.

Evidence owner retains captures in
/Volumes/Develop-2TB/Develop/tmp/uib-gpui-incomplete-ey2817me;
internal runtime /tmp/uib-gpui-incomplete-gpzudylt. Processes exited.
Build scratch remains while review/consumer verification is pending.

Non-author review: source chat01a1e565 completed review of c0f6986c with no
blocking lifecycle findings and handed the revision to the builds/release owner.
The reviewer inspected ordering, preserved checks and the10-test protocol; it
did not claim an independently rerun full test suite.

Pending: consumer qualification on b2c31ef0. Consumer must update its vendored SDK, preserve anchors and capture
schedule, then report full result/coverage. A newer CLI alone cannot update SDK.
Release chat owns publication after the accepted SDK review. Consumer acceptance
of the original catalog failure remains separate and pending.
