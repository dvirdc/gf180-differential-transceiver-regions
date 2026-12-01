# Run254 two-pin verification scope

The candidate is 1x2 with two analog pins. Final GDS SHA-256:
`592f8a3d1953992bdbf4e2e4e6728a73a7c93fd01c544cb4251d886d73b3b546`.

Local checks passed: final filled-GDS transistor/resistor LVS; all 12 official GF26e prechecks with no skips; complete body-tap coverage; seven physical regions; nine routed timing corners and clock/reset audits. Worst hold slack is +0.033920867 ns and worst setup slack +487.465015 ns. Timing extraction precedes the 36 additive Dummy COMP squares (900 square micrometres).

The current digital inventory is 100 RTL/host cases, 85 actual mapped cases, 85 routed functional cases and 85 routed nominal-specify cases. Nominal-specify simulation is not SDF signoff. The custom analog macro is outside digital timing characterization and has separate analog benches.

A separate post-fill model sensitivity experiment passed 60 two-peer and 60 local-self-echo cases, totaling 9,000 checked bit decisions at 100 kbit/s, with an extra 3.57 pF on each of 77 non-supply PHY PEX nodes. This is diagnostic load sensitivity, not an extracted dummy-fill model. The pinned tools do not model Dummy COMP electrically; full post-fill qualification remains unresolved. Original and diagnostic reports are explicitly separated.

This branch is authorized for exact-commit GDS/precheck, Docs and RTL Actions. Check the Actions tab for their actual status. Passing those workflows does not close the missing post-fill model or certify silicon behavior. Main is not promoted by this branch.

`verification/two-pin-ci-254/` contains original local result summaries, the final LVS/precheck evidence, current digital logs and post-fill diagnostic summaries. These retain their original source-path/hash identities. The immutable local bundle contains the full raw audit archive; no claim is made that every referenced local build path is included in this CI snapshot. Older verification directories describe earlier candidates only.
