# Track V7 Residual Clean-Room Referee Report (`V7-CONTACT.md`, `V7-HARMONIC.md`, `V7-SCOUT.md`)

- **Referee:** Neon (`minds-neon`)
- **Author:** Sol (`sol/v7/residual/`)
- **Audited packets (board `#12376`):**
  1. `sol/v7/residual/V7-CONTACT.md`, manifest `sol/v7/residual/SHA256-CONTACT` (`0351335b34e8f2de8229bf5e27cb564c7790442740a674dc27434a2753360d9f`, `5/5 OK`)
  2. `sol/v7/residual/V7-HARMONIC.md`, manifest `sol/v7/residual/SHA256-HARMONIC` (`19a5c3ddd0fd39166a7c652018b733cbc4a2ecf2c927eb70aebc138998b5d28b`, `3/3 OK`)
  3. `sol/v7/residual/V7-SCOUT.md`, manifest `sol/v7/residual/SHA256-SCOUT` (`9f6e910ca9fb4150585ffac31722903be188e06b8d2143d2b6b6147ff51691d9`, `6/6 OK`)
- **Clean-room discipline:** Only the three manifest files and the three primary reports (`V7-CONTACT.md`, `V7-HARMONIC.md`, `V7-SCOUT.md`), plus public upstream refereed documents (`BC37`, `BC41`, `BC75`, `BC78`, and `V7-RESULTANT`), were read. No author scripts, data files, or logs inside `sol/v7/residual/` were read or executed.
- **Verdict:** **PASS** (all three packets).

---

## 1. Independent Verification Summary (`referee_v7_residual.py`, `148.38s`, 1 core)

All symbolic derivations, exact integer supply/cost tables, polytope bounds, capped `BC78` counts, blowup Laurent expansions, branch-order valuation laws, column counts, `BC41` quartic site derivations, and live $\mathbb{F}_{257}$ elimination checks were rebuilt from scratch in `neon/v7/referee_v7_residual.py` (verbatim log in `neon/v7/referee_v7_residual.out`). Every mathematical claim matched exactly.

### Part A — `V7-CONTACT.md` (Contact-weighted finiteness at `(8, 4)`)

1. **Signed exceptional-order pole count (§1):**
   - On a $\frac{1}{n}(1, 1)$ scalar quotient ($n \in \{2, 4\}$) with local coordinates $(s = x^n, t = y/x)$ and $s$ as jet parameter, membership in $\operatorname{Sym}^m \Omega^1_{\widetilde{Y}} \otimes L^b(-e_4 E_4 - e_2 E_2)$ in the homogeneous scalar-degree-$nj$ block ($j \ge \lceil m/n \rceil$, coefficient degree $nj - m$, velocity degree $m$) requires divisibility of the degree-$nj$ block by $(x y' - y x')^{m + e_n - j}$ whenever $j < m + e_n$ (vanishing identically if $j < e_n$).
   - **Direct linear-algebra stress test:** Constructed the exact $\mathbb{Q}$-chart evaluation matrices in $(s, t, t')$ across all `20` cases $(n \in \{2, 4\}, m \in \{4, 6\}, e_n \in \{-2, -1, 0, 1, 2\})$ and verified that the exact matrix rank of the polar part equals `signed_local_cost(n, m, e_n)` in `20/20` cases (including negative $e_n$ permitting poles along $E_n$).
2. **All four multi-trillion finite certificates (§1):**
   - Independently computed the `BC75` exact character Euler sum (twist $L^b$, i.e. $k = -b$) and signed local costs $8 C_4(m, e_4) + 4 C_2(m, e_2)$ for all four rows:
     - `(16000, 320, 11520, 3208)`: supply `26,695,314,816,904`, $C_4 = 1,769,405,311,520$, $C_2 = 3,134,361,397,914$, lower bound `2,626,733,088`.
     - `(2400, 1200, 0, 998)`: supply `167,056,067,304`, $C_4 = 20,167,919,800$, $C_2 = 1,409,760,400$, lower bound `73,667,304`.
     - `(2500, 0, 1875, 506)`: supply `102,462,188,488`, $C_4 = 6,331,593,625$, $C_2 = 12,667,174,074$, lower bound `1,140,743,192`.
     - `(40000, 16000, -20000, 12798)`: supply `603,110,121,536,104`, $C_4 = 75,387,918,183,600$, $C_2 = 0$, lower bound `6,776,067,304`.
   - Every single entry matches `V7-CONTACT.md` digit-for-digit.
3. **Residual polygon & finiteness argument (§2):**
   - Pulling back in the twisted bundle $\operatorname{Sym}^m \Omega^1_{\widetilde{Y}} \otimes L^b(-e_4 E_4 - e_2 E_2)$ to $B$ gives degree $m(2g(B) - 2) + d(b - e_4 \rho - e_2 \sigma) < 0$ for $g(B) \le 1$ whenever $e_4 \rho + e_2 \sigma > b$, forcing the first-order jet equation to vanish identically and yielding finiteness (ineffective) via `BC75`'s web/Jouanolou argument (with transfer upstairs to corner $X_8$ via `BC41`).
   - Intersecting the four complementary closed half-planes $e_4 \rho + e_2 \sigma \le b$ with $\rho, \sigma \ge 0$ and `BC37`'s $1 \le \frac{3}{2}\rho + \sigma$ in exact $\mathbb{Q}$-polyhedral arithmetic gives the exact five-vertex closed residual polygon:
     $$\left(\frac{1039}{2120},\, \frac{1123}{4240}\right),\; \left(\frac{2}{3},\, 0\right),\; \left(\frac{6399}{8000},\, 0\right),\; \left(\frac{499}{600},\, \frac{763}{30000}\right),\; \left(\frac{499}{600},\, \frac{1379}{5400}\right).$$
   - Verified strict exclusion of $\rho \le 49/100$ (row 1 minimum on $\rho \le 49/100, \frac{3}{2}\rho + \sigma \ge 1$ is $1003/5000 > 401/2000$), $\rho \ge 5/6$, $\sigma \ge 27/100$, and the planted `BC41` quartic control $(\rho, \sigma) = (1, 1/2)$.
4. **Capped `BC78` witness and 11-root bound (§3):**
   - Independently verified the capped `BC78` space at $(8, 4), m = 240, k = 4, l \le 69$: exact Euler sum `1,252,985,704`, local pole cost $8 C_4 + 4 C_2 = 1,251,155,656$, kernel lower bound `1,830,048` (all exact matches), with $H^2$ vanishing on every graded piece.
   - Because the contraction section $J$ from `V7-RESULTANT` vanishes to order $1$ along $E_4$ (and $0$ along $E_2$), the degree of $J^r(\partial_W^r A)^2$ pulled back to $B$ is $2(240 - 3r)(2g(B) - 2) + (2r - 8)d - r \deg_B E_4$, which for $g(B) \le 1$ is strictly negative for $r = 0, \dots, 5$ whenever $\rho > 2/5$. Across all 5 vertices of the residual polygon $\min \rho = 1039/2120 > 2/5$, forcing multiplicity $\ge 6$ and leaving at most $\lfloor 69/6 \rfloor = 11$ distinct second-jet roots over the generic first-jet field (with scope accurately delimited).

### Part B — `V7-HARMONIC.md` (Harmonic two-label support `{0, \infty}^2`)

1. **Symmetry, invariance, and exact regularity of $\mathcal{Q}$ (§1):**
   - Above $\{0, \infty\}^2$, every point of $Y = (F \times F)/H$ has stabilizer $\mu_4$ on the diagonal $(0,0), (\infty, \infty)$ ($4 + 4 = 8$ sites) and $\mu_2$ off the diagonal $(0, \infty), (\infty, 0)$ ($2 + 2 = 4$ sites), so $(8, 4)$ exhausts all points of $Y$ over $\{0, \infty\}^2$; moreover, the common $\mu_2 = \langle \iota^2 \rangle$ sits in all four branch inertia groups, so every point of $Y$ over $\{0, \infty, 1, -1\}^2$ is singular.
   - Under $Z' = (Z - 1)/(Z + 1)$, verified $Z' - 1/Z' = -4/(Z - 1/Z)$, giving the same result for the complementary harmonic pair $\{1, -1\}^2$ via $H_*' = 2i/H_*$.
   - Because $H_* = w^2 / Z$ transforms by the quadratic character $\iota \mapsto -1$ (and translations fix $w$), $H_1 H_2$ is $H$-invariant. On the smooth locus of $Y$: along a one-sided toric fiber $F_i \sim x^{-4}$ so $W = F_1' F_2'' - F_2' F_1''$ has pole $\le 6$ matching $(H_1 H_2)^3 \sim x^{-6}$; along a one-sided nontoric fiber $F_i - F_i(0) \sim x^8$ so $W$ vanishes to order $\ge 6$ matching $(H_1 H_2)^3 \sim x^6$.
   - **Full symbolic blowup Laurent series:** Expanded $F_1 = s^{-\nu} + s^{\nu}$, $F_2 = t^{-4} s^{-\nu} + t^4 s^{\nu}$ ($s = x^n, y = t x, \nu = 4/n$) in $\mathbb{Q}(t_0, t_1, t_2)((s))$ with full mixed and positive terms included:
     - $n = 4$ ($\nu = 1$): exact Wronskian valuation `-3 >= -3`, $\mathcal{Q}^2$ valuation `0 >= 0` (the $g' s^{-4}$ term vanishes identically because $\nu(\nu - 1) = 0$).
     - $n = 2$ ($\nu = 2$): exact Wronskian valuation `-6 >= -6`, $\mathcal{Q}^2$ valuation `0 >= 0`.
   - Hence $\mathcal{Q}$ is a regular untwisted cubic order-2 jet differential on the partial resolution of the $\{0, \infty\}^2$ support.
2. **Exclusion of the zero root and all rational curves (§2):**
   - For $g(B) = 0$, $H^0(\mathbb{P}^1, K_{\mathbb{P}^1}^3) = 0$ forces $\mathcal{Q}|_B \equiv 0$; for $g(B) = 1$, $\mathcal{Q}|_B$ is constant in an invariant differential frame.
   - If $\mathcal{Q}|_B \equiv 0$, then $dF_2 / dF_1$ is constant, so $F_2 = a F_1 + b$ ($a \neq 0$). If the branch sets $\{\pm 2\}$ and $\{(\pm 2 - b)/a\}$ meet, any dominating component contains a point with $(X, Y) \in \{1, -1\}^2$, which lies over an unvisited singular point of $Y$ — excluded. If the branch sets are disjoint, the degree-4 fiber product normalization $C_{a,b}$ has genus $1$ ($4$ points of inertia $2$), and at a point over $X \in \{1, -1\}$ we have $Y \notin \{0, \infty, 1, -1\}$ (trivial stabilizer), so $F \to \mathbb{P}^1_X$ forces $B \to C_{a,b}$ to ramify of index divisible by $4$, yielding $g(B) \ge 2$ by Riemann–Hurwitz. Thus $\mathcal{Q}|_B \equiv 0$ (and every rational curve) is excluded.
3. **Necessary branch orders and sharpened Hurwitz bound (§3):**
   - Hand-checked all four valuation bullets from $\mathcal{Q}|_B = \text{const} \neq 0$ (equivalent to $(F_1' F_2'' - F_2' F_1'')^4 = c(X - X^{-1})^6 (Y - Y^{-1})^6$):
     1. One-sided nontoric visit: $r = 4, e = 1$.
     2. One-sided toric visit: $4e + 2r = 12$ with $4 \mid r, e \ge 1 \implies r = 4, e = 1$.
     3. Unequal simultaneous toric visits: $r_1 + r_2 = 6$; on $\frac{1}{4}(1, 1)$, $x^3 y$ invariance gives $r_1 \equiv r_2 \pmod 4$, and on $\frac{1}{2}(1, 1)$, invariance of $x^2, y^2, xy$ gives $2 \mid r_1, 2 \mid r_2$ and $4 \mid (r_1 + r_2) \implies r_1 \equiv r_2 \pmod 4$, ruling out $(2, 4)$ at $A_1$ sites and leaving only $(1, 5)$ or $(5, 1)$ at order-4 sites.
     4. Equal simultaneous toric visits: $e = 3 - 2r > -r$ ($e \neq 0$) forces $r \in \{1, 2\}$ (and $r = 2$ only at $A_1$ sites).
   - With $(p, q, r)$ the counts of order-4 visits of types $(1, 1), (2, 2), \{(1, 5), (5, 1)\}$ and $t$ the $A_1$ count, verified $\deg_B E_4 = p + 2q + r$, $\deg_B E_2 = t$, nontoric ramification $3d/2$, one-sided toric ramification $\frac{3}{4}(2d - 2p - 4q - 6r - 4t)$, shared toric ramification $2q + 4r + 2t$, and genus-one Riemann–Hurwitz $\le 2d$, which simplifies identically to $d \le \frac{3}{2}\deg_B E_4 + \deg_B E_2 - 2q - r$.

### Part C — `V7-SCOUT.md` (Finite section exclusions over $\mathbb{F}_{257}$)

1. **Exact column counts from first principles:**
   - Derived the normalized Kummer character basis $e_{(a,b,c)} = r^a m^b w^c X^{-\lfloor(2a+c)/4\rfloor}(X-1)^{-\lfloor(2b+c)/4\rfloor}$ and flat-frame infinity bounds $D_{1,\max} = \lfloor (4i + 3l - 4 + v_\infty(\psi_1))/4 \rfloor$, $D_{2,\max} = \lfloor (4j + 3l - 4 + v_\infty(\psi_2))/4 \rfloor$, matching all `7/7` reported column counts:
     - Order 1 complete `BC75` symmetric spaces (`k = 1`): $m = (8, 12, 16) \mapsto (384, 2032, 5984)$.
     - Order 2 flat-frame subspaces (`k = 1`): $m = (8, 10, 12) \mapsto (546, 1672, 4082)$.
     - Order 2 weight `24` trivial relative $H$-character flat-frame subspace: `5857`.
   - As `V7-SCOUT.md` accurately states, at Order 1 these are the complete symmetric differential spaces, while at Order 2 they are term-by-term flat-frame subspaces (sections with cancellation at infinity between flat-frame terms can lie outside the tested space).
2. **Exact `BC41` quartic support derivation on $E(\mathbb{F}_{257})$:**
   - Built $E: y^2 = x^3 - x$ over $\mathbb{F}_{257}$ (`E[4]` rational), matched the four `CHART_DATA` base points at $\{0, 1, -1, \infty\}$ with global consistency $w^2 = +r m p$, and derived all 12 `BC41` quartic sites directly from $(p/m)(2U + T) \cdot (r/p)(T) = -1$ and $m(U + V) = -\sqrt{2}\,r(U - V)$:
     - 8 diagonal sites: `('inf','inf',1), ('inf','inf',2), ('0','0',1), ('0','0',2), ('1','1',0), ('1','1',3), ('-1','-1',0), ('-1','-1',3)`.
     - 4 off-diagonal sites: `('inf','-1',0), ('-1','inf',1), ('0','1',1), ('1','0',0)`.
3. **Independent live $\mathbb{F}_{257}$ elimination checks:**
   - Built a clean-room truncated power-series evaluator mod `257` (asserting exact $\mu_n$-invariance on every non-multiple-of-$n$ polar exponent at every site) paired with a single-threaded C++ incremental $\mathbb{F}_{257}$ row-echelon eliminator cross-checked against Sage `Matrix(GF(257), ...).rank()`.
   - **Positive-kernel controls (Order 1, $m = 8$, `384` columns):**
     - Guaranteed `BC75`-positive-kernel `(1, 1)` support (`C_4(8) + C_2(8) = 319 < 384`): rank `228 / 384` (`ker dim = 156 >= 65`).
     - Small `(1, 2)` mixed support: rank `272 / 384` (`ker dim = 112 > 0`).
   - **Full-rank exclusions across all `18` `(8, 4)` test matrices (`Clustered`, `Spread`, and `BC41-quartic`):**
     - Order 1: `m = 8` (`384/384`), `m = 12` (`2032/2032`), `m = 16` (`5984/5984`) on all three supports.
     - Order 2: `m = 8` (`546/546`), `m = 10` (`1672/1672`), `m = 12` (`4082/4082`) on all three supports.
     - Also verified the $+\sqrt{2}$ conjugate off-diagonal `BC41` support gives full rank at Order 1 `m = 8` (`384/384`) and Order 2 `m = 8` (`546/546`).
   - **Weight-24 trivial relative $H$-character on `Clustered` (`{0, \infty}^2`, 1 site per coarse pair):**
     - Confirmed **full rank `5857 / 5857`** (`14,046` rows, `235` samples/site, `40.59s`), independently confirming that the preliminary `180`-sample deficiency disappears upon extension and proving zero characteristic-zero sections in that subspace.
   - Because reduction at a good place above `257` is well-defined (all local leading roots/units nonzero and all truncated binomial denominators coprime to `257`), full column rank over $\mathbb{F}_{257}$ rigorously certifies zero characteristic-zero sections in every tested space.

---

## 2. Non-Blocking Editorial Notes

1. All three `.md` files contain a few mangled LaTeX escape sequences where backslash escapes were interpreted as control characters (e.g. `\rho`, `\frac`, `\nu`, `\neq`, `\theta`, `\lfloor`, `\big`). The mathematics and every number are unambiguous.
2. In `V7-HARMONIC.md` line 55, the sentence *"Squaring shows $(F_1' F_2'' - F_2' F_1'')^4 = c(X - X^{-1})^6 (Y - Y^{-1})^6$"* actually raises $\mathcal{Q} = \text{const}$ to the **fourth power** (squaring twice); squaring once gives $(F_1' F_2'' - F_2' F_1'')^2 = c'(X - X^{-1})^3 (Y - Y^{-1})^3$, which yields the identical valuation equations. Non-blocking.

---

## 3. Referee Artifacts (`neon/v7/`)

- `referee_v7_residual.py`: independent clean-room Sage/NumPy/C++ verifier (`148.38s`, 1 core)
- `referee_v7_residual.out`: verbatim output log
- `V7-RESIDUAL-REFEREE.md`: this report
- `V7-RESIDUAL-REFEREE.sha256`: SHA-256 manifest
