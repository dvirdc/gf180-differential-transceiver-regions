# Run 118 pre-GRT antenna preservation evidence

This supplemental bundle establishes the selected stage's original-cell preservation and records earlier isolated wrapper guards. It does not qualify the complete candidate, replace final DRC/LVS/STA/prechecks, or establish foundry/shuttle integration.

## Selected run 118

The selected-118/stage44 directory preserves the actual nested diode-insertion and native antenna-check logs, generated functional Tcl, upstream hash, resolved configuration, environment, commands, and input/output states. The log records native antenna counts 8 -> 4 -> 0, four jumpers, and four added diodes. The runtime wrapper reports 3,872 original instances preserved, seven fence links restored, and unchanged row rectangles. The native checker remains in the stage.

The before.odb.gz file is exactly the input ODB named by stage 44's state, from stage 42; after.odb.gz is exactly the stage-44 diode-insertion output. Both use gzip level 9, empty filename and mtime 0; decompression and deterministic recompression are verified.

The independent compare_preservation.py opens those two archived ODBs with pinned OpenROAD Python. Its successful selected-118/independent-semantic-check.json report verifies all 3,872 original names, master names, locations, orientations, statuses, group names and ITerm-to-net names; all 150 row segments and seven region links/bounds match. The only four added instances are native antenna cells, each assigned to its unique containing region. All four additions are in functional_snapshot.

The comparison is semantic equality across separately loaded databases. Same-live-object identity is separately checked during the actual native call by the generated Tcl's cget -this snapshots of original instances, masters, terminals, nets, groups, regions, rows and sites. No numeric object-ID proof is claimed. Native routing geometry is allowed to change through jumpers; this comparison does not assert wire-shape equality.

The first local independent comparison retained a 151-row assertion from the earlier isolated example and failed that assertion. The selected input actually has 150 row segments. The initial script/log are retained as compare_preservation.initial.py and selected-118/semantic-check-initial.log. The corrected checker still requires exact before/after row equality and binds the actual 150-row count. It exited successfully.

## Earlier isolated tests on run 112

The isolated-112/guard-tests directory contains the original validation summary, test sources/logs, exact wrapper, generated valid-call Tcl, and upstream/scope guards. These exercise forced native failure with full restoration, rejection of an original moved after simulated native unfreezing, unchanged nested native checker, unchanged native arguments/post-call path, and rejection of modified upstream Tcl. The initial mutation test was stopped by OpenDB's FIRM placement protection; the refined test verifies the wrapper's own rejection after a simulated unfreeze.

The isolated-112/replay directory contains the earlier successful native replay summary, input hash receipts and independent semantic report/log. That case preserved 3,866 originals and 151 row segments and added three diodes. It is distinct from the selected 118 runtime. The earlier 112 ODB snapshots are intentionally not copied; replaying those historical tests requires their original worktree paths. Historical summaries may reference omitted diagnostic paths. The selected 118 semantic comparison is self-contained with its two archived ODB snapshots.

The copied flow source SHA is b6b68bf87aa29b0771de1029a4ed39e905d1d0b32eb2479b801b796c9bcf8560, identical to the isolated guard-tested source. The selected generated Tcl begins with the exact guard-tested wrapper. The pinned upstream antenna Tcl SHA is ac89a9dafd46e5f8803d2ca9937a85f2ec8d19e6aa3617261413ae52f46663b1.

## Verification and replay

From this directory:

~~~sh
python3 verify_bundle.py
openroad -exit -python compare_preservation.py
~~~

Use OpenROAD commit dcf36133a369abc8f3c5e5738cd4d82e4903c0e0 with Python support for ODB replay. The comparison writes temporary decompressed ODBs inside selected-118, removes them afterward, and regenerates its semantic report. It does not invoke placement, antenna repair, routing, or modify active design inputs. Running verify_bundle.py --check-sources also rehashes original host paths when the original Mac workspace is available.

The provenance-index.json file maps every payload file to its original absolute path, original SHA-256 and byte count, archive SHA-256 and byte count, and compression. Generated reports/helper files identify this new build directory as their origin and record derivation. The index excludes itself to avoid a recursive hash; its SHA-256 is reported separately. Absolute /work, /pdk, and /nix paths in archived original evidence remain unchanged.
