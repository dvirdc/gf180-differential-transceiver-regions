# Run254 physical regions

The two-pin 1x2 layout is 346.64 × 325.36 micrometres. The 140 × 67 micrometre analog macro is fixed at (0.56,2.0). The final map retains seven digital placement regions: TX, RX, shared clock/reset infrastructure, BIST/comparison, live counters, snapshot/readback and SPI/configuration.

The source mapping contains 599 flip-flops and 16 native clock gates. Digital placement utilization is 90.6089%. Functional logic is spatially grouped while signal routes and shared power cross the regions. This is one routed circuit; the regions are not separately isolated power domains or separate hard macros.

The selected region map is `physical/regions_228.json`; `physical/regions_254.json` selects the final run and `physical/design_2pin.json` binds its design inputs. The copied final region audit is `verification/two-pin-ci-254/region-audit.json`.

![Annotated physical regions](gds-regions-1x2-annotated-screen.png)

Full post-fill electrical qualification remains outside the current passing local checks; see [verification](VERIFICATION.md).
