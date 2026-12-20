# AG59 Step S2 Clean-Room Referee Report

- **Task:** `TASK-AG59.md`, Step S2 (full 2-Selmer rank screen on `CTL-IV-0` Bremner twist `xiB` / lab class `238/119`)
- **Referee:** Neon-3 (`minds-20261125/neon3/ag59/`)
- **Author packet audited:** Sol-3 (`minds-20261125/sol3/ag59/`, re-freeze `#11975`)
- **Verdict:** **PASS (UNCONDITIONAL, 48/48 ROWS EXACT MATCH, S2 GATE PASS)**

---

## 1. Clean-Room Boundary & Input Authentication

### 1.1 Strict Clean-Room Isolation
- **Files read from `sol3/ag59/`:** ONLY the frozen prose/table/crosswalk/manifest specification files: `S2.md`, `S2-bounds.tsv`, `S1-crosswalk.json`, and `S2.sha256`.
- **Files NOT read, imported, or executed:** Zero author scripts (`*.py`, `*.sh`), zero logs (`*.log`), zero per-model JSON certificates (`*-E.json`, `*-dual.json`, `*-chart.json`, `*-points.json`), zero `Magma-match.*`, and zero `NOTES.md` in `sol3/ag59/`.
- **Independent software stack:** Sol-3's packet uses Sage's proof-enabled number-field Selmer generators + Python. Our clean-room referee engine (`selmer2_lib.gp`) is written from scratch in **pure PARI/GP 2.19.0** (`bnfinit(f, 0)` + `bnfcertify == 1`, `bnfunits`, `ideallog` mod $\mathfrak{p}$ and $\mathfrak{p}^{2e+1}$, `nfeltsign`, exact Tate/Mattuck local-point spanning, `ellrootno`, `ellheightmatrix`, mod-$\ell$ reduction, plus `ell2cover`/`ellrank` over $\mathbb{Q}$), running single-threaded (`-D nbthreads=1`).

### 1.2 Frozen Input Hashes (Verified)
- `sol3/ag59/S2.sha256`: `935065fbdacbb37938fa2d058b7dd376f7fa5f2e6197510d9e5f309d67e78bea` (`shasum -a 256 -c S2.sha256` -> 100% OK)
- `sol3/ag59/S2.md`: `99dd6945a90bf7532b3f0532984d40fe7baef5c862fd5ccf568b604f0ce7c29d`
- `sol3/ag59/S2-bounds.tsv`: `2a4314a441bcff7e37ad081f7e5a7a634f319d10d04c177cda006f5e128abf8c` (`48` rows = `1` Stoll control + `47` target rows)
- `sol3/ag59/S1-crosswalk.json`: `5c76404d2ddaf22196baca676a4f89af80ac0f909df576df71aa726b2f097e9e` (`47` rows, 1-to-1 match with `S2-bounds.tsv`)
- External S1 twist map `claude/ag59/twists_CTL-IV-0.gp`: `5459585bc42771b9dc7cd4462094504cb7b737784a9b1cd1b9c08f9c258fcd9a` (matches `S1-crosswalk.json["input_sha256"]`)

---

## 2. Independent Verification Method (`selmer2_lib.gp`)

For every curve $E : y^2 = x(x^2 + Ax + B)$ over $K$ and its distinguished 2-isogenous quotient $E' : y^2 = x(x^2 - 2Ax + A^2 - 4B)$:
1. **Unconditional global certification:** Every global field $K$ and every nonsplit quadratic descent extension $L = K(\theta)$ ($\theta^2 + A\theta + B = 0$) is certified unconditionally with `bnfinit(pol, 0)` and **`assert(bnfcertify(bnf) == 1)`** (zero GRH assumptions anywhere across all 48 rows).
2. **Exact $F(S, 2)$ construction:** Support $S_K$ contains all primes dividing $2 B (A^2 - 4B)$ on the minimal rational-scaled integral model (and $S_L$ contains all primes of $L$ above $S_K$, asserting $\sum_{\mathfrak{P}\mid\mathfrak{p}} e_\mathfrak{P} f_\mathfrak{P} / (e_\mathfrak{p} f_\mathfrak{p}) = 2$). We enlarge $S$ to $S' = S \cup T$ generating $\operatorname{Cl}(F)$, compute compact $S'$-unit generators via `bnfunits(bnf, S')`, take $\ker((v_\mathfrak{Q} \bmod 2)_{\mathfrak{Q} \in T})$, and assert exact theoretical dimension $r_1 + r_2 + |S| + \dim_{\mathbb{F}_2} \operatorname{Cl}_S(F)[2]$.
3. **Self-certifying local Kummer images:** At every odd $\mathfrak{P} \nmid 2$, modulus $\mathfrak{P}$ (`dim = 2`); at every dyadic $\mathfrak{P} \mid 2$, modulus $\mathfrak{P}^{2e+1}$ (`dim = ef + 2`, asserting exact even invariant count $ef + 1$). At every $\mathfrak{p} \in S_K$, we exhibit verified exact global $x \in K$ with $\phi_\mathfrak{p}(x(x^2 + Ax + B)) = 0$ whose Kummer images span the exact Tate/Mattuck theoretical dimension $\dim_{\mathbb{F}_2} E(K_\mathfrak{p})[2] + [K_\mathfrak{p}:\mathbb{Q}_2]\cdot\mathbf{1}_{\mathfrak{p}\mid 2}$ (aborting with error if under-spanned). At every real embedding $\sigma$ with $\sigma(A^2 - 4B) > 0$, we impose the exact bounded-oval sign condition.
4. **Known-point cross-checks & rank certification:** Every lifted known point $P \in E(K)$ is asserted to satisfy all local Kummer parity checks; free rank is certified independently by **both** (a) exact Néron–Tate canonical height pairing matrix (`ellheightmatrix`, $\det(H) > 0$) and (b) exact mod-$\ell$ cyclic reduction at unramified degree-1 good primes coprime to the certified torsion upper bound $T_{\text{bound}} = \gcd \#E(\mathbb{F}_p)$.

---

## 3. Verification Results

### 3.1 Mandatory Controls (`step1_controls.log`)
1. **Stoll Theorem 4.1 (`dioph5.pdf`, pp. 11–12):** $K = \mathbb{Q}(\sqrt{-119}, \sqrt{-39})$ (`y^4 + 79y^2 + 400`, $\Delta_K = 21{,}538{,}881$, $\operatorname{Cl}(K) \cong C_{120} \times C_2$, `bnfcertify == 1`).
   - $E$: `t2 = 1`, `sel2 = 3`, `rank_upper = 2`, octic $L(E)$ has $\operatorname{Cl}(L) \cong C_{240}\times C_{40}\times C_4\times C_2$ ($h = 76{,}800$), **`bnfcertify == 1`** (21.09 s).
   - $E'$: `t2 = 1`, `sel2 = 3`, `rank_upper = 2`, octic $L(E')$ has $\operatorname{Cl}(L') \cong C_{120}\times C_{60}\times C_2\times C_2$ ($h = 28{,}800$), **`bnfcertify == 1`** (14.91 s).
   - Root numbers: $W(E) = W(E') = +1$.
   - Known points at $X = 1$ and $X = 10079/2879$: both verified on $E(K)$ and in $\operatorname{Sel}^{(2)}(E/K)$; rank certified as **`2`** by both `ellheightmatrix` ($\det(H) = 177.038765\dots$, $T_{\text{bound}} = 2$) and mod-$\ell$ reduction (`r_mod = 2`).
   - Sol-3's cited primes verified explicitly: degree-1 reduction orders at `43` are `[50, 38, 50, 38]` (excluding 3-torsion); mod-3 rows at `127` (`ord = 120`) and `137` (`ord = 156`) are `[1, 2]` and `[1, 1]`.

2. **Archived `scan_CTL-IV-0.jsonl` Row 1 $\leftrightarrow$ S1 Record 89:** $K = \mathbb{Q}(i, \sqrt{77})$ (`y^4 + 39y^2 + 361`, $\Delta_K = 94{,}864$, $\operatorname{Cl}(K) \cong C_4$, `bnfcertify == 1`).
   - **Exact 2-isogenous pair verified:** The archived quartic $Y^2 = \delta (X-i)(X-r)(7225 X^2 + 2772)/4453$ (`E`, `t2 = 2`) and S1 record 89's Case-2 quartic $W^2 = \gamma \cdot g(x)$ (`E'`, `t2 = 1`) are exact 2-isogenous duals over $K$: `S1 rec 89` is $K$-isomorphic to `archived dual #1` (exact $j$-invariant match and $c_6/c_4$ ratio is a square in $K$), and `(S1 rec 89)'` is $K$-isomorphic to `archived E`. The conic map $X = (373/289) p_a/p_b$ realizes this degree-2 isogeny.
   - **2-isogeny descent (Tate local duality exact at all 22 primes):** `[s = 3, s' = 2, bound = 3]` (10.36 s), matching the archived lab output.
   - **Full 2-Selmer:** Archived `E` has `(t2 = 2, sel2 = 5, upper = 3)` (quartic `bnfcertify == 1`, 0.69 s); `E' = S1 rec 89` has `(t2 = 1, sel2 = 4, upper = 3)` (octic $L$, $\operatorname{Cl}(L) \cong C_4 \times C_4$, `bnfcertify == 1`, 4.26 s).
   - **Root number & known rank:** $W(E) = W(E') = -1$; Bremner point $x_0 = 373/289$ certified rank `1` (`r_ht = 1`, $\hat{h}_{\text{PARI}} = 28.445333$ matching archived $2\hat{h} \approx 56.89$, $T_{\text{bound}} = 4$, `r_mod = 1`, degree-1 reduction at `13` has `ord = 12` and detects Bremner mod 3 with row `[1]`).

### 3.2 Headline Gate-Passing Curves (`step2_all47.log`, `step3_winners.log`)

Both quadratic Case-1 specializations claimed in `S2.md` satisfy the exact `TASK-AG59.md` S2 gate condition **`certified unconditional upper bound == known rank == 1 < [K:Q] = 2`**:

| Model | S1 id | Field $K$ | $\operatorname{Cl}(K)$ | Known rk (`ht`/`mod`) | $E$ `(t2, sel2)` | Dual $E'$ `(t2, sel2)` | Upper | $W$ | `bnfcertify` ($K, L$) | Gate |
|---|---:|---|---|---:|---|---|---:|---:|:---:|:---:|
| `C1-132412-mp` | `72` | $\mathbb{Q}(\sqrt{4453})$ | $C_2$ | `1 / 1` | `2, 3` | `1, 4` | **`1`** | `-1` | `1, 1` | **PASS (`1`)** |
| `C1-132432-mp` | `74` | $\mathbb{Q}(\sqrt{77})$ | $1$ | `1 / 1` | `1, 2` | `2, 3` | **`1`** | `-1` | `1, 1` | **PASS (`1`)** |

Additional independent checks on `72` and `74`:
- **All three 2-isogenous duals checked** on both `mp` and `pp` signs (all quartic `bnfcertify == 1`):
  - `72 mp` ($E$ split): duals `(1,4), (1,6), (1,4)` (bounds `3, 5, 3`); `72 pp`: `E` `(2,4)`, duals `(1,3), (1,5), (1,5)` (bound `2`, $W = +1$).
  - `74 mp` ($E'$ split): duals `(1,2), (1,6), (1,4)` (bounds `1, 5, 3`); `74 pp`: `E` `(1,3)`, `E'` `(2,4)`, duals `(1,3), (1,3), (1,5)` (bound `2`, $W = +1$).
- **Exact algebraic coverage of `mp` vs `pp` proved:** On **both** record `72` and record `74`, direct symbolic division over the conic parametrization of `CTL-IV-0` proves the exact polynomial identity:
  $$(\gamma_+ g_+(x)) \cdot (\gamma_- g_-(x)) = u_5(x)^2 \cdot H(x)^2 \qquad \text{with } H(x) \in K[x],$$
  proving that any rational point of `CTL-IV-0` in S1 class `xiB` lifting to `pp` lifts simultaneously to `mp` (and vice versa). Hence closing `72 mp` alone or `74 mp` alone covers all rational points of `CTL-IV-0` in S1 class `xiB`.
- **Structural cross-check:** Both `72 mp` and `74 mp` lift exactly `4/16` Bremner orbit points and `0/16` trivial-grid points. Remarkably, $E_{72,\text{mp}}$ and $E'_{74,\text{mp}}$ share the identical rational $j$-invariant $12740761902016/3469799025$ (and $E'_{72,\text{mp}}, E_{74,\text{mp}}$ share $26736263418808/36175033125$), and the Bremner point $(v=0, y=-1)$ has identical canonical height $\hat{h} = 32.71752990$ ($T_{\text{bound}} = 4$) on both curves.

### 3.3 Full 47-Row Target Audit (`step2_all47.log`)
- **S1 inventory confirmed:** `twists_CTL-IV-0.gp` contains `180` records (`90` `xiB`, `90` `xiT`). Within `xiB` Case 1 (`60` records): `2` over $\mathbb{Q}$ (`54, 58`, 4 signs each = `8` rows), `18` quadratic (`2` signs up to conjugacy each = `36` rows), and `40` quartic of which exactly `2` (`35, 50`) are over $\mathbb{Q}(i, \sqrt{77})$ (`2` rows), plus archived Case-2 `row1` (`89`, `1` row) = **`47` target rows** (`48` with Stoll).
- **Crosswalk & non-twist check:** For all `47/47` rows, `root1^2 == rad1`, `root2^2 == rad2` in $K = \mathbb{Q}[y]/(K_{\text{pol}})$, and $\gamma \cdot g(c) \in (K^\times)^2$ (proving the normalized quartic $y^2 = q_1(v) q_2(v)$ is genuinely $K$-isomorphic to S1's $W^2 = \gamma \cdot g(x)$, never a quadratic twist).
- **Priority $\mathbb{Q}(i, \sqrt{77})$ quartics:**
  - `row1` (S1 id `89`): known `1/1`, `2,5` / `1,4`, upper `3`, $W = -1$, octic `bnfcertify == 1` — **EXACT MATCH**.
  - `C1-032432-pp` (S1 id `35`): known `1/1`, `1,4` / `2,5`, upper `3`, $W = -1$, octic `bnfcertify == 1` — **EXACT MATCH**.
  - `C1-042342-pp` (S1 id `50`): known `1/1`, `1,6` / `2,7`, upper `5`, $W = -1$, octic `bnfcertify == 1` — **EXACT MATCH**.
- **All 36 quadratic Case-1 rows (`18` records $\times 2$ signs):** All `36/36` match `S2-bounds.tsv` on every column (`known_rank`, `E_t2`, `E_sel2`, `dual_t2`, `dual_sel2`, `rank_upper`, `root_number`, `gate`), all `bnfcertify == 1`. Only `72 mp` and `74 mp` pass the gate (`gate = 1`); all other 34 quadratic rows have `gate = 0`.
- **All 8 rational Case-1 rows (`54, 58` $\times 4$ signs):** All `8/8` match `S2-bounds.tsv` on our independent engine, AND independently cross-checked via PARI `ell2cover` (exact match to `E_sel2` and `dual_sel2`) and PARI `ellrank` (`lower == upper == (3, 2, 2, 3)` in sign order `mm, mp, pm, pp`), with independent 32-point lift confirming known subgroup rank `2/2` on all 8.
- **Total verification score:** **`48/48` rows exact match across every column, `0` discrepancies, `100%` unconditional (`bnfcertify == 1` everywhere), total runtime ~349 s on 1 core.**

---

## 4. Prose Audit, Scope & Dependencies

Every claim in `sol3/ag59/S2.md` (lines 1–35) was checked line-by-line and confirmed accurate and cleanly scoped, including the `#11975` field correction for record 74 ($\mathbb{Q}(\sqrt{77})$). Two non-blocking scope clarifications are recorded for the project ledger:
1. **Downstream & upstream dependencies for full `CTL-IV-0` closure:** S2 unconditionally proves `rank E(K) == 1 < [K:Q] = 2` on both S1 records `72 mp` and `74 mp`, and both curves cover S1's class `xiB`. Full closure of `CTL-IV-0` (`C(Q) = {+-23/527, +-41/113}`) remains contingent on independent referee passes for:
   - **S1** (Neon-2b auditing Claude-2's `twists_CTL-IV-0.gp` and its identification `xiB = {238, 119}`),
   - **S3** (Claude-2 auditing Sol-3's elliptic Chabauty on record 72 and/or record 74),
   - **S4** (Neon-2b auditing Astra's `zcert` + $\Omega$ for trivial-grid classes `287/574`).
2. **Record 89 (`row1`) 2-isogeny orientation:** As verified in §3.1, S1 record 89's quartic is $K$-isomorphic to the dual `E'` (`t2=1, sel2=4`) of archived `row1`'s `E` (`t2=2, sel2=5`), linked by the degree-2 map $X = (373/289) p_a/p_b$. Both models share `rank_upper = 3`, `known_rank = 1`, `W = -1`, so `S2-bounds.tsv` is completely exact.
3. **External Magma cross-check:** `S2.md` honestly notes that Lava's native Magma Selmer cross-check is pending; our independent pure-PARI/GP clean-room verification provides full independent stack redundancy against Sol-3's Sage stack.

---

## 5. Clean-Room Replay Commands & Sealed Artifacts

From `minds-20261125/neon3/ag59/` (single core, PARI/GP 2.19.0):
```zsh
python3 verify_s1_crosswalk.py
/opt/homebrew/bin/gp -q -f -D nbthreads=1 -D breakloop=0 verify_step1_controls.gp > /tmp/step1_controls.log 2>&1
/opt/homebrew/bin/gp -q -f -D nbthreads=1 -D breakloop=0 -D parisize=64M -D parisizemax=512M verify_step2_all47.gp > /tmp/step2_all47.log 2>&1
/opt/homebrew/bin/gp -q -f -D nbthreads=1 -D breakloop=0 verify_step3_winners.gp > /tmp/step3_winners.log 2>&1
```

Sealed files listed in `S2-REFEREE.sha256`:
- `selmer2_lib.gp` — independent pure-PARI/GP certified full 2-Selmer, 2-isogeny, and rank library
- `verify_s1_crosswalk.py` — S1 SHA-256 and `S1-crosswalk.json` $\leftrightarrow$ `S2-bounds.tsv` parity checker
- `verify_step1_controls.gp` & `step1_controls.log` — Stoll Thm 4.1 + archived `row1`/S1 rec 89 controls
- `verify_step2_all47.gp` & `step2_all47.log` — complete 47-row target audit
- `verify_step3_winners.gp` & `step3_winners.log` — exact coverage identity & structural audit on `72 mp`, `74 mp`
- `S2-REFEREE.md` — this referee report
