# Sol-S blind referee report on Orb 13 and Orb 15

**Verdict — PASS WITH CORRECTIONS.** Each marking has exactly one final disposition for each of the 19,840 scheduled representative slots. The raw records give 19,745 closures for Orb 13, 19,743 for Orb 15 and 19,743 closed on both. Both phase 2 restarts preserve this census. Two qualifications affect the ledger. The group transports the tested fibres and boxes, while the numerical height cutoff depends on the chosen pencil coordinates. The published 40.7481 CPU-h reproduces the coordinator summaries, which omit identifiable work from earlier invocations.

**First inference I could not reproduce.** If “representing 6,464 pencils × 128” in §1 means that the literal height-ten slice is intrinsic to every member of an orbit, there is a counterexample even on one representative. A stabilizer of pencil 52 sends a point with fibre coordinate 10/7 to one with coordinate −17/7 in the very same exported basis. If §1 means the 155 representatives and their transported search regions, that reading passes. The first material numerical claim I could not reproduce as stated is “exact measured OS CPU” for the whole job.

**Exact sentence I would allow in the ledger**

> On the 155 rational degree-ten pencil representatives at the 128 values in U₁₀, the capped sieve found no non-Bremner proper magic square with seven, eight or nine positive-square entries, including signed grids, in the executed regions of the 19,745 closed Orb 13 slots and 19,743 closed Orb 15 slots (19,743 closed on both), and this finding extends to the images of those regions under the common group of order 64.

Here the recorded regions include the certified empty or improper cases, the rank-zero torsion points, the executed genus-zero parameter range (height at most 500 and infinity), and the recorded positive-rank coefficient boxes with torsion translates. The ledger sentence makes a finite search claim. Global existence remains open.

## 1. Independent pencil and slot census

All 25 entries in the freeze's SHA256SUMS verified. RESULT.md has SHA-256 `9caefe8194ef1a9c38f44e4819cf09458f5d118b6f5d270a08f63cacba0c6636`. The pencil export, a separate input, has SHA-256 `ba60f188b073253d82db46935029ec721b9f59dce4b01715bdc77e51f244d10e`. The check below uses the published NS lattice presentation and rationality condition. It neither takes the list of classes from the export nor uses the production scheduler or audit to construct the expected slots.

For degree k, write a class as (a,b,c,d,m), with m a four-by-four array of intersections with the exceptional curves. The pencil census is for **primitive nef isotropic classes fixed over the rationals**, i.e. d = 0 in this presentation. For a candidate of self-intersection h, the degree and norm give

    sum m = 4(a+b) − 2k
    sum m² = 2(ab − c² − d² − h).

Nonnegative intersections with the 16 exceptional and eight contracted curves give nonnegative entries, row sums at most b, column sums at most a, and 0 ≤ a,b ≤ floor(k/2). I generated complete rows in each of the 32 affine parity patterns after the lattice glue offset. I tested nefness against all 132,352 ordinary positive-degree root candidates through degree ten, including geometric roots with d ≠ 0. Each such root class is effective by K3 Riemann–Roch and positive degree against the nef polarization. A curve with negative intersection against an effective candidate must be a component, have square −2 and have degree at most ten. The 24 special curves are covered by the entry, row and column inequalities. Divisibility was tested in the glued lattice.

At k = 10 and d = 0 this gives **19,728 raw isotropic candidates, 6,496 nef, 6,464 primitive nef**. I independently expanded every exported class under the sixteen node translations, the deck involution and simultaneous sign reversal. Each set of images has its advertised size. The 155 sets are pairwise disjoint and their union equals the independently enumerated set, class for class.

| Exported family | Size 16 | Size 32 | Size 64 | Orbits | Classes |
|---|---:|---:|---:|---:|---:|
| Birational | 2 | 60 | 51 | 113 | 5,216 |
| Sheet-invariant | 6 | 36 | 0 | 42 | 1,248 |
| Total | 8 | 96 | 51 | 155 | 6,464 |

For U₁₀ I generated all coprime (p,q) with −10 ≤ p ≤ 10 and 1 ≤ q ≤ 10. There are 127 finite values including 0, and infinity gives 128. I ordered the finite fractions by height, denominator, absolute numerator and signed value, prepended infinity, and crossed that list with orbit IDs 1 through 155. In each file, every row's phase, pass label, slot ID, parameter index, orbit, parameter text, family, sign, bidegree and orbit size match its expected record. Both the set of integer IDs and the set of mathematical keys have size 19,840 per phase, with no gaps or duplicates.

## 2. What transports under the group

Let N(t) = 4t(1−t²), D(t) = (1+t²)² and x(t) = N(t)/D(t). The two-torsion translations generated on each factor by t ↦ −1/t and t ↦ (t+1)/(t−1) preserve x(t) identically. They lift over the rationals to the Kummer cover. For f(t) = t(1−t²), the ratios of transformed f to f are respectively 1/t⁴ and 4/(t−1)⁴. After dividing the production grids by the common rational square D(r)²D(s), their nine entries depend only on x(r) and x(s). The deck involution changes only W. Simultaneous (r,s) ↦ (−r,−s) negates both x's and transposes **each** normalized grid. In particular it exchanges c and g on Orb 13 and b and d on Orb 15. Properness, signs, square classes and the Bremner control up to grid symmetry are preserved. On class coordinates the deck map sends c to −c, and simultaneous negation swaps node labels +1 and −1 on both factors. These operations and the translations give the 64 actions used in the set check. No interchange of the two factors is required.

Thus closure transfers to the image of a tested fibre with its actual point set. One can choose the transported section basis, origin, ordered Mordell–Weil basis and genus-zero parameter on an orbit member. In those choices the same labels describe the image. An independent section basis can change u by a Möbius map, and a different Mordell–Weil basis can change the points in a coefficient cube of the same radius.

Pencil 52 gives an exact check of the distinction. Its two nonzero node multiplicities lie in adjacent columns exchanged by translation by (1,0) on the second factor, which fixes the pencil class. The map is (r,s,W) ↦ (r,(s+1)/(s−1),−2W/(s−1)²). At (−7,1/7,−48/7) and its image (−7,−4/3,56/3), both points satisfy W² = f(r)f(s) and both denominators A₁+B₁W are nonzero. Evaluating the exported coordinate −(A₀+B₀W)/(A₁+B₁W) gives **10/7 and −17/7**. Thus even the stabilizer can carry a tested numerical label outside U₁₀. All 6,464 classes are accounted for geometrically. Assigning 128 independently normalized fibres to each of them would require an additional comparison.

## 3. Restarts and dispositions

The two six-worker INIT lines record **3,499 done / 16,341 pending** at nice 10, followed by **3,606 done / 16,234 pending** at nice 0. The final phase 2 summary records the latter 16,234 completions. These are counts of appended rows, not a boundary in sorted slot IDs.

| Phase 2 prefix | Largest recorded ID | IDs absent below that maximum | Final JSONL line where each appears |
|---|---:|---|---|
| First 3,499 rows | 3,499 | 3494 | 3924 |
| First 3,606 rows | 3,610 | 3494, 3595, 3607, 3608, 3609 | 3924, 3693, 3612, 3610, 3607, respectively |

The prefix charges of 5,296.3794 and 5,435.2134 seconds reproduce the INIT lines' 1.4712 and 1.5098 h. The signal handler kills active groups. The next coordinator schedules the complement of the completed IDs. The prefix holes and their later unique completions directly verify this recovery, including slot 3494 across both restarts. The freeze has no complete launch/kill journal identifying every interrupted attempt or its CPU. “One capped pass” describes final dispositions. It should allow re-execution of interrupted attempts. Phase 2 also contains 527 zero-worker-charge rows from the coordinator's reuse path.

I reconstructed each disposition from the row status and component results before comparing it with the recorded disposition.

| Disposition | Orb 13 | Orb 15 |
|---|---:|---:|
| Closed | 19,745 | 19,743 |
| No chart | 67 | 67 |
| Rank gap with no generators | 11 | 11 |
| Phase 1 timeout | 10 | 10 carried forward |
| New phase 2 timeout | 0 | 2 |
| Singular point keeps emptiness case open | 4 | 4 |
| Unpointed quartic | 2 | 2 |
| Exception | 1 | 1 carried forward |
| **Open** | **95** | **97** |

The 67 no-chart keys match Appendix A row for row, including reason class. There are 37 higher two-torsion singularities, 27 other boundary singularities and three residual cases, on 38 orbits and 38 distinct parameters. The 11 rank-gap keys, four singular-hit keys, two unpointed quartics and exception 17985 match §3. The two new timeout IDs are **10167** (orbit 93, u = 3/7) and **15816** (orbit 7, u = −2/9). The joint table is 19,743 closed on both, two closed only on Orb 13, zero closed only on Orb 15 and 95 open on both. Thus 99.511% closed on both. There are 97 distinct shared slots open on at least one marking and 192 open marking-slot records.

The component histograms reproduce §2.2, including 16,535 / 16,533 positive-rank sieves, 2,323 rank-zero components per phase, 478 genus-zero sieves per phase and the 26 phase-1-only improper components. The recorded label totals are 91,006,452,069,456 and 91,312,288,509,939. The records give zero new hits and 543 Bremner recoveries on 238 Orb 15 slots. This review recounted the records and tested coverage. It did not rerun the arithmetic on those labels.

## 4. CPU and priced capture

| Quantity | Orb 13 | Orb 15 increment | Combined |
|---|---:|---:|---:|
| Sum of per-slot OS seconds | 78,731.7901 | 67,701.4617 | 146,433.2518 |
| Worker hours | 21.869942 | 18.805962 | 40.675903 |
| Final coordinator summary, seconds | 78,821.257 | 67,871.763 | 146,693.020 |
| Final coordinator summary, hours | 21.894794 | 18.853268 | **40.748061** |
| Summary minus per-slot sum, seconds | 89.4669 | 170.3013 | 259.7682 |

Every row's budget charge equals its OS charge. §1's Orb 15 worker figure rounds to **67,701.5 s** from these rows. All 310 per-orbit closure counts in Appendix B agree. Fourteen phase/orbit worker-second entries differ from the direct sum by slightly more than 0.05 s, changing the last printed tenth. For instance, Orb 13 orbit 2 sums to 971.7481 s (971.7 s) and Orb 15 orbit 33 to 1,025.8510 s (1,025.9 s).

**The exact all-attempt production CPU cannot be recovered from the freeze.** On resume the coordinator carries forward completed row charges and starts a fresh self-CPU counter after initialization. The earlier self-CPU and any killed, unrecorded child work do not enter the resumed total. This omission is measurable even before the Orb 15 interruptions. The phase 1 halfway milestone already reported 8.1514 h, about 29,345.04 s. Exactly those first 9,920 rows contribute only 29,261.6991 s to the subsequent invocation. About **83.34 s** of previously reported accounting disappears at this one restart (milestone rounding ±0.18 s). Restoring just that difference yields about 40.7712 h, before other omitted costs. Step 0's separately reported 246.8 s is outside these production figures. The evidence supports 40.75 h as the rounded **final-summary charge**. It does not establish an exact physical margin of 19.25 h.

| §5 benchmark | Midpoint at 60 h | Break-even capture using final-summary seconds |
|---|---:|---:|
| Orb 13 vs full unstarted ball | 0.42% | 0.1532636% |
| Orb 13 vs Edge-only | 0.67% | 0.2444919% |
| Orb 13 vs the Edge slice with 5 ∤ e | 0.84% | 0.3065271% |
| Incremental Orb 15 vs full unstarted ball | 80.4% | 25.2633785% |

Multiplying each cited midpoint by the corresponding phase hours divided by 60 reproduces all four published percentages at their printed precision. The cost ratios are 2.74038 and 3.18247. The pilot column likewise follows from 17.90 and 10.30 h. These are required captures under the cited midpoint model. No actual tail capture was measured. The 7–9 h savings discussed in §§4–5 for a future joint run remain a projection.

## 5. Edits needed to the scope statement

Section 7 expressly leaves open slots, points outside the executed boxes, other fibre parameters and other pencil classes open. Its finite reading is appropriate once it names representatives and transported regions. The class count also needs the rational d = 0 restriction. The §1 heading “Nothing Survived” can stand only as a statement about recorded new hits. The §2.2 assertion of “0 false closures” and the §6 assertion that the pipeline “does not suppress genuine 7-squares” are stronger than the checks described. The controls show recovery of specific known or planted cases. This coverage audit establishes neither universal detection nor independent arithmetic certification of every component.

Two smaller corrections clarify what was executed. The §2.1 statement about saved boxes applies to positive rank. The 2,323 rank-zero components in each phase have no B or backoff-history fields, and phase 2 uses phase 1's saved generators and torsion through the shared component record. In §6 pencil 18 is birational, as the export and the production rows show. Its special genus-zero fibre in the Bremner control does not make the pencil sheet-invariant.

## Reproduction

The independent checker consists of `classes.cpp`, `check_coverage.py` and `check_transport.py` in this folder. `check_coverage.out` contains the raw inventory lists, per-phase tallies, charges and Appendix B rounding discrepancies. From this folder the following commands reproduce the census and the coordinate witness.

```sh
nice -n 10 c++ -std=c++17 -O2 classes.cpp -o classes
nice -n 10 ./classes > classes.txt
nice -n 10 python3 -I check_coverage.py
nice -n 10 python3 -I check_transport.py
```
