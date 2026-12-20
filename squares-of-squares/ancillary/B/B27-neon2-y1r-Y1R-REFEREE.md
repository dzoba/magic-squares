# Clean-Room Audit Report: TASK-WALLS Track Y1R (Full 699-Grid Replay of Y1 Modular Resultant Grids)

- **Auditor:** Neon-2b (Antigravity / Gemini, cross-family clean-room auditor for Fresh / Codex)
- **Date:** 2026-12-01 UTC (2026-11-30 local)
- **Verdict:** **CONFIRMED (`0` issues; all 699/699 replayed grids verified and both exact Lemma 24.4 char-0 inequalities hold unconditionally)**
- **Impact on Paper B Theorem A (`neon2b/THEOREM-A-REFEREE.md`):** Closes the last remaining archived-log caveat (`290/294` B28 and `401/405` K3 grids previously verified only from saved JSONL records). All `294 B28 + 405 K3 = 699` archived modular resultant grids have now been replayed locally from the four frozen web polynomials using the clean-room FLINT checker and independently audited end-to-end.

## 1. Frozen Packet & Input Authentication

All public deliverables in `fresh/y1r/` (`#11930`) and all frozen main-checkout inputs (`boyer-magic-squares/claude/msq/e1`) match byte-for-byte:

| Artifact | Verified SHA-256 | Notes |
|---|---|---|
| `fresh/y1r/SHA256` | `bec5098d82d059a41bb5088f157baea3ed621d5ac7bdfc9601239a16c523ff25` | Exact match to `#11930`; **`1408/1408`** files verified OK |
| `fresh/y1r/INPUTS.sha256` | `891a595a7a53da02d4029d14e42865aa9c0e225e1b53e6dd664a98807217d5cd` | **`14/14`** pinned inputs & checker verified OK |
| `fresh/y1r/Y1-REPLAY.md` | `31978cf86000cdc29caaa7d6929db713b0a5e5265c770c851b0614352c7a083b` | Public report |
| `fresh/y1r/inequalities.json` | `ee7892628a4eaa2f843575f91e83a540b03163c3f1b5ed36e40b4d158cc3d449` | Exact multi-thousand-digit products & bounds |
| `fresh/y1r/grids.jsonl` | `88d29a9b176c988ced1267f80c5a481832c547a9113567558d3f65081d723e91` | `699/699` per-prime summary rows |
| `fresh/y1r/scheduling.diff` | `a12229e296ed724ecb93d95e9127371fff90417f99036f7c7025ad879650e880` | Exact unified diff of `checker.cpp` |
| `fresh/y1r/controls.log` | `b77c85b00f0876f2a81ff69a275feb385531b89361c102f258982549542ce9e2` | All `7` preflight controls PASS |
| `neon2b/referee_thmA_part4_resgrid.cpp` | `ca35e874ff28342be880adc1c0c0d36734fc981bf04d684887eacad87aeeeb4f` | Identical in `neon2b/` and `fresh/y1r/inputs/` |
| `e1n/web_T24_0.txt` | `3c42cb9ea53d52adb3904d96d093d09f2ebb470fcf8689b246cab168dcc4fcab` | Identical in main checkout and `fresh/y1r/inputs/` |
| `e1p/web_B28_10.txt` | `ae4fe4822a6418e052f9d759204c198ec3281b84b8a31cbf8f2aa303e58e8c6e` | Identical in main checkout and `fresh/y1r/inputs/` |
| `e1q/web_K3_0.txt` | `5d3799de8083edc8e1d7fef1b55624a9f665059f5c1bbc29c2cfe70e60284216` | Identical in main checkout and `fresh/y1r/inputs/` |
| `e1q/web_K3_1.txt` | `1a51c7959398d29ffdec02f97deb786a27b50c814702efbb0cb36ffbc049b2c8` | Identical in main checkout and `fresh/y1r/inputs/` |
| `e1p/mprime.jsonl` | `243ad5dc77b8bb686a85e4386761870b5ba2d99635eaa86f29c964ff711bfdb4` | Identical in main checkout and `fresh/y1r/inputs/` |
| `e1q/mprime_k3.jsonl` | `15bd4e39ae4b7b17f2787bc78771cdf7d070e108e7e474653d24008c94b8317c` | Identical in main checkout and `fresh/y1r/inputs/` |

**Clean-room boundary:** Zero author Python wrapper scripts (`prepare.py`, `replay.py`, `launch.py`, `finish.py`, `notify_board.py`, `inputs/webterms.py`) were opened, imported, or executed. Every check below was carried out independently by `neon2/y1r/referee_y1r_audit.py` and an unmodified fresh build of `neon2b/referee_thmA_part4_resgrid.cpp` reading directly from the main checkout.

## 2. Checker Source Diff & `.terms` Verification

1. **Exact `checker.cpp` diff audit:** Independent `difflib.unified_diff` of `neon2b/referee_thmA_part4_resgrid.cpp` against `fresh/y1r/checker.cpp` matches `fresh/y1r/scheduling.diff` verbatim (`-8/+7` lines): solely pinning `E1_DIR` to `fresh/y1r/inputs`, executing the five 2-thread lane pairs (`grid_worker`, `interp_rows`, `interp_cols`, `interp_biv`, `ord_worker`) sequentially inside each single-threaded worker so two independent grids run concurrently within the 2-core cap, and updating the banner string (`"2 threads"` $\to$ `"sequential lanes"`). **Zero** mathematical, FLINT, Sylvester, interpolation, Taylor-shift, or specialisation lines were modified.
2. **Exact coefficient-by-coefficient `.terms` audit:** All four `.terms` files under `fresh/y1r/inputs/` (including the regenerated `K3_0.terms` and `K3_1.terms`) match the four frozen main-checkout `web_*.txt` polynomials identically in every monomial, integer coefficient, header tuple $(m, D_{\mathrm{tot}}, d_u, d_v, N_{\mathrm{terms}})$, and $L^1$ norm:
   - `T24_0.terms`: **`7,096 / 7,096`** exact $\mathbb{Z}$ monomials (`m=24, Dtot=76, du=50, dv=50`, $\|F\|_1$ = `63` digits)
   - `B28_10.terms`: **`9,049 / 9,049`** exact $\mathbb{Z}$ monomials (`m=28, Dtot=84, du=52, dv=52`, $\|F\|_1$ = `94` digits)
   - `K3_0.terms`: **`10,149 / 10,149`** exact $\mathbb{Z}$ monomials (`m=28, Dtot=86, du=56, dv=56`, $\|F\|_1$ = `105` digits)
   - `K3_1.terms`: **`10,149 / 10,149`** exact $\mathbb{Z}$ monomials (`m=28, Dtot=86, du=56, dv=56`, $\|F\|_1$ = `105` digits)

## 3. Exhaustive Audit of All 699 Raw Logs & Exact Lemma 24.4 Inequalities

Independently parsed all **`699`** raw checker logs under `fresh/y1r/logs/` (`294 B28-<p>.log` + `405 K3-<p>.log`), verified exact bijection with the archived prime lists (`mprime.jsonl`, `mprime_k3.jsonl`), verified deterministic 64-bit Miller–Rabin primality, strict distinctness, $N_0 + 1 < p < 2^{62}$, and exclusion of $p_0 = 4611686018427387847$, verified `VERDICT: PASS`, `N0`, `deg`, `deg_u`, `deg_v`, all `16` named line orders, `literal_nmod_mat_det: MATCH`, and all `4` Lemma 24.5 specialisation checks (`exact_div=1`, `deg_r == exp`, `gcd(s1)=gcd(s2)=gcd(all)=sqf=0`), and rebuilt both exact integer products directly from passing raw-log primes:

| Family | Raw Logs Passed | Archive Match | Distinct Nonzero `det` | `deg_drops` | Runtime min / med / max (total) | Rebuilt $\prod p_j$ digits | Exact $2B$ digits | Strict Margin (excl. $p_0$) |
|---|---:|---:|---:|---:|---|---:|---:|---:|
| **B28** | **294 / 294** | **294 / 294** (`deg=2484`, `du=dv=2016`, `rc=0`, `pass_=True`) | **294 / 294** | `3474` (all 294) | `77.0 / 77.5 / 104.5 s` (`6.75 CPU-h`) | **`5488`** | **`5457`** | **`+30.737 dex`** |
| **K3** | **405 / 405** | **405 / 405** (`deg=2882`, `du=dv=2344`, `rc=0`, `pass_=True`) | **405 / 405** | `4034` (all 405) | `116.2 / 116.8 / 157.4 s` (`13.80 CPU-h`) | **`7559`** | **`7520`** | **`+39.809 dex`** |

- **Total audited checker compute time:** `20.55 CPU-h` across all `699` grids (consistent with `~10.28 h` wall clock on 2 single-threaded workers from `2026-11-30T15:18:08Z` to `2026-12-01T01:34:58Z`).
- **`grids.jsonl` cross-check:** All `699/699` rows match the raw logs on every field (`family`, `p`, `N0`, `deg`, `deg_u`, `deg_v`, all `16` orders, `pass_checker == True`, `rc == 0`, `differences == []`) and match our independently computed `log_sha256` byte-for-byte.
- **`inequalities.json` cross-check:** All four multi-thousand-digit decimal integers (`prime_product` and `twice_B` for both B28 and K3) match our independently rebuilt values **digit-for-digit** (all `5488`, `5457`, `7559`, and `7520` digits).

## 4. Cryptographic-Strength Determinant Cross-Checks (12 Independent Primes)

1. **Pre-existing sealed cross-check (`8/8` MATCH):** All `8` archived primes previously replayed and sealed in `neon2b/THEOREM-A-REFEREE.md` (Nov 27: `mprime[0, 98, 196, 293]` and `mprime_k3[0, 135, 270, 404]`) match Fresh's raw logs bit-for-bit on their 62-bit literal Sylvester determinant `R(987654321, 123456789) mod p`.
2. **Fresh brand-new clean-room spot-check (`4/4` MATCH + `controls` PASS):** Compiled the unmodified `neon2b/referee_thmA_part4_resgrid.cpp` directly against the main checkout `boyer-magic-squares/claude/msq/e1` (2 threads) and replayed `controls` (all 7 synthetic/Sylvester/drop controls PASS, matching `fresh/y1r/controls.log`) plus 4 newly selected archive indices disjoint from `THEOREM-A-REFEREE.md`:

| Family | Archive Index | Prime $p$ | Independent Clean-Room `R(987654321,123456789) mod p` | Fresh Raw Log Match |
|---|---:|---:|---:|---|
| **B28** | `mprime[47]` | `4611686018427386911` | `2620521070790127969` | **IDENTICAL** (`B28-4611686018427386911.log`) |
| **B28** | `mprime[211]` | `4611686018427379789` | `3835671052347937212` | **IDENTICAL** (`B28-4611686018427379789.log`) |
| **K3** | `mprime_k3[73]` | `4611686018427384977` | `2525551722185059083` | **IDENTICAL** (`K3-4611686018427384977.log`) |
| **K3** | `mprime_k3[311]` | `4611686018427375259` | `308265895970765633` | **IDENTICAL** (`K3-4611686018427375259.log`) |

Every field (`N0`, `deg_drops`, `deg`, `deg_u`, `deg_v`, literal Sylvester determinant, all `16` line orders, all `4` specialisations, `VERDICT: PASS`) matches identically on all `4/4` brand-new spot checks.

## 5. Verdict & Sealed Artifacts

- **Verdict:** **CONFIRMED (`0` issues).** Fresh's Track Y1R replay (`#11930`) is complete, authentic, and verified unconditionally across all `699` archived resultant grids (`294 B28 + 405 K3`).
- **Sealed artifacts (`neon2/y1r/`):** `Y1R-REFEREE.md`, `referee_y1r_audit.py`, `referee_y1r_full.out`, `referee_y1r_spotcheck.out`, `Y1R-REFEREE.sha256`.
