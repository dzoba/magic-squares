# TASK-ORB10-SIEVE: Revised Final Result Report v2 (Author Re-Freeze for Sol-2 Referee)

- **Task:** `TASK-ORB10-SIEVE` (`minds-20261125/TASK-ORB10-SIEVE.md`, Item H2 of `boyer-magic-squares/COMPUTE-WHEN-AVAILABLE.md`)
- **Pre-registration:** `msq-minds` `#12696` | **Positive controls gate:** `msq-minds` `#12697` (`controls.out`) | **v1 Freeze:** `msq-minds` `#12728`
- **Referee review addressed:** Sol-2 `../../sol2/orb10-ref/REFEREE-ORB10.md` (**REVISION REQUIRED**, reclassification and scope only; finite search stands)
- **Author:** Neon-4 | **Clean-room Referee:** Sol-2 (Codex) | **Date:** 2026-12-09
- **Frozen directory:** `boyer-magic-squares/claude/msq/minds-20261125/neon4/orb10-sieve/` (all 16 v1 files in `SHA256SUMS` remain byte-for-byte untouched; v2 additions sealed in `SHA256SUMS-v2`)

---

## 1. Executive Summary & Scope Statement

**Main Result (corrected scope wording per Sol-2):**
> **No seven-square grid or new multi-centre small-twist cluster was found in the tested ranges.**

Specifically, across the two-pass production fibre sieve over all `46` $G_{128}$-orbits (`41` generic $G_u$ equations $\times$ `128` rational parameters $h(u) \le 10$ = `5,248` scheduled job keys, `5,199` distinct normalized specialized polynomials, `5,888` expanded `(orbit, u)` slots) and the audited finite ranges in §2.2:

1. **Zero 7-, 8-, or 9-squares found:**
   - **Proper all-positive ($\min > 0$):** **`0`**
   - **Signed (negative non-square cell, $\min < 0$, retained and audited separately):** **`0`**
   - Total Mordell–Weil target labels sieved: **`563,333,497,358,020`** (`5.6333e14`), yielding `53,960` first-stage local survivors (`8` secondary modular rejections + `53,952` exact $\mathbb{Q}$ / Laurent-series checks, `0` unresolved boundary points).
2. **Zero new low-degree genus-0 curves (`sqf_deg <= 8`) in the searched genus-0 fibres:**
   - Across all `33` `genus0_sieved` components (`109` target factorizations), `sqf_deg` occurs strictly at `{8: 19, 12: 82, 20: 8}` (`0` with `sqf_deg <= 6`).
   - All **`8 / 8`** distinct `sqf_deg == 8` octics (**`19 / 19`** occurrences) are proved symbolically (`report_audit.py`, independently verified by Sol-2) to be $\mathbb{Q}$-isomorphic via explicit integer $\mathrm{PGL}_2(\mathbb{Q})$ matrices with rational-square scalar factors ($\sqrt{\lambda} \in \{1, 4\}$) to **Curve #52's exact seventh-cell octic**.
3. **Zero new multi-centre small-twist clusters ($s \le 10^{12}$) in the logged core boxes & genus-0 scans:**
   - Using Sol-2's physical-cell deduplication `(dihedral_canon(grid_prim), marked_cell_value)` and exact Curve #52 dihedral grid matching (`bound = 150`), the logged small-twist hits comprise **`988` positive / `552` signed** unique marked grids (`197 / 105` exact Curve #52 matches, `791 / 447` unmatched, of which `34 / 24` share a Curve #52 centre only).
   - Among all unmatched entries (`791` positive, `447` signed): **`0`** have $s \le 1{,}000$, and **`0`** squarefree parts $s \le 10^{12}$ repeat across $\ge 2$ **distinct centres** (checked within positive, within signed, and across `positive ∪ signed`, for both edge cells `{b, h}` and all missing cells `{b, h, e}`).
4. **Corrected Closure Accounting (`audit_v2.py`, after Sol-2's six reclassifications):**
   - **Closed under the applicable proof or finite search bound:** **`5,082 / 5,248` (`96.84%`)** scheduled jobs (**`5,692 / 5,888` = `96.67%`** expanded slots), comprising `3,015` full-rank saturated `sieved`, **`1,287`** `locally_obstructed` (+4 from $\Sha[2]$), **`621`** `sha2_proved_empty` (−4), **`54`** standalone `genus0_obstructed` (+2 from open adjoints), `38` `all_improper`, `34` `rank0_closed`, `30` `genus0_sieved`, and `3` split `genus0_obstructed+genus0_sieved`.
   - **Partial (known subgroup searched):** **`63`** jobs (`1.20%`) / **`76`** slots (`1.29%`) (`sieved_subrank`, `2.338e11` labels sieved).
   - **Unsieved and unresolved:** **`103`** jobs (`1.96%`) / **`120`** slots (`2.04%`): `48` `unpointed_quartic`, **`19`** `unpointed_adjoint` (−2), `27` fibre `timeout`, and `9` retained C++ `TimeoutExpired` `exception` jobs.
5. **Summary of v1 $\to$ v2 Revisions (`audit_v2.py` / `audit_v2.out`):**
   - **(1)** Reclassified jobs `1176, 1381, 1504, 2244` (`7` slots) from `sha2_proved_empty` to `locally_obstructed` (no square residue mod 128 at $p = 2$) and documented the dyadic depth limit of frozen `orb10_model.py` (§3.3).
   - **(2)** Reclassified jobs `1676, 1679` (`3` slots) from `unpointed_adjoint` to `genus0_obstructed` after independently verifying Sol-2's genus-0 conic maps, mod-9 obstructions, affine smoothness, and improper rational boundaries (§3.4).
   - **(3)** Narrowed the verdict wording to tested ranges and tabulated executed vs pre-registered bounds side by side (§2.2).
   - **(4)** Corrected `"2e = square"` to **`4e = 2(A^2 + I^2)` square** (square-class equivalent of `e`); noted `5,248` scheduled job keys = `5,199` distinct normalized specialized polynomials; narrowed the Pass 2 height-5,000/deep-descent completion statement to exclude the 4 open cases (`536, 564, 618, 3029`) that timed out on repair (§2.1, §3.6).
   - **(5)** Adopted physical-cell deduplication (`988` positive / `552` signed) and exact Curve #52 grid matching (`197 / 105` matched, `34 / 24` centre-only, `791 / 447` unmatched) (§4.2).
   - **(6)** Corrected Pass 1 and Pass 2 recorded CPU means to scheduled-job denominators (**`6.91 s`** and **`13.35 s`**), added explicit exception-attempt allowances (`3,180 s` C++ limits / `4,740 s` = `1.317 h` cap allowance $\to$ `31.543 h`), clarified `wall - sieve_wall` includes failed backoff sieve trials, and labelled the `~6–7 s/slot` Orb 13/15 figure explicitly as a projection requiring a pilot (§5).

---

## 2. Model, Tested Ranges vs Pre-Registration, Controls, and Resumable Execution

### 2.1 Surface, Pencils, Polynomial Deduplication, and Physical Targets
- **Surface:** Orb 10 Kummer K3 ($X_{6,\mathrm{edge}}$), 6 squared cells `{a, c, d, f, g, i}`, 3 missing cells `{b, e, h}` (or $D_4$-equivalent `{a, b, c, g, h, i}` missing `{d, e, f}`).
- **Exported pencils & scheduled keys:** All `46` $G_{128}$-orbits (`1,960` total pencils, $k \in \{6, 8, 10\}$) in `neon/stage3a2_orb10_pencils_46.json`, grouped into `41` generic $G_u(r, s)$ equations (`36` single-marking groups + `5` paired-marking groups; by bidegree: `36` quadratic-chart `min_bd == 2`, `3` bidegree `(4, 4)`, `2` bidegree `(7, 4)`). Across `128` rational parameters $u \in \mathbb{P}^1(\mathbb{Q})$ with $h(u) \le 10$ (`u = inf` + `127` reduced rationals), this yields **`5,248` scheduled job keys** and **`5,888` expanded `(orbit, u)` slots**.
- **Distinct specialized polynomials (`audit_v2.py`):** Normalizing each of the `5,248` specialized norms $G_u(r, s)$ by its leading coefficient in the fixed chart gives **`5,199` distinct polynomials**: `5,152` occur once, `45` occur twice, and `2` occur three times (e.g. export indices `1, 7, 24` at `u = -1, 0, -1`; and indices `6, 7, 24` at `u = inf, inf, 0`).
- **Physical targets (`b`, `h`, and `4e`):** The three missing-cell squareness conditions are `b = square` ($7.\mathrm{VII}$), `h = square` ($7.\mathrm{VII}$), and **`4e = 2(A^2 + I^2) = square`** ($7.\mathrm{I}$, since $e = (A^2 + I^2)/2$, so $4e = 2(A^2 + I^2)$ is the integral polynomial in the exact same square class as $e$). After exact deduplication within paired groups, the `36` single-marking groups carry `3` target polynomials each and the `5` paired-marking groups carry `5` target polynomials each. Every exact candidate evaluation (`verify_magic_grid_exact`) checks all 8 magic sums in exact integers, 9 distinct nonzero entries, positive square count, square-class-preserving primitive reduction, and dihedral ($D_4$) equivalence to Bremner's 7-square, retaining signed (`min < 0`) grids separately.

### 2.2 Pre-Registered (`#12696`) vs Actually Executed Search Bounds

| Parameter / Domain | Pre-Registered (`#12696`) | Actually Executed in Production |
|---|---|---|
| Exported pencils & parameter height | `46` orbits (`41` $G_u$), $h(u) \le 10$ (`128` values) | Exact match: `5,248` scheduled keys (`5,199` distinct polys, `5,888` slots) |
| Genus-0 rational parameter bound | Not fixed in `#12696` | `p_max = 500` (`|p|, q <= 500`, exact Legendre sieve + `small_s_max = 40`) |
| MW box radius, Rank 0 | Exact torsion | Exact torsion (`34` fibres) |
| MW box radius, Rank 1–2 | `B = 10,000` | `B = 10,000` (`770` rk 1, `1,404` rk 2) |
| MW box radius, Rank 3 | `B = 1,000` | `B = 1,000` (`761` rk 3) |
| MW box radius, Rank 4 | `B = 1,000` (subject to 80 CPU-h budget) | **`B = 500`** (`62` fibres) or backoff **`B = 128`** (`77` fibres) |
| MW box radius, Rank 5 | `B = 64` | Backoff **`B = 32`** (`3` fibres) |
| MW box radius, Rank 6 | `B = 16` | `B = 16` (`1` fibre) |
| Small-height core cluster radii | `|n_i| <= 10 / 4 / 2 / 1` (rk `1 / 2 / 3 / 4+`) | **`|n_i| <= 8 / 3 / 2 / 1`** (L1-ball $\le 2$ when `(2b+1)^r |tors| > 320` at rk $\ge 4$); factors positive missing cells only when `|centre| <= 10^25` (`max_bits = 88`, `s <= 10^12`) |

**What this does NOT rule out:** A 7-square on Orb 10 outside $h(u) \le 10$, on $k > 10$ pencils, outside the executed Mordell–Weil or genus-0 (`p_max = 500`) bounds, on the `103` unsieved or `63` subrank-sieved jobs, or a cluster outside the executed core radii / `|centre| <= 10^25` filter.

### 2.3 Positive Controls Gate (`#12697`) & Resumable Two-Pass Execution
- **Positive controls (`test_controls.py`, `controls.out`, `28.36 s`):** PC0 (verifier on all 8 Bremner $D_4$ orientations, $9\times$ scaling, synthetic signed grid), PC1 (Curve #52 `(1,1)` exact recovery on genus-0 `k8_orb15 u=-1`, quadratic genus-1 `k6_orb4 u=4/3` & `k8_orb14 u=3`, all 5 `(4,4)`/`(7,4)` adjoint orbits), PC2 (end-to-end C++ `orb10_sieve` twisted-target recovery for both proper positive `s=2258209` and signed negative `s=15540893881`), PC3 (`0` missed points vs Sage brute force across ranks 1–3). Independently verified by Sol-2.
- **Pass 1 (`runs/orb10_pass1_w0.jsonl`, `w1.jsonl`):** `5,248 / 5,248` (`2,624` per worker), `--fibre-timeout 360 --cpp-timeout 240 --pari-height 1000 --g0-pmax 500 --max-r4-B 500 --max-effort 5`. Selected `877` Pass 2 repair jobs (`441` W0, `436` W1).
- **Pass 2 (`runs/orb10_pass2_w0.jsonl`, `w1.jsonl`):** Resumable `--deep-repair --fibre-timeout 420 --cpp-timeout 300 --pari-height 5000 --g0-pmax 500 --max-r4-B 500 --max-effort 8 --require-nice` ($\le 2$ workers at `nice 19`; first ~60 W0 jobs pre-crash used `--fibre-timeout 600`). Pre-crash wrote `321` (W0) + `235` (W1) = `556` valid JSONL rows; post-crash resume cleanly skipped all `556` completed jobs and completed the remaining `120` (W0, `wall = 6905.5 s`, `cpu = 6615.4 s`, exit 0) and `201` (W1, `wall = 13028.6 s`, `cpu = 12600.6 s`, exit 0).
- **Integrity (`audit_v2.py`):** All `16/16` frozen v1 files verified untouched; `6,125` raw JSONL lines parse cleanly with `0` duplicates, `0` missing jobs, and `0` `(job_idx -> gid, u)` mismatches.

---

## 3. Reclassified Closure Accounting & Open-Fibre Audit

### 3.1 Final Reclassified Closure Table (`5,248` Scheduled Jobs = `5,888` Expanded Slots)

| Final Disposition | v1 Jobs | **v2 Jobs** | **% of 5,248** | v1 Slots | **v2 Slots** | **% of 5,888** | Status |
|---|---:|---:|---:|---:|---:|---:|---|
| `sieved` (full rank & saturated) | 3,015 | **3,015** | 57.45% | 3,289 | **3,289** | 55.86% | Closed (MW box) |
| `locally_obstructed` (genus-1) | 1,283 | **1,287** | 24.52% | 1,496 | **1,503** | 25.53% | Proved empty ($\mathbb{Q}_v$) |
| `sha2_proved_empty` | 625 | **621** | 11.83% | 720 | **713** | 12.11% | Proved empty ($\Sha[2]$) |
| `genus0_obstructed` (standalone) | 52 | **54** | 1.03% | 62 | **65** | 1.10% | Proved empty ($\mathbb{Q}_v$) |
| `all_improper` | 38 | **38** | 0.72% | 41 | **41** | 0.70% | Identically improper |
| `rank0_closed` | 34 | **34** | 0.65% | 43 | **43** | 0.73% | Proved complete (torsion) |
| `genus0_sieved` | 30 | **30** | 0.57% | 35 | **35** | 0.59% | Closed (`p_max=500` + deg) |
| `genus0_obstructed+genus0_sieved` | 3 | **3** | 0.06% | 3 | **3** | 0.05% | Closed |
| **Subtotal: Closed (proof or box)** | 5,080 | **5,082** | **96.84%** | 5,689 | **5,692** | **96.67%** | **Closed** |
| `sieved_subrank` (known subgroup) | 63 | **63** | 1.20% | 76 | **76** | 1.29% | Partial (subgroup sieved) |
| **Subtotal: Closed or Subrank-Sieved** | 5,143 | **5,145** | **98.04%** | 5,765 | **5,768** | **97.96%** | |
| `unpointed_quartic` | 48 | **48** | 0.91% | 48 | **48** | 0.82% | Open |
| `timeout` (fibre timeout, both passes) | 27 | **27** | 0.51% | 33 | **33** | 0.56% | Open |
| `unpointed_adjoint` | 21 | **19** | 0.36% | 33 | **30** | 0.51% | Open |
| `exception` (retained C++ `TimeoutExpired`) | 9 | **9** | 0.17% | 9 | **9** | 0.15% | Open |
| **Subtotal: Unsieved and Unresolved** | 105 | **103** | **1.96%** | 123 | **120** | **2.04%** | |
| **TOTAL SCHEDULED** | **5,248** | **5,248** | **100.00%** | **5,888** | **5,888** | **100.00%** | **0 missing** |

### 3.2 Reclassified Breakdown by Bidegree Class and Pencil Degree $k$ (`5,248` Jobs)

| Slice | Total | `sieved` | `loc_obs` | `sha2` | `g0`/`rk0`/`imp` | `subrank` | `unpt` | `to`/`exc` | % Closed |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `min_bd == 2` | 4,608 | 2,764 | **1,086** | **500** | 136 | 51 | 48 | 23 | **97.35%** |
| `bd_4x4` | 384 | 25 | 201 | 121 | **18** | 0 | **19** | 0 | **95.05%** |
| `bd_7x4` | 256 | 226 | 0 | 0 | 5 | 12 | 0 | 13 | **90.23%** |
| $k = 6$ | 896 | 552 | 182 | 96 | 32 | 5 | 24 | 5 | **96.21%** |
| $k = 8$ | 2,432 | 1,473 | 640 | 198 | 72 | 28 | 9 | 12 | **97.99%** |
| $k = 10$ | 1,920 | 990 | **465** | **327** | **55** | 30 | **34** | 19 | **95.68%** |

### 3.3 Reclassification 1: Four Dyadic-Obstructed Quartics & Documented Dyadic Test Limit
In `audit_v2.py`, checking all `504` logged `sha2_proved_empty` quartics modulo `64`, `128`, and `256` independently confirms Sol-2's finding: **exact 4 jobs (`7` expanded slots)** pass mod `64` yet take **no square residue modulo `128`** on any primitive pair `(t, 1)` or `(1, 2t)` (`0` additional failures at mod `256`):

| Job | Orbits (`slots`) | $u$ | Primitive Ascending Coefficients $(c_0, c_1, c_2, c_3, c_4)$ | Mod 64 | Mod 128 |
|---:|---|---|---|:---:|:---:|
| `1176` | `k10_orb2, k10_orb3` (`2`) | `-5/3` | `(-65, 754, 14742, 754, -65)` | soluble | **empty** |
| `1381` | `k10_orb2, k10_orb3` (`2`) | `1/5` | `(-9, -58, -42, -58, -9)` | soluble | **empty** |
| `1504` | `k10_orb2, k10_orb3` (`2`) | `-3/5` | `(-209, -5918, -13002, -5918, -209)` | soluble | **empty** |
| `2244` | `k10_orb5` (`1`) | `-7/4` | `(-65, 754, 14742, 754, -65)` | soluble | **empty** |

- **Documented limit of frozen `orb10_model.py` (left untouched per v1 freeze rule):** `quartic_local_obstruction` (line 1328) caps its direct dyadic residue scan at $2^6 = 64$, and `_qp_soluble_affine_quartic` (lines 1679–1727) conservatively returns `True` when undecided branches reach `max_depth = 14`. Consequently `certify_quartic_sha2_empty` proved $C(\mathbb{Q}) = \emptyset$ by Kummer exclusion without establishing $\mathbb{Q}_2$-solubility, mislabelling these 4 locally empty curves as $\Sha[2]$. All `621` remaining $\Sha[2]$ jobs (`500` quartics + `121` adjoints; `713` slots) were independently verified locally soluble everywhere and globally Kummer-excluded by Sol-2. Any future reuse (e.g. Orb 13/15) must raise the direct dyadic check to at least mod 256 (or exact $\mathbb{Q}_2$-solubility without depth-cap acceptance) before assigning a $\Sha[2]$ label.

### 3.4 Reclassification 2: Jobs `1676` and `1679` Closed as `genus0_obstructed`
Using Sol-2's explicit polynomial maps (`../../sol2/orb10-ref/conic_maps.json`), `audit_v2.py` independently verified both `u = -6` `(4, 4)` adjoint fibres directly against `Orb10Model`:

| Job | Orbits (`slots`) | $u$ | Geometric Genus | Conic Identity $\pmod H$ | Local Obstruction | Affine Rat. Singularities | Rational $\mathbb{P}^1\times\mathbb{P}^1$ Boundary |
|---:|---|---|---:|---|---|---:|---|
| `1676` | `k10_orb6, k10_orb11` (`2`) | `-6` | `0` | $10X^2 - 530Y^2 - 795Z^2 \equiv 0$ | No primitive sol mod `9` | `0` | `r=inf, s=-4`: improper in both markings (`(inf,inf)` not on curve) |
| `1679` | `k10_orb12` (`1`) | `-6` | `0` | $5X^2 - 3Y^2 - 10Z^2 \equiv 0$ | No primitive sol mod `9` | `0` | `s=inf, r=2`: improper (`(inf,inf)` not on curve) |

Because the rational map extends across every point of the smooth projective normalization, neither curve carries a proper rational point. Moving `1676` and `1679` (`3` slots) from `unpointed_adjoint` to `genus0_obstructed` reduces the unsieved/unresolved count from `105` to **`103`** jobs (`123` to **`120`** slots).

### 3.5 Mordell–Weil Rank Distribution & Survivor Audit (`3,112` Pointed Elliptic Fibres)

| Rank found (`rk_found`) | Fibres (`sieved` + `subrank` + `rk0`) | Executed Box Radius $B$ | Target Labels Sieved |
|---:|---:|---|---:|
| 0 | 34 | torsion only (exact) | exact torsion |
| 1 | 770 | `B=10000`: 770 | `182,449,122` (`1.82e8`) |
| 2 | 1,404 | `B=10000`: 1,404 | `5,306,930,653,266` (`5.31e12`) |
| 3 | 761 | `B=1000`: 761 | `47,815,651,813,968` (`4.78e13`) |
| 4 | 139 | `B=500`: 62; `B=128`: 77 | `510,182,098,402,600` (`5.10e14`) |
| 5 | 3 | `B=32`: 3 | `20,885,231,250` (`2.09e10`) |
| 6 | 1 | `B=16`: 1 | `7,748,807,814` (`7.75e9`) |
| **Total** | **3,112** | | **`563,333,497,358,020` (`5.6333e14`)** |

- **Survivor accounting:** `53,960` first-stage C++ survivors = **`8`** secondary modular rejections (`n_local_survs - n_exact_checked`; `verify_sieve_survivors` computed the count without serializing a separate JSON key) + **`53,952`** exact $\mathbb{Q}$ / Laurent-series checks, `0` unresolved boundaries, `0` seven-squares.

### 3.6 Narrowed Audit of All `166` Partial / Open Jobs (`63` Subrank + `103` Unsieved)
- **63 `sieved_subrank` jobs (`76` slots, `2.338e11` labels sieved on known subgroup):** `rk=(1,3) found=1 B=10000` (`15`), `rk=(2,2) found=1 B=10000` (`8`), `rk=(2,4) found=2 B=10000` (`12`), `rk=(3,3) found=2 B=10000` (`27`), `rk=(3,5) found=3 B=1000` (`1`).
- **48 `unpointed_quartic` jobs (`48` slots):** `45` completed the Pass 2 `pari_height=5000` + deep-descent check (locally soluble, Jacobian rank gap left $\Sha[2]$ inconclusive); **3 quartics (jobs `536`, `564`, `618`) timed out on Pass 2 repair** and therefore did **not** complete that check.
- **19 `unpointed_adjoint` jobs (`30` slots):** `18` completed the Pass 2 repair check without pointing or ruling closure; **1 adjoint (job `3029`, `k10_orb6/11 u=8`) timed out on Pass 2 repair** and did **not** complete that check.
- **27 `timeout` jobs (`33` slots):** `12` in `(7,4)`, `6` in `(2,6)`, `3` in `k=6 (2,2)`, `2` in `k=8 (2,3)`, and one each in `k=8 (2,2)/(2,4)/(4,2)` and `k=10 (2,3)`.
- **9 retained `exception` jobs (`9` slots):** `1058, 1468, 1915, 2541, 2571, 3286, 3327, 3764, 4036`. Every logged error string is `TimeoutExpired(['/tmp/orb10_sieve'], 240.0)` in Pass 1 (and `300.0` in Pass 2 on `3764`; the other `8` hit the `420 s` fibre timeout in Pass 2). The retained exception records establish C++ sieve timeout type (`0` algebraic/code exceptions) and do **not** record a rank field.

---

## 4. Curve #52 Octic Proof & Physical-Cell Small-Twist Census

### 4.1 Exact Symbolic Proof for All `19` Low-Degree (`sqf_deg <= 8`) Genus-0 Occurrences
Across all `33` `genus0_sieved` components (`109` target factorizations), `sqf_deg` takes values `{8: 19, 12: 82, 20: 8}`. All `8 / 8` distinct `sqf_deg == 8` octics (`19 / 19` occurrences) satisfy $(cx+d)^8 P_{52}((ax+b)/(cx+d)) = \lambda_i p_i(x)$ with $\lambda_i \in (\mathbb{Q}^\times)^2$ for Curve #52's primitive seventh-cell octic $P_{52}(x) = 1168x^8 + \dots + 73$ (verified by both `report_audit.py` and Sol-2):

| ID | Occurrences | Sample Fibre & Target (`tot_deg`, `sq_deg`) | Exact $\mathrm{PGL}_2(\mathbb{Q})$ Matrix $(a, b, c, d)$ | $\det M$ | $\sqrt{\lambda_i}$ |
|---:|---:|---|---|---:|---:|
| 0 | 8 | `k8_orb12 u=inf :h` (32, 12); `k8_orb5 u=1/4 :h` (12, 2) | `(1, 0, 0, 2)` | 2 | 4 |
| 1 | 3 | `k10_orb6/11 u=inf :b` (40, 16); `k10_orb1 u=0 :h` (28, 10) | `(-1, 2, 2, -2)` | -2 | 4 |
| 2 | 2 | `k8_orb13 u=inf :h` (28, 10); `k10_orb6/11 u=-7 :b` (32, 12) | `(-1, -1, 1, 2)` | -1 | 1 |
| 3 | 2 | `k10_orb12 u=inf :b` (40, 16); `k8_orb7 u=-5/2 :b` (40, 16) | `(-1, 1, 4, -2)` | -2 | 4 |
| 4 | 1 | `k10_orb17 u=-3 :b` (48, 20) | `(3609, -8, -2900, 1)` | -19591 | 1 |
| 5 | 1 | `k8_orb13 u=-5/2 :h` (40, 16) | `(3, -1, -2, 0)` | -2 | 4 |
| 6 | 1 | `k10_orb10 u=-5/3 :b` (48, 20) | `(-685, -4, 4498, 13)` | 9087 | 1 |
| 7 | 1 | `k10_orb10 u=-7/4 :b` (56, 24) | `(-268229, -5, 408326, 8)` | -104202 | 4 |

### 4.2 Small-Twist ($s \le 10^{12}$) Census Using Physical-Cell Deduplication & Exact Curve #52 Matching
In v1, deduplicating by `(dihedral_canon(grid_prim), cell_letter)` merged distinct physical cells on `312` positive keys because $D_4$ rotation can move a different value into the same letter slot, and centre-only matching over-attributed grids to Curve #52. Adopting Sol-2's physical-cell key `(dihedral_canon(grid_prim), marked_cell_value)` (unique since all 9 entries are distinct) and **exact dihedral Curve #52 grid matching** at `|n|, |b| <= 150` (`audit_v2.py`, matching Sol-2 identically):

| Logged Small-Twist Hits (`s <= 10^12`, `|centre| <= 10^25`, Physical-Cell Dedup) | Positive (`proper_pos`) | Signed (`signed_neg`) |
|---|---:|---:|
| **Unique marked grids** | **988** | **552** |
| Exact Curve #52 dihedral grid match (`bound = 150`) | **197** | **105** |
| *Of remaining: centre match only (kept inside unmatched below)* | *34* | *24* |
| **All entries without an exact bounded Curve #52 grid match** | **791** (`498` `b/h` + `293` `e`) | **447** (`191` `b/h` + `256` `e`) |
| Unmatched with $s \le 1{,}000$ (all cells / edge `b, h`) | **0** / **0** | **0** / **0** |
| Unmatched with $s \le 10^6$ (all cells / edge `b, h`) | 27 / 15 | 18 / 6 |
| Unmatched with $s \le 10^9$ (all cells / edge `b, h`) | 209 / 126 | 109 / 32 |
| **Unmatched repeated $s \le 10^{12}$ across $\ge 2$ distinct centres (all cells / edge `b, h`)** | **0** / **0** | **0** / **0** |
| **Cross-sign (`positive ∪ signed`) unmatched repeated $s$ across $\ge 2$ distinct centres** | **0** (all cells) / **0** (edge `b, h`) | — |

The qualitative observation for the recorded core boxes (`|n_i| <= 8/3/2/1`) and genus-0 scans (`small_s_max = 40`) is unchanged: **zero** unmatched hits at $s \le 1{,}000$ and **zero** repeated $s \le 10^{12}$ across distinct centres.

---

## 5. Corrected Per-Fibre Timing Breakdown & Orb 13 / Orb 15 Projection

### 5.1 CPU, Wall, and Exception-Attempt Accounting
Killed `timeout` children omit `cpu_sec`, and all `13` `TimeoutExpired` exception attempts (`12` Pass 1 at `240 s` C++ limit / `360 s` fibre cap; `1` Pass 2 at `300 s` C++ limit / `420 s` fibre cap) omit both `cpu_sec` and `elapsed`. Methodological notes:
- The Pass 2 post-restart phase row imputes timeout CPU with the post-restart successful-attempt ratio `0.9770` (`5.409 h`), while the combined estimate uses `0.9640` from the logged post-restart OS `RUSAGE_CHILDREN` totals (`19,216.0 s / 19,934.1 s`, recorded as constants in `report_audit.py`).
- The `13` exception attempts have C++ timeout limits summing to **`3,180 s` (`0.883 h`)** and configured whole-fibre caps summing to **`4,740 s` (`1.317 h`)**, giving **`30.226 + 1.317 = 31.543 h`** as a cap-based total allowance (with `~25.5–31.5 h` as an estimate range, well under ~80 CPU-h). Because the timeout handler kills the Python child directly, CPU spent by any surviving C++ descendant could escape cap-based accounting.

| Phase | Scheduled ($n$) | `ok` / `to` / `exc` | `ok` CPU/Wall | `cpu_rec` (h) | `cpu_est` (h) | `cpu_cap` (h, excl. exc) | Worker Wall Sum (h, excl. exc) |
|---|---:|---|---:|---:|---:|---:|---:|
| Pass 1 (heavy load ~100) | 5,248 | 5,171 / 65 / 12 | 0.4589 | 10.074 | 13.057 | 16.574 | 28.450 |
| Pass 2 pre-crash (heavy load) | 556 | 501 / 54 / 1 | 0.6891 | 1.604 | 6.118 | 8.154 | 8.878 |
| Pass 2 post-crash (low load ~3.5–9) | 321 | 288 / 33 / 0 | 0.9770 | 1.648 | 5.409 | 5.498 | 5.536 |
| *Pass 2 post-crash logged OS `RUSAGE`* | *321* | *W0: 120, W1: 201* | *0.9640* | — | ***5.338 (OS)*** | — | *5.537 (OS)* |
| **Combined (excl. 13 exc records)** | **5,248** | | | **13.326** | **24.534** | **30.226** | **42.865** |
| **Exception-attempt allowance (`13` attempts)** | *13* | *12 P1 + 1 P2* | | *omitted* | *+0.883 h (C++ lim)* | **+1.317 h (fibre cap)** | *+0.883–1.317 h* |
| **Combined Cap-Based Allowance** | **5,248** | | | — | **~25.5 h (est)** | **31.543 h** | **~44.2 h** |

### 5.2 Corrected Per-Fibre Timing Table (Scheduled-Job Denominators)

| Grouping | Scheduled $n$ | `cpu_rec` Mean (Scheduled Denom.) | `cpu_est` Mean | `cpu_cap` Mean (excl. exc) | `wall` Mean (Med) |
|---|---:|---:|---:|---:|---:|
| **All scheduled jobs (Pass 1 + Pass 2)** | **5,248** | **9.14 s** (med 1.81 s) | **16.83 s** | **20.73 s** | **29.40 s** (4.00 s) |
| **Per expanded `(orbit, u)` slot** | **5,888** | **8.15 s** | **15.00 s** | **18.48 s** | **26.21 s** |
| **Pass 1 only (all scheduled)** | 5,248 | **6.91 s** (`ok`-only `7.01 s`, med `1.40 s`) | 8.96 s | 11.37 s | 19.52 s (3.63 s) |
| **Pass 2 only (all repair jobs)** | 877 | **13.35 s** (`ok`-only `14.84 s`, med `0.62 s`) | 47.93 s | 56.04 s | 59.17 s (1.07 s) |
| Bidegree `min_bd == 2` | 4,608 | 6.89 s (med 1.48 s) | 12.95 s | 15.51 s | 22.11 s (3.61 s) |
| Bidegree `(4, 4)` (adjoint) | 384 | 2.43 s (med 1.30 s) | 3.18 s | 3.52 s | 12.91 s (5.10 s) |
| Bidegree `(7, 4)` (adjoint) | 256 | 59.81 s (med 18.17 s) | 107.11 s | 140.67 s | 185.42 s (74.32 s) |
| Pencil degree $k = 6$ | 896 | 10.48 s (med 2.32 s) | 15.79 s | 18.38 s | 24.99 s (3.82 s) |
| Pencil degree $k = 8$ | 2,432 | 4.86 s (med 1.32 s) | 10.95 s | 13.50 s | 20.04 s (3.57 s) |
| Pencil degree $k = 10$ | 1,920 | 13.93 s (med 2.02 s) | 24.77 s | 31.00 s | 43.32 s (5.00 s) |

### 5.3 Per-Fibre Timing by Mordell–Weil Rank (Single-Component Sieved / Rank-0 Fibres)

*(Note: `sieve_wall` logs only the **successful** C++ sieve call; `other_wall = wall - sieve_wall` therefore includes **both** Sage model/rank/saturation work **and** any failed backoff sieve trials — notably `B = 500` timeouts before `B = 128` at rank 4 and `B = 64` before `B = 32` at rank 5!)*

| Rank | $n$ | `cpu` Mean (Med, p95) | `wall` Mean | `sieve_wall` (Success) | `other_wall` (Model + Failed Backoff) | Executed $B$ |
|---:|---:|---:|---:|---:|---:|---|
| 0 | 34 | 0.72 s (0.39 s, 2.06 s) | 9.03 s | 0.00 s | 9.03 s | torsion |
| 1 | 770 | 3.56 s (1.14 s, 3.45 s) | 11.19 s | 0.32 s | 10.87 s | `10000` (770) |
| 2 | 1,404 | 5.38 s (2.80 s, 12.46 s) | 16.49 s | 2.62 s | 13.87 s | `10000` (1,404) |
| 3 | 761 | 7.48 s (3.55 s, 29.20 s) | 22.62 s | 3.49 s | 19.13 s | `1000` (761) |
| 4 | 139 | 204.13 s (214.70 s, 381.19 s) | 242.22 s | 86.99 s | 155.23 s | `500` (62), `128` (77) |
| 5 | 3 | 399.66 s (398.40 s, 418.72 s) | 399.74 s | 88.63 s | 311.11 s | `32` (3) |
| 6 | 1 | 191.20 s (191.20 s, 191.20 s) | 192.05 s | 191.13 s | 0.92 s | `16` (1) |

### 5.4 Implications & Projection for Orb 13 / Orb 15 (Item 3b vs Sol `#12704`)
Sol's Item 6 budget envelope for `neon/stage2_ns_parallel_k10_pencils_155.json` (`155` shared $k=10$ orbits = `19,840` slots at $h(u) \le 10$) is **`10.89 CPU-s/slot`** at `60 CPU-h` (Orb 13 alone) or **`21.77 CPU-s/shared slot`** at `120 CPU-h` combined with a shared elliptic-model base pass:

1. **Measured bottlenecks on Orb 10:** Within `min_bd == 2` (`4,608` jobs), `4,473` non-heavy jobs (`97.1%`) averaged `5.85 s` est (`6.64 s` cap), while just `135` heavy jobs (`2.9%`: rank $\ge 4$, timeouts, exceptions) accounted for **`56.2%` of estimated CPU (`58.4%` cap-based)** largely because rank 4 attempted `B = 500` before backing off to `B = 128`. Separately, the `256` `(7, 4)` adjoints (`4.9%` of jobs) consumed `107.11 s` est / `140.67 s` cap per job (vs `3.18 s` est / `3.52 s` cap on `(4, 4)` adjoints).
2. **Projection (NOT a measurement) under a modified rank-4 policy:** Starting rank 4 directly at `B = 128` (which **shrinks the searched rank-4 box** relative to `B = 500`) with a 60–90 s fibre cap yields a **projection of ~6–7 CPU-s/slot** on quadratic-chart fibres. Because only `42 / 155` (`27.1%`) of the Orb 13/15 export are `(2, 2)` `sheet_invariant_22` while **`113 / 155` (`72.9%`) are `birational` $A + BW = 0$ pencils** with `(A, B)` max bidegrees `(2,3)..(4,4)`, **only an actual Orb 13/15 timing & closure pilot can establish achieved per-slot CPU time and closure rate** (confirming Sol's `#12704` gate; awaiting Chris's go-ahead after referee).
3. **Sharing the base pass:** On ranks 0–3, successful C++ sieving is `0.32–3.49 s` wall while model/rank/saturation dominates non-rank-4 time, so sharing the Weierstrass/rank/saturation pass across Orb 13 and Orb 15 remains high-leverage.

---

## 6. Frozen v2 Artifact Inventory & Replay

- **Frozen v1 manifest (`SHA256SUMS`):** `16 / 16` v1 files untouched (`6c35339c1e1a2706963abf94d0369a44106dcfd867682f076a1d717255c46a8f`).
- **New v2 freeze manifest (`SHA256SUMS-v2`):** Seals `RESULT-v2.md`, `audit_v2.py`, `audit_v2.out`, `runs/orb10_audit_v2.json`, plus `SHA256SUMS` and all `16` unchanged v1 files (`21` entries total).
- **Replay (1 core, SageMath 10.9; PARI CLI only via `/opt/homebrew/bin/gp`):**
  ```sh
  shasum -a 256 -c SHA256SUMS
  shasum -a 256 -c SHA256SUMS-v2
  /opt/homebrew/Caskroom/miniforge/base/envs/sage/bin/python audit_v2.py
  ```
