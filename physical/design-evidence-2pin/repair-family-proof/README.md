# Pinned GF180 repair-cell semantics

The catalogue is generated from the exact nominal, slow and fast GF180 standard-cell Liberty files. It permits only combinational drive-strength changes with matching pin, power, Boolean, three-state and arc semantics at every corresponding corner. Sequential and integrated clock-gate masters are exact-only. Positive-buffer recognition excludes tristate cells.

Reproduce with:

    python3 physical/design-evidence-2pin/repair-family-proof/build_catalogue.py --liberty-dir ../toolchain/pdk/gf180mcuD/libs.ref/gf180mcu_fd_sc_mcu7t5v0/lib --out build/repair-family-reproduction

The JSON records the original host paths and portable /pdk runtime paths with exact library hashes; relocated output may differ only in original host-path provenance. The Tcl and all semantic family signatures must match. The source was independently produced and reviewed before the frozen202 repair prototype.
