# GF26e separated-layout status — 2026-11-27

The selected `regions_06` implementation uses the official **2×2 frame, 711.2 × 325.36 µm**. It physically separates six digital functions plus shared clock/reset support alongside the unchanged 125 × 65 µm analog PHY. The verified 1×2 candidate remains intact at commit `76001b199c746e8c4f0f24ee2d5f42cadb3d7ae6`.

Local final-GDS LVS and all 12 unchanged official prechecks pass. All nine extracted timing/clock corners and the RTL, mapped and routed digital regressions pass. Final GDS SHA-256: `b7424df0f43129673d7b9ebcc0f8c98a385a4f5eae81935188ef7f78f128d64c`. Digital placement utilization is approximately 45.73%; see [verification](docs/VERIFICATION.md), [physical regions](docs/REGIONS.md) and [reproduction](tools/README.md).

The full 32-bit public interface, byte transceiver, independent checker, five patterns and coherent snapshots are unchanged. GitHub Actions results belong to each tested exact commit. Full post-fill electrical extraction, shuttle integration, carrier/board and silicon qualification remain separate. No slot reservation, purchase or submission is included.
