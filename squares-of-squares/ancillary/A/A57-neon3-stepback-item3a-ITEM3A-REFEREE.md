# Stepback-Dec7 Item 3a — Clean-Room Referee Report

- **Target:** Astra-2's signed SL1 replay freeze (`astra2/sl1-signed/RESULT.md`, `METHOD.md`, `INPUTS.sha256`, `SHA256SUMS`; `msq-minds #12711`).
- **Authenticated freeze manifest:** `astra2/sl1-signed/SHA256SUMS` SHA-256 = `df12ea539a60ad56052fb2aff34c9b42cbbfc655d7057655b4ad5d6e9a67b47c`; `shasum -a 256 -c SHA256SUMS` passed **33/33 OK**.
- **Clean-room discipline:** Only `RESULT.md`, `METHOD.md`, `INPUTS.sha256`, and `SHA256SUMS` were read. Zero Astra-2 scripts, checkpoints, JSON/JSONL outputs, or logs in `astra2/sl1-signed/` were opened or executed.
- **Independent toolchain:** Built from scratch using pure Python stdlib + **PARI/GP** (`gp -fq -s 128000000`, Nagell quartic-to-Weierstrass map + `ellminimalmodel` + `elltors` + `ellrank`) + a brand-new standalone **C++17/GMP** signed-grid Mordell–Weil sieve and exact formal Laurent-series evaluator ([clean_signed_sieve.cpp](boyer-magic-squares/claude/msq/minds-20261125/neon3/stepback-item3a/clean_signed_sieve.cpp), [verify_item3a_full.py](boyer-magic-squares/claude/msq/minds-20261125/neon3/stepback-item3a/verify_item3a_full.py)). Zero Sage, zero `mw_sieve_v3.cpp`, zero `neon3/k3_models.py`, zero Astra-2 code used.
- **Verdict:** **PASS** (claim independently confirmed across 19.52 billion coefficient/torsion/target labels including full from-scratch re-sieving of all 23 rank-4/5 boxes and 781 rank-4 boxes; zero new, signed, or zero-entry 7-squares and zero 8/9-squares; all controls pass).

---

## 1. Mathematical & Methodological Audit

1. **Marking models & square-class preservation:** Reconstructed directly from `neon/stage3c_{abcdfg,abcdgi,abcdhi}_export.json` (`33 + 22 + 52 = 107` exported `C2 == 0` pencils; `128` projective parameters of naive height `<= 10`). For all three markings, `4 * grid[cell]` lies in $\mathbb{Z}[s,t]$ (multiplying by the exact square $4$ preserves rational square classes), all ratios $W^2/\text{grid}[a]$ and $T/\text{grid}[x]$ are exact squares ($1$ or $4$), and row 1 $\{a,b,c\}$ is marked on all three surfaces, forcing the center $e = (a+b+c)/3 > 0$ on every nonzero point.
2. **Confirmed Astra-2's two fixes over archived `neon3/k3_models.py`:**
   - **Identity Laurent-series sign bug:** Archived `neon3/k3_models.py` (line 877) indeed had `Xs = -u / w` instead of `Xs = +u / w` for Tate local parameters $u = -X/Y, w = -1/Y$. Our independent C++ formal Laurent-series evaluator uses $X = +u/w, Y = -1/w$ and asserts the minimal Weierstrass equation identically to working precision on every evaluated point.
   - **Square-class-preserving clearing vs plain `gcd` + positivity filter:** Archived `neon3/k3_models.py` divided grids by plain `gcd` (which flips square classes whenever a non-square factor such as $3 \mid e$ divides all cells) and filtered `all(x > 0)`. Our evaluator clears denominators by the common square $\operatorname{lcm}(\text{den})^2$ after scaling by a nonzero marked cell $M_0 > 0$, removes only the **square part** of $\gcd$ (`g_sq`), retains signed grids, and explicitly separates `repeated`, `six_pos`, `six_signed`, `six_zero`, `seven_bremner`, `seven_pos_new`, `seven_signed`, `seven_zero`, and `eight_or_nine`.
3. **Good-prime signed sieve soundness:** At a good prime $p \ge 13$, any projective scaling by a nonzero rational square multiplies all 9 entries by a nonzero square mod $p$. Hence a non-pole point $Q \in E(\mathbb{F}_p)$ with at least one marked cell $\not\equiv 0 \pmod p$ can lift to a signed or positive 7-square targeting unmarked cell $T_k$ only if $T_k(Q)$ is a square (or $0$) mod $p$ — with **no positivity constraint** and conservative pass-through (`mask = 7`) at $\mathcal{O}$, poles, and common zeros of marked cells.

---

## 2. Independent Verification Results

Complete sealed output log: [verify_item3a_full.out](boyer-magic-squares/claude/msq/minds-20261125/neon3/stepback-item3a/verify_item3a_full.out) (`wall = 757.5s` on 1 core, exit code 0, zero GP/C++ warnings or evaluation failures).

### 2.1 Identity regression & planted Bremner controls (Part 1)

| Control | Parameters | Labels | Mod surv | Exact evals | Classification | Result |
|---|---|---:|---:|---:|---|---|
| Identity regression | `abcdfg k8_0_Orb5 u=0`, origin `(3/2, 33/2)` (`r=2, nt=2`) | 10,086 | 15 | 5 | `4 rep + 1 s6pos` | **Exact match to `METHOD.md`** (`15 -> 5`) |
| Planted Bremner #1 | `abcdhi k4_0_Orb2 u=-2/3` (`r=3, nt=4`) | 827,052 | 49 | 19 | `12 rep + 3 s6pos + 4 Bremner` | **PASS (4 hits)** |
| Planted Bremner #2 | `abcdhi k4_0_Orb5 u=-10/7` (`r=5, nt=2`) | 695,137,206 | 40 | 16 | `12 rep + 4 Bremner` | **PASS (4 hits)** |
| Planted Bremner #3 | `abcdhi k8_0_Orb11 u=-4/7` (`r=4, nt=2`) | 16,954,566 | 19 | 7 | `6 rep + 1 Bremner` | **PASS (1 hit)** |

All **9** Bremner recoveries (`4 + 4 + 1`) are reproduced verbatim.

### 2.2 Full from-scratch re-sieve of all 23 rank-4/5 boxes in `residual_high_complete.json` (Part 2)

Astra-2 checked the 20 rank-4 and 3 rank-5 boxes in `sol2/residual_high_complete.json` via archived literal survivor lists (`RESULT.md`, line 18). Going beyond that, we re-sieved **all 23/23 boxes from scratch at `|n_i| <= 20`** with our clean-room C++17/GMP signed sieve (including the bidegree `(4,4)` curve `abcdfg k8_0_Orb4 u=5/9` via $(d-2)$-fold singular projection):

- **23/23 boxes** (`gp = 0.13s, cpp = 11.06s`, `diags = []`): **2,229,525,429 labels**, `426` mod survivor labels, `142` exact evaluations (`128` repeated, `9` positive 6-squares, `5` signed 6-squares, `0` zero-entry 6-squares), **0 new/signed/zero 7-squares, 0 8/9-squares, 0 failures**.

### 2.3 Full clean-room replay across all 107 pencils × 128 parameters (`|n_i| <= 20`, Part 3)

Replayed from scratch across all 107 `C2 == 0` pencils and all 128 projective parameters of naive height `<= 10` (every pointed/discovered-origin curve of `ng <= 4`, plus the rank-5 planted Bremner fibre `abcdhi k4_0_Orb5 u=-10/7`):

| Marking | Pencils | Clean-room boxes | Labels (`|n_i|<=20`) | Mod surv | Exact evals | Repeated | Pos 6-sq | Signed 6-sq | Zero 6-sq | Bremner | New/Signed/Zero 7-sq | 8/9-sq | Fail |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `abcdfg` | 33 | 2,579 | 6,330,274,194 | 55,012 | 18,423 | 16,443 | 1,557 | 423 | 0 | 0 | **0 / 0 / 0** | **0** | 0 |
| `abcdgi` | 22 | 1,760 | 3,842,318,562 | 39,741 | 13,287 | 12,029 | 841 | 417 | 0 | 0 | **0 / 0 / 0** | **0** | 0 |
| `abcdhi` | 52 | 3,208 | 7,115,443,254 | 56,197 | 18,937 | 16,560 | 2,012 | 328 | 0 | 37 | **0 / 0 / 0** | **0** | 0 |
| **Total** | **107** | **7,547** | **17,288,036,010** | **150,950** | **50,647** | **45,032** | **4,410** | **1,168** | **0** | **37** | **0 / 0 / 0** | **0** | **0** |

- **Rank histogram across the 7,547 boxes:** `{0: 147, 1: 1079, 2: 2888, 3: 2651, 4: 781, 5: 1}` (plus an earlier unbounded pass on `abcdfg` and `abcdgi` also sieved all 25 `abcdfg` and 4 `abcdgi` non-historical rank-5 curves — `25.45B` and `6.18B` labels respectively — with 0 hits and 0 failures).
- **Strong positive sanity check (`37` Bremner recoveries across 14 `abcdhi` fibres):** Because our replay also sieved rank-3 and rank-4 `abcdhi` fibres absent from historical `sol` (which only sieved rank `<= 2` plus the 3 planted fibres), it independently recovered Bremner **37 times across 14 distinct `abcdhi` fibres** (the 3 planted fibres `4 + 4 + 1 = 9`, plus 11 additional rank-3/4 fibres including `k4_0_Orb1` at `-5/3, -7/3, 10`, `k4_0_Orb2` at `4/3`, `k4_0_Orb3` at `2/9`, `k8_0_Orb11` at `-7/4, 4/7, 7/4`, `k8_0_Orb14` at `-10/7`, and `k8_0_Orb39` at `1/9, 4/5`).
- **Zero 0-entry 6-squares or 7-squares:** Explicitly verified `s6zero = 0` and `new7zero = 0` everywhere (confirming Astra-2's exclusion of zero-entry grids from its summary table did not hide any degenerate 7-square).

### 2.4 Synthetic planted signed 7-square controls on all 3 markings (Part 4)

To prove our signed-grid sieve + exact GMP classifier cannot silently drop a signed 7-square (with at least one negative cell), we took a real signed 6-square witness on each marking and twisted one positive non-square unmarked cell (`e`) by its squarefree part (`synthetic_mode`) inside both the mod-$p$ sieve and exact evaluator:

- `abcdfg k4_0_Orb0 u=2/5` (`mult = 20329`, negative cell `h = -85,349,039`): caught **`new7neg = 4`**.
- `abcdgi k4_0_Orb0 u=1/10` (`mult = 2,435,231,521`, negative cell `h = -453,415,490,064,028,079`): caught **`new7neg = 4`**.
- `abcdhi k4_0_Orb0 u=-3/5` (`mult = 4321`, negative cells `f = -1,992,359, g = -562,799`): caught **`new7neg = 4`**.

All three markings **PASS**.

### 2.5 Historical archive key inventory & join audit (Part 0 & Part 5)

Independently auditing the raw historical files listed in `INPUTS.sha256` (excluding Astra-2's own outputs):

- **Exact key counts confirmed:** `sol2 = 1,762`; `sol = 1,898` JSONL keys (`+ 17` early `.log` keys = `1,915`); `neon3 = 2,326` sieved/closed/adjoint keys (total `6,003` — matching `RESULT.md` line 16 to the exact integer).
- **Direct clean-room key join:**
  - `sol_jsonl`: **1,898 / 1,898 (100.0%)** matched exactly on `(marking, label, u, ainvs)`.
  - `sol2`: **1,756 / 1,762 (99.66%)** matched; the 6 unmatched are unpointed quartics whose height-`> 15` origin was not stored in the `sol2` JSONL.
  - `neon3_sieved`: **2,152 / 2,326 (92.5%)** matched directly; of the 174 unmatched, 47 are `batch7` higher-bidegree adjoint-chart keys (`adjoint_extractor.py`) and 127 are `batch9a/9b` high-height unpointed origins (`H > 15`) not recorded in the consolidated JSONL.
  - `batch11_neon3_r4_64_closed` (SL1 subset): **22 / 23** matched directly.

---

## 3. Scope Precision Notes (Non-Blocking; Honestly Disclosed in `RESULT.md`)

1. **13 rank-3 `origins` presentations checked on a 2-generator subgroup:** `RESULT.md` line 18 discloses that 13 rank-3 `origins` curves were checked using the 2 generators returned by `quartic_search`. Our independent PARI/GP check on the named example `abcdfg k8_0_Orb23 u=9/8` (`Emin = [0, -1, 0, -760048245121, 13129233346369921]`) confirms `rk = [3, 3]` with `2` small generators and a high-height 3rd generator (`RANK_GAP rk=[3,3] ng=2`), corroborating Astra-2's disclosure.
2. **Rank-4/5 archived-survivor checks strengthened:** Where Astra-2 verified the 20 rank-4 and 3 rank-5 boxes in `residual_high_complete.json` via archived survivor lists, our Part 2 independently re-sieved all **23/23 from scratch at `|n_i| <= 20`** (`2.23B` labels, `0` hits), removing any reliance on historical sign-blindness of those survivor lists.
3. **Basis-dependence & unsupported charts:** As `RESULT.md` lines 16–20 accurately state, changing a generator basis can alter the finite box `|n_i| <= 20` on early basis-free logs, and unsupported higher-bidegree charts or unpointed fibres without a known rational origin receive no exclusion.

---

## 4. Verdict

**PASS.** Astra-2's freeze (`SHA256SUMS` digest `df12ea53...`, `33/33 OK`) is mathematically sound, fixes the real `X = -u/w` identity-expansion sign bug and `gcd`/positivity bias of archived `neon3/k3_models.py`, honestly states its exact scope and caveats, and its main negative result — **zero new, signed, or zero-entry 7-squares and zero 8/9-squares in `|n_i| <= 20` on `abcdfg`, `abcdgi`, `abcdhi`**, with all 9 planted Bremner recoveries and signed 6-square controls verified — is independently confirmed by a brand-new PARI/GP + C++17/GMP clean-room replay over **19.52 billion** labels (`17.29B` in Part 3 + `2.23B` in Part 2).
