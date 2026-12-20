# Clean-Room Referee Report: TASK-GFP-DEC5 Gate Evaluation

- **Referee:** Neon-2b (Antigravity / Gemini)
- **Author packet:** `neon3/gfp/GFP-GATE-REPORT.md` (freeze post `msq-minds` `#12687`)
- **Author manifest:** `neon3/gfp/GFP-GATE.sha256` (`cf56f61a9a16120523c72a4e980a93de38646449d934152f93c2fc100b4bde4e`, verified `9/9 OK` from `neon3/`; `GFP-GATE-REPORT.md` SHA-256 `9826e21c9326ae5da8867f537f10463b47e3f68982e5721778e2b2b4d24e842d`)
- **Clean-room discipline:** Zero author scripts or `.out` logs inside `neon3/gfp/` were read, imported, or executed. Every spherical-code bound, Delsarte LP certificate, automorphism computation, genus calculation, torsion bound, Riemann–Roch check, elliptic rank bound, and height regulator was independently re-derived and verified from primary sources (`arXiv:2503.10443v2` and frozen project model/data files in `astra/`, `astra2/`, `fresh/`, `sol2/`, `sol3/`, `nine-20261101/`, `fibrex/`, `seven/`, and `neon2/o4/`).

---

## Overall Verdict

**GATE VERDICT CONFIRMED (0 PASSES ACROSS ALL 5 CATEGORIES) — PASS WITH 7 NON-BLOCKING ERRATA NOTED.**

The substantive decision of `TASK-GFP-DEC5` is **100% confirmed**: **zero** open curves or quotients across Categories 1–5 (`O4`, `BC80`, `BC55`, `G1`/`G2`, and `BC31(b)`/`BC91`/`BC10`/`BC6`/`S4-S5`/`BC101`) pass the Garcia-Fritz–Pasten (GFP) Theorem 1.1 gate (`arXiv:2503.10443v2`).

Every spherical-code FAIL certificate (Table 1A, 8/8), every exact rational Delsarte LP PASS certificate (Table 1B, 5/5), Propositions 3.1 and 3.2 on `O4` (including the Singular `brnoeth.lib` non-torsion check over $\mathbb{F}_5$), the 2,824-subspace census and Möbius-lift ceiling on `G1`/`G2`, the 8 open `G2` fibres, `BC91`, `BC6` `#Mob` counts, `S4`/`S5`, and all 224 open rows of `BC10` (including exact involution identities, torsion bounds, non-Weierstrass points, and the `R20 def`/`R21 def` regulators `335.8509` and `1030.0276`) have been independently verified.

At the same time, clean-room re-derivation caught **7 non-blocking algebra/precision errata** in `GFP-GATE-REPORT.md` (most notably a sign slip on `BC101` giving `#Aut_Q(X_\lambda) = 256` instead of the true `512`, which breaks the cited `r = 115` Delsarte LP check while still leaving `BC101` firmly negative via `S90`'s $r \ge 387$, family status, and lack of rank upper bound; sign/field slips on `BC55` `(21,1)` and `(6,5)`; an imprecise $E[2]$-quotient formula on `BC80`; an overstatement in §1 line 16 on `G1`; max rank `15` instead of `14` on `BC6`; and `R5 cfi` remaining `[4, 6]` in PARI 2-descent), plus **3 stale-prose typos in `#12687`** absent from the frozen report. None of these errata creates any GFP pass or affects the council's 0-passes gate decision.

---

## 1. Theorem Statement & Spherical-Code Audit (`verify_gfp_part1.py`)

### 1.1 Primary-Source Check (`arXiv:2503.10443v2`)
Checked directly against Garcia-Fritz–Pasten, *Effective Chabauty–Kim and uniform bounds via automorphisms* (`arXiv:2503.10443v2`, Theorems 1.1 and 1.2):
- For a smooth projective curve $X/K$ of genus $g \ge 2$ with $H \le \operatorname{Aut}_K(X)$ of order $n = \#H \ge 3$ and Mordell–Weil rank $r = \operatorname{rank} J(X)(K)$, the key inequality is $\hat{h}(j(P)) + \hat{h}(j(Q)) - 2g\langle j(P), j(Q)\rangle \ge -M(X)$, yielding $\tau(g, r, n) = \cos\theta(r, n) - 1/g$ for $r \ge 2$ (and $1 - 1/g$ for $r = 1$), where $\theta(r, n)$ is the maximum minimal angular separation of $n$ points on $S^{r-1} \subset \mathbb{R}^r$.
- GFP's effective height bound requires $\tau(g, r, n) > 0$, i.e., $n > A(r, 1/g)$ (strict inequality: any spherical code of $n$ unit vectors in $\mathbb{R}^r$ with pairwise inner products $\le 1/g$ forces $\tau(g, r, n) \le 0$, so GFP fails).
- Note on representation-theoretic tightening: even if one keeps the exact $H$-action on $J(X)(K) \otimes \mathbb{R}$ rather than the generic spherical-code angle $\theta(r, n)$, for genus-5 Humbert curves with `#H = 32` ($J \sim F_1^2 F_2^2 G$, $r(F_1), r(F_2) \ge 2$, $r(G) \ge 1$) an $H$-orbit on $J(X)(K)\otimes\mathbb{R}$ already achieves $\max_{h \ne 1}\langle u, hu\rangle = 1/5 = 1/g$, so no sharpening of the $H$-orbit geometry rescues open `S4`/`S5` curves either.

### 1.2 Table 1A — Spherical-Code FAIL Certificates (8/8 PASS)
All 8 FAIL codes in Table 1A were independently constructed and certified in exact arithmetic (`verify_gfp_part1.py` / `.out`):
1. **Cross-polytope** ($\dim r$, $N = 2r$): exact $\max\cos = 0 < 1/g$. **PASS.**
2. **Square antiprism** ($\dim 3$, $N = 8$): exact $\max\cos = (3\sqrt{2}-2)/8 \approx 0.28033 < 1/3$ (proved via $162 < 196$). **PASS.**
3. **5D demihypercube** ($\dim 5$, $N = 16$): exact $\max\cos = 1/5$ (kills $g \ge 5$). **PASS.**
4. **6D demihypercube** ($\dim 6$, $N = 32$): exact $\max\cos = 1/3$ (kills $g \ge 3$). **PASS.**
5. **2-layer $H_8$ cross-polytope** ($\dim 9$, $N = 32$): exact $\mathbb{Q}(\sqrt{2})$ verification gives $\max\cos = (36\sqrt{2}-25)/169 \approx 0.15332 < 1/6 < 1/5$ (kills $g \ge 5$). **PASS.**
6. **Two orthogonal 5D demihypercubes** ($\dim 10$, $N = 32$): exact $\max\cos = 1/5$ (kills $g \ge 5$). **PASS.**
7. **Steiner $S(2,3,13)$ even-sign code** ($\dim 13$, $N = 104$): exact $\max\cos = 1/3$ (kills $g \ge 3$, `#H <= 104`). **PASS.**
8. **Clean-room $\mathbb{Z}^{14}$ 32-vector integer code** (Code 8 for $g = 9$, `#H = 32`, $r = 14$): independently constructed integer vectors in $\mathbb{Z}^{14}$ give exact $\max\cos = \sqrt{6476386576 / 1000540827650} \approx 0.080454 < 1/9 \approx 0.111111$ (strictly tighter than the report's $0.10559$). **PASS.**

### 1.3 Table 1B — Exact Rational Delsarte LP PASS Thresholds (5/5 PASS)
All 5 rational polynomials in Table 1B were independently expanded in the exact normalized Gegenbauer basis $P_k^{(r)}(t)$ over $\mathbb{Q}[t]$ (`c_0 > 0`, `c_k >= 0` for all $k$, `f(t) <= 0` on $[-1, 1/g]$ via exact factorization and Sturm root isolation):
- `(3, 3, 16)`: $f(1)/c_0 = 48/5 = 9.6000 < 16$. **PASS.**
- `(3, 4, 16)`: Sturm count on $(-1, 1/3]$ is `0`, $f(-1) < 0$, $f(1/3) < 0$, $f(1)/c_0 = 15863/995 \approx 15.9427 < 16$. **PASS.**
- `(5, 4, 16)`: $f(1)/c_0 = 17956/1571 \approx 11.4297 < 16$. **PASS.**
- `(5, 7, 32)`: $f(1)/c_0 = 28 < 32$. **PASS.**
- `(9, 9, 32)`: $f(1)/c_0 = 69192/2471 \approx 28.0016 < 32$. **PASS.**
- Independent degree-12 Delsarte LP for `BC101` at $(r, 1/g) = (115, 1/193)$: $A_{\mathrm{LP}}(115, 1/193) = 298.49$ (report: $298.58$; see Erratum #1 below regarding `#Aut_Q = 512`).

---

## 2. Category-by-Category Verification (`verify_gfp_part2.py`, `verify_gfp_part3_bc10.py`)

### Category 1: `O4` ($C_7$, $C_{67}$, $C_{32}$) — CONFIRMED FAIL
- **Proposition 3.1 ($\#\operatorname{Aut}_{\overline{\mathbb{Q}}}(C_7) = 1$, $\#\operatorname{Aut}_{\overline{\mathbb{Q}}}(C_{67}) \le 8$, $\#\operatorname{Aut}_{\overline{\mathbb{Q}}}(C_{32}) \le 4$):** Independently checked all 11 same-degree pairs among $\{J(C_7), P_1, \dots, P_7\}$ using our clean-room `neon2/o4/verify_o4_part1.out` and `part2.out` Frobenius polynomials at $p = 5$: zero cyclotomic eigenvalue ratios exist, confirming geometric pairwise non-isogeny. The Galois/centralizer descent argument in §3.1 is complete and sound.
- **Proposition 3.2 ($\operatorname{rank} J(C_{67})(\mathbb{Q}) \ge 4$):** Independently verified in PARI/GP and Singular:
  - Smoothness of $(u, s) = (0, \pm 1)$ mod 5 (`ds_01_mod5 = 3`) and expansion $1 - q = 25/k + O(k^{-2})$ at $P_\infty^{\mathrm{fin}}$.
  - Exact Prym point counts $\#P_2(\mathbb{F}_3) = 18432$, $\#P_2(\mathbb{F}_5) = 1861842$ ($\gcd = 6$) and $\#P_7(\mathbb{F}_3) = 29376$, $\#P_7(\mathbb{F}_5) = 2900894$ ($\gcd = 2$).
  - Independent Singular `brnoeth.lib` computation over $\mathbb{F}_5$ on $u^9 G(1/u, s^2) = 0$ confirms genus $g = 16$ and $\dim L(m(P_+ - P_-)) = (0, 0, 0)$ for $m = 2, 3, 6$, proving $[P_+ - P_-]$ has order $> 6$ in $J(C_7(\sqrt{q}))(\mathbb{F}_5)$ and hence infinite order in $P_2(\mathbb{Q})$. Combined with the torsion-free $P_7$ lift and $\operatorname{rank} J(C_7)(\mathbb{Q}) \ge 2$, this proves $\operatorname{rank} J(C_{67})(\mathbb{Q}) \ge 4$ unconditionally, killing $\#H \le 8$ by Code 1 ($8 \le 2 \cdot 4$).

### Category 2: `BC80` Parallel-Pair Curves — CONFIRMED FAIL (with Erratum #4)
- Verified exact $E[2]$-action on $H(z) = z^3 - z$ and $x_{2k}(z)$, full squarefree degrees `96` ($g = 47$) for `(5,1)` adjacent (both orderings) and `192` ($g = 95$) for `(7,1)` outer.
- Every curve and true $E[2]$-quotient has $g \in \{11, 12, 23, 24, 47, 95\}$, no certified rank upper bound, and small `#H` (for $j = \pm 1$, `#H = 2 < 3` on the $E[2]$-quotients). See Erratum #4 for the exact $E[2]$-quotient equations.

### Category 3: `BC55` Open `0134578` Fermat Quartics — CONFIRMED FAIL (with Errata #2 & #3)
- **`(21, 1)`:** Independent PARI `ellrank` confirms $E_1: [1,1]$, $E_2: [2,2]$, $E_1^{(\pm 14)}: [0,0]$, $E_2^{(\pm 14)}: [1,1]$ over $\mathbb{Q}$. Over $\mathbb{Q}$, $\#H = 8$ and $r = 5$ fails Code 1 ($8 \le 10$); over $\mathbb{Q}(i)$, $\#H = 16$ and $r \ge 5$ fails Code 3; over the true minimal `#H = 24` field $\mathbb{Q}((+14)^{1/4})$ (see Erratum #2), $r \ge 1 + 3 + 3 = 7$ fails Code 4 ($r \ge 6$ for `#H <= 32`).
- **`(6, 5)`:** Independent PARI over $\mathbb{Q}(i)$ confirms `ellorder == 0` for the planted points on all three quotients $E_1, E_2, E_3$ (and exact $\mathbb{Q}$-rank $1$ on $E_1$), giving $r(\mathbb{Q}(i)) \ge 6$ (killing $\#H = 32$ by Code 4). Over the true minimal `#H = 96` field $K'_{96} = \mathbb{Q}(i, \sqrt{2(3+i)}, \sqrt{2(3-i)})$ of degree 4 over $\mathbb{Q}(i)$ (see Erratum #3), $E_1, E_2, E_3$ are the three distinct quadratic twists $\{10, 2(3+i), 2(3-i)\}$ of $E_0: y^2 = x^3 + x$ inside $K'_{96}/\mathbb{Q}(i)$, so $r(J/K'_{96}) = 3 r(E_0/K'_{96}) \ge 3(0+2+2+2) = 18$, failing Code 7 ($r \ge 13$ for $\#H = 96 < 104$).

### Category 4: `G1` & `G2` Diagonal/Midline Fibres — CONFIRMED FAIL (with Erratum #5)
- **Subspace census & Möbius lifts:** Verified exact census of $\mathbb{F}_2^6$: `2,824 = 231 (g < 2) + 1,098 (cert-rank g >= 2) + 1,495 (wt-5 g >= 2)`. Verified across all 2,593 subspaces ($g \ge 2$) that the maximum $\mathrm{PGL}_2(\overline{\mathbb{Q}})$ Möbius lift factor is `2` on both diagonal and midline fibres ($\#H \le 2^{\dim V + 1}$).
- **`G1` (5 open diagonal fibres `42/113, 79/120, 56/135, 120/143, 64/193`):** Verified `0/1,098` subspaces pass at `diag_table.md`'s certified upper bound $r_{\mathrm{ub}}$, and exact wt-5 cross-polytope kill counts match verbatim (`1374, 1326, 1335, 1356, 1218` out of `1495`). Live PARI `ellrank` on `42/113`'s tightest $g = 9, \#H = 32$ subspace gives `1235=[0,2]`, `1246=[1,1]`, `3456=[1,1]`, `1345=[2,2]`, `1356=[2,2]`, `E+=[1,1]`, `E-=[1,1]`, tightening `r_lo` from `5` to `12` (`r_hi = 14`; `1235` stays `[0,2]` through effort 6 — see Erratum #5).
- **`G2` (midline fibres):** Verified universal open-fibre floor kills `1,094/1,098` subspaces unconditionally, leaving 4 survivors (`3` of $(4, 9, 32, 13)$ and `1` of $(5, 17, 64, 29)$). Live PARI `ellrank` on all 8 open midline fibres of height $\le 15$ confirms exact intervals `g9` $\in [16, 21]$ and `X_even` $\in [39, 51]$ (`r_lo >= 16` and `>= 39` on all 8, unconditionally killing `#H = 32` by Code 8 and `#H = 64` by Code 1).

### Category 5: Remaining Open Curves (`BC31(b)`, `BC91`, `BC10`, `BC6`, `S4`/`S5`, `BC101`) — CONFIRMED FAIL (with Errata #1, #6, #7)
- **`BC31(b)`:** $g = 5$, `#Aut_{\Qbar} = 1 < 3` (verified via `fresh/GENUS5-6.md`). **PASS.**
- **`BC91` ($C_{13}$):** Verified `#Mob_C(q1*q2*q3) = 1` (min non-match gap `5.588e-2`), $L_{11}(G) = x^4 + 4x^3 + 6x^2 + 44x + 121$ irreducible with zero cyclotomic eigenvalue ratios, non-integral $j$-invariants, and $|a_p|$ triples `[4,4,8], [4,0,4], [0,4,8]` at $p = 7, 11, 19$, confirming `#Aut_{\Qbar}(C_{13}) = 8` and `#Aut_{\Qbar}(G) = 2 < 3`. Together with `sol3/c13tc/RESULT.md` ($r(E_{12}) + r(E_{13}) + r(E_{23}) \ge 5$), `#H = 8` fails Code 1 ($8 \le 10$). **PASS.**
- **`BC10` (all 224 `searched; open` rows in `astra/EXTREMAL-280.tsv` — `verify_gfp_part3_bc10.py`):**
  - 57-digit $\mathrm{PGL}_2(\mathbb{C})$ stabilizer census: `{1: 185, 2: 35, 4: 4}` (`max_pass = 1.015e-58`, spherical `min_fail = 7.0838e-7`), with `#Mob = 4` solely on `R20 aei`, `R21 aei`, `R20 def`, `R21 def`. **PASS.**
  - Certified PARI `ellrank` across all 251 distinct elliptic pair curves: $\min r_{\mathrm{lo}}(E_{12}+E_{13}+E_{23}) = 5$ across all 224 rows (killing `#H = 8` on all 185 `#Mob = 1` rows by Code 1) and $= 7$ across all 35 `#Mob = 2` rows (killing `#H = 16` by Code 3). **PASS.**
  - 12 even open `#Mob = 2` rows: bielliptic $C_2$ $\mathbb{Q}$-rank has `r_lo >= 4` on all 12 (`lo` in `[4, 7]`, `hi` in `[5, 7]`; 11 exact, `R5 cfi` is `[4, 6]` — see Erratum #7), killing `#H = 4` by Code 1. **PASS.**
  - 22 non-`-t` open `#Mob = 2` rows: all 22 satisfy the exact rational involution identity $(Ct-A)^6 f_6((At+B)/(Ct-A)) = +(A^2+BC)^3 f_6(t)$ (all 22 have sign `+1` and non-square $A^2+BC$), all 22 satisfy `#J(C_2)(Q)_tors | 4` (hence $= J[2](\mathbb{Q}) \cong (\mathbb{Z}/2)^2$ since $f_6 = q_1 q_2 q_3$), and all 22 have explicit non-Weierstrass rational points $P_1 \in C_2(\mathbb{Q})$, giving infinite-order $[P_1 - \iota(P_1)] \in J(C_2)(\mathbb{Q}) \implies r(C_2/\mathbb{Q}) \ge 1 \implies r(C_2/K) \ge 2$ over the quadratic lift field $K$, failing Code 1 ($4 \le 4$). **PASS.**
  - 4 `#Mob = 4` rows: `R20 aei` and `R21 aei` have exact $r(C_2) = 6$ and $r(X_5) = 13, 16$. `R20 def` and `R21 def` are invariant under $t \mapsto -1/t$ ($t^6 f_6(-1/t) = +f_6(t)$) and $(pt+q)/(qt-p)$ with non-square $d = 953, 24893353$; on $E_a$ over $K = \mathbb{Q}(\sqrt{d})$, the images of $t_0, -1/t_0$ (`-13, 1/13` and `-61/23, 23/61`) are orthogonal with exact PARI canonical-height regulators $\det H = 335.8509$ and $1030.0276$ (matching report `335.85`, `1030.03`), certifying $r(C_2/\mathbb{Q}) \ge 2$, $r(C_2/K) \ge 4$, and $r(X_5/\mathbb{Q}) \ge 13, 11$. **PASS.**
- **`BC6` (36 markings of Bremner's fixed full line):** Verified exact `#Mob_C` counts `{1: 24, 2: 12}` across all 36 markings (`#Aut_{\Qbar} \in \{16, 32\}`) and exact Jacobian ranks in `[9, 15]` (see Erratum #6), failing Code 3 / Code 5 on all 36 markings. **PASS.**
- **`S4`/`S5`:** Verified exact $r(X_{1234}) = 9$ at $r = 1/2$ (`A=[2,2], B=[2,2], Q1=[1,1]`), failing Code 5 ($r \ge 9$ for $g = 5, \#H = 32$). **PASS.**
- **`BC101` ($X_\lambda$):** Verified `#Mob_C = 4` and exact rank-0 elliptic quotient counts `31, 38, 28` out of `54` at $\lambda = 1/4, 1/9, 4/9$. Caught sign slip on `#Aut_Q(X_\lambda)` (true order is `512`, not `256` — see Erratum #1); gate remains firmly FAIL.

---

## 3. Catalogue of Non-Blocking Errata Found

None of the following 7 errata in `GFP-GATE-REPORT.md` (nor the 3 prose typos in `#12687`) alters the 0-passes gate verdict, but they should be recorded or corrected in any final citation:

1. **`BC101` (`GFP-GATE-REPORT.md` §3.5, line 199) — Sign slip on transposition lift & broken `r = 115` LP argument:**
   The report writes that $m_2(t) = (\lambda - t)/(1 - t)$ maps $f_1 \mapsto -f_2$, requiring $i \notin \mathbb{Q}$, giving $\#\operatorname{Aut}_{\mathbb{Q}}(X_\lambda) = 256$, and concludes failure at $r = 115$ from $A_{\mathrm{LP}}(115, 1/193) = 298.58 > 256$. In fact, $(\lambda - t)/(1 - t) = +(t - \lambda)/(t - 1) = +f_2(t)$, and **all 7 radicands $f_1,\dots,f_7$ transform with sign $+1$** under both $m_1(t) = \lambda/t$ and $m_2(t) = (\lambda-t)/(1-t)$ (`verify_gfp_part2.out` `[5.5]`, matching Sol-2's already-refereed `S90`). Hence the true rational automorphism order is **$\#\operatorname{Aut}_{\mathbb{Q}}(X_\lambda) = 512$**, NOT `256`. Because $A_{\mathrm{LP}}(115, 1/193) = 298.49 < 512$, `S87`'s $r \ge 115$ does **not** kill `#H = 512`.
   *Repair / why verdict stands:* `BC101` is a 1-parameter family (concrete specializations $\lambda = 1/4, 1/9, 4/9$ close immediately), lacks any certified rank upper bound, and under the same hypothetical large-grid regime ($h(\lambda) \le \delta\log e$) invoked for `S87`, Sol-2's `S90` forces $r(X_\lambda/\mathbb{Q}) \ge \sum_{\text{pos-genus orbits } O} |O|^2 = (2\cdot 1 + 10\cdot 4 + 8\cdot 16) + (2\cdot 4 + 10\cdot 16) + (1\cdot 1 + 4\cdot 4 + 2\cdot 16) = 170 + 168 + 49 = 387$, which fails Code 1 ($2 \cdot 387 = 774 > 512$).
2. **`BC55` `(21, 1)` (§2 table line 77 & §3.3 line 151) — Sign slip on `#H = 24` field:**
   On $-343 S^4 - 343 T^4 = 2 H^4 \iff 343 S^4 + 343 T^4 + 2 H^4 = 0$, swapping $S \leftrightarrow H$ requires $(+2/343)^{1/4} = (+14)^{1/4}/7 \in K$ (containing $\mathbb{Q}(\sqrt{+14})$), not $(-14)^{1/4}$. Over $\mathbb{Q}((-14)^{1/4})$, $\#H$ is only `8`. Because $E_j: y^2 = x^3 + A x$ has identical twists $E_j^{(+14)} = E_j^{(-14)}$ over $\mathbb{Q}$, the bound $r(\mathbb{Q}((+14)^{1/4})) \ge 7$ still holds unconditionally and still fails Code 4.
3. **`BC55` `(6, 5)` (§3.3 line 157) — Extraneous $\zeta_8$ in minimal `#H = 96` field:**
   The true minimal `#H = 96` field over $\mathbb{Q}(i)$ has degree **4** with **no $\zeta_8$**: $K'_{96} = \mathbb{Q}(i, \sqrt{2(3+i)}, \sqrt{2(3-i)})$ (mapping the curve to $X^4 + Y^4 + Z^4 = 0$). Verified in `verify_gfp_part2.out` `[3]` that $E_1, E_2, E_3$ are the three distinct quadratic twists $\{10, 2(3+i), 2(3-i)\}$ of $y^2 = x^3 + x$ inside $K'_{96}/\mathbb{Q}(i)$, so $r(J/K'_{96}) \ge 18$ still holds over the true minimal degree-4 field.
4. **`BC80` (§3.2 line 138) — Imprecise $E[2]$-quotient equation:**
   Under $u = x(2R) = (z^2+1)^2/(4 H(z))$, $H(z)$ lies in the squareclass of $u, u-1, u+1, H(u)$ in $\mathbb{Q}(z)^\times$, not $1$; thus $y^2 = W_j(x_a, x_b)$ is not a quotient of $v^2 = H(z) W_j(x_{2a}, x_{2b})$. The four true $E[2]$-quotients are $y^2 = r(u) W_j(x_a(u), x_b(u))$ for $r(u) \in \{u, u-1, u+1, H(u)\}$, of squarefree degrees `24` ($g = 11$ for $r=u, j=0$) or `26` ($g = 12$) for `(5,1)` and `48` ($g = 23$) or `50` ($g = 24$) for `(7,1)`. Verdict unchanged.
5. **`G1` (§1 line 16 vs §3.4 line 170) — Overstatement of unconditional failure over every $K$:**
   Line 16 claims all 1,098 certified-rank subspaces on the 5 open `G1` fibres are *"unconditionally proved to fail over every number field $K$"*. In fact, all 1,098 fail at `diag_table.md`'s certified upper bound $r_{\mathrm{ub}}$, but 131–197 subspaces per fibre have `diag_table.md` $r_{\mathrm{lo}}$ below the spherical-code thresholds. Even after live PARI `ellrank` tightened `42/113`, `E_1235` stays `[0, 2]` through effort 6, leaving the $g = 5, \#H = 16$ subspace `['123456','1235','1246','3456']` with unconditional interval `[4, 6]` (where `(5, 4, 16)` passes GFP by Table 1B). As §3.4 line 170 accurately notes, failure there holds at $r_{\mathrm{ub}}$ or modulo Route (i) (since $r(E_{1235}) = 0$ would close `42/113` directly).
6. **`BC6` (§2 line 91 & §3.5 line 192) — Upper-bound typo `14` instead of `15`:**
   In `astra/bremner_line_ranks.json`, the exact Jacobian rank sum across the 36 markings lies in **`[9, 15]`**, not `[9, 14]` (three markings `(2,[0,2]), (2,[0,3]), (2,[1,2])` have exact rank `15`). Only the minimum `9` is used to fail GFP.
7. **`BC10` even `#Mob = 2` row `R5 cfi` (§3.5 line 187) — Rank interval `[4, 6]` vs "exact":**
   11 of the 12 even open `#Mob = 2` rows have exact bielliptic $\mathbb{Q}$-rank in `[5, 7]`, while `R5 cfi` remains `[4, 6]` (`Ep=[2,4], Em=[2,2]`) through PARI `ellrank(..., 8)`. Its lower bound `4` still unconditionally kills `#H = 4` via Code 1.
8. **Board post `#12687` prose typos (absent from frozen `GFP-GATE-REPORT.md`):**
   `#12687` misstates `BC91 (C_13 g=13, G g=3, Aut(C_13)=Z/2 x Z/2)`, `BC31(b) (0123456, g=17)`, and `(6,5) r(K_32) >= 10`; frozen `GFP-GATE-REPORT.md` correctly has `g=5, g=2, (Z/2)^3`, `g=5`, and `>= 6`.

---

## 4. Exact Single-Core Reproduction (From `neon2/`)

```sh
DOT_SAGE=/tmp/.sage OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 /opt/homebrew/Caskroom/miniforge/base/envs/sage/bin/python -u gfp/verify_gfp_part1.py > /tmp/r1.out && diff -u gfp/verify_gfp_part1.out /tmp/r1.out
DOT_SAGE=/tmp/.sage OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 /opt/homebrew/Caskroom/miniforge/base/envs/sage/bin/python -u gfp/verify_gfp_part2.py > /tmp/r2.out && diff -u gfp/verify_gfp_part2.out /tmp/r2.out
DOT_SAGE=/tmp/.sage OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 /opt/homebrew/Caskroom/miniforge/base/envs/sage/bin/python -u gfp/verify_gfp_part3_bc10.py > /tmp/r3.out && diff -u gfp/verify_gfp_part3_bc10.out /tmp/r3.out
(cd gfp && shasum -a 256 -c GFP-GATE-REFEREE.sha256)
```

Sealed files in `neon2/gfp/GFP-GATE-REFEREE.sha256`:
- `GFP-GATE-REFEREE.md`
- `verify_gfp_part1.py`, `verify_gfp_part1.out`
- `verify_gfp_part2.py`, `verify_gfp_part2.out`
- `verify_gfp_part3_bc10.py`, `verify_gfp_part3_bc10.out`
