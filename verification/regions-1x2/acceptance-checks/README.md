# Run 118 supplemental acceptance checks

This compact archive preserves validation-policy regression and failure guards. It supplements the selected 1x2 candidate's physical evidence; these tests alone do not qualify a layout or attest remote CI.

## Evidence groups

- acceptance/fill-extension-regression-v2.json and its log/script: both pinned frames accepted; five incorrect frame/path/byte cases rejected; the preserved, previously qualified 2x2 candidate passes the current full auditor and packager validation with an exactly unchanged summary.
- acceptance/compact-fill-policy-checks.json and its log/script: selected 118 fill chain accepted, and 13 altered/cross-frame policy cases rejected using in-memory report mutations.
- preflight/: eight generator rejection cases and seven independent geometry-verifier rejection cases. These were check-only/in-memory operations before supplemental GDS execution. All 33 official lattice anchors and 11 material/well exclusions were checked.
- source/: exact auditor, packager, shared validation, separate 1x2 generator/verifier, and both pinned frame files used by these checks.
- release-review.json, release-review.log and review_release.py: independent read-only review of the selected release, all 1,955 evidence-file hashes, all 1,948 archived payload/source byte bindings, all 63 gzip round-trips, and a strict package-validation replay.

The first fill-extension regression diagnostic/script are retained for transparency: a new geometry-proof flag was initially applied to the older 2x2 record that predates the flag. The corrected requirement applies only to the new 1x2 branch; old evidence was not modified. The v2 result is the successful regression.

The selected final GDS SHA is bbf415f3f7f7db7fdf6bee639bf1843229017318ab1a09a1a96f0bf41fc29c2a. The release review measured 63,660,787 bytes and exactly matched all five selected candidate artifacts and immutable implementation/prelaunch bindings. That snapshot predates later supplemental archive copies and final promotion.

## Portable integrity check

~~~sh
python3 verify_archive.py
~~~

This needs only Python's standard library. It checks complete local inventory and every payload hash, the recorded result counts, the archived source hashes, and preflight report bindings. It does not execute EDA tools or modify files. Adding --check-sources also rehashes the original Mac source paths when available.

The index maps every payload to its original absolute path, SHA-256 and bytes, plus the archived hash and bytes. Generated local documentation/review helpers identify this build directory as their origin. The index excludes itself; its hash is reported separately.

## Replay context

The original regression scripts are preserved verbatim. They use the original repository/build paths and create result files; do not run them directly from this archive expecting a self-contained EDA rerun. Repeating the five-frame/full-2x2 and 13-policy suites requires the pinned toolchain, original selected/old candidate evidence and a fresh output location.

The two preflight modes do not write GDS. From the original repository, with the preserved candidate and a nonexistent output path:

~~~sh
python3 tools/run_librelane.py --precheck-python scripts/close_compact_regions_comp.py build/regions_118-candidate build/unused-closure-check --check-only --guard-tests
python3 tools/run_librelane.py --precheck-python scripts/verify_compact_regions_fill_chain.py --guard-tests build/regions_118-candidate
~~~

The independent release reviewer accepts explicit paths and refuses an existing output report:

~~~sh
PYTHONDONTWRITEBYTECODE=1 python3 review_release.py /path/to/repository /path/to/release /path/to/fresh-report.json
~~~

That reviewer needs the original live implementation evidence and current matching validator scripts. The archived package intentionally omits large analog wave.dat files while retaining their exact hashes. Portable archive integrity is distinct from re-executing all physical checks.

## Promotion review

Promote the selected artifact set together with its matching evidence. Update the current 2x2/regions_06 documentation, selected configuration, canonical macro/rebuild instructions and source manifest consistently. Preserve both historical verified releases. Include flow-validation and acceptance-checks payloads before creating the final repository hash manifest, then verify exact promoted-commit remote workflows. No release files, source inputs, repository state or remote settings were changed by this review.
