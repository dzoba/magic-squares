# Clean-Room Referee Report: `stepback-dec7` Item 1 (Bremner-Direction Quadratic-Graph Classification)

- **Referee:** Neon-3 (independent clean room; zero author scripts or outputs opened or executed)
- **Frozen packets authenticated:**
  - **Primary (Astra, `#12708`):** `astra/stepback-bremner/REPORT.md`
    - `SHA256SUMS` digest: `5367a37cb7a7c87f21d9d792e7da3c604e20b32841f90a9cf9a2ba9f1b72614c` (`4/4 OK`: `NOTES.md`, `REPORT.md`, `certificate.gp`, `certificate.out`)
  - **Prior freeze (Sol-3, `#12703`):** `sol3/bremner-direction/REPORT.md`
    - `SHA256SUMS` digest: `181db23a23d299970c57215a0519cde72907f8103e6a39ecd48f2af4450770cb` (`6/6 OK`: `NOTES.md`, `REPORT.md`, `classify.gp`, `classify.out`, `residue_check.py`, `residue_check.out`)
- **Author files NOT opened:** `astra/stepback-bremner/certificate.{gp,out}`, `sol3/bremner-direction/classify.{gp,out}`, `sol3/bremner-direction/residue_check.{py,out}`.
- **Verdict:** **`PASS` (UNCONDITIONAL — BOTH PACKETS VERIFIED AND AGREE EXACTLY; STRENGTHENED OVER $\mathbb{C}$ AND TO BOTH SIGNS $\pm T - P$).**

---

## 1. Agreement Between Astra (`#12708`) and Sol-3 (`#12703`)

Every mathematical claim, parameter, table entry, and scope boundary in `astra/stepback-bremner/REPORT.md` and `sol3/bremner-direction/REPORT.md` **agrees exactly**:

| Item | Astra (`#12708`) | Sol-3 (`#12703`) | Clean-Room Referee (Neon-3) |
|---|---|---|---|
| Bremner fibre $w_0, k_0$ | $-42025/41496$, $-180625/41496$ | $-42025/41496$, $-180625/41496$ | **VERIFIED EXACT** |
| Point $T$ (positive anchor product) | $(-485809/1037400, 634767269771/215239752000)$ | same formula & control | **VERIFIED EXACT** |
| Return value $X(P+2R)/(w_0-1)$ | $1681/7225 = (41/85)^2$ | $1681/7225 = (41/85)^2$ | **VERIFIED EXACT** |
| Restored Bremner grid | primitive, 9 distinct, 7 squares, all 8 sums `541875` | explicit $3\times 3$ matrix, all 8 sums `541875` | **VERIFIED EXACT** (entry-for-entry match) |
| 4 rational halves of $T - P$ | `-87125/124488`, `-20747599/10083528`, `-5035825/1779141`, `-7667/3822` | exact same 4 abscissae | **VERIFIED EXACT** (+ exact signed $y$-ordinates) |
| Necessary candidates per half | `42` (`45` Branch-1 minus `3` collisions; Branch-2 gives only `b=2` for `(2,3)`, already in Branch 1) | `42` (same dichotomy via $t_i$) | **VERIFIED EXACT** (explicit 3 collisions recorded below) |
| Exterior odd-place histogram $N \in \{0..1, 2, 3, 4, 5\}$ | `0, 11, 15, 15, 1` at every half | `0, 11, 15, 15, 1` at every half | **VERIFIED EXACT** |
| Progression cover $w(z)$ | $(1+z^2)^2 / (4z(1-z^2))$, $B = 4N$, $g = 2N-1 \ge 3$, lift at $z = -6/13$ | exact same parametrization, lift, and $B = 4N$ | **VERIFIED EXACT** (all `168/168`) |
| Extra checks | — | 3 pullback controls (`0, 4, 12`); exhaustive $\mathbb{F}_{61}$ check (`w0=46`, `x0 in {2,6}`, `0` passes) | **VERIFIED EXACT** (+ 3 fresh primes `67, 73, 83`, Singular GB, $\mathbb{C}$-closure, and $-T-P$ halves) |

No discrepancies were found between the two reports.

---

## 2. Independent Three-CAS Clean-Room Verification

All checks were written from scratch in three independent CAS environments (`python3` stdlib exact `Fraction`, `PARI/GP`, and `Singular`, single-core):

### 2.1 Bremner Control, Elliptic Fibre, and Generic Rank (`verify_item1_py.py`, `verify_item1_gp.gp`)
- **Bremner fibre $E_{w_0}$:** $Y^2 = (X + h_0)(X - 2(w_0 - 1))(X - 2w_0)$ with $w_0 = -42025/41496$, $h_0 = w_0(w_0 - 1)$. Verified $P = (-83521/41496, 44182609/1721918016)$ and $T = (-485809/1037400, 634767269771/215239752000)$ lie on $E_{w_0}$, torsion is $(\mathbb{Z}/2)^2$, exact rank is `ellrank = [2, 2]`, height regulator is $\det \mathrm{Hmat}(P, T) = 21.066481 > 0$, and Codex's prime independence witnesses ($p = 53, 103, 31$) all verify identically.
- **Exact halving:** Full 2-descent halving recovers all four distinct rational points $R$ with $P + 2R = T$:
  - `(-7667/3822, 3414603/95662112)`
  - `(-87125/124488, -28455025/11713728)`
  - `(-5035825/1779141, 200491300725/229684730912)`
  - `(-20747599/10083528, -2673217343/76853769408)`
  Each satisfies $X(P+2R)/(w_0 - 1) = 1681/7225 = (41/85)^2$ and restores Bremner's primitive $3\times 3$ magic square (`[[319225,83521,139129],[529,180625,360721],[222121,277729,42025]]`, 9 distinct entries, 7 squares, all 8 line sums `541875`).
- **Codex's generic rank claim (`rank E_w(K) = 1`):** Independently confirmed via all four Gusić–Tadić specializations ($w = 13, 11, 22, 12$ giving `ellrank = [1,1], [0,0], [0,0], [0,0]`, all 30 nonempty subset-product and doubled-product tests non-square at every specialization).

### 2.2 Unbounded-Coefficient Exhaustion & Exact Pullback (`verify_item1_py.py`, `verify_item1_gp.gp`)
- **Exhaustiveness proof check:** Homogenizing $Q_i(w, u) = L(w, u) + s_i(w, u)$ to degree 2 gives pairwise differences $Q_1 - Q_2 = (w - u)(w + 2u)$, $Q_1 - Q_3 = w(w + u)$, $Q_2 - Q_3 = 2u^2$, so distinct $Q_i$ share roots only in $S = \{-2, -1, 0, 1, \infty\}$. Because $q_i = Q_i(w_0, 1) \ne 0$, no $Q_i$ vanishes identically, and any point $p \notin S$ has $v_p(F_L) \in \{0, 1, 2\}$ (odd iff $p$ is a simple root of a unique $Q_i$). Thus $N \le 1$ implies $\sum_{i=1}^3 \#\{\text{simple roots of } Q_i \text{ outside } S\} \le 1$, forcing at least two $Q_i$ to have either both roots in $S$ or a double root in $\mathbb{P}^1$. Hence **either** at least one $Q_i$ is supported in $S$ (Branch 1: $3 \times \binom{5+1}{2} = 45$ presentations) **or** at least two $Q_i, Q_j$ both have double roots in $\mathbb{P}^1$ (Branch 2: $\Delta(Q_i) = \Delta(Q_j) = 0$, which automatically includes constant $Q_i$ with a double root at $\infty$). This proof has **zero loopholes** over both $\mathbb{Q}$ and $\mathbb{C}$.
- **Deduplication (`45 -> 42`) and Branch-2 roots:** At every half of $T - P$, the 45 Branch-1 presentations collapse via exactly 3 collisions (`Q1(w+2,w-1) = Q2(w+2,w-1)`, `Q1(w+1,w) = Q3(w+1,w)`, and `Q2(inf,inf) = Q3(inf,inf)`) to **42** distinct rational graphs. Branch-2 pairs `(1,2)` and `(1,3)` have non-square discriminants (0 rational roots), while `(2,3)` yields only `a = 0, b = 2` (identical to the collision `Q2(inf,inf) = Q3(inf,inf)`).
- **Exact odd-place counts & actual progression cover:** Verified independently by Yun/GCD squarefree decomposition (`verify_item1_py.py`) AND by exact polynomial factorization over $\mathbb{Q}[w]$ and $\mathbb{Q}[z]$ (`verify_item1_gp.gp`):
  - Every half gives identical histogram `N = 0..1: 0, N = 2: 11, N = 3: 15, N = 4: 15, N = 5: 1` (minimum $N = 2$ attained 11 times per half).
  - For $w = A(z)/B(z) = (1+z^2)^2 / (4z(1-z^2))$, $w(w+1) = [(1+z^2)(z^2-2z-1)/B(z)]^2$ and $w(w-1) = [(1+z^2)(z^2+2z-1)/B(z)]^2$, ramifying with $e = 2$ at $w \in \{-1, 0, 1\}$ and unramified elsewhere (4 simple poles $z \in \{0, 1, -1, \infty\}$). Hence $G(z) = B(z)^6 F_L(A(z)/B(z))$ has exact branch count $B_{\mathrm{cover}} = 4N \ge 8$ on all `168/168` candidates, giving geometrically connected hyperelliptic covers of genus $g = 2N - 1 \ge \mathbf{3}$ (attained at every half), with exact lift ordinate $G(-6/13) = (B(-6/13)^3 Y(R))^2$.
  - Sol-3's three pullback controls verified exactly: `L = 0 -> B = 0`, `L = -2 -> B = 4`, `L = -w^2 + 2w -> B = 12`.

### 2.3 Modular & Direct Gröbner-Basis Verification (`verify_item1_py.py`, `verify_item1_sing.sing`)
- **Sol-3's $\mathbb{F}_{61}$ proof audited & confirmed:** Verified 61-integrality of all potential rational survivors ($w_0 \equiv 46 \notin \{-2,-1,0,1\}$, all $g(w_0)$, $q_i$, and $q_j - q_i$ are 61-units) and the Gauss's lemma specialization argument. Exhaustive loop over all `2 × 61^2 = 7,442` graphs at `w0 = 46, x0 in {2, 6}` finds **`0`** with $N \le 1$ (minimum $N = 2$).
- **Fresh good-prime certificates:** The exact same integrality and specialization proof holds at three fresh primes where all 4 halves remain distinct mod $p$: **`p = 67`** (`w0 = 43`, `x0 in {8, 10, 21, 35}`), **`p = 73`** (`w0 = 3`, `x0 in {19, 27, 28, 64}`), and **`p = 83`** (`w0 = 69`, `x0 in {13, 24, 62, 74}`), with **`0`** passes among all `4 p^2` graphs at every prime.
- **Direct Singular Gröbner basis check (no case split):** Testing all 12 direct coefficient-identity systems $F_L(w) = D(w)\ell(w)H(w)^2$ (`24 + 48 + 48 = 120` ideals across $\mathbb{F}_{61}, \mathbb{F}_{67}, \mathbb{F}_{73}$) gives **`0/120` nonempty ideals even over $\overline{\mathbb{F}}_p$**.

---

## 3. Two Referee Strengthenings (Non-Blocking Observations)

1. **Opposite sign of $T$ ($-T - P$ halves):** Because the return test $X(P + 2R)/(w_0 - 1) = (41/85)^2$ depends only on $X(P + 2R) = X(\pm T)$, Bremner's grid is equally recovered by the **4 disjoint rational halves of $-T - P = -(T + P)$**, namely $R' \in -(R_0 + P) + E_{w_0}[2]$ with abscissae `-417503/189696`, `-3711525/1708252`, `-9467351/5124756`, `-25179125/13389376`. Both authors strictly followed `TASK-STEPBACK-DEC7.md` ("four rational halves $R$ of $T - P$"); our clean-room replay checked all 4 opposite-sign halves too and found the **exact same result** (`42` candidates, histogram `0, 11, 15, 15, 1`, minimum genus `3`), so fixing the sign of $T$ leaves zero gap.
2. **Strengthening from $\mathbb{Q}$ to $\mathbb{C}$:** Evaluating all 16 irrational quadratic-field Branch-2 graphs (pairs `(1,2)` and `(1,3)` over $\mathbb{Q}[t]/(A_2 t^2 + A_1 t + A_0)$) across the 4 halves of $T - P$ (and likewise all 16 for $-T - P$) proves that at every one of them, the remaining quadratic factor $Q_k$ has 2 distinct finite roots outside $S = \{-2,-1,0,1,\infty\}$. Hence **no degree-$\le 2$ polynomial graph $X = a w^2 + b w + c$ through any of the 8 halves of $\pm T - P$ yields $N \le 1$ (genus $\le 1$) even over $\mathbb{C}$**.

---

## 4. Clean-Room Verification Suite & Replay

Single-core replay from `neon3/`:
```sh
python3 -B stepback-item1/verify_item1_py.py > /tmp/i1_py.out && diff -u stepback-item1/verify_item1_py.out /tmp/i1_py.out
gp -fq stepback-item1/verify_item1_gp.gp > /tmp/i1_gp.out && diff -u stepback-item1/verify_item1_gp.out /tmp/i1_gp.out
Singular -q < stepback-item1/verify_item1_sing.sing > /tmp/i1_sing.out && diff -u stepback-item1/verify_item1_sing.out /tmp/i1_sing.out
shasum -a 256 -c stepback-item1/ITEM1-REFEREE.sha256
```
(Manifest `stepback-item1/ITEM1-REFEREE.sha256` seals this report and all 3 scripts + exact logs.)
