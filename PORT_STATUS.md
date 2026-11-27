# GF26e compact regional-layout status — 2026-11-27

The locally qualified `regions_118` implementation uses the official **1×2 frame, 346.64 × 325.36 µm**. It retains all seven functional placement regions from the verified 2×2 version, with smaller margins and channels. The 125 × 65 µm PHY is unchanged internally and placed at (7.36, 4.0) µm. TX sits above the PHY and RX to its right, with clock/reset support above RX and BIST at the lower right. Counters span the middle; snapshot/readback and SPI occupy the upper left and upper right.

Local checks pass for this exact filled GDS: full transistor/resistor LVS, all 12 official prechecks, 44 cases in each routed test mode, and nine-corner timing and clock audits. Extracted timing precedes additive dummy-COMP fill. Final GDS SHA-256: `bbf415f3f7f7db7fdf6bee639bf1843229017318ab1a09a1a96f0bf41fc29c2a`. Digital placement utilization is **89.2498%**; see [verification](docs/VERIFICATION.md), [physical regions](docs/REGIONS.md) and [reproduction](tools/README.md).

The full 32-bit public interface, byte transceiver, independent checker, five patterns and coherent snapshots are unchanged. The intended delivery branch is `compact-1x2` in the existing private repository; `main` preserves the verified 2×2 regional release at `b4f509e01dfdaf51cde4035a5c5deff18dfeacff`. The original flat 1×2 candidate at `76001b199c746e8c4f0f24ee2d5f42cadb3d7ae6` is also preserved. GitHub Actions verification remains pending for the delivered exact commit.

Full post-fill electrical extraction, shuttle integration, carrier/board and silicon qualification remain separate. No slot reservation, purchase or submission is included.
