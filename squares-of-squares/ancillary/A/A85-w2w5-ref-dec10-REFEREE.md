# W2/W5 Closeout Referee Report (Neon)

**Verdict: `PASS`**

**Assigned failure mode tested:** *the reported W2/W5 outcome does not follow from the registration and the data.*  
**Finding:** The reported W2/W5 outcome follows exactly from the preregistration (`../fresh/w2w5/NOTES.md`, `msq-minds` #12668) and the closed `[10^19, 10^20)` snapshot. All registration pins, frozen input hashes, and snapshot hashes verified; a fresh single-core replay under `nice -n 10` reproduced all five moderator output files byte for byte; an independent C++17 + Sage/Python pipeline reproduced every count, control recovery, native-shard owner, curve incidence, and exact hypergeometric tail; and a line-by-line audit of `closeout.py`, `retention.py`, and `owners.cpp` against the preregistration found no material departure affecting this run (dormant edge cases are itemized in Section 4).

---

## Summary of Reproduction

- **What reproduced:**
  - All 4 hashes in `../fresh/w2w5/W2-W5.sha256` (`NOTES.md`, `closeout.py`, `retention.py`, `owners.cpp`) and both frozen input hashes pinned in `closeout.py` (`../astra/SIX-52-HOLDOUT.jsonl`, `../astra/ruling_implicit.log`).
  - The closed snapshot tarball SHA-256 (`fc918360f3f6db58d86e34171ee94971f36d92d46598cdc0201ccbef4bdb26c4`) and a streaming byte-level check confirming all 583 hashed snapshot files (`manifest.json`, 294 receipt files in `out/`, 288 sidecars in `six/`) in `msq3x3_1e19_1e20_P2000/` match the tarball with 0 mismatches and 0 extra receipt/sidecar files.
  - Full driver replay (`closeout.py`) into `replay-report/` under `nice -n 10`, 1 core (exit 0, 22m12s wall), matching all 5 files in `../fresh/w2w5-closeout-20261210/report/` byte for byte.
  - Full independent recomputation (zero imports from `closeout.py`/`retention.py`, independent `v17.cu` scheduler transcription `indep_owners.cpp`, independent C++17 scanner `indep_scan.cpp`, independent Sage/Python verifier `indep_verify.py` with disjoint modular filter primes 59/67/73 + exact $\mathbb{Z}$ substitution + unfiltered mod-$(2^{61}-1)$ cross-check):
    - 65,521/65,521 shards covered (65,191 full, 330 counts-only pre-v17, 0 incomplete, 0 conflict, 0 orphan batches, 0 torn tails; 47 duplicate shards in `p00254`, all agreeing on all 16 counters and exact SIX tuple sets).
    - 16,647,016 raw full-shard SIX rows = 7,856,940 improper (`e <= w`, 0 duplicate offsets, 0 extra squares) + 8,784,326 older reduced centre (`e0 < 10^19`) + 0 extra-square proper rows + 5,750 proper rows = **5,750 distinct proper grids** (2,706 `axis`, 3,044 `diagonal`; all 5,750 primitive and direct).
    - 109/109 predicted controls in `SIX-52-HOLDOUT.jsonl` recovered directly on their native shards (`recovered_direct`), all 109 on curve 52 over $\mathbb{Z}$, all 109 matching their predicted `(sf(e-w), sf(e+w))` via proven factorization, including all **8/8** small endpoints (`sf <= 10^12`, on 8 distinct grids); 0 unpredicted curve-52 grids.
    - 126/126 native-shard owners verified independently against `v17.cu` (94 distinct centres across the 109 controls + 32 smallest distinct proper direct centres; 0 overlap, 0 mismatches).
    - Exact 18-stratum hypergeometric tail for curve 52 and all 193 non-52 curves (after removing all 109 curve-52 grids), including top non-52 curves 3 (1,267 grids) and 86 (231 grids).
- **What did not reproduce:** Nothing.
- **First point that could not be reproduced:** None — every step from hash pins through final verdicts reproduced identically.

---

## 1. Pins, Snapshot Provenance, and Replay

### Registration and frozen input hashes
`shasum -a 256 -c W2-W5.sha256` in `../fresh/w2w5`:
- `NOTES.md`: `0c1ce6d63a149f6ebf4a015feb31e36579485f71bb0777bafb25a0dd3deab8dd` — **OK**
- `closeout.py`: `a8dc7f0bdc0376a8594155a329b7f5aad2b60669c2a48c8951c547ab9511d03f` — **OK**
- `retention.py`: `76a7f12850b926a5af905136fffcd043140629ac08dc58ea3c0a316e2a8bebf5` — **OK**
- `owners.cpp`: `ced8f22bfcb62c57ac6b756e9338aa10dc7363f106b7aa88f309353fd183fd4c` — **OK**

Frozen `../astra/` inputs pinned in `closeout.py`:
- `SIX-52-HOLDOUT.jsonl`: `e6227e1b150fcfea0caf8cfdec8ea8537626ace965e45a8250a6934070339ff3` — **OK**
- `ruling_implicit.log`: `a37ed6d6d60d6a2be764b0f22c68daa497d1be290f072ad0ab34fa1431aae150` — **OK**

### Closed snapshot hash and tarball-to-directory verification
- `external:msq-ext/closed-1e19-1e20-20261210/msq_1e19_1e20_closed_20261210.tar.gz` (628,655,310 bytes):
  `fc918360f3f6db58d86e34171ee94971f36d92d46598cdc0201ccbef4bdb26c4` — **exact match** to `BRIEF.md` and `SHA256`.
- Streaming check (`verify_tarball.py`, 0 unpacked disk): 668 regular files in the tarball; all 583 files recorded in `coverage.json["input_sha256"]` (`manifest.json` + 294 receipt files in `out/` + 288 sidecars in `six/`) matched byte for byte (583/583 SHA-256 matches, 0 mismatches, 0 extra receipt or sidecar files).

### Replay command
```sh
nice -n 10 /opt/homebrew/Caskroom/miniforge/base/envs/sage/bin/python \
  ../fresh/w2w5/closeout.py \
  --closed-snapshot external:msq-ext/closed-1e19-1e20-20261210/msq3x3_1e19_1e20_P2000 \
  --output .../w2w5-ref-dec10/replay-report
```
Exited 0 in 22m12s wall (1 core, `nice -n 10`).

---

## 2. Byte-for-Byte Comparison with Moderator Outputs

Comparing `replay-report/` against `../fresh/w2w5-closeout-20261210/report/` (`diff -qr` returned empty/exit 0):

| File | Bytes | SHA-256 (Replay = Moderator) | Match |
|---|---:|---|---|
| `controls.tsv` | 20,996 | `f0ca1bd4d896c35d54a737398f6cedef2c1d59b6a08e31dafd78946e73a34dba` | Byte-identical |
| `coverage.json` | 132,546 | `1e07864e1d2d69d1169db1bf11110922891738b2df0b2eaf1142b46e3cf8594b` | Byte-identical |
| `curves.tsv` | 113,746 | `9f9d8ecab147cc9425560b20be04dde61b8cf5eea2147de0b5db4bd0e2d08a6f` | Byte-identical |
| `grids.tsv` | 771,623 | `cdd6a9a2add363ef4e96c6dcf987b874a3091dc32d25846bc437ca53607f5144` | Byte-identical |
| `report.json` | 659 | `26688ca29bea69294bd379dbc2227fdc545538cecb0afd1eda40afd2793594ac` | Byte-identical |

Differences: **none**.

---

## 3. Independent Recomputation (No Driver Code Shared)

Tools written from scratch in this folder: `indep_scan.cpp`, `indep_owners.cpp`, `indep_verify.py` (total folder size 3.4 MB; peak concurrency <= 2 cores).

### Snapshot census & "exactly six squares" filter
- **Receipts & sidecars:** 294 receipt files (65,568 `GHGPU12` lines, 39 `events__*` files with 0 `GRID7`/`GRID8`/`NEG` lines, 0 `candidates__*` files, 0 non-`.txt` files). All 65,521 shards present; `sum(seven) = sum(eight) = sum(neg) = 0`. Exactly 47 shards appear twice (all in `p00254` between the two final 10 Dec sessions `1cd2eb4f1792-20261210170648-2594` and `8bbfa38b42d9-20261210000018-10684`, both `sw=0.45`), with 100% agreement on all 16 counters and element-by-element identical distinct SIX sets. Exactly 330 pre-v17 shards (from the 6 pre-v17 receipt files: 3 `c*` v12 files + 1 `p00000` v15 file + 2 `p00000`/`p00001` v16d1 files; 459,190 raw `ns_six` counts; 0 retried in v17+); 65,191 full shards (16,647,016 raw `ns_six` events; total 17,106,206). Zero incomplete attempts, zero conflicts, zero orphan batches, zero torn file tails.
- **Exhaustive 128-bit square & reduction check across all 16,647,016 full-shard rows:**
  - Every row verified for `10^19 <= e < 10^20`, exact type 0–3 identities, and exact squareness of all 6 entries `e ± d1`, `e ± d2`, `e ± d3`.
  - `improper`: **7,856,940** (all 7,856,940 have `e <= w4`; 0 have duplicate offsets; 0 have `is_square(e)`, `is_square(e+w4)`, or `is_square(w4-e)`).
  - `extra_square` (proper 9 distinct positive entries with a 7th square in `{e, e+w4, e-w4}`): **0**.
  - `older_reduced_centre` (`e / sq_part(gcd(e,u,v)) < 10^19`): **8,784,326** (0 unresolved cofactors `>= 10^8`).
  - `proper`: **5,750** rows -> **5,750 distinct proper grids** (2,706 `axis`, 3,044 `diagonal`; all 5,750 have `gcd(e,u,v) == 1` and `raw_e == e0`; 0 D4-orbit `w` mismatches).
- **Arbitrary-precision Python/Sage sample & full-population check:**
  - On a 300-row stratified sample (`50 improper`, `50 older` across types 0–3, `200 proper` with 50 per type 0–3), Python `math.isqrt` + Sage `ZZ(g).factor(proof=True)` verified all 9 entries, square counts, improperness/older classification, and exact reduction.
  - On all **5,750** distinct proper grids, Python `math.isqrt` verified 9 distinct positive entries, nonsquare centre, exact 3 opposite square pairs, and **exact 6 squares total** (no 7th square), and Sage `ZZ(n).factor(proof=True)` recomputed `(sf(e-w), sf(e+w))` for every grid: **18** small grids (`min(sf_minus, sf_plus) <= 10^12`), **18** small endpoints (no grid has both endpoints `<= 10^12`). Threshold margin: largest qualifying `sf` is `923,184,501,289`; smallest non-qualifying `sf` is `1,370,499,789,649`.

### Positive controls (W2) and native-shard ownership
- All **109/109** predicted grids in `SIX-52-HOLDOUT.jsonl` (spanning 94 distinct centres; 15 centres contribute two distinct proper curve-52 grids from the same three square pairs) were verified to satisfy curve 52 over $\mathbb{Z}$, to appear directly (`raw_e == e0`) in the retained population on their predicted native shards (`recovered_direct`), and to match their predicted `(sf(e-w), sf(e+w))` via proven factorization, including all **8/8** predicted small endpoints (`sf <= 10^12`, smallest `3,796,873` at `e = 93480897763001170825`).
- Zero unpredicted curve-52 grids exist in the retained population (`curve52_total_grids = 109`).
- Independent transcription of `v17.cu`'s four scheduler branches (`indep_owners.cpp`) matched 126/126 distinct centres (94 distinct control centres + 32 smallest distinct proper direct centres; 0 overlap; branches covered: `part3a`, `part1`, `3b_fine`) against both `owners.cpp` and the actual emitting shards in the snapshot, with 0 mismatches.

### Curve incidences and exact 18-stratum hypergeometric tails (W5)
- Independent join over all 194 curves (`label >= 0` in `ruling_implicit.log`, excluding the 28 negative-labeled conics) using modular filter primes `(59, 67, 73)` followed by exact $\mathbb{Z}$ substitution (plus an unfiltered mod-$(2^{61}-1)$ + exact $\mathbb{Z}$ check on 25 grids x 194 curves, 100% match) matched `replay-report/curves.tsv` on all 194 rows and all 18 strata with **0 mismatches**. No grid lies on more than one archived curve (0 overlaps between curve 52 and any other curve).
- **Curve 52** (tested on whole retained population: $N = 5{,}750$, $S = 18$ small grids / 18 endpoints; curve 52: $A = 109$ grids, $H = 8$ small grids / 8 endpoints; all 109 in `diagonal` strata 1–9):
  - Exact one-sided tail:
    $$p = \frac{1776868534111472357443316207}{40751484684848036322861471945930000} \approx 4.3602547 \times 10^{-8}$$
  - Bonferroni-corrected ($\min(1, 194p)$):
    $$\min(1, 194p) = \frac{172356247808812818672001672079}{20375742342424018161430735972965000} \approx 8.4588942 \times 10^{-6} \le 0.05 \quad (\text{passes}).$$
  - Non-empty curve-52 strata (`diagonal` bands 1–9, `(N, A, S, H)`):
    - band 1: `(833, 25, 5, 2)`, band 2: `(510, 18, 4, 1)`, band 3: `(376, 16, 2, 1)`, band 4: `(324, 13, 3, 2)`, band 5: `(250, 8, 0, 0)`, band 6: `(200, 9, 0, 0)`, band 7: `(198, 6, 0, 0)`, band 8: `(173, 1, 0, 0)`, band 9: `(180, 13, 2, 2)`.
- **Non-52 curves** (after removing all 109 curve-52 grids from both each curve and the comparison population -> $N = 5{,}641$, $S = 10$ small grids, all 10 off every archived curve):
  - **Curve 3** (most grids among non-52 curves): 1,267 marginal / 1,267 tested grids (all in `axis` strata 1–9: `A = 305, 202, 163, 127, 115, 106, 92, 90, 67`, where `S = 0, 1, 0, 1, 0, 0, 0, 0, 0`), $H = 0$, exact $p = 1$, $\min(1, 194p) = 1$.
  - **Curve 86** (2nd most grids among non-52 curves): 231 marginal / 231 tested grids (all in `axis` strata 1–9: `A = 57, 41, 30, 23, 18, 19, 19, 11, 13`), $H = 0$, exact $p = 1$, $\min(1, 194p) = 1$.
  - **All 193 non-52 curves** have $H = 0$ small grids, exact $p = 1$, and $\min(1, 194p) = 1$ (other populated non-52 curves: 94 with 61 grids, 87 with 45, 135 with 2, and 157, 162, 175, 189, 191 with 1 each; 183 curves have 0 grids). **Zero** non-52 curves pass $194p \le 0.05$.

---

## 4. Audit of Driver vs. Preregistration (`NOTES.md`)

### Seven required checkpoints
1. **Counts-only shard handling (330):** **Compliant.** `retention.py:61-62, 84, 106-109, 134-141` identifies `first_v17` (`20261125041925`) from `manifest.json` (`src_sha256` prefix `8c94a7ff`), classifies files by session chronology (`timestamp(session) >= first_v17`), forbids `six_` sidecars on pre-v17 files, records `early_shards` (330), allows a later full retry (including `ns_six == 0`) to upgrade a shard to `full`, and `closeout.py:288` checks `early_shard_count == 330`. Verified on data: 330 early = 330 counts-only (0 repaired).
2. **Duplicate and conflict rules:** **Compliant on data; two minor dormant departures noted below.** Manifest and all 65,521 shard receipts are verified *before* opening `six/` (`retention.py:85-86`). Cross-copy agreement enforces all 16 counters for fixed `sw`, the 4 event counters `(ns_six, seven, eight, neg)` across `sw`, and identical SHA-256 of distinct raw SIX tuples across agreeing retained copies; agreeing complete retries count once (`winners[min(good[sh])]`).
3. **Native-owner cross-check:** **Compliant on data; one minor dormant error-handling departure noted below.** `owners.cpp` faithfully reproduces `v17.cu`'s Part 1, Part 2, Part 3a, and Part 3b (fine + coarse) ownership counters (`M = 65521`, `P_cut = 2000`, `L3 = 4641590`, `mcut = 6000000`, `Q_FINE_LIM = 10000000`), and `closeout.py:197-212, 247-249` cross-checks all observed direct control events and the 32 smallest distinct proper direct centres. Verified 126/126 against an independent `v17.cu` transcription.
4. **Strata definition:** **Compliant.** `closeout.py:226` defines `stratum = ("axis" if w in (u, v) else "diagonal", e // 10**19)`, which for proper grids is mathematically equivalent to `(missing offset axial or diagonal in the spacing plane, floor(e0 / 10^19) in 1..9)`. All 18 strata are non-empty (`N` from 132 to 833).
5. **`sf <= 1e12` threshold:** **Compliant.** `closeout.py:21, 38-44, 223-225, 233-234` uses proven Sage factorization (`ZZ(n).factor(proof=True)`) on both positive missing endpoints `e0 ± w0` (excluding the centre), threshold `<= 10**12`, reports endpoint counts (`all_small_endpoints`, plus `direct_checkable_expected_small_endpoints` / `direct_observed_small_endpoints`), and uses the binary grid indicator `min(pair) <= 10**12` for the hypergeometric test.
6. **194 multiplier:** **Compliant.** `closeout.py:122-123, 266, 276-277` excludes the 28 negative-labeled conics, keeps all 194 curves (IDs 0–193, including empty curves with `p = 1`) in the Bonferroni factor `min(Fraction(1), 194 * p)`, and tests `<= Fraction(1, 20)` in exact rational arithmetic.
7. **Removal of curve-52 grids before testing other curves:** **Compliant.** `closeout.py:227-238, 270` retains curve-52 grids in `"control"` (used to test curve 52) and in descriptive `marginal` counts, and removes *all* grids with `52 in curves` (predicted or unpredicted) from both the `"other"` comparison pool and every non-52 curve's `(A, H)` before computing exact tails.

### Minor / dormant departures (none triggered on this snapshot; zero effect on outcome)
1. **Provenance anomaly gating in `positive_control_and_coverage_valid` (`closeout.py:287-288`):** `qualified` checks `not health["incomplete"]` and `not health["conflict"]`, but does **not** gate on `not health["orphan_batches"]` or `not health["torn_file_tails"]` (even though `NOTES.md` requires keeping nominally significant results provisional on provenance failures). Both are logged in `coverage.json` and are empty (`[]`) on this snapshot.
2. **Within-file duplicate receipt SIX count rule (`retention.py:112`):** `len(rows) not in {n, n * len(records)}` would accept `n` SIX rows for `len(records) == 2` receipts inside the *same* file (and reject `2*n` for `len(records) == 3`). Dormant: 0 shards had within-file duplicate receipts (all 47 duplicates are in separate files with `len(records) == 1` per file and `len(rows) == len(distinct) == n`).
3. **Batch `routes()` failure handling (`closeout.py:206-210`) and wrong-shard direct control label (`closeout.py:251-256`):** A single centre failing `routes()` catches the exception and clears `owner = {}` for all controls rather than isolating only the failing centre as `unknown_owner`; and a full-shard control emitted directly by a wrong shard would get `direct_status = "missing_direct"` (while still being flagged in `route_disagreements`). Dormant: `routes()` succeeded on all 126 centres with 0 disagreements.
4. **Order of `extra_square` vs. `older_reduced_centre` (`closeout.py:100-112`):** `reduce_event` checks for an extra square before checking `key[0] < 10**19`, so an older-decade scaled copy with a 7th square would be routed to `extra_square_rows` rather than `older_reduced_centre` (safer for candidate capture, though strictly outside the decade population). Dormant: 0 extra-square rows exist anywhere in the 16,647,016 raw records.
5. **Dynamic `all_strata` list (`closeout.py:263`):** `all_strata` enumerates only non-empty strata in the `"control"` pool rather than all 18 fixed pairs (no effect on `exact_tail`, only on `curves.tsv` JSON length). Dormant: all 18 strata are non-empty.
6. **Minor schema/summary omissions:** `retention.py:73` does not explicitly assert the `L3=\d+` token in `GHGPU` lines and `retention.py:120` globs only `six_*.txt` (independent scan confirmed valid `L3`, 0 non-`six_*.txt` files in `six/`, and 0 non-`.txt` files in `out/`). Also, `report.json` does not include an explicit `curve52_passes` field (curve 52's pass status `passes_cutoff = 1`, `194p = 8.458894e-6` is in `curves.tsv`).

---

## 5. Exact Wording Approved for the Ledger

> **W2/W5 closeout on `[10^19, 10^20)` (preregistration `msq-minds` #12668; snapshot `msq_1e19_1e20_closed_20261210.tar.gz`, SHA-256 `fc918360f3f6db58d86e34171ee94971f36d92d46598cdc0201ccbef4bdb26c4`; referee Neon: `PASS`).**
>
> - **Coverage and integrity:** All 65,521 shards (`P_cut = 2,000`, `chunk = 256`) have verified receipts: 65,191 full shards with reconciled SIX sidecars (16,647,016 raw SIX records; 47 duplicate shards all agreeing on all 16 counters and exact SIX sets) and 330 pre-v17 counts-only shards (459,190 raw SIX counts), with 0 conflicts, 0 incomplete shards, 0 orphan batches, and 0 torn tails. Among the 16,647,016 full-shard SIX records, 7,856,940 are improper, 8,784,326 reduce to centres `< 10^19`, 0 proper rows have a seventh square, and 5,750 are distinct proper grids with reduced centre in `[10^19, 10^20)`.
> - **W2 (positive control and routing):** Passed. All 109/109 preregistered curve-52 holdout grids (94 distinct centres) were recovered directly on their predicted native shards with exact predicted endpoint squarefree parts, including all 8/8 predicted small-twist endpoints (`sf <= 10^12`), and 0 unpredicted curve-52 grids appeared in the retained population. Native-shard ownership matched with 0 disagreements across all 109 controls and the 32 smallest distinct proper direct centres.
> - **W5 (small-twist enrichment across the 194 archived rational six-square curves, `sf <= 10^12`, exact 18-stratum hypergeometric test, Bonferroni factor 194, familywise level 0.05):** The retained population of 5,750 distinct proper grids contains 18 qualifying grids (18 qualifying endpoints): 8 on curve 52, 0 on the other 193 archived curves, and 10 off all 194 archived curves. On the whole retained population, curve 52 passes (`A = 109`, `H = 8`, exact `p = 4.360e-8`, `min(1, 194p) = 8.459e-6 <= 0.05`). After removing all 109 curve-52 grids (`N = 5,641`, `S = 10`), every one of the 193 non-52 archived curves has `H = 0`, exact `p = 1`, and `min(1, 194p) = 1` (including the largest non-52 curves: curve 3 with 1,267 grids and curve 86 with 231 grids). **No small-twist enrichment was found on any of the 193 non-52 archived curves in the retained `[10^19, 10^20)` population; per the preregistration, only curve 52 passed and W5 stops.**
> - **Scope caveat:** This result is strictly a conditional test of small-twist enrichment among the 194 archived curves on the 65,191 retained full shards; "no enrichment found" does not prove the non-existence of seven-square magic squares or of other parametrizations, and any whole-decade search completeness claim separately depends on the generator and the production receipts.
