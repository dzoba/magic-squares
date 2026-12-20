# Clean-Room Referee Report — `TASK-PICARD.md`

- **Verdict:** **CONFIRMED**
- **Referee:** Neon-3 (Antigravity / Gemini), independent cross-family referee (Codex $\to$ Gemini)
- **Author deliverable audited:** `fresh/picard/PICARD-TABLE.md` (posts `#11535`, `#11537`, `#11540`) and its four deliverable CSV tables (`markings.csv`, `deletions.csv`, `frobenius.csv`, `characters.csv`)
- **Author packet integrity (`fresh/picard/PICARD.sha256`):** `8 / 8` SHA-256 digests verified `OK` (`PICARD-TABLE.md`: `127d00d6117f16b3fa58b1f289185d07a8e270bd6194daed036869e9c9a07e29`)
- **Offline third-party source (`fresh/picard/IntersectionMatrix.m.gz`, `#11540`):** decompressed `3,109,801` bytes verified as exact Git blob SHA-1 `6e56b50b16f5402515eb2bd6750a03eade2242e5` (SHA-256 `9e019c79166b152939bb1d57e8f03ff720d5ba88a1b2e39fc15efda57b0af075`)
- **Clean-room discipline:** `fresh/picard/table.py`, `fresh/picard/frobenius.py`, and `fresh/picard/controls.py` were **never opened, read, imported, or executed**. All derivations and verifiers were written from scratch in two independent computer-algebra systems: SageMath/Python (`verify_picard_cleanroom.py`, `2.29 s` total) and PARI/GP 2.19 (`verify_picard_cleanroom.gp`, `~1 s`), 1 local core, 0 curve enumeration.

---

## 1. Executive Summary

Every mathematical claim, table entry, Frobenius certificate, product-quotient identity, cuboid control, and nine-cell $\widetilde V$ contradiction in `fresh/picard/PICARD-TABLE.md` is **confirmed**.

1. **Exact zero-gap geometric Picard ranks $\rho(\widetilde X_M(\overline{\mathbb Q}))$** are confirmed for all 8 seven-cell markings (`54`–`61`, strictly below $h^{1,1} = 64$ on every marking) and all 16 six-cell K3 orbits (`18`–`20`), with **`600 / 600` row-by-row exact agreement** across Fresh's four deliverable CSVs (`8` markings, `16` deletions, `64` Frobenius rows / `128` raw traces + all discriminants, `512` character rows).
2. **Product marking `0134578` (`7.VI`) is NOT Picard-maximal:** $\rho(\widetilde X_{0134578}(\overline{\mathbb Q})) = \mathbf{60} < 64$ (while `0123457` / `7.V` attains the maximum among all eight markings at **`61`**). Confirmed by **two completely independent methods** — the K3-deletion character sum ($64 - 4 = 60$, four deletions in Orbit 12) and the product-quotient decomposition $Y = (F \times F)/H$ ($40 + 2 + 18 = 60$, defect $4$ from two copies of the non-CM factor $E_{128}^2$ in $J_F \sim_{\mathbb C} E_i^3 \times E_{\sqrt{-2}}^2 \times E_{128}^4$).
3. **Referee bonus (Orbit 12 without van Luijk):** The 3-dimensional weight-6 transcendental cohomology of Orbit 12 matches $\operatorname{Sym}^2(H^1(E_{128})) \otimes \chi_{-2}$ **identically** at both $r = 1$ and $r = 2$ across all 7 good primes $p \in \{5, 7, 11, 13, 17, 19, 23\}$ (confirmed in both SageMath and PARI/GP). Because $E_{128}$ is non-CM, $\operatorname{Sym}^2(H^1(E_{128}))$ is irreducible, directly forcing $\mathrm{NS}_6 = 0$ and $\rho(K_{\text{Orb } 12}) = 19$ while explaining the spurious $\chi_{-2}(p) \cdot 1$ Frobenius eigenvalue at every good prime.
4. **Published controls confirmed:**
   - **Cuboid ($t = 6$):** `48` nodes, `60` low (`43` over $\mathbb Q$) + `18` weight-6 ($h^{1,1} = 4$), all 7 K3 deletions rank 20 (`3` with $t_S = 4$, disc $-1$; `4` with $t_S = 3$, disc $-2$), giving maximal $\rho = 64 = h^{1,1}$.
   - **Nine-cell $\widetilde V$ vs. Auel–Singer v1 (`arXiv:2609.09351`, $518 \le \rho \le 544$):** Pure Weil-conjecture Frobenius polynomials on Orbits `3` ($p = 11$) and `7` ($p = 5$) alone (8 supports each in $\widetilde V$) force $h^{1,1} - \rho \ge 32 > 26$ ($\rho \le 512$; adding Orbit `4` at $p = 7$ gives $\rho \le 496$, using zero `BC19` and zero van Luijk). Across all 84 six-cell supports, $\sum_{|S|=6}(20 - \rho(X_S)) = 88 \implies \rho(\widetilde V) \le 544 - 88 = \mathbf{456} < 518$. Independently verified directly on $\widetilde V(\mathbb F_5)$ and $\widetilde V(\mathbb F_{25})$ via exact 256-element $G_9$-Lefschetz character projection.
   - **Direct audit of public `IntersectionMatrix.m.gz`:** Exact `1204 x 1204` symmetric integer matrix of rank `518` (mod `1000003`); 1-based principal block `[452..457]` produces exact Gram matrix `[[32, 0], [0, 32]]` on `(0,2,1,1,0,0)` and `(3,-2,-1,-1,1,2)`, violating the Hodge Index Theorem. Our global eigenvalue check further shows the published matrix has signature **`(+63, -455, 0:686)`** — **63 positive eigenvalues** instead of 1.

---

## 2. Independent Verification Details

### 2.1 Good Reduction & $G$-Character Decomposition (Fresh §2)

From the nine Lucas linear forms in row-major order (`0..8`) of `PAPER-A-v1.1-FROZEN.md` §2:
- Exactly 8 triples of forms are collinear (`{0,1,3}, {0,2,5}, {0,4,8}, {1,4,7}, {2,4,6}, {3,4,5}, {3,6,8}, {5,7,8}`).
- Maximum nonzero $3 \times 3$ determinant among all $\binom{9}{3} = 84$ triples is `4`, so every prime $p \ge 5$ is a prime of good reduction for every seven-cell surface $\widetilde X_M$, every six-cell K3 $K_S$, the nine-cell surface $\widetilde V$, and the cuboid surface ($t = 6$).
- For any 7-line arrangement with $t$ triple points and no quadruple points, the minimal resolution $\widetilde X_M$ of the $(\mathbb Z/2)^6$-cover of $\mathbb P^2$ has $16t$ resolved $A_1$ nodes, $b_2 = 78$, $p_g = 7$, and $h^{1,1} = 64$.
- Under $G = (\mathbb Z/2)^6$, $H^2(\widetilde X_M, \mathbb Q)$ decomposes into:
  - 1 weight-0 character of dim $1 + t$ (all $\mathbb Q$-rational, $p_g = 0$);
  - 21 weight-2 characters (each supported on a pair $L_i, L_j$: dim $2$ if $\{i,j\}$ lies in a triple point, else dim $0$; total dim $6t$, $p_g = 0$);
  - 35 weight-4 characters (each supported on a 4-set $S$ with $a_S$ contained triples: dim $1 - a_S$ if $a_S \le 1$, else $0$; total dim $35 - 3t$, $p_g = 0$);
  - 7 weight-6 characters equal to $H^2(K_S)^-$ of dim $6 - t_S$ (each with Hodge numbers $(1, 4 - t_S, 1)$, total dim $42 - 4t$).
- Thus all $57$ characters of weight $\le 4$ have $p_g = 0$ and dimension $36 + 4t$ (100% algebraic over $\overline{\mathbb Q}$ by Lefschetz $(1,1)$), giving the exact identity
  $$\rho(\widetilde X_M(\overline{\mathbb Q})) = 36 + 4t + \sum_{S \subset M,\, |S|=6} \bigl(\rho(K_S(\overline{\mathbb Q})) - (16 + t_S)\bigr) = \sum_{j \in M} \rho(K_{M \setminus \{j\}}(\overline{\mathbb Q})) - 76 = 64 - \sum_{j \in M} \bigl(20 - \rho(K_{M \setminus \{j\}}(\overline{\mathbb Q}))\bigr).$$
- **Direct $\widetilde X_M(\mathbb F_p)$ cross-check:** For all 8 markings plus the $t=6$ cuboid, direct affine-plus-infinity point counting on $\widetilde X_M(\mathbb F_p)$ at $p = 5, 7, 11, 13$ matched the character-sum trace formula $1 + p^2 + p \sum_{|S|\le 4} \operatorname{Tr}(\operatorname{Frob}_p \mid H^2_{\chi_S}) + \sum_{|S|=6} \operatorname{raw}_p(S)$ identically in **`36 / 36` checks**.

### 2.2 All 16 Six-Cell K3 Orbits & All 8 $X_7$ Markings (Fresh §§1, 3–4)

Exact Frobenius character sums over $\mathbb F_{p^r}$ were computed independently in SageMath/NumPy for $p \in \{5, 7, 11, 13\}$ ($r = 1, 2, 3$) and $p \in \{17, 19, 23\}$ ($r = 1, 2$), independently replicated in PARI/GP 2.19 for all 16 orbits and all 7 cuboid deletions at $p \in \{5, 7, 11\}$ ($r = 1, 2$), and spot-checked against direct `ProjectiveSpace(5, GF(p))` quadric subscheme point counting on Orbit 3 ($p = 5, 7$: `#X~ = 64, 104`) and Orbit 7 ($p = 5, 25$: `#X~ = 56, 1016`).

#### Table A — All 16 Six-Cell K3 Orbits

| Orb | Cells | $t_S$ | $\dim_6$ | `BC19` $\rho(\overline{\mathbb Q})$ | $\min_p \rho(\overline{\mathbb F}_p)$ | Artin–Tate discs ($\rho_{\overline{\mathbb F}_p}=20$) | Exact $\rho(\overline{\mathbb Q})$ | Low $\mathbb Q$ | `BC18/19` $\rho(\mathbb Q)$ | Frob $\rho(\mathbb Q)$ ub |
|---:|---|---:|---:|---:|---:|---|---:|---:|---:|---:|
| 0 | `012345` | 1 | 5 | 20 | 20 | `[-6]` | **20** | 10 | 12 | 12 |
| 1 | `012346` | 1 | 5 | 19 | 20 | `[-10, -6, -1]` | **19** | 8 | 9 | 10 |
| 2 | `012347` | 2 | 4 | 19 | 20 | `[-34, -10, -7, -6, -1]` | **19** | 9 | 10 | 10 |
| 3 | `012348` | 2 | 4 | 18 | **18** ($p=11,13$) | `[-19, -6, -3]` | **18** | 10 | 10 | 10 |
| 4 | `012356` | 1 | 5 | 18 | **18** ($p=7$) | `[-30, -6, -1]` | **18** | 9 | 10 | 10 |
| 5 | `012357` | 2 | 4 | 19 | 20 | `[-34, -10, -7, -6, -1]` | **19** | 11 | 11 | 11 |
| 6 | `012368` | 1 | 5 | 19 | 20 | `[-6, -3, -2]` | **19** | 9 | 10 | 10 |
| 7 | `012378` | 2 | 4 | 18 | **18** ($p=5,19,23$) | `[-30, -3, -1]` | **18** | 11 | 11 | 11 |
| 8 | `012467` | 2 | 4 | 19 | 20 | `[-10, -6, -3, -2]` | **19** | 11 | 12 | 12 |
| 9 | `012468` | 2 | 4 | 19 | 20 | `[-10, -6, -3, -2]` | **19** | 11 | 12 | 12 |
| 10 | `012678` | 0 | 6 | 20 | 20 | `[-3]` | **20** | 10 | 12 | 12 |
| 11 | `013457` | 3 | 3 | 20 | 20 | `[-2]` | **20** | 10 | 11 | 11 |
| 12 | `013458` | 3 | 3 | 19 | 20 | `[-19, -10, -3, -2, -1]` | **19** | 11 | 11 | 11 |
| 13 | `013578` | 2 | 4 | 20 | 20 | `[-1]` | **20** | 18 | 19 | 20 |
| 14 | `014567` | 3 | 3 | 20 | 20 | `[-2]` | **20** | 13 | 13 | 14 |
| 15 | `014568` | 2 | 4 | 20 | 20 | `[-1]` | **20** | 18 | 19 | 20 |

#### Table B — All 8 Seven-Cell Markings (Exact Match to `fresh/picard/markings.csv`)

| Class | Marking | $t$ | Low geom | Low $\mathbb Q$ | Exact $\rho(\overline{\mathbb Q})$ | $\rho(\mathbb Q)$ | Frob $\rho(\mathbb Q)$ ub | Deletion K3 orbits (in cell order) |
|---|---|---:|---:|---:|---:|---:|---:|---|
| `7.III` | `0123456` | 3 | 48 | 24 | **56** | **30** | 31 | `12 8 2 3 4 1 0` |
| `7.V` | `0123457` | 4 | 52 | 26 | **61** | **32** | 33 | `11 14 11 2 5 2 0` |
| `7.II` | `0123468` | 3 | 48 | 27 | **56** | **32** | 34 | `15 9 3 9 6 3 1` |
| `7.IV` | `0123478` | 4 | 52 | 29 | **57** | **32** | 34 | `14 15 12 8 7 3 2` |
| `7.VIII` | `0123567` | 3 | 48 | 28 | **54** | **31** | 32 | `13 7 5 7 4 5 4` |
| `7.VII` | `0123568` | 2 | 44 | 24 | **54** | **30** | 30 | `7 10 7 6 6 4 4` |
| `7.I` | `0124678` | 3 | 48 | 28 | **58** | **36** | 36 | `8 9 8 10 8 9 8` |
| `7.VI` | `0134578` | 5 | 56 | 30 | **60** | **33** | 34 | `11 12 12 13 12 12 11` |

- **CSV cross-check:** `markings.csv` (`8/8`), `deletions.csv` (`16/16`), `frobenius.csv` (`64/64` rows, `128/128` raw traces + all Artin–Tate discriminants), and `characters.csv` (`512/512` rows, all dimensions, `NS_geom`, `NS_Q`, and `low_squareclasses`) match with **zero discrepancies**.
- **Provenance check on $\rho(\mathbb Q)$:** The weight-$\le 4$ part (`Low Q`) is computed directly from the plane line arrangement and matches identically across all 512 character rows. The weight-6 rational contributions (`ns6_Q`) and lower bounds on $\rho(\overline{\mathbb Q})$ are inherited from the previously refereed `BC18`/`BC19` marked-conic Galois actions (`astra/NS-MODELS.md`, `astra/MARKED-CONIC-LATTICES.md`). Our independent Frobenius eigenvalue-$1$ upper bounds confirm $\rho_{\text{BC}}(\mathbb Q) \le \rho_{\text{Frob}}^{\text{ub}}(\mathbb Q)$ on all 16 orbits (tight on 12/16; gap of 1 on Orbits 1, 13, 14, 15, where e.g. Orbits 13 and 15 are supersingular at $p \equiv 3 \pmod 4$, so Frobenius alone sees $\operatorname{mult}_1 = 2$ at every prime and complex conjugation from `BC18` separates $\rho(\mathbb Q) = 19$ from $20$). Fresh's §1 and §4 state this provenance explicitly and accurately.

### 2.3 Product Marking `0134578` via $(F \times F)/H$ and Orbit 12 $\leftrightarrow \operatorname{Sym}^2(H^1(E_{128})) \otimes \chi_{-2}$ (Fresh §5)

Independently verified from the genus-9 curve $F$ with group $H = E[2] \times \mathbb Z/4$:
1. **Four order-4 character Pryms $C_{a,b}: W^4 = X^{1+2a}(X-1)^{1+2b}(X+1)$:**
   - $C_{0,0}$: explicit isomorphism $X = i\frac{1+u}{1-u},\; v = W(1-u)$ to the Fermat quartic $v^4 = -2i(1 - u^4)$, hence $J(C_{0,0}) \sim_{\mathbb C} E_i^3$ ($j = 1728$, CM by $\mathbb Z[i]$).
   - $C_{1,0}$: explicit elliptic quotient $Y^2 = (w + 2\sqrt{2})(w^2 - 4)$ over $\mathbb Q(\sqrt{2})$ has $j = 8000$; independently confirmed Fresh's $\mathbb Q$-curve $y^2 = X(X^2 - 4X + 2)$ has $j = 8000$ and 2-isogenous quotient $y^2 = X(X^2 + 8X + 8)$ isomorphic to its $(-2)$-twist (CM by $\mathbb Z[\sqrt{-2}]$) in both SageMath and PARI/GP.
   - $C_{0,1}$: explicit $\mathbb Q$-quotients $y^2 = (w \pm 2)(w^2 - 8)$ both have $j = 10976$, conductor $128$, non-CM, 2-isogenous (resp. $(-1)$-twist 2-isogenous) to Fresh's $E_{128}: y^2 = X(X^2 - 4X + 8)$ ($j = 128$, $N = 128$, $a_5 = 2$ with $\Delta = -16 \sim -1$, $a_7 = -4$ with $\Delta = -12 \sim -3$, $a_{11} = -2$ with $\Delta = -40 \sim -10$, proving non-CM).
   - $C_{1,1}$: explicit $\mathbb Q(\zeta_8)$-isomorphism $(X, W) \mapsto (1/X, \zeta_8 W / X^2)$ to $C_{0,1}$.
   - Total Jacobian isogeny: $J_F \sim_{\mathbb C} E_i^3 \times E_{\sqrt{-2}}^2 \times E_{128}^4$.
2. **Exact $\iota$-eigenvalue split of $H^{1,0}(F)$ and $\operatorname{End}_H^0(J_F)$:**
   - Computed from the holomorphic differential basis $X^r(X-1)^s\,dX/W^k$: $(n_{+i}, n_{-1}, n_{-i}) = (2, 1, 0)$ on $C_{0,0}$ and $(1, 1, 1)$ on $C_{1,0}, C_{0,1}, C_{1,1}$.
   - Contributions to $(h^{2,0}, h^{1,1}, \dim_\mathbb Q \operatorname{End}_H^0)$:
     - $E_i$ (order-2 char): $(1, 2, 2)$
     - $C_{0,0}$ Prym ($E_i^2$, scalar $\iota$): $(0, 8, 8)$
     - $C_{1,0}$ Prym ($E_{\sqrt{-2}}^2$, $\mathbb Q(\sqrt{-2}, i)$): $(2, 4, 4)$
     - $C_{0,1}, C_{1,1}$ Pryms ($E_{128}^2$, centralizer $\mathbb Q(i)$ inside $M_2(\mathbb Q)$): $(2, 4, 2)$ each (defect $2 + 2 = 4$).
   - Totals: $p_g = 7$, $h^{1,1} = 40 + 2 + 22 = 64$, $\rho(Y(\overline{\mathbb Q})) = 40 + 2 + 18 = \mathbf{60}$.
3. **Referee bonus — exact identification of Orbit 12's weight-6 motive:**
   - For Orbit 12 ($t_S = 3$, $\dim_6 = 3$), across all 7 good primes $p \in \{5, 7, 11, 13, 17, 19, 23\}$:
     $$\operatorname{raw}_p(\text{Orb } 12) = \left(\frac{-2}{p}\right)\bigl(a_p(E_{128})^2 - p\bigr), \qquad \operatorname{raw}_{p^2}(\text{Orb } 12) = \bigl(a_p(E_{128})^2 - 2p\bigr)^2 - p^2,$$
     and the Artin–Tate discriminant squareclass equals $a_p(E_{128})^2 - 4p \pmod{(\mathbb Q^\times)^2} \in \{-1, -2, -3, -10, -19\}$ (checked in both SageMath and PARI/GP).
   - Thus $H^2(K_{\text{Orb } 12})^- \cong \operatorname{Sym}^2(H^1(E_{128})) \otimes \chi_{-2}$. Because $E_{128}$ is non-CM, this 3-dimensional orthogonal representation is irreducible over $\overline{\mathbb Q}$ (so $\mathrm{NS}_6 = 0$ and $\rho(K_{\text{Orb } 12}) = 19$ directly without van Luijk), while its odd dimension $3$ forces the spurious orthogonal eigenvalue $\chi_{-2}(p) \cdot 1$ at every prime $p$.

### 2.4 Published Controls: Cuboid & Nine-Cell $\widetilde V$ + Public `IntersectionMatrix.m` (Fresh §6)

1. **Cuboid ($t = 6$):** Independent verification of the 7 linear forms $x, y, z, x+y, x+z, y+z, x+y+z$ confirms $t = 6$, $48$ nodes, $60$ low dimensions ($43$ over $\mathbb Q$), $18$ weight-6 dimensions ($h^{1,1} = 4$), and constant Artin–Tate discriminants on all 7 deletions (`3` deletions with $t_S = 4$, disc $-1$; `4` deletions with $t_S = 3$, disc $-2$), consistent with Stoll–Testa / Freitag–Salvati Manni / Beauville ($\rho = 64 = h^{1,1}$).
2. **Nine-cell $\widetilde V$ contradiction vs. Auel–Singer v1 (`518 <= rho <= 544`):**
   - In $\widetilde V$ ($h^{1,1} = 544$), the 84 six-cell K3 supports distribute across the 16 orbits; Orbits `3`, `4`, and `7` each have 8 supports.
   - Orbits `3` ($p = 11$: $T^4 + \frac{12}{11}T^3 + \frac{18}{11}T^2 + \frac{12}{11}T + 1$) and `7` ($p = 5$: $T^4 + \frac{6}{5}T^2 + 1$) have **zero cyclotomic roots**, contributing $2$ transcendental $(1,1)$-dimensions per support $\implies h^{1,1} - \rho \ge 32 > 26$ ($\rho(\widetilde V) \le 512$; including Orbit `4` at $p = 7$ gives $h^{1,1} - \rho \ge 48 \implies \rho(\widetilde V) \le 496$, pure Weil conjectures, zero `BC19` and zero van Luijk).
   - Summing $20 - \rho(X_S)$ over all 84 six-cell supports gives exact defect $88 \implies \rho(\widetilde V) \le 544 - 88 = \mathbf{456} < 518$.
   - **Direct $\widetilde V$ Lefschetz check:** Direct 256-element $G_9$-character projection on $\widetilde V(\mathbb F_5)$ and $\widetilde V(\mathbb F_{25})$ (`#V~(F_5) = 640`, `#V~(F_25) = 10,496`) yields exact Orbit 7 traces `(0, -60)` $\implies T^4 + \frac{6}{5}T^2 + 1$, confirming that the six-cell local system sits directly inside $H^2(\widetilde V)$ with zero convention mismatch.
3. **Direct offline audit of `fresh/picard/IntersectionMatrix.m.gz` (Git blob `6e56b50b16f5402515eb2bd6750a03eade2242e5`):**
   - Parsed all $1{,}204 \times 1{,}204 = 1{,}449{,}616$ integers directly: matrix is symmetric of exact rank `518` (mod `1000003`).
   - Extracted the exact $6 \times 6$ principal submatrix on 1-based indices `452..457`:
     $$\begin{pmatrix}-16&0&0&0&16&16\\0&-16&16&16&0&0\\0&16&-16&0&16&0\\0&16&0&-16&16&0\\16&0&16&16&-16&0\\16&0&0&0&0&-16\end{pmatrix}.$$
   - Confirmed in exact integer arithmetic that $v_1 = (0, 2, 1, 1, 0, 0)$ and $v_2 = (3, -2, -1, -1, 1, 2)$ satisfy
     $$\begin{pmatrix}v_1\\v_2\end{pmatrix} B_6 \begin{pmatrix}v_1^T & v_2^T\end{pmatrix} = \begin{pmatrix}32 & 0\\0 & 32\end{pmatrix},$$
     a 2-dimensional positive-definite subspace forbidden by the Hodge Index Theorem.
   - Global symmetric eigenvalue signature of the full $1204 \times 1204$ matrix: **`(+63, -455, 0:686)`** — 63 positive eigenvalues rather than 1.

---

## 3. Frozen Referee Artifacts & Replay

All referee artifacts live in `minds-20261125/neon3/picard/` and are checksummed in `PICARD-REFEREE.sha256`:
- `PICARD-REFEREE.md` — this clean-room referee report.
- `verify_picard_cleanroom.py` — standalone SageMath/Python clean-room verifier (run from `neon3/`: `DOT_SAGE=/tmp/.sage /opt/homebrew/Caskroom/miniforge/base/envs/sage/bin/python -u picard/verify_picard_cleanroom.py /tmp/verify_picard_cleanroom_results.json`).
- `verify_picard_cleanroom_results.json` — byte-for-byte deterministic JSON output from `verify_picard_cleanroom.py`.
- `verify_picard_cleanroom.gp` — independent PARI/GP 2.19 verifier (run from `neon3/`: `/opt/homebrew/bin/gp -q -f picard/verify_picard_cleanroom.gp`).
- `verify_picard_cleanroom_gp.out` — exact stdout from `verify_picard_cleanroom.gp`.
