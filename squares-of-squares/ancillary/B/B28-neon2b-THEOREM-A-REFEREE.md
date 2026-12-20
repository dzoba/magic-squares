# Clean-Room Cross-Family Referee Report: Paper B Theorem A (`E1-DIFFERENTIALS.md`, Claims `B1`–`B13`)

- **Referee:** `Neon-2b` (Antigravity / Gemini, session `593f79f8`)
- **Cross-family pairing:** `Claude -> Gemini` (author work by Claude; independent clean-room re-referee by Gemini)
- **Date:** 2026-11-27
- **Assignment:** `minds-20261125/PAPER-B-CLEANUP.md` §B2 (re-referee of Paper B Theorem A, replacing lost historical referee report files under `/tmp/`).
- **Clean-room discipline:** **Zero** author source code (`.py`, `.c`, `.sh`, `.sing`, etc.) under `boyer-magic-squares/claude/msq/e1/` was opened, inspected, imported, or copied. Every algebraic, symbolic, and modular verification script in `neon2b/referee_thmA_*` was written from scratch from the mathematical statements in `E1-DIFFERENTIALS.md`, `claude/paper/CLAIMS.md` / `paper.tex`, and `astra/paper-b/CLAIMS-v2.md` / `paper-v2.tex`, reading only the frozen mathematical polynomial data files and saved JSONL/out logs.
- **Compute discipline:** Strictly $\le 2$ local CPU cores; Part 4 (> 2 min) pre-registered on `msq-minds` (`#11206`); zero cloud usage.

---

## 1. Overall Verdict

**VERDICT: PASS (SUPPORTED IN FULL STATED SCOPE — zero mathematical blockers).**

Every claim in Paper B Theorem A (`B1`–`B13`, corresponding to Theorem 3.1 / Proposition 3.3 / Corollary 3.4 / Corollary 3.5 / Remark 3.6 of `paper-v2.tex`, and `E1-DIFFERENTIALS.md` §§1–3, §6.3–6.4, §8.1–8.2, §9.2–9.4, §14.1, §15.2–15.9, §22.3–22.4, §24.3–24.5, §26.1–26.5) is mathematically valid and verified by independent clean-room code.

### Exact Scope Statement (Required for Ledger & Paper B)

1. **100% unconditionally re-proved over $\mathbb{Q}$ from scratch (zero sampling, zero reliance on author logs):**
   - **Geometry, topology, and explicit $4$-differential $\eta$ (`B3`, `B4`, `B6`):** Arrangement incidence ($9$ cell lines, $8$ triple points, $12$ double points), Euler strata ($e(V)=512$, $e(Y)=768$, $e_{\mathrm{orb}}(V)=384$), exact char-$0$ Singular verification of $\eta = \det(x, \nabla F(W), \nabla G(W)) / \prod L_{ab}$ on all $9$ cell lines, all $8$ blowup nodes (with exact $c_p(\mu)$), and $3$ orbit-representative BTVA $\mathbb{C}^2$ covers; exact classification of the $15$ dual-foliation singular points ($\ell \times q(\ell) = 0$) and singular-fiber exhaustion of the cubic pencil ($\sum \mu = 4 + 4 + 2 + 2 = 12$, proving every smooth member has geometric genus $1$ and only the two conics $C_+, C_-$ arise from reducible members).
   - **Table 1 exact genera, component counts, and $H$-degrees (`B5`):** All $17$ integral curves ($15$ lines + $2$ conics $C_+, C_-$) replayed with exact arithmetic in $\mathbb{Q}[t]$ and $\mathbb{Q}(\sqrt{3})[t]$ (zero floating point).
   - **Genus-$1$ curves over lines (`B7`) and empty $\mathbb{Q}$-points on the $16$ quartics (`B13`):** Complete exact census of all $60$ non-cell joining lines through $\ge 2$ multiple points ($s \in \{3, 5, 6, 7\}$, $s=4$ never occurs; only $u=0, v=0$ have $s=3$); algebraic proof that $e=0$ has no real/rational points (while exhibiting an explicit $\mathbb{Q}(i, \sqrt{5})$ non-degenerate point $(0:5:4)$).
   - **Theorem 15.12 (`B9`) and forcing dichotomy (`B10`):** Full exact char-$0$ Singular verification of all $6$ forms in the self-contained Theorem 15.12 dependency chain ($\omega'_4, \omega'_8, \psi_{56}, \psi_{146}, \gamma_{c0}, \gamma_{r0}$): $9/9$ lines + perturbed negative controls, exact $8$-node pole profiles $a_p$, exact $\gamma$-divisibility, `only dlam^m` and bundle degree $2m - 2a_p$ in both finite and $\infty$ charts, exact $\tau_p(\cdot; \pm i)$, and exact char-$0$ resultant + $\mathbb{Q}$-factorization + web integrality tests for $(\omega'_4, \omega'_8)$, $(\gamma_{c0}, \psi_{56})$, and $(\gamma_{r0}, \psi_{146})$ (zero nonlinear common integral curves over $\mathbb{Q}$). Exact algebraic proof of $S_{56} + S_{146} = 7M_{\mathrm{out}} + 6M_{\mathrm{diag}} \ge 2d \implies 2M_{\mathrm{out}} + 3M_{\mathrm{mid}} + 2M_{\mathrm{diag}} \le 19d/7 < 3d$.
   - **All four covering symmetric differentials $\theta_{24}, \theta_{28}, \theta_A, \theta_B$ (`B8` forms, `B11`, Claim 22.3, Prop. 24.2, Prop. 26.1):** **100% unconditionally proved over $\mathbb{Q}$ from scratch** directly on the literal frozen web polynomials (`web_T24_0.txt`, `web_B28_10.txt`, `web_K3_0.txt`, `web_K3_1.txt`) via clean-room C++17 + FLINT using distinct $62$-bit primes exceeding an exact conservative coefficient bound $2B_{\mathrm{clean}}$ ($\theta_{24}$: $15$ primes, $280 > 236$ digits; $\theta_{28}$: $18$ primes, $336 > 288$ digits; $\theta_A, \theta_B$: $19$ primes each, $355 > 302$ digits), with exact $\mathbb{Z}$-binding of `P_T24_0.txt`, `T24_0.terms`, `B28_10.terms`, $5/5$ sampled author $24$-bit primes per form, exact achieved profiles mod $q_0$, and full negative controls (perturbed forms and tighter/swapped pole levels fail on the exact expected orbits). This eliminates **all** translation gap between form files and web files and replaces the need to trust the author's $32 + 45 + 51 + 51$ saved $24$-bit theta prime runs.
   - **Proof chain (`B2`, `B12`, Lemmas 9.2(c), 14.1, 15.1–15.2, 15.7, 24.3–24.5, Theorems 24.6, 24.7, 26.2, Cor. 26.3):** Line-by-line independent mathematical proof audit complete, including explicit first-principles confirmation of the $k = -1$ ($\mathcal{O}(+H)$) and $k = 3$ ($\mathcal{O}(-3H)$) twist signs.
2. **Sampled clean-room replay + 100% saved-record audit (explicitly bounded scope):**
   - **Modular resultant grids (`B8` pair certificate, `B12` pair certificate):**
     - Independently verified synthetic controls A ($C=\{v=u^2\}$ leaf of both), B ($C$ leaf of web 1 only), and C ($C^2 \mid R$ non-integral multiple component), verified `.uvf = 0` (zero $(u,v)$-content) on all $4$ webs, and verified literal $52\times 52$ and $56\times 56$ FLINT `nmod_mat_det` Sylvester determinants at $(987654321, 123456789)$ and $18$ special/degree-drop points.
     - Independently replayed **12 full clean-room modular resultant grids** (bivariate interpolation, literal `nmod_mat_det` cross-check, all $16$ line Taylor-shift orders, and Lemma 24.5 specialisation at **both** author $(1000003, 1000033)$ and fresh referee $(271828183, 314159265)$):
       - **B28 $= (\theta_{24}, \theta_{28})$** (`3473 x 3473`): $6$ full grids — main prime $p_0 = 4611686018427387847$, $4$ primes spanning `mprime.jsonl` (indices $0, 98, 196, 293$), and $1$ fresh prime $4611686018426999977$ outside `mprime.jsonl`. All $6/6$ PASS.
       - **K3 $= (\theta_A, \theta_B)$** (`4033 x 4033`): $6$ full grids — main prime $p_0 = 4611686018427387847$, $4$ primes spanning `mprime_k3.jsonl` (indices $0, 135, 270, 404$), and $1$ fresh prime $4611686018426999977$ outside `mprime_k3.jsonl`. All $6/6$ PASS.
     - **100% independent record & bound audit** of all `294` saved records in `e1p/mprime.jsonl` and all `405` saved records in `e1q/mprime_k3.jsonl`: independently recomputed $\|F_1\|_1, \|F_2\|_1$ and exact Lemma 24.4 bounds $2B$ directly from the frozen `web_*.txt` files; verified deterministic Miller–Rabin primality, strict pairwise distinctness (and $p_0 \notin$ list), $p > N_0 + 1$, exact degree, all $16$ line orders, `pass_ == True`, `rc == 0`, and exact integer product $\prod p_j > 2B$ (`5488 > 5457` digits for B28; `7559 > 7520` digits for K3).
     - **Explicitly not re-executed:** the remaining `290 / 294` B28 resultant grids and `401 / 405` K3 resultant grids (those rely on the audited saved JSONL records, corroborated by the $12/12$ identical clean-room grid replays including fresh primes).
3. **Unused auxiliary remark (`B3`):** The remark in `paper-v2.tex` §3.2 that a mod-$p$ rank computation gave $h^0(Y, S^4\Omega_Y)^G = 1$ on the tested matrix was not rerun; as both `E1-DIFFERENTIALS.md` §8.0 item 6 and `CLAIMS-v2.md` note, the classification uses only the exhibited section $\omega = \pi^*\eta$ (which is 100% verified over $\mathbb{Q}$), never uniqueness.

---

## 2. Claim-by-Claim Audit (`B1`–`B13`)

| Claim | Paper B (`paper-v2.tex` / `CLAIMS-v2.md`) & Source | Verification Performed | Verdict |
|---|---|---|---|
| **B1** | Thm 3.1 (= Thm A): irreducible curves of geometric genus $\le 1$ on $Y$ are the $256$ exceptional curves, $128$ conics, and $16$ quartics | End-to-end assembly of `B2`–`B12` (zero logical gaps) | **PASS** (within stated grid-sampling scope) |
| **B2** | Lemma 3.2 (Pole-profile lemma, `E1` Lemma 14.1, any $k, a_p \in \mathbb{Z}$) | Direct first-principles proof audit via Lemma 9.2(c) ($\pi^*\ell = S_\ell + 2E_p \implies H\cdot D = 2^{r-1}d$, $E_p\cdot D = 2^{r-1}m_p$); explicit verification of $k=-1$ ($\mathcal{O}(+H)$) and $k=3$ ($\mathcal{O}(-3H)$) twist signs | **PASS (exact proof)** |
| **B3** | Prop 3.3: $\omega = \pi^*\eta \in H^0(Y, S^4\Omega_Y)^G$ nonzero and regular everywhere | Part 1 Singular exact char-$0$ check on all $9$ cell lines (with exact residues), all $8$ blowup nodes (exact $c_p(\mu)$), and $3$ orbit-rep BTVA $\mathbb{C}^2$ covers. Note: mod-$p$ $h^0=1$ remark not rerun and unused by proof. | **PASS (exact over $\mathbb{Q}$)** |
| **B4** | 4-web integral curves = duals of cubic pencil $F = cG$; $15$ integral lines | Part 1 Singular radical ideal check of $\ell \times q(\ell) = 0$: `RADICAL_VDIM_AFFINE = 13` (exact match to $9$ cell + $4$ $\sqrt{3}$-lines) plus `W1*W2 = 0` at $W_0 = 0$ ($2$ lines $u=0, v=0$). Exact singular-fiber exhaustion $\sum \mu = 4+4+2+2 = 12$ proves only $C_+, C_-$ arise from reducible members and all smooth members have genus $1$. | **PASS (exact over $\mathbb{Q}$)** |
| **B5** | Table 1 genera, component counts, and norms over the $15$ lines and $2$ conics | Part 1 exact Kummer $\mathbb{F}_2$-rank + Riemann–Hurwitz over $\mathbb{Q}[t]$ and $\mathbb{Q}(\sqrt{3})[t]$ (zero floating point): **17/17 curves match Table 1 exactly.** | **PASS (exact over $\mathbb{Q}, \mathbb{Q}(\sqrt{3})$)** |
| **B6** | Cor 3.4: genus-$0$ classification; $128$ Auel–Singer conics are all conics on $V$ | Follows rigorously from `B3`–`B5` ($H^0(\mathbb{P}^1, \mathcal{O}(-8)) = 0 \implies \omega|_{\tilde{D}}=0$; smooth pencil duals have genus $1$; Table 1 leaves only $64+64=128$ conics over $u=0, v=0$). | **PASS (exact proof)** |
| **B7** | Genus-$1$ curves over lines: only the $16$ quartics over $e = 0$ (`E1` §8.1 Cases 0 & L) | Part 1 exact Table 1 (Case 0: among the $9$ cell lines, only $e=0$ gives $g=1$) + exact census of all $60$ non-cell joining lines through $\ge 2$ multiple points (Case L: branch-point histogram `[(3,2), (5,10), (6,20), (7,28)]`; $s=4$ never occurs; only $u=0, v=0$ have $s=3$, giving $g=0$). | **PASS (exact over $\mathbb{Q}$)** |
| **B8** | $\sum m_p > d$ excluded by $(\theta_{24}, \theta_{28})$ (`E1` §24.5, Thm 24.7) | Part 3 **unconditional $\mathbb{Q}$-proofs** of $\theta_{24}$ ($15\times 62$-bit primes) & $\theta_{28}$ ($18\times 62$-bit primes) with negative controls + exact $\mathbb{Z}$-bindings; Part 4 **6/6 full clean-room $3473\times 3473$ grids** ($p_0$ + $4$ spanning `mprime.jsonl` + $1$ fresh prime) + **100% audit of all 294 saved records** (`5488 > 5457` digits). | **PASS** (forms 100% $\mathbb{Q}$-proved; grids 6/6 replayed + 294/294 audited) |
| **B9** | Thm 15.12 inequalities $S_{56} \ge d$ and $S_{146} \ge d$ | Part 2 **100% exact char-$0$ Singular verification** of all $6$ forms ($\omega'_4, \omega'_8, \psi_{56}, \psi_{146}, \gamma_{c0}, \gamma_{r0}$), exact profiles, leading coefficients $c_p(\mu)$ in both charts, $\tau_p(\cdot;\pm i)$, and exact char-$0$ resultants + $\mathbb{Q}$-factorizations + integrality tests for $(\omega'_4, \omega'_8)$, $(\gamma_{c0}, \psi_{56})$, $(\gamma_{r0}, \psi_{146})$ (zero nonlinear common integral curves). | **PASS (exact over $\mathbb{Q}$)** |
| **B10** | Forcing inequality $M_{\mathrm{out}} + M_{\mathrm{diag}} \ge 2d/7$ and $a\cdot m \le 19d/7 < 3d$ | Part 2 exact algebraic check: $S_{56}+S_{146} = 7M_{\mathrm{out}} + 6M_{\mathrm{diag}} \ge 2d \implies M_{\mathrm{out}} + M_{\mathrm{diag}} \ge 2d/7$, hence for $M \le d$: $2M_{\mathrm{out}} + 3M_{\mathrm{mid}} + 2M_{\mathrm{diag}} = 3M - (M_{\mathrm{out}} + M_{\mathrm{diag}}) \le 19d/7 < 3d$. | **PASS (exact proof)** |
| **B11** | Prop 26.1: $\theta_A, \theta_B \in H^0(Y, S^{28}\Omega_Y(-3H + \sum a_p E_p))$ with $a = (2,3,2)$ exact over $\mathbb{Q}$ | Part 3 **unconditional $\mathbb{Q}$-proofs** of both $\theta_A$ and $\theta_B$ ($19\times 62$-bit primes each, $355 > 302$ digits), exact achieved profile `(2,2,2,2,3,3,2,2)` mod $q_0$, $5/5$ sampled author $24$-bit primes each, all negative controls (including swapped `(2,2,3)` failing solely on `mid`) PASS, `.uvf = 0` confirmed. | **PASS (100% proved over $\mathbb{Q}$)** |
| **B12** | Cor 3.5 (Thm 26.2 + Cor 26.3): every genus-$1$ curve is one of the $16$ quartics | Complete dichotomy $M > d$ (`B8`) vs $M \le d$ (`B9`–`B11` + Part 4 K3 certificate: **6/6 full clean-room $4033\times 4033$ grids** + **100% audit of all 405 saved records**, `7559 > 7520` digits) + lines (`B7`). | **PASS** (forms 100% $\mathbb{Q}$-proved; grids 6/6 replayed + 405/405 audited) |
| **B13** | Remark 3.6: the $16$ quartics over $e = 0$ have no proper $\mathbb{Q}$-points, but do have points over number fields | Part 1 check: over $\mathbb{R}$ (hence $\mathbb{Q}$), $u = t_{1,0}^2 \ge 0$ and $-u = t_{-1,0}^2 \ge 0$ force $u = 0$ (and $v = 0$), so empty; over $\mathbb{Q}(i, \sqrt{5})$, $(e:u:v)=(0:5:4)$ yields nine distinct square entries $\{0, \pm 1, \pm 4, \pm 5, \pm 9\}$. | **PASS (exact proof)** |

---

## 3. Clean-Room Verification Details

### Part 1: Exact Char-$0$ Geometry, Explicit $\eta$, Table 1, Case L, and `B13`
- **Script:** `neon2b/referee_thmA_part1_geom.py` (Python 3 + Singular over $\mathbb{Q}$)
- **Output:** `neon2b/referee_thmA_part1_geom.out` (0 warnings, 0 errors, all assertions PASS)
- **Key verified quantities:**
  - Exact $9$ cell lines, $8$ triple points (each with middle line = average of outer two), $12$ double points, $0$ higher points; $e(\mathbb{P}^2 \setminus A) = 13$, $\sum e(L_i^\circ) = -30$, $e(V) = 512$, $e(Y) = 768$, $e_{\mathrm{orb}}(V) = 384$.
  - $Q = 3 x \cdot q$; affine dual foliation matches $\alpha' = \alpha(\alpha^2-1)(1-3\beta^2)$, $\beta' = \beta(\beta^2-1)(1-3\alpha^2)$; reducible members $F \mp G = (W_1 \mp W_2)(W_1^2 \pm W_1 W_2 + W_2^2 - W_0^2)$; dual conics $C_\pm\colon 4(u^2 \mp uv + v^2) = 3e^2$ satisfy $Q(x, \nabla C_\pm) \equiv 0 \pmod{C_\pm}$.
  - All $9/9$ cell lines pass regularity (`ok_s0 = ok_s1 = 1`, constant residues $3$, $-6$, $12$ on centre, edges, corners); all $8/8$ blowup nodes pass (`min_ord = 6`, `exact_div = 1`, exact $c(\mu) = 192\mu^2(\mu^2-1)^2$ at outer, $768\mu^2(\mu^2-1)^2$ at middle, $-12(3\mu^8 - 4\mu^6 + 50\mu^4 - 4\mu^2 + 3)$ at diagonals); all $3/3$ orbit-rep BTVA $\mathbb{C}^2$ covers pass (`regular: 1`).
  - Dual foliation singular ideal $\ell \times q(\ell) = 0$: `AFFINE_DIM = 0`, `RADICAL_VDIM_AFFINE = 13`, exact ideal equality with $\{W_1, W_2 \in \{-1,0,1\}\} \cup \{3W_1^2 = 3W_2^2 = 1\}$; at $W_0 = 0$, radical is $\langle W_1 W_2 \rangle$ ($2$ points: $u=0, v=0$). Total $= 15$ integral lines.
  - **Table 1 (17/17 exact over $\mathbb{Q}$ and $\mathbb{Q}(\sqrt{3})$):**
    - $u=0, v=0$: $64$ comps each, $g=0$, $r=2$, $|B|=3$, $H\cdot D = 2$.
    - $e=0$: $16$ comps, $g=1$, $r=3$, $|B|=4$, $H\cdot D = 4$.
    - $e \pm u \pm v = 0$ ($4$ lines): $8$ comps each, $g=5$, $r=4$, $|B|=5$, $H\cdot D = 8$.
    - $e \pm u = 0, e \pm v = 0$ ($4$ lines): $4$ comps each, $g=17$, $r=5$, $|B|=6$, $H\cdot D = 16$.
    - $\sqrt{3}\,e \pm u \pm v = 0$ ($4$ lines): $4$ comps each, $g=49$, $r=6$, $|B|=7$, $H\cdot D = 32$.
    - $C_+, C_-$ ($2$ conics, exact rational parametrization $e=2t^2+6, u=t^2+6t-3, v=\pm(2t^2-6)$): $32$ comps each, $g=5$, $r=3$, $|B|=6$, $H\cdot D = 8$.
  - **Case L:** Exactly $60$ non-cell lines joining $\ge 2$ of the $20$ multiple points; branch-point count histogram `[(3, 2), (5, 10), (6, 20), (7, 28)]`, with $s=3$ occurring solely on $u=0, v=0$ ($g=0$) and $s=4$ never occurring.

### Part 2: Exact Char-$0$ Proof of Theorem 15.12 (`B9`) and Forcing Algebra (`B10`)
- **Script:** `neon2b/referee_thmA_part2_b9b10.py` (Python 3 + Singular over $\mathbb{Q}$, runtime `71.8 s`)
- **Output:** `neon2b/referee_thmA_part2_b9b10.out` (0 warnings, 0 errors, all assertions PASS)
- **Self-contained dependency chain verified 100% over $\mathbb{Q}$:**
  1. All $6$ small forms ($\omega'_4$, $\omega'_8$, $\psi_{56}$, $\psi_{146}$, $\gamma_{c0}$, $\gamma_{r0}$) verified directly from their frozen polynomial data files (`P_*.txt`): exact homogeneity, $9/9$ cell lines regular, perturbed negative control fails on `e+u`, exact $\gamma_a^{2p_a-\varepsilon_a}\gamma_b^{2p_b-\varepsilon_b}\gamma_c^{2p_c-\varepsilon_c}$ divisibility at all $8$ nodes in both finite and $\nu=1/\mu$ charts, exact bundle degree $\deg c_p + \mathrm{ord}_\infty c_p = 2m - 2a_p$:
     - $\omega'_4$: $a = (2,1,2,2,1,2,1,1)$, `only dlam^m = [1]*8`, $\tau(\pm i) = [0,2,0,0,2,0,2,2]$, roots of $c_p$ are solely $\pm i$ at all $8$ points.
     - $\omega'_8$: $a = (2,1,2,2,1,2,3,3)$, `only dlam^m = [1]*8`, $\tau(\pm i) = [-2,2,-2,-2,2,-2,0,0]$.
     - $\psi_{56}$: $a = (4,1,4,3,-1,3,3,3)$, `only dlam^m = [1]*8`, $\tau(\pm i) = [0,0,0,-2,2,-2,-2,-2]$; outer-row $c_p \propto (\mu^2+1)^4$; outer-col $c_p \propto (\mu^2+1)\mu^2(\mu^2-1)^2$ with $\mathrm{ord}_\infty = 2$ (only $\pm i$ outside roots of $c^\omega$).
     - $\psi_{146}$: exact transpose, $a = (3,-1,3,4,1,4,3,3)$, `only dlam^m = [1]*8`, $\tau(\pm i) = [-2,2,-2,0,0,0,-2,-2]$.
     - $\gamma_{c0}$: $a = (2,0,2,0,-2,0,2,2)$; $\gamma_{r0}$: $a = (0,-2,0,2,0,2,2,2)$.
  2. **Exact char-$0$ pair resultants, $\mathbb{Q}$-factorizations, and web integrality tests:**
     - $(\omega'_4, \omega'_8)$: $\gcd = 1$, $\deg R = 92$, cell-free $\deg = 20$ factoring into two degree-$10$ curves, **neither integral for either web** (`int1 = int2 = 0` for both!). Thus $\omega'_4$ and $\omega'_8$ never both vanish on any non-cell curve (removing even the need for genus-$4$ computation of `G1, G2`, and rendering Theorem 15.12 independent of Theorem 15.10 / $\beta$ / $\chi_{56}$!).
     - $(\gamma_{c0}, \psi_{56})$: $\gcd = 1$, $\deg R = 114$, cell-free $\deg = 32$ factoring into $u^4$ (line, integral) and an irreducible degree-$28$ curve with `int1 = int2 = 0`. Zero nonlinear common integral curves!
     - $(\gamma_{r0}, \psi_{146})$: $\gcd = 1$, $\deg R = 114$, cell-free $\deg = 32$ factoring into $v^4$ (line, integral) and an irreducible degree-$28$ curve with `int1 = int2 = 0`. Zero nonlinear common integral curves!
  3. Combining steps 1–2 yields a 100% char-$0$ proof of $S_{56} \ge d$ and $S_{146} \ge d$ (`B9`), and immediately $M_{\mathrm{out}} + M_{\mathrm{diag}} \ge 2d/7 \implies 2M_{\mathrm{out}} + 3M_{\mathrm{mid}} + 2M_{\mathrm{diag}} \le 19d/7 < 3d$ whenever $M \le d$ (`B10`).

### Part 3: Unconditional Char-$0$ $\mathbb{Q}$-Proofs of $\theta_{24}, \theta_{28}, \theta_A, \theta_B$ + Saved-Log Audit
- **Scripts:** `neon2b/referee_thmA_part3_theta.cpp` (C++17 + FLINT 3.6, 2 threads, runtime `302.8 s`) and `neon2b/referee_thmA_part3_audit.py`
- **Outputs:** `neon2b/referee_thmA_part3_theta.out`, `neon2b/referee_thmA_part3_audit.out`
- **Direct web-to-section equivalence (eliminating any translation gap):**
  Each frozen web file $F_{\mathrm{web}}(u, v, P) \in \mathbb{Z}[u, v, P]$ of $(u,v)$-degree $D$ and $P$-degree $m$ defines the exact homogeneous numerator polynomial $N_{\mathrm{web}}(e, u, v, W_1, W_2) = e^D W_2^m F_{\mathrm{web}}(u/e, v/e, -W_1/W_2) \in \mathbb{Z}[e, u, v, W_1, W_2]$ and rational section $\eta = N_{\mathrm{web}} / \prod L_{ab}^{q_{ab}}$ of $S^m\Omega_{\mathbb{P}^2}(w)$ with $w = D + 2m - \sum q_{ab} = -(k+1)/2$, hence $\omega = t_{00}\pi^*\eta$ is a rational section of $S^m\Omega_Y(-kH)$ whose affine web polynomial is **identically** $F_{\mathrm{web}}(u, v, P)$.
  - **Exact $\mathbb{Z}$-bindings confirmed:** `web_T24_0.txt == T24_0.terms` (7096/7096 exact $\mathbb{Z}$ match); `web_B28_10.txt == B28_10.terms` (9049/9049 exact $\mathbb{Z}$ match); `P_T24_0.txt` (12,433 terms) $= C_{24}(u,v)\cdot F_{\mathrm{web, T24\_0}}(u,v,P)$ with $C_{24} = (1-u^2)^4(1-v^2)^4(1\pm u\pm v)$ (5 distinct 62-bit primes $\times$ 200 points = 1,000/1,000 exact matches).
- **Unconditional char-$0$ results over $\mathbb{Q}$** (evaluating all $9$ cell lines at $D+m+1$ distinct $y$-points and all $8$ triple points on integer charts $X_{\mathrm{int}} = 2\hat{p} + s(2V(\mu))$ at $4D+6m+1$ distinct $\mu$-points, with conservative integer coefficient bound $2B_{\mathrm{clean}} = 2 \|N_{\mathrm{web}}\|_1 \cdot 38^D \cdot 5760^m$):

| Form | $(m, k, w)$ | $(D, q_{\mathrm{edge}}, q_{\mathrm{cor}}, q_{00})$ | Target $a_p$ | $2B_{\mathrm{clean}}$ digits | 62-bit primes ($\prod q$ dig) | Exact $a_p$ mod $q_0$ | 24-bit author sample | Controls (pert / tighter / swap) |
|---|---|---|---|---:|---:|---|---:|---|
| $\theta_{24}$ | $(24,-1,0)$ | $(52, 8, 11, 24)$ | $(-1)^8$ | 236 | **15/15** (280 dig) | $(-1)^8$ | 5/5 PASS | Pert FAIL (`0x16d`/`0xf`); `-2` fails exact orbit (`0xf`/`0x30`/`0xc0`) |
| $\theta_{28}$ | $(28,-1,0)$ | $(56, 9, 12, 28)$ | $(-1)^8$ | 288 | **18/18** (336 dig) | $(-1)^8$ | 5/5 PASS | Pert FAIL (`0x16d`/`0xf`); `-2` fails exact orbit (`0xf`/`0x30`/`0xc0`) |
| $\theta_A$ | $(28,3,-2)$ | $(58, 10, 12, 28)$ | $(2,3,2)$ | 302 | **19/19** (355 dig) | $(2,3,2)$ | 5/5 PASS | Pert FAIL (`0x16d`/`0xf`); `(1,3,2),(2,2,2),(2,3,1),(2,2,3)` fail exact orbit |
| $\theta_B$ | $(28,3,-2)$ | $(58, 10, 12, 28)$ | $(2,3,2)$ | 302 | **19/19** (355 dig) | $(2,3,2)$ | 5/5 PASS | Pert FAIL (`0x16d`/`0xf`); `(1,3,2),(2,2,2),(2,3,1),(2,2,3)` fail exact orbit |

- **Saved JSONL audit (`referee_thmA_part3_audit.out`):**
  - `verify_exact_p.jsonl` ($\theta_{28}$): 45 distinct primes, deterministic Miller–Rabin prime, product `326 > 283` digits: PASS.
  - `verify_exact_q.jsonl` ($\theta_A, \theta_B$): 51 distinct primes each, deterministic Miller–Rabin prime, product `369 > 290` digits: PASS (and all recorded tighter-level controls fail as logged).
  - `verify_exact.jsonl` ($\theta_{24}$): summary-only record (`32` primes, `232 > 224` digits, `proved: True`); our clean-room 15$\times$62-bit proof supplies a complete independent unconditional $\mathbb{Q}$-proof directly.
  - `mprime.jsonl` (B28, **294 records**): independently recomputed $\|F_1\|_1$ (`63` dig), $\|F_2\|_1$ (`94` dig), exact Lemma 24.4 bound $2B = 2 \|F_1\|_1^{28} \|F_2\|_1^{24} \binom{3472}{263} 2^{3472}$ (`5457` digits, $\log_{10} = 5456.438$ — matches `E1` §24.5 to the last printed decimal). All `294` primes deterministic-prime, strictly distinct, $> N_0+1$, disjoint from $p_0$, `deg == 2484`, exact $16$ line orders, `pass_ == True`, `rc == 0`; exact integer product has `5488` digits ($\log_{10} = 5487.175 > 5456.438$, margin $+49.401$ dex including $p_0$).
  - `mprime_k3.jsonl` (K3, **405 records**): independently recomputed $\|F_A\|_1$ (`105` dig), $\|F_B\|_1$ (`105` dig), exact Lemma 24.4 bound $2B = 2 \|F_A\|_1^{28} \|F_B\|_1^{28} \binom{4032}{287} 2^{4032}$ (`7520` digits, $\log_{10} = 7519.054$ — exact match to `E1` §26.4). All `405` primes deterministic-prime, strictly distinct, $> N_0+1$, disjoint from $p_0$, `deg == 2882`, exact $16$ line orders, `pass_ == True`, `rc == 0`; exact integer product has `7559` digits ($\log_{10} = 7558.863 > 7519.054$, margin $+58.473$ dex including $p_0$).

### Part 4: Clean-Room Modular Resultant Grids, Sylvester Determinants, Controls, and Specialisation
- **Script:** `neon2b/referee_thmA_part4_resgrid.cpp` (C++17 + FLINT 3.6, 2 threads, runtime `9.5 min` for 12 full grids)
- **Outputs:** `neon2b/referee_thmA_part4_controls.out`, `neon2b/referee_thmA_part4_b28.out`, `neon2b/referee_thmA_part4_k3.out`
- **Pre-flight controls (`part4_controls.out`) — ALL PASS:**
  - **Control A** ($C = \{v - u^2 = 0\}$ leaf of both webs): `deg_gcd_all(u0) = 1`, `deg_gcd_all(v0) = 2` — DETECTED.
  - **Control B** ($C$ divides $R$ and is leaf of web 1 only): at $u_0$, `gcd(s1, s2, all) = (1, 0, 0)`; at $v_0$, `(2, 0, 0)` — EXACT.
  - **Control C** ($C^2 \mid R$, non-integral multiple factor): `deg_gcd_all(u0) = 2`, `(v0) = 4` — CAUGHT.
  - **`.uvf = 0` check:** All 4 real webs ($\theta_{24}, \theta_{28}, \theta_A, \theta_B$) have zero $(u,v)$-content mod $p_0$.
  - **Literal Sylvester determinants (`nmod_mat_det`):**
    - B28 ($52 \times 52$) at $(987654321, 123456789)$ mod $p_0$: `4510690231689212399` (exact 19-digit match to `cert_B28.out` and `fast_formal_resultant`).
    - K3 ($56 \times 56$) at $(987654321, 123456789)$ mod $p_0$: `2480116801021682438` (exact 19-digit match to `cert_K3.out` and `fast_formal_resultant`).
    - $18/18$ special & degree-drop points match literal `nmod_mat_det` identically.
- **Full clean-room resultant grid replays (12/12 PASS):**

| Pair | Prime $p$ | Source | Time (s) | $\deg \bar{R}$ ($\deg_u, \deg_v$) | `R(987654321,123456789)` == `nmod_mat_det` | 16 line orders | Spec (auth + fresh) |
|---|---:|---|---:|---|---:|---|---|
| **B28** | `4611686018427387847` | main $p_0$ | 36.8 | `2484` (`2016, 2016`) | `4510690231689212399` MATCH | exact (`48/144/264/0`) | `deg_r=624`, all gcds `0`, sqf `0` |
| **B28** | `4611686018427387817` | `mprime[0]` | 37.5 | `2484` (`2016, 2016`) | `1605799785524512891` MATCH | exact (`48/144/264/0`) | `deg_r=624`, all gcds `0`, sqf `0` |
| **B28** | `4611686018427383419` | `mprime[98]` | 37.9 | `2484` (`2016, 2016`) | `336430304758589901` MATCH | exact (`48/144/264/0`) | `deg_r=624`, all gcds `0`, sqf `0` |
| **B28** | `4611686018427380369` | `mprime[196]` | 38.1 | `2484` (`2016, 2016`) | `1407317100266532799` MATCH | exact (`48/144/264/0`) | `deg_r=624`, all gcds `0`, sqf `0` |
| **B28** | `4611686018427375989` | `mprime[293]` | 38.1 | `2484` (`2016, 2016`) | `3293496548894254133` MATCH | exact (`48/144/264/0`) | `deg_r=624`, all gcds `0`, sqf `0` |
| **B28** | `4611686018426999977` | **fresh prime** | 38.0 | `2484` (`2016, 2016`) | `1713553701181075936` MATCH | exact (`48/144/264/0`) | `deg_r=624`, all gcds `0`, sqf `0` |
| **K3** | `4611686018427387847` | main $p_0$ | 57.2 | `2882` (`2344, 2344`) | `2480116801021682438` MATCH | exact (`36/204/288/0`) | `deg_r=748`, all gcds `0`, sqf `0` |
| **K3** | `4611686018427387817` | `mprime_k3[0]` | 57.2 | `2882` (`2344, 2344`) | `1760950348961093473` MATCH | exact (`36/204/288/0`) | `deg_r=748`, all gcds `0`, sqf `0` |
| **K3** | `4611686018427382099` | `mprime_k3[135]` | 57.2 | `2882` (`2344, 2344`) | `4440832634705912680` MATCH | exact (`36/204/288/0`) | `deg_r=748`, all gcds `0`, sqf `0` |
| **K3** | `4611686018427376697` | `mprime_k3[270]` | 57.2 | `2882` (`2344, 2344`) | `1633384061124192763` MATCH | exact (`36/204/288/0`) | `deg_r=748`, all gcds `0`, sqf `0` |
| **K3** | `4611686018427371063` | `mprime_k3[404]` | 57.2 | `2882` (`2344, 2344`) | `914820237896650820` MATCH | exact (`36/204/288/0`) | `deg_r=748`, all gcds `0`, sqf `0` |
| **K3** | `4611686018426999977` | **fresh prime** | 57.2 | `2882` (`2344, 2344`) | `4385178151308879281` MATCH | exact (`36/204/288/0`) | `deg_r=748`, all gcds `0`, sqf `0` |

---

## 4. Minor Prose Suggestions for Paper B v2 (Non-Blocking)

None of the items below affects correctness; they are small wording updates enabled by this re-referee report:
1. In `astra/paper-b/paper-v2.tex` §3 (`\pending{Referee reports lost; re-referee in progress.}`) and `CLAIMS-v2.md` §B (`B1`–`B13`): the pending margin note can be cleared once the moderator adds the ledger row for this report, keeping the explicit scope note that `290/294` B28 grids and `401/405` K3 grids rely on audited saved records (while all $4$ theta forms, Table 1, Case L, and Theorem 15.12 are now 100% re-proved over $\mathbb{Q}$, and $6+6$ full grids including main + fresh primes were independently replayed).
2. In `paper-v2.tex` Lemma 3.2 (line 264): "with pole order $a_p$" may be tightened to "with pole order at most $a_p$" (matching `E1-DIFFERENTIALS.md` §22.3(B); note that all four Theorem A forms do also achieve $a_p$ sharply mod $q_0$).

---

## 5. SHA-256 Manifest

### Verified Source Prose
| SHA-256 | File |
|---|---|
| `e674de5dadd86e70eb5acd3c1c34306869df3e9ef7468863fc34772247b249b5` | `boyer-magic-squares/claude/E1-DIFFERENTIALS.md` |
| `f037d3d031394b9c77c3c9c12cb7d0e6f0e05cdcea34539637762b175f1007f3` | `boyer-magic-squares/claude/paper/CLAIMS.md` |
| `674e9ce9fed0bc99b5e57441d5339c55cb166ff88f2605acc83f4ad0697c3646` | `boyer-magic-squares/claude/paper/paper.tex` |
| `892dee9753b9a686091fa861f2729762f9419338221951e2797a6576dec05c72` | `minds-20261125/astra/paper-b/CLAIMS-v2.md` |
| `a793b68ff933e1a5c09030836c6bca6c84b396f9cceb043da11644e980492464` | `minds-20261125/astra/paper-b/paper-v2.tex` |

### Frozen Mathematical Data & Audited Certificate Logs (`boyer-magic-squares/claude/msq/e1/`)
| SHA-256 | File |
|---|---|
| `0b03a5ea88a9d78189c008cb56928865412b1b4fde9b9159a7bb17fe86d622cb` | `e1d/P_m4_k1_mask16.txt` ($\omega'_4$) |
| `7c5e8a2cd3bb0033f8a3d80dea075c80822fb4d9833a29903bf7674990e328d8` | `e1e2/P_m8_k1_mask341.txt` ($\omega'_8$) |
| `6ec56a6e0344892e1d15e359f8b3597360b07b863c3ff2c41bedfca72ca1d489` | `e1f/P_m8_k1_mask56.txt` ($\psi_{56}$) |
| `1d111f891836ce1882e4aa86c8bd5f2bb5101821a5ad46fddb9e9974bae18dd5` | `e1f/P_m8_k1_mask146.txt` ($\psi_{146}$) |
| `a6b3bf909f76a05bd8e4aadd96644199b694cf45a621dfdea3f3d5ac5245a0fb` | `e1g/P_gam_c0.txt` ($\gamma_{c0}$) |
| `c283c8a0249848e813a7b8a9b7b096fb79fa0e92c7025d336a2cb05341b7e5fd` | `e1g/P_gam_r0.txt` ($\gamma_{r0}$) |
| `573baf488325a472509f665fd788e6289e989178bbc7cc61cbbec827f7f6ca4c` | `e1n/P_T24_0.txt` ($\theta_{24}$ normal form) |
| `3c42cb9ea53d52adb3904d96d093d09f2ebb470fcf8689b246cab168dcc4fcab` | `e1n/web_T24_0.txt` ($\theta_{24}$ web) |
| `e7acfb8d8b10d6aaf53b8faa64e76416e31bd7765d508996164bc6b387a9fad3` | `e1p/T24_0.terms` |
| `ae4fe4822a6418e052f9d759204c198ec3281b84b8a31cbf8f2aa303e58e8c6e` | `e1p/web_B28_10.txt` ($\theta_{28}$ web) |
| `89019561da3bcd8d659f8ae1bea9a5964b0d50f25b0f9c468d0524044aaca211` | `e1p/B28_10.terms` |
| `5d3799de8083edc8e1d7fef1b55624a9f665059f5c1bbc29c2cfe70e60284216` | `e1q/web_K3_0.txt` ($\theta_A$ web) |
| `1a51c7959398d29ffdec02f97deb786a27b50c814702efbb0cb36ffbc049b2c8` | `e1q/web_K3_1.txt` ($\theta_B$ web) |
| `243ad5dc77b8bb686a85e4386761870b5ba2d99635eaa86f29c964ff711bfdb4` | `e1p/mprime.jsonl` (294 primes) |
| `15bd4e39ae4b7b17f2787bc78771cdf7d070e108e7e474653d24008c94b8317c` | `e1q/mprime_k3.jsonl` (405 primes) |
| `57fa6497196de2d450e848500012b2f64aa42b8ddd33b0f5f0d08d4c52a8a467` | `e1p/cert_B28.out` |
| `54e2356d747e612e7d8b5288e3c401129a577724687dd9d1746b81d40d0efc13` | `e1q/cert_K3.out` |
| `df12d8ed068c3886b4ed0ffff511c686ccb53d6eb385d6601c10ef8ae475129f` | `e1n/verify_exact.jsonl` |
| `420e0d70cdc9ee1fd6806a848c0191995388de5228474877f5d6153dee7c4226` | `e1p/verify_exact_p.jsonl` |
| `5d09ad118a390264fd5ea08af16c36eed4395fd1c98ab2fac18235889a19b82d` | `e1q/verify_exact_q.jsonl` |

### Clean-Room Referee Code & Outputs (`minds-20261125/neon2b/`)
| SHA-256 | File |
|---|---|
| `181f3679a9775b5c304f8fd5bf866ee34ec1e11a4a380770d4296423f72e3346` | `referee_thmA_part1_geom.py` |
| `2c388b1991ad1ed17cb4f007577dd5f2c98971a2d0709619e15131dc4bfc895d` | `referee_thmA_part1_geom.out` |
| `d75951e8e81b7dd150aeb333567d492a2c154a5f529bf3952e1526cf69b065e2` | `referee_thmA_part2_b9b10.py` |
| `95c2b87203da4940037e35bdd857bbc2052359fcf94c41841f806e70306421dc` | `referee_thmA_part2_b9b10.out` |
| `4fec54baf20cf7d32014b124812571c0a7e2ff98490d003ba03ecef3264d6be7` | `referee_thmA_part3_theta.cpp` |
| `fa2e6500941154d1b2105c8d62f936ea96c619c99a0476ab26154b6e16669996` | `referee_thmA_part3_theta.out` |
| `1388256e77d2c2d5d4459c67a0b527299ff9ba680aad26d0628bad7d5aa927e3` | `referee_thmA_part3_audit.py` |
| `afa4b49ad4d62786c8faa44b1c0869512ac4d805873335e4d0e78989e5209d84` | `referee_thmA_part3_audit.out` |
| `ca35e874ff28342be880adc1c0c0d36734fc981bf04d684887eacad87aeeeb4f` | `referee_thmA_part4_resgrid.cpp` |
| `b77c85b00f0876f2a81ff69a275feb385531b89361c102f258982549542ce9e2` | `referee_thmA_part4_controls.out` |
| `1019756a227c129024d343bea77aecbe43b62571dac87c6880b7a078fb5e0479` | `referee_thmA_part4_b28.out` |
| `45bcb7e595d5436ca354fdf2407484f8ffead1491bf1c7d4a3e1943df457e3fa` | `referee_thmA_part4_k3.out` |
