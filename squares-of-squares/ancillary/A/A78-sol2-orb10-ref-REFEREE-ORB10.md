# Sol-2 referee report on the Orb 10 fibre sieve

**Verdict — REVISION REQUIRED for the frozen report.** The finite search stands. Every scheduled job is accounted for, the Curve #52 controls work, and the exact replay found zero proper or signed seven-square grids. Four stated Sha[2] certificates have a local obstruction. Two fibres listed as open have genus zero and admit explicit local obstructions. These six corrections require only reclassification and reporting changes to the production result.

| Disposition | Frozen jobs | Corrected jobs | Frozen orbit–parameter slots | Corrected slots |
|---|---:|---:|---:|---:|
| Locally obstructed, genus-one category | 1,283 | **1,287** | 1,496 | **1,503** |
| Nonzero Sha[2] class | 625 | **621** | 720 | **713** |
| Genus-zero obstructed, standalone category | 52 | **54** | 62 | **65** |
| Closed under the applicable proof or finite search bound, all categories | 5,080 | **5,082** | 5,689 | **5,692** |
| Known subgroup searched, partial | 63 | **63** | 76 | **76** |
| Unsieved and unresolved | 105 | **103** | 123 | **120** |
| Total scheduled | 5,248 | **5,248** | 5,888 | **5,888** |

The corrected scope statement is **“No seven-square grid or new multi-centre small-twist cluster was found in the tested ranges.”** The full-height refutation in the executive verdict exceeds the evidence. Parameter height, the Mordell–Weil coefficient box, the rational-parameter bound of 500 on genus-zero branches, and the smaller cluster census each restrict a different part of the search.

## Coverage and crash recovery

All 16 entries in the frozen manifest verified. The manifest and report hashes match the freeze announcement. I checked the task brief and project notes against the pre-registration and control messages 12696 and 12697.

I rebuilt the pencil norms from the four sections, the branch polynomial and the fixed divisor, and checked all 46 exported identities, including the leading coefficient at infinity. The 41 generic equations give 41 × 128 jobs for 127 reduced rationals and infinity. Expansion by the representative markings gives 46 × 128 slots. The three physical tests are the squareness of b, h and e. Since e = (A² + I²)/2, the integral polynomial for the centre test is **2(A² + I²) = 4e**. The code implements this square-class equivalent of e. The report’s phrase “2e = square” needs correction. The 36 single-marking groups have three target polynomials each. The five paired groups have five each after exact deduplication.

Every Pass 1 key occurs once, in its assigned shard. Pass 2 contains exactly the 877 keys independently selected from the incomplete components and failed attempts in Pass 1. Its shard lengths are 441 and 436. Splitting at rows 321 and 235 leaves 120 and 201 post-crash records. All 6,125 lines parse, with zero duplicate attempts within a pass, missing jobs or key-to-fibre mismatches. This verifies the stored coverage across the restart.

**5,248 counts distinct job keys.** Normalizing the specialized equations by their leading coefficients gives 5,199 different polynomials in the fixed chart. Of these, 45 occur twice and two occur three times. For example, export indices 1, 7 and 24 give the same equation at parameters −1, 0 and −1 respectively. [Inventory](inventory.out) · [Exact norm checks](geometry_keys.out)

## Independent closure checks

I drew ten jobs from each requested category using the fixed seed 12728 and a category-specific sampler. The sampling frame was quadratic-chart pencils, with ranks one and two for the random positive-rank sample. I supplemented it with the full Sha-labelled inventory and four higher-rank sieve tests. These are the 50 random job IDs.

| Category | Jobs |
|---|---|
| Local obstruction | 585, 602, 915, 3269, 3797, 4001, 4111, 4533, 4535, 5200 |
| Sha[2] | 300, 731, 1563, 2547, 4000, 4089, 4400, 4679, 4984, 5087 |
| Genus-zero obstruction | 29, 30, 65, 99, 107, 125, 353, 1053, 1097, 2082 |
| Rank zero | 87, 138, 172, 178, 183, 418, 948, 1074, 1604, 4882 |
| Sieved | 71, 799, 2438, 2522, 3060, 3206, 3333, 4320, 4596, 5045 |

Factoring each specialized norm and extracting the quadratic discriminant reproduced all ten local obstructions on both projective charts. In the genus-zero sample, nine components require a rational square root of 3 and job 1053 fails modulo 4. I checked the discarded improper components by polynomial divisibility. Fresh descent gave rank zero on all ten stated rank-zero curves. Their 56 torsion points gave 72 marked evaluations, all improper. [Arithmetic replay](arithmetic.out) · [Point and sieve replay](replay_checked.out)

### Four locally empty quartics labelled Sha[2]

The polynomials below are in ascending coefficient order. For each row, the binary quartic takes **no square residue modulo 128** on a primitive pair. This follows by checking (t, 1) for all 128 residues and (1, t) for all 64 even residues. Odd-unit scaling preserves square class. This disproves local solubility at 2 and certifies rational emptiness.

| Jobs | Parameters | Coefficients |
|---|---|---|
| 1176, 2244 | −5/3, −7/4 | −65, 754, 14742, 754, −65 |
| 1381 | 1/5 | −9, −58, −42, −58, −9 |
| 1504 | −3/5 | −209, −5918, −13002, −5918, −209 |

Jobs 1176, 1381 and 1504 each carry two markings. The four jobs therefore affect seven expanded slots. The production local test stops its initial dyadic residue check at 64, and its recursive routine accepts an undecided branch at the depth cap. A subsequent Kummer exclusion can prove rational emptiness, but assigning the class to Sha also requires local solubility everywhere.

I checked **all 621 remaining Sha labels**. For the 121 adjoints I used the frozen construction of the two defining quadrics as input, then constructed a cone or split-quadric ruling and its quartic independently. I checked real and bad-prime solubility of the quartics. Smooth reduction and the genus-one finite-field bound handle the remaining primes. On each Jacobian I recomputed the rank, saturated the generators, included torsion, and eliminated every global Kummer coset by finite-field quadratic characters. In detail, at a simple residual root of the descent cubic I tested the square class of the quartic covariant against the image of the Mordell–Weil representative. A nonsquare unit excludes that representative. The largest separating prime needed in the census was 107. [Case-by-case exclusions](sha_checked.out) · [Local and conic certificates](conic_certificate.out)

### Two unsieved jobs that can be closed

Jobs **1676** (`k10_orb6/11`) and **1679** (`k10_orb12`) both have u = −6. The exported adjoint determinant quartics have double roots at 2/5 and 1/5, respectively. The original irreducible fibre equations have geometric genus zero. For each I supplied three polynomials in r and s satisfying the indicated conic identity modulo the original fibre equation.

| Job | Conic receiving the normalization | Rational boundary in the pencil chart |
|---|---|---|
| 1676 | 10X² − 530Y² − 795Z² = 0 | r = ∞, s = −4, improper in both markings |
| 1679 | 5X² − 3Y² − 10Z² = 0 | s = ∞, r = 2, improper |

Neither conic has a primitive triple modulo 9. The three forms give a rational map to a projective conic, which extends across every point of the smooth projective normalization. Hence the normalization has no rational point. I separately checked that there are no rational affine singular points, and evaluated every rational chart-boundary point listed above. Each has repeated grid entries. The saved maps and checker verify these obstructions directly against the exported sections. [Polynomial maps](conic_maps.json) · [Certificate checker](conic_certificate.py)

The frozen list correctly identifies the **105 jobs left unsieved by production**. The corrected unresolved list has 48 unpointed quartics, 19 unpointed adjoints, 27 fibre timeouts and nine retained C++ timeout exceptions. The complete job lists are in the inventory, with 1676 and 1679 removed from its adjoint line for the corrected result. The nine exception messages establish timeout type. They contain no rank field. Three quartics (536, 564, 618) and one adjoint (3029) timed out on repair, so the blanket claim of a completed height-5,000/deep-descent check on every open case also needs narrowing. [Frozen open lists and retry outcomes](inventory.out)

## Survivor replay and positive controls

The retained rows account for **563,333,497,358,020** target labels. They contain 53,960 first-stage survivors, eight secondary modular rejections, 53,952 exact checks and zero reported unresolved boundaries. Survivor counts are frozen per fibre. The full list of coefficient vectors and the generator bases were not archived.

For the ten random positive-rank jobs plus control job 783, I regenerated the rank and a saturated basis, rebuilt the frozen C++ executable, and reran each full radius-10,000 box. All eleven survivor counts matched their frozen rows. My separate enumerator checked all 2,360 target labels in the radius-two subboxes against the C++ output, with exact agreement. For the 229 full-box survivors I reconstructed the physical grids from the original pencil and checked all eight magic sums, distinctness, nonzero entries and rational square classes. **140 were affine and 89 required projective limits.** There were 214 improper labels, 12 positive six-square labels and three signed six-square labels. **Zero had seven squares.** These counts refer to labels, which can share a grid.

I also tested jobs 4153, 2806, 5115 and 4338 at ranks three through six, including fresh saturation. With 32 good test primes and radius one, direct enumeration and the higher-rank C++ sieve agreed on all 6,966 labels and 57 survivors. This tests the higher-rank coefficient logic. The full-box exact replay above remains a sample of the 53,952 checks. The frozen code supplied the section convention and C++ input serialization. Independent code evaluated the physical grid and computed boundary limits directly on the raw cubic. [Replay program](replay.py) · [Results](replay_checked.out)

The exact Curve #52 (1, 1) grid was recovered up to dihedral symmetry on jobs 783 and 389, with centre 1,199,809. The genus-zero control on job 103 recovered the signed six-square grid at (12/37, 2/15). On job 783, a planted twist of b by 2,258,209 survived at the positive control grid, and a twist of h by 15,540,893,881 survived at the signed grid of centre 329,159,013,625. Both planted values were verified as exact rational squares in the marked grid's scaling.

All 33 logged genus-zero searched components were checked from their parametrizations. I verified the fibre identities, map degrees, the branch square and the physical target pullbacks. The 109 factorizations have squarefree degrees **8, 12, 20** with multiplicities **19, 82, 8**. I verified all eight binary-octic identities against the actual Curve #52 cell form, including its square factor (2x² − 1)², the nonzero determinants and the square scalars. All 19 occurrences give the claimed rational isomorphism. [Pullback checks](rational_curves.out) · [Octic identities](controls.out)

## Small-twist census

The published key pairs a dihedrally canonical grid with the cell letter in its original orientation. A rotation can take a different value into that letter. In the positive data, 312 of these keys contain multiple marked values before first-record deduplication. Curve attribution also uses a centre match as sufficient evidence of a whole-grid match.

I reran the census using the canonical grid and the **value of the marked cell**, which identifies the physical cell uniquely because all nine entries are distinct. I generated the bounded Curve #52 reference grids and checked exact dihedral equality.

| Logged small-twist hits after physical deduplication | Positive | Signed |
|---|---:|---:|
| Unique marked grids | 988 | 552 |
| Exact Curve #52 grid match at bound 150 | 197 | 105 |
| Centre match only, among the remaining entries | 34 | 24 |
| All entries without an exact bounded match | 791 | 447 |

Across both signs, the unmatched entries contain **zero** squarefree parts at most 1,000 and **zero** repeated squarefree parts at most 10¹² across distinct centres. This preserves the reported qualitative observation for the recorded core. The production core radii were 8, 3 and 2 at ranks one through three, with a reduced coefficient set on large higher-rank boxes. The pre-registration had specified 10, 4 and 2. The core only factors positive missing cells when the absolute centre is at most 10²⁵. The production MW radii also dropped to 500 or 128 at rank four and 32 at rank five. These actual bounds belong alongside the pre-registration. [Recount](controls.out)

## Timing for Orb 13/15

| Quantity reconstructed from the two passes | Result |
|---|---:|
| CPU on successful attempts | 13.326 h |
| CPU with timeout-ratio imputation | 24.534 h |
| Successful CPU plus whole-fibre timeout caps, excluding exception records | 30.226 h |
| Recorded worker wall sum with timeout caps, excluding exception records | 42.865 h |
| Per scheduled job, recorded / estimated / capped CPU | 9.14 / 16.83 / 20.73 s |
| Per expanded slot, estimated / capped CPU | 15.00 / 18.48 s |
| Mean estimated CPU by chart, quadratic / (4,4) / (7,4) | 12.95 / 3.18 / 107.11 s |

The retained rank-specific mean CPU times also reproduce, from 0.72 s at rank zero to 204.13 s at rank four, 399.66 s at rank five and 191.20 s for the sole rank-six job. For planning, four details affect interpretation.

- Section 5.2's Pass 1 and Pass 2 recorded means of 7.01 s and 14.84 s use successful attempts as denominators. Using the displayed 5,248 and 877 attempts gives **6.91 s and 13.35 s**. The combined rows already use the scheduled-job denominator.
- The post-restart row uses the successful-attempt ratio 0.9770 for its 5.409 h phase estimate. The combined estimate uses 0.9640, the ratio from the author's quoted OS totals. Those OS figures are constants in the audit script. The JSONL omits CPU and elapsed fields for all 13 exception attempts. Their reported C++ time limits sum to **3,180 wall seconds (0.883 h)**. Allowing the whole failed attempts their configured fibre caps gives another **1.317 h** above 30.226 h as a cap-based allowance. The quoted 25.5–31.5 h is an estimate. The timeout handler kills the Python child directly, so CPU used by a surviving C++ descendant could escape the cap-based accounting.
- The 135 heavy quadratic-chart cases account for about **56.2% of estimated CPU** or **58.4% on the cap-based calculation** in that chart class. The logged sieve duration records the successful call. Subtracting it from wall time assigns failed sieve trials and other work to the column labelled “model”.
- The Orb 13/15 export does contain 42 sheet-invariant and 113 birational pencils. The 10.89 and 21.77 CPU-s/slot budget calculations check. Starting rank four directly at radius 128 changes the searched box. The estimated 6–7 s/slot under that policy is a projection. Only an Orb 13/15 pilot can establish its achieved time and closure rate. [Timing reconstruction](inventory.out)

The replay used at most two single-threaded arithmetic processes. The sandbox kept default process priority when the wrapper requested nice 19. All referee artifacts are in this folder. To replay the six corrected cases, run `sh run-ref conic_certificate.py` here. It reads the original pencil export and the two saved polynomial maps.
