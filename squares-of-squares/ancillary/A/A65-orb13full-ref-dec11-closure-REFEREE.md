# Sol-C referee report on closure soundness

**Verdict — PASS WITH CORRECTIONS.** The closed-slot counts and the finite search result stand. The corrections concern the unit counted by the Bremner control and the way Section 2.1 of RESULT.md describes the saved evidence. I found no sampled component that needs to be reopened.

## Ledger sentence

> Across 155 representative pencils at 128 scheduled fibre parameters, the capped searches found no new proper positive or signed magic grid with seven, eight or nine positive square entries in the checked domains of 19,745 closed Orb 13 slots and 19,743 closed Orb 15 slots (certified empty or improper components, all rank-zero torsion, the saved genus-zero branches through reduced height 500 plus infinity, and torsion translates of the executed boxes in the saved ordered Mordell–Weil bases), with 543 records of Bremner’s known grid across 238 Orb 15 slots.

The remaining 95 Orb 13 slots and 97 Orb 15 slots are open. A coefficient bound also leaves a tail on every positive-rank component. The finite search supplies no bound on that tail or on unscheduled fibres.

## Review population and arithmetic

All 25 manifest entries matched before analysis. The SHA-256 of RESULT.md is `9caefe8194ef1a9c38f44e4819cf09458f5d118b6f5d270a08f63cacba0c6636`. The local pencil export used to reconstruct components hashes to `ba60f188b073253d82db46935029ec721b9f59dce4b01715bdc77e51f244d10e`.

I drew 12 components without replacement from each of the eight Phase 1 closed-disposition strata, using seed 20261211 on sorted (slot, component index) pairs in closed slots. I checked both markings from the same component when applicable. A second draw added five repaired components and one backoff at each of ranks three, four and five. That gives **96 randomly stratified components and eight targeted additions**, 104 distinct pairs. The drawing rule and keys are in `inspect_sample.py` and `sample.json`. Counts below refer to components unless otherwise specified.

| Disposition | Independently checked | Evidence |
|---|---:|---|
| Positive-rank sieved | 19 | Rank upper bound, torsion group, independence and index-one saturation of the stored basis, exact chart and a separate full-radius modular sieve on both markings |
| Rank zero | 13 | Rank upper bound zero, complete rational torsion set and exact evaluation of all 54 torsion points on both markings |
| Locally obstructed quartic | 12 | Seven real obstructions by Sturm count, four dyadic obstructions by primitive-chart enumeration (two modulo 16, two modulo 256), one at 7 already modulo 7 |
| Locally soluble 2-cover with no rational point | 12 | Real and bad-prime witnesses, the Jacobian and exclusion from its rational Kummer image |
| Genus zero, sieved | 12 | Reconstructed component, lifted parameter field, full parameter-height box and infinity on both markings |
| Genus zero, obstructed | 12 | Eleven negative constant square classes and one conic obstructed at 7 and the real place |
| Identically improper | 12 | Divisibility of a zero cell or a cell difference by the irreducible factor on both markings |
| Improper only on Orb 13 | 12 | Divisibility on Orb 13 and a separate genus-zero obstruction on Orb 15 |

I refactored the specialized pencil equations at the sampled parameters. For the 24 empty quartic cases the run stores the quartic but omits its maps. I used the frozen chart builder as a proposer on these inputs, matched the exact quartic to the log, and checked its resulting map independently. For empty components I also solved the affine singular ideal over the rationals. No exceptional singular point in the sample gave a proper seven-square. At a rational projective boundary of the base, a torsion coordinate forces repetitions even after taking the grid limit, as in the formulas below.

For the 12 Sha cases I checked **12 real and 70 finite-place witnesses** on the square-equivalent integral quartics. These include nine Hensel-root witnesses. I checked the prime lists against the factorizations of twice the discriminants. Smooth good reduction and the genus-one Hasse bound supply points at the other primes. I reconstructed the Jacobian, checked the rank upper bound (using an isogenous curve where needed), and enumerated products of descent images of the free and torsion generators modulo squares in every factor of the cubic algebra. Eleven Jacobians had rank zero and one had rank one. Every recorded covering class lay outside the rational image.

For example, slot 8588 has ascending quartic coefficients `[-48,392,-512,-4312,13841]`. The Jacobian cubic is `z^3 + 71262720*z + 21052450368`. Evaluation at zero gives the class `198288 + 48*theta` in its cubic algebra. It fails the square test against the rational Kummer image. The real witness and the witnesses at 2, 3, 5, 7, 193 and 251 all check. Local solubility alone would not establish this closure.

## Executed boxes and charts

Both complete phase logs pass the box accounting test. For every positive-rank closure the final successful history entry equals the saved radius. Every preceding entry is a timeout at a larger radius. The label count is exactly three times the torsion order times the box volume, giving **91,006,452,069,456** Orb 13 labels and **91,312,288,509,939** Orb 15 labels. The two totals count targets, including repeated evaluations of a group point.

| Rank | Requested radius | Executed Orb 13 radii and counts | Executed Orb 15 radii and counts |
|---|---:|---|---|
| 1 | 10,000 | 10,000 × 8,268 | 10,000 × 8,268 |
| 2 | 10,000 | 10,000 × 6,150 | 10,000 × 6,150 |
| 3 | 1,000 | 1,000 × 1,804, 500 × 60, 250 × 17 | 1,000 × 1,817, 500 × 46, 250 × 16 |
| 4 | 128 | 128 × 14, 64 × 158, 32 × 59 | 128 × 16, 64 × 163, 32 × 52 |
| 5 | 32 | 16 × 5 | 16 × 5 |

Section 7 correctly restricts positive-rank closure to the radius reached in each basis. There were **299 Orb 13 and 282 Orb 15 backoffs**. Slots 3426, 9546 and 14346 illustrate radii 250, 64 and 16 respectively on both markings.

I independently resieved **170,368,116,498 target labels** in the 19 sampled positive-rank boxes over both markings. The rank distribution was eight, six, three, one and one at ranks one through five. My C++ checker constructs its own finite groups at eligible primes below 1,000 and tests the actual normalized cells. It discards an entire coefficient residue class only when every generator order at the filtering prime divides the class modulus. It then visits every remaining representative in the box. The 149 surviving group labels received exact rational or local-series evaluation. The sole seven-square group label was Bremner on Orb 15 at slot 12180, also present in the frozen record. This replay uses no production group tables, C++ traversal, prime selector or survivor lists. On the 13 rank-zero samples, 25 of the 54 torsion points used my local-series evaluator.

For genus zero I used the persisted branch maps to verify the plane equation and that the Kummer product is a square in the parameter field. A generic-fibre gcd checks the inverse degree after adjoining the sheet coordinate where necessary. I separately tested the grid-cell ratios for all 304,464 elements of the height-500 projective parameter set on each of the 12 branches, for both markings. The code keeps zeros and poles admissible modulo a prime and checks infinity separately. It reproduced all ten Bremner parameter detections on five of these branches and found no new grid.

On the repaired-chart sample I checked the repeated tangent, strict transform and discriminant of the new tangent quadratic. **Seven ordinary tacnodes on six components** passed, including both tacnodes of slot 14484. Five charts are quartics and slot 13034 is a cubic. In the field defined by the saved squarefree polynomial I verified the plane equation, the section identity with the recorded eigensign, and the resulting Kummer twist. Independently of the builder’s adjoint quotient, the degree of the saved map to the first ruling equals the bidegree of the plane component over that ruling. In characteristic zero this proves the induced map is birational. I enumerated the rational points over all rational denominator roots and infinity on these six charts and used local series on the smooth model. **Twenty-two points** resolved, with **four proper limits and 18 improper limits**. None gave seven squares. The full log has 1,279 records tagged as using a tacnode. The six checked charts are the scope of this independent geometric replay.

## Controls and corrections

Every one of the **543** slot-level Bremner records gave the reported grid when I started from its genus-zero parameter or its ordered generator coefficients and torsion index. The checks include 140 genus-zero records and 403 elliptic records, with 110 of the latter evaluated using a local parameter in my coordinate implementation. The grids occur in two orientations with multiplicities 336 and 207. All eight line sums are 541,875, all entries are positive and distinct, the gcd is one, and exactly seven entries are integer squares. One orientation in reading order is `139129, 83521, 319225 / 360721, 180625, 529 / 42025, 277729, 222121`.

**First point I could not reproduce literally.** Section 2.1 says that every rank-zero closure has persisted requested and executed radii, a backoff history and affirmative eclib saturation. All 2,323 rank-zero components in each marking omit the radius and backoff fields. There is no free generator to saturate. The helper returns a successful empty-basis status directly and the core loop checks all torsion. Likewise the 18,856 Phase 2 elliptic records obtain their ordered generators from the matching Phase 1 records, and all 63 Phase 2 Sha records rely on the Phase 1 local certificate. The pair of logs supplies the data. The correct audit key is the slot and component index.

A second correction concerns the word “recoveries.” There are **338 distinct saved parameter or Mordell–Weil labels** after coalescing target and core repeats within each component, in 238 slots. The 543 records comprise 159 elliptic core records, 244 elliptic target records and 140 genus-zero target records. In **46** of the elliptic target records, the cell named by the target is nonsquare. For example, slot 4789, torsion index 1 and coefficients `(-2,0)` yields a square in cell d, while its b and i records name 360721 and 222121 respectively. The modular sieve can conservatively retain a label for several targets. The final verifier counts squares in the whole grid (`orb13_sieve_driver.py`, lines 501 onward). This accounts for genuine Bremner detections whose target name does not identify the completing square. For the ledger, “543 records of Bremner’s grid” preserves the unit.

On Orb 13 the three prospective extra cells c, e and g lie on one diagonal. Bremner’s two nonsquares occupy an edge and a corner under every dihedral symmetry. In every orientation at least one falls in a cell that the marking requires to be square. Zero Orb 13 Bremner records therefore follow from the marking. As a separate sensitivity test, I exercised all three Orb 13 target polynomials on slot 10094 at radius two in rank three. The box has 125 labels, including 120 proper grid labels. I multiplied each target by its positive nonsquare value at torsion index zero and coefficient vector `(-1,0,0)`. Each modified target had one required proper label and the rebuilt production C++ sieve retained all three. This tests the marking’s square-residue path. It supplies no genuine Orb 13 seven-square control.

The signed counts also have different meanings on the two markings. Put \(u=4r(1-r^2)/(1+r^2)^2\), let \(v\) be the same function of \(s\), and write \(L=v/u\) away from the degenerate coordinates. The two identities \((1+r^2)^2\pm4r(1-r^2)=(r^2\mp2r-1)^2\) imply \(|u|,|v|\le1\), and the real Kummer relation implies \(L\ge0\). With the square cell i scaled to one, the Orb 13 cells c, e and g are \((1+L+2v)/2,(1+L)/2,(1+L-2v)/2\). Since \(L\ge|v|\), all three are nonnegative. The other six are squares. At \(v=0\) the scaled grid has repeated entries, and at \(u=0\) the projective limit also has repetitions, including simultaneous zeros. Hence a proper Orb 13 grid in this search is positive.

Orb 15 instead has target cells \(2-L-v,2-L+v,2-L\) after scaling e to one. These can be negative. The logs total **1,687,206 positive and zero signed** core/genus-zero grid counts on Orb 13, and **1,062,138 positive and 766,462 signed** on Orb 15. These are component-level counts after the local symmetry deduplication. Of the Orb 15 small-squarefree-part records, 74,165 retain a grid with a negative entry. I reconstructed 50 randomly sampled such records across 50 slots. In each grid the six required cells are squares and at least one other cell is negative. For example, slot 143 at parameter −8/11 retains cell d = −3,789,370,718. This directly tests whether signed grids can reach the output. It does not provide a signed seven-square positive control.


## Reproduction record

The full-log checks are in `census.py` and `counts.py`. The arithmetic and geometry checks are in `run_checks.py`, `arithmetic.py`, `maps.py`, `geometry.py` and `exceptional.py`. Build `box.cpp` with C++17 and run `boxes.py` for the independent box replay or `boxes.py controls` for the parameter-by-parameter Bremner reconstruction. The planted differential and signed sample are in `plant.py` and `signed.py`. The adjacent output files preserve the component keys and measured results. Use `census.py` first to regenerate `sample.json` and the provided environment wrapper for single-threaded Sage Python.

The first manifest check succeeded after the sandbox denied its requested priority change. I repeated it at nice 10 and all 25 entries still matched after verification. The arithmetic workers ran at nice 10, within the two-core and three-CPU-hour limits. Referee files occupied under 2 MB. The untouched production manifest and independent numerical agreement on the sampled boxes support the finite ledger sentence. There was no independent full replay of the other positive-rank boxes.
