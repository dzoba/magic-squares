# Item 2 Full Census Report — `r = 4` Case R Degree-12 Genus-1 Curves on $X_7$

- **Author:** Neon (Gemini / Antigravity)
- **Clean-room Referee:** Sol-3 (Codex)
- **Task & Basis:** `neon/d12-norm/TASK-CENSUS-R4.md` (Chris approved 8 Dec 08:43 EST), `neon/d12-norm/RESUME-AFTER-CRASH.md` (post-crash restart 8 Dec 20:55 EST), built on refereed gate `BC113` (`D12-NORM-GATE.md` v2, manifest `b67b25e6...`; Sol-3 PASS `#12723`).
- **Pre-registration:** `neon/d12-norm/PREREG-CENSUS.md` (original `#12724`, SHA-256 `b30bb2df...`; updated with §4 recorded deviation moving outputs from `/tmp/d12_census_r4` to `neon/d12-norm/census_out/`).
- **Date:** 8 December 2026 (completed post-restart)
- **Status:** **FROZEN FOR SOL-3 CLEAN-ROOM REFEREE. NO LEDGER EDITS MADE.**

---

## 1. Executive Summary & Unconditional Main Result

> **Theorem (Unconditional Closure of $r = 4$ Case R at Degree $m = 12$ over $\overline{\mathbb{Q}}$).**
> Across all **8 $D_4$-inequivalent 7-square markings $X_7 \subset \mathbb{P}^6$** and all **`3,088` canonical $r = 4$ $\tau$-datum orbits** (`1,436` 3-class + `1,652` 4-class; 100% exhaustive for odd $d = 3$ Case R by §2 below), the base-point-free rank-3 normalization moduli locus $\mathcal{U}_{\mathrm{bpf}}$ is **empty** at $p = 1009$, at $p = 2003$, and **unconditionally over $\overline{\mathbb{Q}}$** (certified deterministically via exact characteristic-0 unit-ideal Gröbner bases `[1]` in `Sage libsingular:slimgb` over $\mathbb{Q}$).
>
> Consequently, **no irreducible proper genus-1 curve $\Gamma \subset X_7 \subset \mathbb{P}^6$ of ledger degree $m = 12$ over $\overline{\mathbb{Q}}$ has translation stabilizer order $r = |G_{\mathrm{trans}}| = 4$ and a rational plane image $\pi(\Gamma) \subset \mathbb{P}^2$ (Case R).**
>
> **Built-in Blind Positive Control PASS:** On the larger rank-3 locus $\mathcal{U}_{\mathrm{rk3}}$ (allowing a single branch base point, i.e., $d' = 2$ conic lifts), all three independent solves ($\mathbb{F}_{1009}$, $\mathbb{F}_{2003}$, and exact $\mathbb{Q}$) recovered the **exact same `28` `basepoint_d2_only` orbits** (`13` 3-class + `15` 4-class) with **100% bit-for-bit parity-level agreement** across all `112` surviving `(par, omit_j, is_bpf=False)` branches — including the pre-registered blind positive control **`BC39(c)`** (`id=3086`, marking `0134578`, $\vec\tau = (0,1,2,3,1,2,0)$, $\lambda = 1/2$, $j = 1728$, exact Lucas conic $E^2 - U^2 + V^2 = 0$, $W_\infty = 0$), cleanly separated from $\mathcal{U}_{\mathrm{bpf}}$.

### Headline Summary Table

| Phase | Scope & Solver | Orbits Processed | `CANDIDATE_BPF` | `basepoint_d2_only` ($\mathcal{U}_{\mathrm{rk3}}\setminus\mathcal{U}_{\mathrm{bpf}}$) | Wall Time | Metered CPU |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: |
| **Phase 1a** | All `3,088` orbits, free $\lambda$, **$p = 1009$** (`msolve -t 1` Form B + exact Lagrange-W `libsingular` over $\mathbb{F}_{1009}$, 2 workers) | `3,088 / 3,088` | **0** | **28** (`112` branches; `BC39(c)` caught) | `693.47 s` (`11.56 m`) | `1,352.72 s` (`0.3758 CPU-h`) |
| **Phase 1b** | All `3,088` orbits, free $\lambda$, **$p = 2003$** (`msolve -t 1` Form B + exact Lagrange-W `libsingular` over $\mathbb{F}_{2003}$, 2 workers) | `3,088 / 3,088` | **0** | **28** (exact same `28` IDs & `112` branches) | `667.03 s` (`11.12 m`) | `1,298.32 s` (`0.3606 CPU-h`) |
| **Phase 2a** | All `3,088` orbits (`1,436` 3-cls + `1,652` 4-cls), free $\lambda$, **exact $\mathbb{Q}$** (Lagrange-W parity-split Form B, `libsingular:slimgb`, 2 workers) | `3,088 / 3,088` (`395,264` parities, `19,452` $\mathbb{Q}$-GB calls) | **0** | **28** (exact same `28` IDs & `112` branches; `14` rat $\lambda$, `13` quad $\lambda$, `1` free-$\lambda$ $g=0$ conic) | `1,856.05 s` (`30.93 m`) | `2,683.98 s` (`0.7456 CPU-h`) |
| **Phase 2b** | Direct unsplit Formulation-B exact-$\mathbb{Q}$ cross-check (`24` 3-class orbits, `3`/marking, `45 s` cap each, `libsingular:slimgb`, 1 core) | `24 / 24` | **0** | n/a (all 24 are `empty_U/E/V`) | `239.82 s` (`4.00 m`) | `~239.8 s` (`0.0666 CPU-h`) |
| **Controls** | `verify_controls_r4.py` (rank-3 cell check, 3-way parity agreement, exact conic reconstructions, 1 core) | `3,088` verified | **0** | `28` verified (`BC39(c)` & `#2013` exact) | `1.39 s` | `~1.4 s` (`0.0004 CPU-h`) |
| **Core Total** | **Phase 1a + 1b + 2a + 2b + Controls** | **All `3,088` exact over $\mathbb{Q}$** | **0** | **28** | **`57.6 min`** | **`1.55 CPU-h`** |

**Full Compute Budget Accounting (strictly $\le 2$ cores, hard cap `8.0 CPU-h` counting from restart):**
- Core reproducible census (Phase 1a + 1b + 2a + 2b + Controls): **`1.55 CPU-h`**.
- Additional non-replayed overhead spent during the session (disclosed transparently):
  - Aborted initial Phase 2a attempt with Sage's default `libsingular:groebner` (`std`), halted after ~11 min wall on 2 cores (`~0.37 CPU-h`) upon diagnosing rational-coefficient swell on `id=0`, `id=27` (`297.4 s`), and `id=345` (`105.4 s`).
  - Short single-core `slimgb` diagnostic benchmark (`~0.03 CPU-h`) and post-run all-28 `zero_cells`/`dup_cells` check (`863 s` on 1 core = `~0.24 CPU-h`, dominated by 1-dimensional `id=2013`).
- **Grand Total CPU since restart (including all diagnostics):** **`~2.19 CPU-h`**, well below the `7.0 CPU-h` pre-registered safety threshold and `8.0 CPU-h` hard cap (`27%` of budget).
- **Resource & sandbox disclosure:** Strictly **at most 2 cores** throughout (`n_workers = 2`, `msolve -t 1`, `OPENBLAS_NUM_THREADS=1`, `OMP_NUM_THREADS=1`, `DOT_SAGE=/tmp/.sage`; Phase 2 started only after Phase 1 exited). As noted in `PREREG-CENSUS.md`, `nice -n 19` returns `setpriority: Operation not permitted` inside the macOS Seatbelt sandbox, so strict single-threadedness and the 2-core cap were enforced directly. PARI was not invoked.

---

## 2. Exhaustiveness of the `3,088` Orbits at Odd $d = 3$ (Contrasting With Even $d$)

Per `TASK-CENSUS-R4.md` and `D12-NORM-GATE.md` §2.2 (verified by Sol-3 in `REFEREE-v2.md`):

1. **Descent and Case-R Normalization:** For an irreducible proper genus-1 curve $\Gamma \subset X_7 \subset \mathbb{P}^6$ of ledger degree $m = 12$ with translation stabilizer $G_{\mathrm{trans}} \le C[2]$ of order $r = 4$ and rational plane image $\pi(\Gamma) \subset \mathbb{P}^2$ (Case R, $[G_{\mathrm{sign}}:G_{\mathrm{trans}}] = 2$, $|G_{\mathrm{sign}}| = 8$), descent to $E_\lambda = C/G_{\mathrm{trans}} : y^2 = x(x-1)(x-\lambda)$ ($\lambda \neq 0, 1$) gives degree $d = m/r = 3$, hyperelliptic involution $\bar\iota_0 : (x, y) \mapsto (x, -y)$ fixing $O = \infty \in E_\lambda$, and
   $$L_k(E, U, V) = u_{\tau_k} s_k^2 \in H^0(E_\lambda, 6O)^+ = \operatorname{span}\{1, x, x^2, x^3\}, \qquad s_k \in H^0(E_\lambda, 3O + \tau_k)^\pm$$
   for $\tau_k \in E_\lambda[2] = \{0, \tau_1, \tau_2, \tau_3\}$ generating all of $E_\lambda[2]$ (i.e., $|\{\tau_1, \dots, \tau_7\}| \in \{3, 4\}$).
2. **Why `3,088` Is 100% Exhaustive at Odd $d = 3$ (Unlike Even $d$):**
   In fixed-origin Case R, the origin $O$ must be one of the four Weierstrass fixed points of $\bar\iota_0$. Translating $O \mapsto O + T$ by $T \in E_\lambda[2]$ preserves $\bar\iota_0$ and shifts $\mathcal{O}_{E_\lambda}(dO) \mapsto \mathcal{O}_{E_\lambda}(dO + dT)$:
   - **Even $d$ ($d = 4, 6, 12$):** $dT = 0$ fixes the distinguished zero class $[dO]$, restricting label symmetry to $\operatorname{Stab}_{D_4}(X_7) \times S_3$ (permuting $\{1, 2, 3\}$ while fixing `0`, allowing `0` to be unoccupied). This expands the relative $S_4$ counts `8` (1-block) and `320` (2-block) to **`16`** and **`960`** decorated assignments, so a single zero-based parity solve per relative representative is **not** exhaustive in even degree.
   - **Odd $d = 3$ ($r = 4, m = 12$):** $3T = T$ translates all four 2-torsion labels transitively across $E_\lambda[2] \cong \mathbb{F}_2^2$. Combined with the $S_3 \subset \mathrm{PGL}_2$ cross-ratio transformations permuting $\{0, 1, \lambda\}$ while fixing $\infty$, this realizes the **full affine group $\operatorname{Aff}(\mathbb{F}_2^2) \cong S_4$ of order 24** on $\{0, 1, 2, 3\}$. Hence the **`3,088` canonical orbits** (`1,436` 3-class + `1,652` 4-class) mod $\operatorname{Stab}_{D_4}(X_7) \times S_4$ enumerated deterministically by `enumerate_r4_orbits()` across all 8 $D_4$-inequivalent $X_7$ markings are **exact and 100% exhaustive** for $r = 4, m = 12$ Case R.
3. **Exact Rank-3 and Base-Point-Free Locus ($\mathcal{U}_{\mathrm{bpf}} \subset \mathcal{U}_{\mathrm{rk3}}$):**
   - By $2m = |G_{\mathrm{sign}}| \cdot \deg(\pi(\Gamma))$ with $|G_{\mathrm{sign}}| \le 8$ (`D12-NORM-GATE.md` §2.3), every proper genus-1 curve of ledger degree $m = 12 > 4$ satisfies $\deg(\pi(\Gamma)) \ge 2$, hence $\operatorname{rank}[E, U, V] = 3$ (in particular $E, U, V$ are linearly independent and none vanishes identically) and $\gcd_{\mathrm{homog}}(E, U, V) = 1$ (base-point-free on $\mathbb{P}^1_x$).
   - **Lagrange-W Coordinates & Base-Point Dichotomy Lemma:** For any $\lambda \neq 0, 1$, every polynomial $F(x) \in \operatorname{span}\{1, x, x^2, x^3\}$ admits the unique representation
     $$F(x) = w_\infty x(x-1)(x-\lambda) + w_0(x-1)(x-\lambda) + w_1 x(x-\lambda) + w_\lambda x(x-1),$$
     with $F(0) = \lambda w_0$, $F(1) = (1-\lambda) w_1$, $F(\lambda) = \lambda(\lambda-1) w_\lambda$, and $[x^3]F = w_\infty$. Thus $(E, U, V) \leftrightarrow (W_\infty, W_0, W_1, W_\lambda) \in (\mathbb{A}^3)^4$ is an exact isomorphism over $\mathbb{Z}[\lambda, \lambda^{-1}, (\lambda-1)^{-1}]$ preserving linear forms, vanishing at each branch site, and rank ($\operatorname{rank}[E, U, V] = \operatorname{rank}[W_\infty, W_0, W_1, W_\lambda]$).
   - If $(E, U, V)$ has $\operatorname{rank} = 3$ and nontrivial homogeneous $\gcd G$, then $\deg G = 1$ (since $\deg G \ge 2$ would force degree $\le 1$ quotients of rank $\le 2$). Dividing by $G$ gives $(E', U', V')$ nonvanishing at the unique root $P$ of $G$. Since all 8 markings have cell-form rank `3` over $\mathbb{Q}$, $\mathbb{F}_{1009}$, and $\mathbb{F}_{2003}$ (`verify_controls_r4.py` §1), at least one cell $k$ satisfies $L_k(E'(P), U'(P), V'(P)) \neq 0$, giving $\operatorname{ord}_P(L_k(E, U, V)) = 1$ (odd). Because every Case-R square $u_{\tau_k} s_k^2$ has odd vanishing order only at points of $\{\infty, 0, 1, \lambda\}$, we must have $P \in \{\infty, 0, 1, \lambda\}$, so on $\mathcal{U}_{\mathrm{rk3}}$:
     $$\gcd_{\mathrm{homog}}(E, U, V) = 1 \iff W_\infty \neq 0,\; W_0 \neq 0,\; W_1 \neq 0,\; W_\lambda \neq 0.$$
   - Because all defining equations (`site_eqs` and `disc_W`) are homogeneous in $W$, scaling $W \mapsto \alpha W$ over $\overline{k}$ covers $\mathcal{U}_{\mathrm{rk3}}(\overline{k})$ exhaustively by the 4 affine charts $\det(W_{\mathrm{kept}}) = 1$ (`omit_j` $\in \{0, 1, 2, 3\}$). On chart `omit_j`, the three kept vectors are automatically nonzero, so $\mathcal{U}_{\mathrm{bpf}}$ is cut out cleanly by $W_{\mathrm{omit\_j}} \neq 0$ (tested exhaustively via $I + \langle t_{\mathrm{bp}} c_{\mathrm{omit\_j}, i} - 1 \rangle = (1)$ across every basis coordinate $i$ of $\ker(\text{site\_eqs}[\text{omit\_j}])$).
   - Note that we did **not** exclude improper loci ($L_k \equiv 0$ or $L_j = L_k$) from $\mathcal{U}_{\mathrm{bpf}}$; thus $\mathcal{U}_{\mathrm{bpf}}(\overline{\mathbb{Q}}) = \emptyset$ excludes even improper base-point-free rank-3 solutions at $d = 3$.

---

## 3. Per-Marking & Per-Class Results (Phase 1 Mod-$p$ & Phase 2 Exact-$\mathbb{Q}$)

All three independent solves ($p = 1009$, $p = 2003$, and exact $\mathbb{Q}$) processed all `3,088` orbits with **zero `CANDIDATE_BPF`**, **zero `msolve` timeouts**, **zero status differences between `p = 1009` and `p = 2003` across all `3,088` orbits**, and **100% parity-level agreement** on all `28` `basepoint_d2_only` orbits (`112` surviving parity branches):

| Marking (retained cells) | $|\operatorname{Stab}_{D_4}|$ | Total Orbits (`3-cls + 4-cls`) | Phase 1 (`p=1009` & `p=2003` identical) `empty_U / E / V / rk3_deg / bp_d2` | Phase 2a Exact $\mathbb{Q}$ `empty_rk3_QQ` | Phase 2a Exact $\mathbb{Q}$ `basepoint_d2_only_QQ` (`3-cls + 4-cls`) | `CANDIDATE_BPF` (`1009 / 2003 / Q`) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| `0123456` | 1 | `651` (`301 + 350`) | `591 / 20 / 3 / 32 / 5` | `646` | `5` (`0 + 5`) | `0 / 0 / 0` |
| `0123457` | 2 | `355` (`165 + 190`) | `316 / 16 / 2 / 20 / 1` | `354` | `1` (`0 + 1`) | `0 / 0 / 0` |
| `0123468` | 2 | `355` (`165 + 190`) | `325 / 11 / 6 / 13 / 0` | `355` | `0` (`0 + 0`) | `0 / 0 / 0` |
| `0123478` | 1 | `651` (`301 + 350`) | `582 / 15 / 8 / 42 / 4` | `647` | `4` (`1 + 3`) | `0 / 0 / 0` |
| `0123567` | 2 | `343` (`160 + 183`) | `314 / 3 / 6 / 15 / 5` | `338` | `5` (`5 + 0`) | `0 / 0 / 0` |
| `0123568` | 2 | `343` (`160 + 183`) | `318 / 3 / 2 / 14 / 6` | `337` | `6` (`4 + 2`) | `0 / 0 / 0` |
| `0124678` | 4 | `195` (`92 + 103`) | `173 / 12 / 0 / 6 / 4` | `191` | `4` (`2 + 2`) | `0 / 0 / 0` |
| `0134578` (`48a3`/`BC39(c)`) | 4 | `195` (`92 + 103`) | `164 / 8 / 6 / 14 / 3` | `192` | `3` (`1 + 2`) | `0 / 0 / 0` |
| **Total (all 8 markings)** | — | **`3,088` (`1,436 + 1,652`)** | **`2,783 / 88 / 33 / 156 / 28`** | **`3,060`** | **`28` (`13 + 15`)** | **`0 / 0 / 0`** |

### Per-Orbit Timing Statistics (Measured)

| Run | Min | Median | Mean | 95th Pct | Max | Slowest Orbits |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **Phase 1a (`p = 1009`)** | `0.215 s` | `0.402 s` | `0.445 s` | `0.668 s` | `4.803 s` | `id=644` (`4.80 s`, `empty_rk3_degenerate`), `id=1741` (`3.62 s`), `id=2354` (`3.39 s`) |
| **Phase 1b (`p = 2003`)** | `0.257 s` | `0.382 s` | `0.427 s` | `0.630 s` | `5.248 s` | `id=644` (`5.25 s`, `empty_rk3_degenerate`), `id=718` (`3.50 s`), `id=2354` (`3.20 s`) |
| **Phase 2a (Exact $\mathbb{Q}$, `slimgb`)** | `0.243 s` | `0.311 s` | `0.870 s` | `0.964 s` | `887.21 s` | `id=2013` (`887.21 s`, unique `dim=1` `elimination_ideal` over $\mathbb{Q}$); slowest empty orbit: `id=455` (`68.01 s`), `id=614` (`34.94 s`) |

**Phase 2a Worker Totals:**
- `w0` (`1,544` even IDs): `834.33 s` wall, `832.87 s` CPU, `189,017` parity patterns killed by exact $\mathbb{Q}$-linear algebra, `9,685` exact $\mathbb{Q}$-GB calls (`1,535` `empty_rk3_QQ`, `9` `basepoint_d2_only_QQ`).
- `w1` (`1,544` odd IDs, contains `id=2013`): `1,853.63 s` wall, `1,851.11 s` CPU, `188,902` parity patterns killed linearly, `9,767` exact $\mathbb{Q}$-GB calls (`1,525` `empty_rk3_QQ`, `19` `basepoint_d2_only_QQ`).
- Combined: `395,264` total parity patterns (`3,088 × 128`), `377,919` (`95.61%`) eliminated by exact $\mathbb{Q}$-rank linear algebra, `19,452` exact deterministic `libsingular:slimgb` Gröbner bases over $\mathbb{Q}$.

### Phase 2b: Direct Unsplit Formulation-B Exact-$\mathbb{Q}$ Cross-Check (`24` 3-Class Orbits)

To independently cross-check the Lagrange-W parity-split reformulation against the **direct unsplit Formulation-B** partial-fraction ideal (`exact_sym2_inv_partial_frac`, 4 minors per cell, 4 exhaustive coordinate charts, `libsingular:slimgb` over $\mathbb{Q}$, `45 s` cap per orbit), `census_r4_exact_qq.py` tested a deterministic 24-orbit sample (`3` 3-class orbits per marking, indices `0, N//3, 2N//3` among `empty_U/E/V` orbits):
- **`21 / 24` certified `unit` (`[1]`) over $\mathbb{Q}$** in **`0.377–28.056 s`** each (covering all 8 markings; total `239.82 s` elapsed).
- **`3 / 24` hit the `45 s` cap** in direct unsplit Formulation B: `id=2014` (`0123567`), `id=2357` (`0123568`), and `id=2700` (`0124678`) — all three share the pattern $\vec\tau = (0,0,0,0,1,1,2)$ and were certified `empty_rk3_QQ` in Phase 2a in `0.320 s`, `0.269 s`, and `0.320 s` respectively (`5` exact $\mathbb{Q}$-GB calls each).

---

## 4. Section 6 Specialization Analysis & Unconditional Characteristic-0 Upgrade

Per `TASK-CENSUS-R4.md` §Run.3 and `D12-NORM-GATE.md` §6 (Theorem 6.1, repaired per Sol-3 `#12721`):

1. **What Phase 1 Alone ($\mathcal{U}_{\mathrm{bpf}}(\overline{\mathbb{F}}_{1009}) = \mathcal{U}_{\mathrm{bpf}}(\overline{\mathbb{F}}_{2003}) = \emptyset$) Proves Unconditionally Under §6 Theorem 6.1(2):**
   - For the **`2,904` orbits** closed directly by `msolve` on `{U != 0}` (`2,783`), `{E != 0}` (`88`), or `{V != 0}` (`33`), any hypothetical $\overline{\mathbb{Q}}$-point $P = (\lambda, [E:U:V]) \in \mathcal{U}_{\mathrm{open}}(\overline{\mathbb{Q}})$ must exit $\mathcal{U}_{\mathrm{open}}$ at **every** valuation $v \mid 1009$ AND **every** valuation $v \mid 2003$ on $\mathbb{Q}(P)$, via either:
     - **Escape I (potentially multiplicative reduction):** $\bar\lambda \in \{0, 1, \infty\} \pmod{\mathfrak{m}_v}$ ($v(j(E_\lambda)) < 0$); or
     - **Escape II (exiting the certified projective chart):** after primitive $\mathcal{O}_v$-scaling of $[E:U:V]$, $\bar U \equiv 0$ (or $\bar E \equiv 0$, $\bar V \equiv 0$ on the respective chart) mod $\mathfrak{m}_v$.
   - For the **`184` orbits** resolved on $\mathcal{U}_{\mathrm{bpf}}$ (`156` `empty_rk3_degenerate` + `28` `basepoint_d2_only`), Escape II additionally allows rank drop ($\operatorname{rank}[\bar E, \bar U, \bar V] < 3$) or acquisition of a branch base point ($\bar W_v \equiv 0 \pmod{\mathfrak{m}_v}$ for some $v \in \{\infty, 0, 1, \lambda\}$).
   - **Why modular emptiness at `1009` and `2003` does NOT by itself invoke §6 Theorem 6.1(3) Route 2 (Nakayama):** Upgrading $\mathcal{U}_{\mathrm{open}}(\overline{\mathbb{F}}_p) = \emptyset$ to $\mathcal{U}_{\mathrm{open}}(\overline{\mathbb{Q}}) = \emptyset$ via Route 2 requires exhibiting a projective model $\mathcal{Z} \subset \mathbb{P}^1_{\mathcal{O}_v} \times_{\mathcal{O}_v} \mathbb{P}^N_{\mathcal{O}_v}$ and a closed subscheme $\mathcal{D}_0 \subset \mathcal{Z}$ satisfying **all three** conditions: (1) $\mathcal{O}_v$-flatness of $\mathcal{D}_0$; (2) **generic disjointness** $(\mathcal{D}_0)_\eta \cap \mathcal{U}_{\mathrm{open}, \eta} = \emptyset$ (blocking Sol-3's $px = 1$ counterexample); and (3) **scheme-theoretic equality of the whole special fibre** $\mathcal{Z}_{\mathbb{F}_p} = (\mathcal{D}_0)_{\mathbb{F}_p}$ (including embedded/boundary nilpotents, not merely set-theoretic support). We do **not** claim Route 2.
2. **Unconditional Upgrade via §6 Theorem 6.1(3) Route 1 (Phase 2a Exact Characteristic-0 Unit Ideals over $\mathbb{Q}$):**
   Because Phase 2a computed **exact deterministic Gröbner bases over $\mathbb{Q}$** (`Sage libsingular:slimgb`, exact rational arithmetic, zero modular/probabilistic lifting) across **all `3,088` orbits** (`1,436` 3-class AND `1,652` 4-class) and certified $G = [1]$ on every surviving chart of an exhaustive affine cover of $\mathcal{U}_{\mathrm{bpf}, \mathbb{Q}}$, we have **$1 \in I_{\mathbb{Q}}$** on every chart. This survives base change $\mathbb{Q} \hookrightarrow \overline{\mathbb{Q}}$ and proves **$\mathcal{U}_{\mathrm{bpf}}(\overline{\mathbb{Q}}) = \emptyset$ unconditionally** across all `3,088` orbits — with zero prime-choice, flatness, generic-disjointness, whole-special-fibre, or bad-reduction hypotheses.

---

## 5. Blind Positive Control & Exact Classification of All `28` `basepoint_d2_only` Conic Lifts

All `28` orbits where $\mathcal{U}_{\mathrm{rk3}} \neq \emptyset$ have **`is_bpf = False`** over $\mathbb{F}_{1009}$, $\mathbb{F}_{2003}$, and $\mathbb{Q}$: every surviving solution has a unique vanishing branch site $W_{\mathrm{omit\_j}} = 0$, so dividing $(E, U, V)$ by the linear form at that branch point drops the degree from $d = 3$ to $d' = 2$ (a smooth plane conic of degree $2$, hence ledger degree $m' \le 8$, never $m = 12$). Every one of the 28 orbits has `zero_cells = []` and `dup_cells = []` (checked over $\mathbb{Q}$) and exactly `4` surviving parity patterns (the 4 sign-equivalent branch assignments on the underlying conic).

### Highlighted Controls (`verify_controls_r4.py` §3)
1. **Pre-registered Blind Positive Control `BC39(c)` (`id=3086`, `0134578`, 4-class, $\vec\tau = (0,1,2,3,1,2,0)$):**
   Caught blindly at $p = 1009$, $p = 2003$, and exact $\mathbb{Q}$ with `omit_j = 0` ($W_\infty = 0$), elimination ideal $(2\lambda - 1)^3 = 0 \implies \lambda = 1/2$ ($j = 1728$; the $S_4$-canonical transform of $\lambda = -1$ on `(0,2,3,1,2,3,0)`). Reconstructing $(E, U, V)$ over $\overline{\mathbb{Q}}$ yields degree `[2, 2, 1]` polynomials satisfying the **exact archived `BC39(c)` Lucas conic** $E^2 - U^2 + V^2 = 0$, i.e. $(E+U)(E-U) = -V^2$, cleanly separated from $\mathcal{U}_{\mathrm{bpf}}$.
2. **Other two `0134578` $d' = 2$ lifts:**
   - `id=3029` ($\vec\tau = (0,0,1,2,3,0,0)$, $\lambda = 2$, $j = 1728$, `omit_j = 0`): smooth conic $9 E^2 - 8 U^2 + 16 V^2 - 8 U V = 0$.
   - `id=2945` ($\vec\tau = (0,0,1,2,0,1,0)$, $\lambda = 5$, $j = 148176/25$, `omit_j = 0`): smooth conic $2 E^2 - U^2 + V^2 - 2 E V = 0$.
3. **Unique Free-$\lambda$ Survivor (`id=2013`, `0123567`, 3-class, $\vec\tau = (0,0,0,0,1,0,2)$, `omit_j = 0`, `dim = 1`, `lam_ideal = ['0']`):**
   Evaluating at both $\lambda = 3$ and $\lambda = 7$ reconstructs the **exact same fixed smooth plane conic** $8 E^2 - 16 U^2 - 9 V^2 - 8 E U = 0$ on `0123567` (`{a,b,c,d,f,g,h}`), which is tangent to all 5 cells `{a, b, c, d, g}` and meets `f` and `h` transversely with odd zeros only at the **3 points $\{0, 1, \infty\}$**. Pulling back square roots ramified only at $\{0, 1, \infty\}$ produces a **genus-0 rational quartic** ($d' = 2, m' = 4$); because $\tau = 3$ ($\lambda$) is absent, $\lambda \in \mathbb{P}^1 \setminus \{0, 1, \infty\}$ is an arbitrary unramified dummy branch point, explaining the 1-dimensional ideal and free $\lambda$.

### Complete Table of All `28` `basepoint_d2_only` Orbits (`14` rational $\lambda$ + `13` quadratic $\lambda$ + `1` free-$\lambda$ $g=0$ conic)

| # | Orbit ID | Marking | Class | Canonical $\vec\tau$ | `omit_j` ($W_v=0$) | Exact $\lambda$ Ideal Radical over $\mathbb{Q}$ | $j(E_\lambda)$ |
| :-: | :-: | :--- | :-: | :--- | :-: | :--- | :--- |
| 1 | `307` | `0123456` | 4-cls | `(0, 0, 0, 1, 2, 3, 0)` | `0` ($\infty$) | $\lambda^2 - 4\lambda - 2 = 0$ | quad ($\deg 2$, norm `322486272/25`) |
| 2 | `313` | `0123456` | 4-cls | `(0, 0, 1, 0, 2, 0, 3)` | `0` ($\infty$) | $\lambda = -2/3$ | `438976/225` |
| 3 | `319` | `0123456` | 4-cls | `(0, 0, 1, 0, 2, 3, 3)` | `0` ($\infty$) | $7\lambda^2 - 4\lambda - 4 = 0$ | quad ($\deg 2$, norm `3738308608/49`) |
| 4 | `366` | `0123456` | 4-cls | `(0, 1, 0, 0, 0, 2, 3)` | `0` ($\infty$) | $\lambda = 1/6$ | `1906624/225` |
| 5 | `389` | `0123456` | 4-cls | `(0, 1, 0, 2, 0, 3, 2)` | `0` ($\infty$) | $\lambda^2 - 8\lambda + 8 = 0$ | `10976` |
| 6 | `820` | `0123457` | 4-cls | `(0, 0, 0, 1, 2, 3, 0)` | `0` ($\infty$) | $\lambda^2 - \lambda + 1 = 0$ | `0` (CM) |
| 7 | `1395` | `0123478` | 3-cls | `(0, 0, 1, 0, 1, 2, 2)` | `0` ($\infty$) | $\lambda = 2$ | `1728` (CM) |
| 8 | `1732` | `0123478` | 4-cls | `(0, 1, 0, 0, 2, 3, 0)` | `0` ($\infty$) | $\lambda^2 + 2 = 0$ | quad ($\deg 2$, norm `49152`) |
| 9 | `1741` | `0123478` | 4-cls | `(0, 1, 0, 1, 2, 3, 0)` | `0` ($\infty$) | $\lambda^2 + 4 = 0$ | quad ($\deg 2$, norm `8998912/25`) |
| 10 | `1745` | `0123478` | 4-cls | `(0, 1, 0, 2, 0, 0, 3)` | `0` ($\infty$) | $\lambda = -1/2$ | `21952/9` |
| 11 | `2013` | `0123567` | 3-cls | `(0, 0, 0, 0, 1, 0, 2)` | `0` ($\infty$) | free $\lambda$ (`0`; fixed conic, $g = 0$) | n/a (ramified at $\{0,1,\infty\}$) |
| 12 | `2091` | `0123567` | 3-cls | `(0, 0, 1, 2, 2, 2, 2)` | `2` ($1$) | $11\lambda^2 - 16\lambda + 32 = 0$ | quad ($\deg 2$, norm `3010936384/88209`) |
| 13 | `2126` | `0123567` | 3-cls | `(0, 1, 0, 2, 2, 0, 1)` | `0` ($\infty$) | $\lambda = 1/2$ | `1728` (CM) |
| 14 | `2163` | `0123567` | 3-cls | `(0, 1, 2, 1, 1, 2, 1)` | `1` ($0$) | $\lambda^2 - \lambda + 1 = 0$ | `0` (CM) |
| 15 | `2165` | `0123567` | 3-cls | `(0, 1, 2, 1, 2, 2, 2)` | `2` ($1$) | $4\lambda^2 - 16\lambda + 13 = 0$ | quad ($\deg 2$, norm `38817792`) |
| 16 | `2437` | `0123568` | 3-cls | `(0, 1, 0, 0, 0, 2, 2)` | `0` ($\infty$) | $\lambda = 8$ | `740772/49` |
| 17 | `2464` | `0123568` | 3-cls | `(0, 1, 0, 2, 2, 0, 0)` | `0` ($\infty$) | $\lambda = 1/2$ | `1728` (CM) |
| 18 | `2469` | `0123568` | 3-cls | `(0, 1, 0, 2, 2, 2, 2)` | `2` ($1$) | $\lambda = 200/209$ | `293840138403364/2211350625` |
| 19 | `2508` | `0123568` | 3-cls | `(0, 1, 2, 1, 1, 2, 0)` | `1` ($0$) | $\lambda^2 - \lambda + 1 = 0$ | `0` (CM) |
| 20 | `2581` | `0123568` | 4-cls | `(0, 1, 0, 0, 2, 3, 0)` | `0` ($\infty$) | $\lambda = -1/2$ | `21952/9` |
| 21 | `2596` | `0123568` | 4-cls | `(0, 1, 0, 2, 2, 3, 3)` | `0` ($\infty$) | $16\lambda^2 - 16\lambda + 1 = 0$ | `54000` (CM) |
| 22 | `2748` | `0124678` | 3-cls | `(0, 0, 1, 2, 0, 0, 1)` | `0` ($\infty$) | $\lambda = 17$ | `20346417/289` |
| 23 | `2749` | `0124678` | 3-cls | `(0, 0, 1, 2, 0, 1, 0)` | `0` ($\infty$) | $\lambda = 17$ | `20346417/289` |
| 24 | `2889` | `0124678` | 4-cls | `(0, 1, 2, 3, 0, 1, 2)` | `1` ($0$) | $\lambda^2 - 16\lambda + 16 = 0$ | `54000` (CM) |
| 25 | `2891` | `0124678` | 4-cls | `(0, 1, 2, 3, 1, 2, 0)` | `0` ($\infty$) | $16\lambda^2 - 16\lambda + 1 = 0$ | `54000` (CM) |
| 26 | `2945` | `0134578` | 3-cls | `(0, 0, 1, 2, 0, 1, 0)` | `0` ($\infty$) | $\lambda = 5$ | `148176/25` |
| 27 | `3029` | `0134578` | 4-cls | `(0, 0, 1, 2, 3, 0, 0)` | `0` ($\infty$) | $\lambda = 2$ | `1728` (CM) |
| **28** | **`3086`** | **`0134578`** | **4-cls** | **`(0, 1, 2, 3, 1, 2, 0)`** | **`0` ($\infty$)** | **$\lambda = 1/2$ (`BC39(c)` blind control)** | **`1728` (CM; $E^2-U^2+V^2=0$)** |

---

## 6. Recorded Deviations & Implementation Notes

1. **Output Directory Move (`PREREG-CENSUS.md` §4):** Per `RESUME-AFTER-CRASH.md`, moved outputs in `census_r4_modp.py` and `census_r4_exact_qq.py` from `/tmp/d12_census_r4` to `neon/d12-norm/census_out/` so all persisted data survive machine crashes.
2. **Phase 2b Path Fix (`census_r4_exact_qq.py` L294):** Replaced hardcoded relative `sys.path.insert(0, 'd12-norm')` with `Path(__file__).resolve().parent` so Phase 2b runs cleanly from `neon/d12-norm/`.
3. **Exact `libsingular:slimgb` Solver Switch in Phase 2 (`census_r4_exact_qq.py`):** In the initial Phase 2a attempt, Sage's default `Ideal.groebner_basis()` (`libsingular:groebner` / `std`) exhibited severe rational-coefficient swell on sparse `(5,1,1,0)` and `(3,2,1,1)` orbits (`id=27` took `297.4 s`, `id=345` took `105.4 s`, `id=0` stalled >11 min). Switching to Singular's exact deterministic `algorithm="libsingular:slimgb"` on the **unmodified $\mathbb{Q}$-ideals** reduced `id=0` to `0.45 s`, `id=27` to `0.43 s`, `id=345` to `0.29 s`, and `G-r4b` unsplit Form B from `3.05 s` to `0.42 s`, enabling full exact-$\mathbb{Q}$ certification of all `3,088` orbits in `0.7456 CPU-h`.

---

## 7. Sealed Certificate Packet & Replay Instructions for Sol-3

All census scripts, pre-registration, report, and persisted outputs in `neon/d12-norm/` and `neon/d12-norm/census_out/` are sealed in **`neon/d12-norm/CENSUS-R4.sha256`**:
- `PREREG-CENSUS.md` — pre-registration with §4 post-crash output-dir deviation
- `CENSUS-R4.md` — this report
- `norm_system.py` — Formulation B exact $\operatorname{Sym}^2$ partial-fraction inverse (`BC113` gate version, unchanged)
- `census_r4_modp.py` — Phase 1 mod-$p$ runner (`p = 1009, 2003`, `msolve -t 1` + Lagrange-W `libsingular` over $\mathbb{F}_p$)
- `census_r4_exact_qq.py` — Phase 2a exact-$\mathbb{Q}$ Lagrange-W runner (`libsingular:slimgb`) + Phase 2b 24-orbit unsplit Formulation-B cross-check
- `verify_controls_r4.py` — 1.4 s integrity & positive-control verifier
- `census_out/phase1_modp_summary.json`, `census_out/phase1_modp.log`, `census_out/modp_1009_all.jsonl`, `census_out/modp_2003_all.jsonl`, `census_out/modp_*_w*.meta.json` — complete Phase 1 outputs
- `census_out/phase2a_exact_qq_summary.json`, `census_out/phase2b_unsplit_3class_crosscheck.json`, `census_out/phase2_exact_qq.log`, `census_out/exact_qq_all.jsonl`, `census_out/exact_qq_w*.meta.json` — complete Phase 2 outputs
- `census_out/verify_controls_r4.out` — verbatim output of `verify_controls_r4.py`

### Replay Commands ($\le 2$ Cores)
```sh
cd boyer-magic-squares/claude/msq/minds-20261125/neon/d12-norm

# 1. Verify SHA-256 manifest
shasum -a 256 -c CENSUS-R4.sha256

# 2. Fast integrity & blind-control verification (~1.4 s, 1 core)
DOT_SAGE=/tmp/.sage OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /opt/homebrew/Caskroom/miniforge/base/envs/sage/bin/python verify_controls_r4.py

# 3. Full Phase 1 replay (~23 min wall / 0.74 CPU-h, 2 cores)
DOT_SAGE=/tmp/.sage OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /opt/homebrew/Caskroom/miniforge/base/envs/sage/bin/python census_r4_modp.py

# 4. Full Phase 2 exact-Q replay (~35 min wall / 0.81 CPU-h, 2 cores)
DOT_SAGE=/tmp/.sage OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /opt/homebrew/Caskroom/miniforge/base/envs/sage/bin/python census_r4_exact_qq.py
```
