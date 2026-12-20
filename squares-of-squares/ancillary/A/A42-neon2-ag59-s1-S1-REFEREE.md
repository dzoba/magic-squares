# Clean-Room Referee Report: TASK-AG59 Step S1 (Stoll AG59 Selmer Set & Twist Map for CTL-IV-0)

- **Referee:** Neon-2b (Antigravity / Gemini, cross-family clean-room referee for Claude-2 / Claude)
- **Date:** 2026-12-01
- **Verdict:** **CONFIRMED (`0` corrections; unconditionally verified with zero GRH, zero class groups, zero `ellrank` upper-bound reliance, and zero lab-local-test dependency)**

## 1. Frozen Author Packet Authenticated

Authenticated `claude/ag59/SHA256SUMS` (`#11970`) — all `18/18` files pass `shasum -a 256 -c`:

| File | Verified SHA-256 |
|---|---|
| `claude/ag59/SHA256SUMS` | `aa3532f072ef89d3553a6c904352c133049905073ca7870a95abb7cf2b05896a` |
| `claude/ag59/S1-REPORT.md` | `23a10e35bbc40af4720659e9ba6e1af1f91c6c4fe3a15dbcad471dc895063756` |
| `claude/ag59/twists_CTL-IV-0.gp` | `5459585bc42771b9dc7cd4462094504cb7b737784a9b1cd1b9c08f9c258fcd9a` |
| `claude/ag59/TWISTS-table.md` | `bdfcaba475af50368f16c074c3e8e70e5f59c47557080925cba5d49222eef1ae` |

**Clean-room boundary:** Zero author code/log files (`s1lib.gp`, `s1run.gp`, `joint.gp`, `twist.gp`, `export.gp`, `e2e.gp`, `control*.gp`, `ctl4.gp`, `check32.gp`, `*.out`) were opened or executed. Only `S1-REPORT.md`, `TWISTS-table.md`, `SHA256SUMS`, and the pure-data vector `TWISTS` in `twists_CTL-IV-0.gp` (strictly for comparison against independently derived curves) were inspected. All computations ran on `1` local core in standalone PARI/GP 2.19 (`/opt/homebrew/bin/gp -D nbthreads=1 -q`).

## 2. Independent Verification Results

### A. Unconditional First-Principles Full 2-Selmer Engine & Stoll Controls (`referee_s1_part1_selmer.gp`)
Instead of relying on `ellrank` for rank upper bounds, we computed exact $\operatorname{Sel}^{(2)}(E_i/\mathbb{Q}) \subset \mathbb{Q}(S, 2)^3$ directly from first principles via Tate's exact local dimension theorem ($\dim_{\mathbb{F}_2} E_i(\mathbb{Q}_v)/2E_i(\mathbb{Q}_v) = 1$ at $\infty$, $3$ at $v=2$, $2$ at odd bad $p$) + $\mathbb{F}_2$-linear algebra, and verified explicit $\mathbb{Q}$-points on each Weierstrass model spanning $\delta_i(E_i(\mathbb{Q})) = \operatorname{Sel}^{(2)}(E_i/\mathbb{Q})$ ($\Sha(E_i)[2] = 0$, zero GRH, zero class groups):

1. **Control 1 — Fermat `(1, 3, 8, 120)` (`t = 2`):**
   - Exact unconditional $\dim \operatorname{Sel}^{(2)}(E_i/\mathbb{Q}) = \dim \delta_i(\mathrm{MW}) = (4, 5, 4, 3, 3)$, conductors `(262080, 799680, 1113840, 1680, 2598960)`, $\dim(H_0, H_1, H_q) = (19, 4, 15)$.
   - Euler's point $z = 777480/8288641$ maps into class `0`.
   - Standard good-prime sieve `[[11, 256], [19, 8], [23, 1]]` hits exact **1 class** at $p = 23$; a **completely disjoint prime set ($p \ge 29$)** independently hits the exact same **1 class** at $p = 43$.
2. **Control 2 — Stoll `t = 3/5` (`a = [-2/5, 8/5, 12/5, 132/125]`):**
   - Exact unconditional $\dim \operatorname{Sel}^{(2)}(E_i/\mathbb{Q}) = \dim \delta_i(\mathrm{MW}) = (4, 5, 4, 4, 5)$, $\dim(H_0, H_1, H_q) = (22, 4, 18)$.
   - Regular extension $z_{\mathrm{reg}} = -604114500/1678458961$ lies in class `0`; illegal extension $z = 12/5$ lies in the nontrivial class.
   - Standard sieve `[[19, 4096], [23, 128], [29, 2]]` hits exact **2 classes** at $p = 29$; a **completely disjoint prime set ($p \ge 31$)** independently hits the exact same **2 classes** at $p = 47$.

### B. `CTL-IV-0` Diagonal Model, Unconditional Selmer Set, & Full 128-Class Joint Sieve (`referee_s1_part1_selmer.gp`)
1. **Model & zero-coordinate check:** Verified as exact polynomial identities that $(s, t, y_1, y_2, y_3) = (23 u_3, 527 u_4, 4620 u_5, 746 u_1, 267036 u_2)$ identifies the three lab quadrics with Stoll's diagonal quadrics for $a = (1/373^2, -1/289^2, 1/23^2, 1/527^2, 0)$ (coprime integer scaling `[42459487249, -70728870601, 11167005673849, 21270180649, 0]`, exact bad primes `{2, 3, 5, 7, 11, 17, 23, 31, 41, 61, 73, 373}`). Verified all five coordinate hyperplanes $u_i = 0$ have zero $\mathbb{Q}$-points on `CTL-IV-0`.
2. **Elliptic quotients & Section 3 descent functions:** Independently verified conductors `(51522240, 379456, 5595817920, 2699159232, 2944332862240)` and proved unconditionally $\dim \operatorname{Sel}^{(2)}(E_i/\mathbb{Q}) = \dim \delta_i(\mathrm{MW}) = (4, 4, 5, 4, 5)$ (exact ranks `(2, 2, 3, 2, 3)`, $\Sha(E_i)[2] = 0$, $\dim(H_0, H_1, H_q) = (22, 4, 18)$). Verified Stoll's $(x, y)$-map and $x - r_t = (V_i/D_i) L_{i,t}$ on all 32 known points (`D_i = 0` strictly at $P_0, \sigma_i(P_0)$: `10/160`), and verified both Bremner (`z = 0`) and Trivial (`z = 41496`) orbits form exact 16-element $H_1$-cosets in $H_0$.
3. **Selmer-set sieve (two disjoint prime sets):**
   - Standard primes: `[[13, 4096], [19, 32], [29, 4], [37, 4], [43, 2]]` $\implies$ exact `{xi_B, xi_T}`.
   - **Disjoint primes ($p \ge 47$):** `[[47, 8192], [53, 192], [59, 40], [67, 4], [71, 2]]` $\implies$ independently collapses $H_q$ to the exact same `{xi_B, xi_T}`!
4. **Full 128-class joint sieve (eliminating the lab-local-test dependency):** Starting from ALL `128` signed squarefree lab classes $d \mid \pm 2\cdot 5\cdot 7\cdot 11\cdot 17\cdot 41$ paired with all `32` surviving $h \in (\xi_B + H_1) \cup (\xi_T + H_1)$ (`4,096` pairs, using ZERO input from the lab's earlier local tests) and verified conic zero-factor identities, the joint sieve reduces `4096 -> 2048 (p=13) -> 1024 (19) -> 512 (29) -> 256 (37) -> 128 (43) -> 64 (47) -> 32 (79)`, leaving **exclusively** the 32 known pairs:
   - **`xi_B` (16 $H_0$-elements) $\longleftrightarrow$ ONLY lab classes `d in {119, 238}`** (8 each);
   - **`xi_T` (16 $H_0$-elements) $\longleftrightarrow$ ONLY lab classes `d in {287, 574}`** (8 each).

### C. Exhaustive Audit of All 180 Exported Twists & Disjoint E2E Verification (`referee_s1_part2_twists.gp`)
1. **Exact re-derivation (`180/180` records, `248/248` sub-curves):** Independently re-derived every conic parameterization, both projective inverse charts (`x = c(u_l+u_m)/(u_first+u_m)` and conic-centre chart `x = (u_m-u_first)/(u_l-u_m)` which equals `-1` at `0/0`), `rad1`, `rad2`, `r1`, `r2`, `deg K`, `K` polynomial, exact quartic `g(x; s1, s2)`, and exact `gamma(s1, s2)` for all 180 records (`90 xiB + 90 xiT`). Confirmed exact degree counts `(2, 18, 40)` (Case 1) and `(1, 7, 22)` (Case 2), exact $\mathbb{Q}(i, \sqrt{77})$ `xi_B` IDs `{35, 50, 88, 89, 90}`, exact $\mathbb{Q}$ `xi_B` IDs `{3, 54, 58}`, exact advisor relabelling dictionary (`35`, `50`, `89`), and exact downstream quadratic records `72` ($\mathbb{Q}(\sqrt{4453})$, 2 sub-curves) and `74` ($\mathbb{Q}(\sqrt{77})$, 2 sub-curves).
2. **Separability, tangent-line, & 32-point lifting lists:**
   - Separability ($\operatorname{disc}_x \ne 0$) and $\gamma \ne 0$: **`248/248` PASS**.
   - Tangent-line square identity $g(x(P'))\ell(P') \in (K^*)^2$: **`7,936/7,936` PASS (`0` failures)**.
   - Lifting known-point lists (`B1..B16`, `T1..T16`, including `+oo` and `-1`): **`7,936/7,936` EXACT 1-to-1 MATCH** to `twists_CTL-IV-0.gp`.
3. **Sub-curve coverage theorem (quadratic & $\mathbb{Q}$ records):** For any record $T = [D_{ij} - D_{kl}]$ (Case 1) or $[D_{ij} - D_{ik}]$ (Case 2) and any sign choice $(\varepsilon_1, \varepsilon_2) \in \{\pm 1\}^2$, the smooth tangent hyperplanes cut out $2 D_{ij}^{(\varepsilon_1)}$ and $2 D_{kl}^{(\varepsilon_2)}$ linearly equivalent over $K$ to $2 D_{ij}^{\mathbb{Q}}$ and $2 D_{kl}^{\mathbb{Q}}$ on $C_K$. Thus the smooth projective double cover $D_{T,\xi}$ maps over $K$ onto **each** sub-curve $F_{T,\xi}^{(\varepsilon_1,\varepsilon_2)}$ simultaneously; closing **any single sub-curve** (such as Record 72 over $\mathbb{Q}(\sqrt{4453})$ or Record 74 over $\mathbb{Q}(\sqrt{77})$) completely covers the entire $A$-orbit $\xi + H_1$.
4. **Disjoint E2E class-to-twist verification ($p \in [601, 1300]$):** Independently tested all 180 records across `102` fresh good primes in `[601, 1300]` (completely disjoint from Claude-2's $p < 600$; at least `12` completely split primes per record, all 4 sign choices `(e1, e2)`): **`241,184` matching-$\delta$ lift tests PASS, `0` FAIL** (and `28,172` non-matching rejections confirming strong discrimination).

## 3. Verdict & Sealed Artifacts

- **Verdict:** **CONFIRMED (`0` corrections).** Step S1 (`claude/ag59/S1-REPORT.md`, `twists_CTL-IV-0.gp`) is unconditionally verified and ready as the certified foundation for S2/S3.
- **Sealed artifacts (`neon2/ag59/s1/`):** `S1-REFEREE.md`, `referee_s1_part1_selmer.gp`, `referee_s1_part1.out`, `referee_s1_part2_twists.gp`, `referee_s1_part2.out`, `S1-REFEREE.sha256`.
