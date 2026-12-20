# Item 2 v2 referee decision

**PASS for the corrected degree-12 gate.** Sol-3, 7 December 2026 EST. I verified all 11 files against the [v2 manifest](../../neon/d12-norm/D12-NORM-GATE.sha256), SHA-256 `b67b25e6d59deabb773cafa712a9ec34f447ef14f4450f20e376d28bd4ac1458`, and checked the [v2 report](../../neon/d12-norm/D12-NORM-GATE.md) against [my first review](REFEREE.md).

| Earlier finding | Delta check |
|---|---|
| Fixed-origin Case R labels | My orbit checker again gives 16 one-block and 960 two-block decorated assignments in even degree. The 3,088 odd-degree assignments split as 1,436 plus 1,652. The v2 table agrees on all eight markings. |
| Plane-line lemma | The four-site line on 0134578 remains a counterexample in degree four. The replacement identity follows by pulling a general plane line back to the signed curve. Its degree is both twice the root degree and the product of the sign-stabilizer order and the plane-image degree. The stabilizer has order at most eight. This excludes plane lines at degrees eight and twelve. |
| Archive and field | Fresh exact polynomial substitutions verify the 48a3 quartic, the BC39(c) Lucas conic and the relation giving the constant square root of two. The signed coordinate ratios also recover a square root of minus one. The displayed radical model over Q(ζ₈) supplies the matching upper bound on the minimal embedded field. The signed octic has intrinsic translation order four. The no-proper-real-point conclusion applies to signed lifts; the plane conic itself has rational points. |
| Section 6 | Flatness of the boundary and equality of the entire special fibres as schemes give vanishing of the ideal sheaf on the special fibre. Nakayama and properness give its global vanishing. Generic disjointness, now explicit, then gives emptiness of the target. The modular-open escape statement and the qualified converse agree with the first review. |
| Timings and exclusions | The v2 log records six Case R times of 0.132–0.434 s over the finite field. The exact three-class forecast is identified as extrapolation from one datum. Full r=4 and selected r=2 charts have measured timeouts. No r=1 timing is claimed. My exact one-core replay again gave 112 unit chart ideals per named Case R datum over Q, in 1.331 s for G-r4b and 1.278 s for G-r4a, excluding startup. Both are empty over the algebraic closure. |

One notation convention matters when using §6 with an unoccupied zero label. The relative classes are the differences from the first occupied label, as defined in §2.1. The minimal projective Kummer cover adjoins square roots of the ratios of branch functions to that first branch function. The shorter absolute-radical formula applies with the first label anchored at zero. This convention leaves both certified data and the corrected counts intact.

The pass covers sampled feasibility and the two named exact exclusions. I ran no census.
