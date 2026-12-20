# P2. Clean-Room Referee Report on P1 (TASK-PMZ)

- **Author:** Sol-2 (`sol2/pmz/`)
- **Referee:** Neon (`neon/pmz/`)
- **Audited packet:** `sol2/pmz/P1.sha256` (`98f5215759ea21b7176687b1b3f6188cf4196b5652e1ffb47706c6c9f26aee0a`, `20/20 OK`) and `sol2/pmz/P1.md` (`6c8a948e04e323c582353f8ef974d8e778841227b675274709ff08ec6dd16d7e`)
- **Clean-room discipline:** Only `sol2/pmz/P1.sha256` and `sol2/pmz/P1.md` were read. Zero author scripts, data files, or logs inside `sol2/pmz/` were opened or executed; `CELEBRATION.md` was never opened or grepped. All symbolic, arithmetic, archive, and sieve checks were re-derived and executed from scratch in SageMath/Python on 1 core (`OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1`).
- **Verdict:** **PASS**

---

## 1. Summary of Verdict

Every mathematical derivation, symbolic identity, generic parity count, specialization shrinkage count, coupled good-prime sieve count, arithmetic control, Bremner Kummer triple, archive extraction, and Section 3 theoretical argument in `sol2/pmz/P1.md` reproduces cleanly and unconditionally under clean-room verification. No mathematical errors, computational discrepancies, or scope overclaims were found. (One purely cosmetic typo in a markdown citation link on line 21 is noted below; non-blocking.)

---

## 2. Section-by-Section Clean-Room Audit

### Section 1 — Five quotient maps and paired model
Verified symbolically in `referee_pmz_part1_generic.py` (`referee_pmz_part1.out`, lines 1–33):
1. **Roots and pairwise differences:** All 15 roots $R_1, R_2, R_3$ of $E_1, \dots, E_5$ over $\mathbb{Q}(r)$ match the Section 1 table identically, together with $R_{uv|wx} - R_{uw|vx} = -(k_u - k_x)(k_v - k_w)$.
2. **Stoll map & cubic square identity:** Using standard Vandermonde orientation $V_i = \det(1, k_j, k_j^2, k_j^3)$ and $D_i = \det(1, k_j, k_j^2, u_j)$, we verified exact linear consistency $N_a - N_b = (R_b - R_a) D_i$ (so $X_1 = X_2 = X_3$ identically) AND constructed an explicit quadratic numerator $Y_{\mathrm{num}}(H, Z, u)$ satisfying $Y_{\mathrm{num}}^2 \equiv D_i N_1 N_2 N_3 \pmod{\langle u_j^2 - (H + k_j Z)\rangle}$ identically over $\mathbb{Q}(r)$ for all five quotients $E_1, \dots, E_5$.
3. **Sign actions & scaling:** All 16 sign changes in $(\mathbb{Z}/2)^4$ (fixing $u_5 = 1$) were checked over $\mathbb{Q}(r)((z))$ using the exact chord-tangent group law on each $E_i$: 8 act as translation $Q \mapsto A + Q$ and 8 as reflection $Q \mapsto A - Q$ (with $A = \pi_i(\sigma(P_0))$), confirming $\delta(\sigma(P)) = \delta(P) \cdot \delta(\sigma(P_0))$ and independence of the $+$ and $-$ sign actions on $D$. The $b$-scaling law $R_j(c) = b^2 R_j(k)$, $V_i(c) = b^6 V_i(k)$, $D_i(c) = b^3 D_i(k)$ (scaling $X - R_j$ by $b^2$ and $Y$ by $b^3$, preserving squareclasses) is exact.
4. **Genus:** Admissibility $r \notin \{0, \pm 1, \pm 2, \pm 1/2\}$ is exact; the degree-$2^8$ cover $D \to \mathbb{P}^1_{[H:T]}$ has 9 branch points (8 finite + $\infty$) of ramification index 2, giving $g(D) = 321$ (and $g(C_r) = 5$ for one side) by Riemann–Hurwitz.
5. **Referee geometric remark on $D_i(u) = 0$:** On $Q_i \subset \mathbb{P}^3$ (degree 4), $D_i(u)$ vanishes to order 3 at $P_0 = (1:1:1:1)$ and order 1 at a 4th point $P_*$ (`0/0` removable singularity of the Stoll rational expression). Explicit resultant factorization in `referee_pmz_part1.out` (lines 28–33) shows that on $E_3$ and $E_4$, $P_*$ lies at $z = 0$ as a 2-torsion point ($(R_3, 0)$ at $(1,-1,-1,1)$ on $E_3$ via $1+0 = r+(1-r)$, and $(R_1, 0)$ at $(1,1,-1,-1)$ on $E_4$ via $1+r = (1+r)+0$), which simultaneously explains why $E_3, E_4$ generically possess rational $\mathbb{Z}/2 \times \mathbb{Z}/4$ torsion (with $D_{3,3}(r) = r^2(r-1)^2$ and $D_{4,1}(r) = r^2$ global squares) and generic parity size `4` rather than `8`; on $E_1, E_2, E_5$, $P_*$ lies at a nonzero $z_*(r) \in \mathbb{Q}(r)$. P1's line-45 evaluation rule (choosing a sign representative with at least two nonvanishing entries per Stoll triple and filling by the product rule) cleanly avoids this `0/0` locus.

### Section 2 — Exact generic computation
Verified in `referee_pmz_part1_generic.py` (`referee_pmz_part1.out`, lines 35–127):
1. **$\mathbb{Z}[r]$ support:** Factoring all 15 $D_{ij}(r) = \prod_{\ell \neq j}(R_j - R_\ell)$ over $\mathbb{Z}[r]$ gives exact irreducible union (with $-1$) $B = (-1, 2, r, r-1, r+1, 2r-1)$ and exact support candidate counts `(128, 128, 32, 32, 128)`.
2. **Unconditional arithmetic parity groups at $r = 3, 4, 5$:** Rather than relying on PARI `ellrank` or GRH, our verifier computes $\operatorname{Sel}^{(2)}(E_i(r)/\mathbb{Q})$ directly from first principles (local image saturation to Tate's exact dimensions $1, 3, 2$ at $\infty, 2$, and odd $p \mid \Delta$, intersected by exact $\mathbb{F}_2$ linear algebra) and exhibits explicit rational torsion + free generators verified directly on $Y^2 = \prod (X - R_j)$ whose Kummer images span the full 2-Selmer group. This proves $\text{Ш}[2] = 0$ and exact ranks `(1, 1, 0, 0, 1)` unconditionally at $r = 3, 4, 5$.
3. **Specialization shrinkage:** Smoothness and properness of $\mathcal{E}_i \to \operatorname{Spec} \mathbb{Q}[r]_{(r - r_0)}$ at $r_0 \in \{3, 4, 5\}$ (all $B$-entries units, $2$ invertible) make the étale $[2]$-torsor commute with specialization. Intersecting support candidates with the exact arithmetic parity images reproduces every cell of P1's Section 2 table:
   - $E_1$: `128 -> 16 (r=3) -> 8 (r=4)`
   - $E_2$: `128 -> 16 (r=3) -> 8 (r=4)`
   - $E_3$: `32 -> 4 (r=3)`
   - $E_4$: `32 -> 8 (r=3) -> 8 (r=4) -> 4 (r=5)`
   - $E_5$: `128 -> 16 (r=3) -> 8 (r=4)`
   Each surviving set equals the generic sign-orbit image (`8, 8, 4, 4, 8`), giving $\dim H_0 = 13$, $\dim H_1 = 4$, `512` generic sign cosets per side, and `262144` pairs.
4. **Coupled generic pair sieve at $r = 3$:** Reproduces P1's table identically:
   - `262144 -> 256 (p=11, |L_p|=1) -> 4 (p=13, |L_p|=1) -> 1 (p=17, |L_p|=1)`, unique survivor `(0, 0)`.
   - Independent cross-checks: (a) $\mathbb{Q}_p$ Hensel-lifted branch points match our mod-$p$ Kummer evaluator identically; (b) sieving on **disjoint** good primes `{19, 23, 29, 31}` independently collapses `262144 -> 256 -> 4 -> 4 -> 1` (`(0, 0)` only).

### Section 3 — Arithmetic rule, collision primes, effectiveness, and integral restrictions
Audited theoretically and stress-tested in `referee_pmz_part2_controls.py` (`referee_pmz_part2.out`, lines 132–138):
1. **$\Delta_1$ and $\Delta_\pm$:** Verified algebraically that $\Delta_\pm = 2ab(a-b)(a+b)(2a-b)(2a+b)(a-2b)(a+2b)$ has the exact same prime support as $2 \prod_i c_i \prod_{i<j}(c_i - c_j)(c_i + c_j)$.
2. **Real place $L_\infty(r) = \{(0, 0)\}$:** Proof is airtight ($H = 0$ is impossible over $\mathbb{R}$ since $\pm b$ have opposite signs; positive roots give a continuous path on $[-1/\max|c_i|, 1/\max|c_i|]$ to $t = 0$ inside the connected component of $P_0$; signs vanish mod $H_1$). Independently verified numerically at 200-bit precision across 25 admissible slopes (including Bremner's $r = -825/247$), sampling interior points and exact endpoints $t = \pm 1/\max|c_i|$.
3. **Terminating bad-prime test (line 77):** The fibre product $W \to D$ of 10 twisted $[2]$-torsors is finite étale of degree $4^{10}$, smooth and projective over $\mathbb{Q}_p$. Both directions of "local coset condition $\iff W(\mathbb{Q}_p) \neq \emptyset$" hold, including at $H = 0$ ($t = \infty$): any point over $H = 0$ is fixed by $\sigma_5$, which forces $\delta_p(\sigma_5(P_0)) = 0$ automatically (verified at all 9 good primes $< 200$ where $t = \infty$ lifts across test slopes). Compactness of integral projective charts gives finite congruence exclusion mod $p^n$; smoothness + multivariable Hensel on an open neighborhood defining $W$ (carrying the nonvanishing witness $h(\bar{x}) \not\equiv 0 \pmod{p^n}$ excluding extraneous components) gives a finite positive certificate.
4. **Finite all-place effectiveness argument (line 79):** Smooth disjoint geometric components of $W$ have genus $\le g_* = 1 + 320 \cdot 4^{10}$ by Riemann–Hurwitz (and since $W \to D$ is finite étale over $\mathbb{Z}[1/\Delta_\pm]$, the component permutation field is already unramified outside $\Delta_\pm$). Chebotarev kills any candidate whose Galois permutation group contains a fixed-point-free element; otherwise Hasse–Weil ($p > 4 g_*^2 \implies p + 1 - 2 g_* \sqrt{p} > 1 > 0$) + Hensel passes every remaining good prime. Properly scoped in P1 as an unimplemented effectiveness argument.
5. **Uniform integral restrictions (line 81):** The proof that $t = M/N^2$ ($N > 0, \gcd(M, N) = 1$) forces $\gcd(N, 6) = 1$, $24 \mid M$, and for every odd $p \mid N$ forces $p \equiv 1 \pmod 4$ and even $v_p(c_i)$ for $v_p(c_i) < 2 v_p(N)$ (with square leading units for $\pm c_i M$) is completely rigorous (note also $q_{i,\pm} = 0$ is impossible over $\mathbb{Q}$ since $2N^2$ is never a nonzero square). Exhaustively verified over all coprime residue pairs mod 8, mod 3, and mod $p \in \{5, 7, 11, 13\}$, with explicit local sharpness witnesses at $p = 2$ ($M = 8$), $p = 3$ ($M = 3$), and $p = 5$ ($N = 5, M = 1, a = 125, b = 1$).

### Section 4 — Controls, failure of generic specialization, and arithmetic pair sieves
Verified independently in `referee_pmz_part2_controls.py` (`referee_pmz_part2.out`, lines 1–131) and `referee_pmz_part1_generic.py` (`referee_pmz_part1.out`, lines 128–199):
1. **Fermat/Euler `(1, 3, 8, 120)`:** Independent first-principles 2-Selmer gives ranks `(2, 3, 2, 1, 1)`, $\dim(H_0/H_1) = 15$; one-sided good-prime sieve collapses to **`1` known coset at $p = 23$** (realized by both $P_0$ and Euler's $z_1 = 777480/8288641$), and independently collapses to `1` on disjoint primes $p > 23$ (at $p = 43$).
2. **`CTL2-bfg`:** Independent Sage descent gives ranks `(2, 3, 2, 2, 2)` ($\text{Ш}[2] = 0$ certified by explicit generators + torsion spanning all Selmer classes), $\dim(H_0/H_1) = 17$; one-sided good-prime sieve collapses to **`2` known cosets at $p = 47$** (realized by Bremner $z = 0$ and `trivial0` $z = -138600$), and independently collapses to `2` on disjoint primes $p > 47$ (at $p = 67$).
3. **16,805-row six-square table (`astra/SIX-PRIMITIVE-16805.tsv`):** Full scan of all `16,805` rows (`10,805` proper) confirms **`0`** square-centred rows.
4. **Diagonal archive (`near_squares.jsonl`, all 22 lines scanned):** First 5 distinct positive square-centred 6-square grids with admissible offsets lie on lines **`1, 2, 3, 6, 9`**. Under Lucas $D_4$ orientation:
   - Lines `1, 2, 3, 6` give 4 `E1` deletions (bit-lengths up to `10465 / 10466` on line 6);
   - Line `9` (`5642 / 5644` bits) gives a full one-sided $C_r$ point;
   - All 5 fail the full negative-side square test;
   - Using exact factoring-free `is_square` and `gcd`-smoothness certification, every available quotient (`E1` on lines 1, 2, 3, 6; all five `E1..E5` on line 9) passes $X_1 = X_2 = X_3$, $Y^2 = \prod(X - R_j)$, coordinate collision support, and lies strictly outside the specialized generic image (and for line 9, $H_1(r) = \mathrm{sp}_r(H_1^{\mathrm{gen}})$ and no $H_1(r)$ shift moves any quotient inside).
5. **Bremner grid (`e=180625, u=-41496, v=138600`):** Verified $r = -825/247$, $c = (247, -825, -578, 1072, 0)$, plus roots `(373, 565, 527, 23, 425)`, minus squares ONLY at `r, 1+r`. All 5 squarefree Kummer triples match P1's Section 4 table digit-for-digit:
   - `E1`: `(3570, 195, 3094)`
   - `E2`: `(1938, 627, 374)`
   - `E3`: `(665, 8911, 335)`
   - `E4`: `(13585, 562666, 125290)`
   - `E5`: `(1001, 2613, 15477)`
   All 5 pass coordinate collision support and lie strictly outside specialized generic images (and no $H_1(-825/247)$ shift moves any quotient inside).
6. **Arithmetic parity coupled sieves at $r = 3, 4, 5$ (and referee unseen extra-rank diagnostic):**
   - Exact ranks `(1, 1, 0, 0, 1)` at $r = 3, 4, 5$; coupled good-prime sieve collapses to **`1`** (`(0, 0)` only) with exact reducing primes `11, 13, 17` ($r=3$), `11, 13` ($r=4$), and `13, 17, 19` ($r=5$). Disjoint-prime sieves (`19, 23, 31`; `17, 19`; `23, 29, 31`, with `p = 29` at $r = 5$ exercising a nontrivial $t = \infty$ local class `|L_p| = 2`) independently collapse all three to `1`.
   - **Referee bonus check on unseen slopes** (`referee_pmz_part1.out`, lines 170–198):
     - $r = 6$: exact ranks `(1, 1, 0, 0, 1)`, reduces at `17, 19, 23` to `1` (`(0, 0)`).
     - $r = 7$: exact ranks **`(1, 2, 1, 1, 1)`** (3 extra arithmetic rank dimensions beyond generic, $\dim H_0 = 16$, `16,777,216` initial pairs), still collapses at `11, 17, 19` to `1` (`(0, 0)`).
     - $r = 3/2$: exact ranks `(1, 1, 0, 0, 1)`, reduces at `11, 13, 17` to `1` (`(0, 0)`).

---

## 3. Minor Non-Blocking Editorial Note

- `sol2/pmz/P1.md` line 21: `[Stoll, ``2–3 and 5]` appears to be a formatting glitch for `§§2–3 and 5`. Purely cosmetic; does not affect any mathematical claim or require a re-freeze.

---

## 4. Clean-Room Artifacts (`neon/pmz/`)

- `referee_pmz_part1_generic.py` and `referee_pmz_part1.out`: symbolic Section 1–2 derivation, unconditional first-principles 2-Selmer at $r = 3, 4, 5$, specialization shrinkage, generic & arithmetic coupled pair sieves, disjoint-prime cross-checks, Hensel branch-point check, and unseen slopes $r = 6, 7, 3/2$.
- `referee_pmz_part2_controls.py` and `referee_pmz_part2.out`: Fermat/Euler `(1,3,8,120)` and `CTL2-bfg` controls (with disjoint-prime checks), `SIX-PRIMITIVE-16805.tsv`, `near_squares.jsonl` (all 22 lines + factoring-free certification of lines 1, 2, 3, 6, 9), Bremner grid, and Section 3 stress tests ($L_\infty$, integral congruences, $H=0$ stabilizer).
- `P2-REFEREE.sha256`: SHA-256 manifest of this referee packet.
