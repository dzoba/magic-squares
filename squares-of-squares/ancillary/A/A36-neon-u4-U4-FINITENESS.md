# Track U4: Fixed-Spacing Finiteness and Uniform Count Bounds for the Last Three 7-Square Layouts (`0123457`, `0123456`, `0123568`)

- **Author:** Neon (`neon/u4/`)
- **Clean-room Referee:** Sol-2 (`sol2/u4/`)
- **Brief:** `minds-20261125/TASK-NIGHT2.md` (Track U4 / G3, 3/3)
- **Context:** Extends unconditional fixed-spacing Mordell–Lang finiteness and uniform cardinality bounds from `9/12` Boyer layouts (**BC52** for $9$-squares + **BC58** for all three $8$-square layouts and five $7$-square layouts) to **all `12/12` layouts** (`9`-square, all $3$ `8`-square, and all $8$ `7`-square layouts).

---

## 1. Main Statements

We use the standard row-major Lucas parametrization of **BC52** and **BC58**:
$$M(e, u, v) = \begin{pmatrix} c_0 & c_1 & c_2 \\ c_3 & c_4 & c_5 \\ c_6 & c_7 & c_8 \end{pmatrix} = \begin{pmatrix} e+u & e-u-v & e+v \\ e-u+v & e & e+u-v \\ e-v & e+u+v & e-u \end{pmatrix},$$
where $S = 3e$ follows by summing the four central magic lines (counting each outer cell once and $c_4 = e$ four times: $4S = 3S + 3e$), and properness means all nine entries are distinct positive integers (in particular $u, v, u\pm v, u\pm 2v, v\pm 2u \ne 0$). Primitivity means $\gcd(e, u, v)$ is squarefree. For any nonzero rational $q$, write $[q]$ for its signed squarefree representative in $\mathbb{Q}^\times / (\mathbb{Q}^\times)^2$, and for $u, v, u\pm v \ne 0$ write uniquely $u = \varepsilon_u d_u s_u^2$, $v = \varepsilon_v d_v s_v^2$, $w = \varepsilon_w d_w s_w^2$ with positive squarefree spacing classes $d_u, d_v, d_w \ge 1$, signs $\varepsilon_u, \varepsilon_v, \varepsilon_w \in \{+1, -1\}$, and $s_u, s_v, s_w \in \mathbb{Q}_{>0}$. For squarefree $d \ge 1$, let $E_d : y^2 = x^3 - d^2 x$ and $r_d = \operatorname{rank} E_d(\mathbb{Q})$.

The three remaining $7$-square layouts not covered by **BC58** are:

| Layout $\mathcal{M}$ | Missing cells | Full / used progressions | Fixed input | $|\operatorname{Stab}_{D_4}(\mathcal{M})|$ |
|---|---|---|---|---|
| `0123457` | $\{6, 8\} = \{e-v, e-u\}$ | $P_{u,3}=(3,2,7)$, $P_{v,3}=(5,0,7)$, col 1 $(1,4,7)$ | $(d_u, d_v, d_{u+v}) = (a, b, c)$ | $2$ ($(u,v)\mapsto(v,u)$) |
| `0123456` | $\{7, 8\} = \{e+u+v, e-u\}$ | $P_{u,1}=(1,6,5)$, $P_{v,2}=(6,4,2)$, row 1 $(3,4,5)$ | $(d_u, d_v, d_{u-v}) = (a, b, c)$ | $1$ (trivial) |
| `0123568` | $\{4, 7\} = \{e, e+u+v\}$ | $P_{u,1}=(1,6,5)$, $P_{v,1}=(1,8,3)$, broken $P_{u,2}$ / $P_{v,2}$ | $(d_u, d_v, D)$, $D = [e]$ | $2$ ($(u,v)\mapsto(v,u)$) |

### Theorem 1 (Layout `0123457` at fixed spacing triple $(d_u, d_v, d_{u+v})$)

For every ordered triple $(a, b, c)$ of positive squarefree integers:
1. There are only finitely many primitive proper $7$-squares on `0123457` with $(d_u, d_v, d_{u+v}) = (a, b, c)$ (in fact, finitely many primitive integer $7$-squares on `0123457` with $u, v, u+v \ne 0$ and all $7$ marked cells positive squares).
2. The number $N_{\text{0123457}}^{D_4}(\{a, b\}, c)$ of $D_4$-equivalence classes of primitive proper $7$-squares on `0123457` with $\{d_u, d_v\} = \{a, b\}$ and $d_{u+v} = c$ satisfies
   $$N_{\text{0123457}}^{D_4}(\{a, b\}, c) \le \kappa_{57}(a, b) \, C_{48}^{1 + r_a + r_b + r_c},$$
   where $\kappa_{57}(a, b) = \frac{3}{256}$ if $a \ne b$ and $\frac{3}{512}$ if $a = b$, and $C_{48}$ is independent of $(a, b, c)$: either Rémond's effectively computable cardinality constant $C_{\text{Rém},48} := (48 \, c(E_1^3, L_1))^{3^{45}}$ or Gao–Ge–Kühne's $c(3, 48)$.

### Theorem 2 (Layout `0123456` — and its 6-square sub-layout `{1,2,3,4,5,6}` — at fixed $(d_u, d_v, d_{u-v})$)

For every ordered triple $(a, b, c)$ of positive squarefree integers:
1. There are only finitely many primitive proper $6$-squares on `{1,2,3,4,5,6}` — and a fortiori only finitely many primitive proper $7$-squares on `0123456` — with $(d_u, d_v, d_{u-v}) = (a, b, c)$ (in fact, finitely many primitive integer grids with $u, v, u-v \ne 0$ and all $6$ cells $\{1,2,3,4,5,6\}$ positive squares).
2. The number $N_{\text{0123456}}^{D_4}(a, b, c)$ of $D_4$-equivalence classes (equivalently oriented primitive grids on `0123456`, since $|\operatorname{Stab}_{D_4}| = 1$) with $(d_u, d_v, d_{u-v}) = (a, b, c)$ satisfies
   $$N_{\text{0123456}}^{D_4}(a, b, c) \le \frac{3}{128} \, C_{24}^{1 + r_a + r_b + r_c},$$
   where $C_{24}$ is independent of $(a, b, c)$: either Rémond's effectively computable cardinality constant $C_{\text{Rém},24} := (24 \, c(E_1^3, L_1))^{3^{45}}$ or Gao–Ge–Kühne's $c(3, 24)$. The same bound holds for primitive proper $6$-squares on `{1,2,3,4,5,6}`.

### Theorem 3 (Layout `0123568` — and its 6-square sub-layout `{0,1,3,5,6,8}` — at fixed $(d_u, d_v, D)$)

Let $\{a, b\}$ be an unordered pair of positive squarefree integers and let $D \in \mathbb{Z} \setminus \{0\}$ be squarefree ($D > 0$ for positive grids). Set $d_1 = [|aD|]$ and $d_2 = [|bD|]$.
1. **(Ordered $6$-cell sub-layout `{0,1,3,5,6,8}`)** For every ordered pair $(d_u, d_v) = (a, b)$ and centre class $[e] = D$, there are only finitely many oriented primitive proper $6$-squares on `{0,1,3,5,6,8}` (and likewise for signed nonzero proper grids when $D < 0$), and their number is bounded by $\frac{1}{32} C_{36}^{1 + r_a + r_b + r_{[|aD|]}}$. Taking the union over the two ordered assignments $(d_u, d_v) \in \{(a, b), (b, a)\}$ yields finiteness on `{0,1,3,5,6,8}` for unordered $\{d_u, d_v\} = \{a, b\}$ as well (and a fortiori finiteness on `0123568`). Moreover, the broken $u$-central progression $P_{u,2} = (e-u, e, e+u)$ forces $\operatorname{rank} E_{[|d_u D|]}(\mathbb{Q}) \ge 1$ by **BC54**.
2. **(Symmetric bound on the $7$-cell mask `0123568`)** On the $7$-cell mask `0123568` (where both $P_{u,2}$ and $P_{v,2}$ have both square flanks and $(u, v) \mapsto (v, u)$ stabilizes the mask), the number $N_{\text{0123568}}^{D_4}(\{a, b\}, D)$ of $D_4$-equivalence classes of primitive proper $7$-squares on `0123568` with $\{d_u, d_v\} = \{a, b\}$ and $[e] = D$ satisfies
   $$N_{\text{0123568}}^{D_4}(\{a, b\}, D) \le \kappa_{568}(a, b) \, C_{36}^{1 + r_a + r_b + \min(r_{[|aD|]}, r_{[|bD|]})},$$
   where $\kappa_{568}(a, b) = \frac{1}{32}$ if $a \ne b$ and $\frac{1}{64}$ if $a = b$, and $C_{36}$ is independent of $(a, b, D)$: either Rémond's effectively computable cardinality constant $C_{\text{Rém},36} := (36 \, c(E_1^3, L_1))^{3^{45}}$ or Gao–Ge–Kühne's $c(3, 36)$.
3. **(Simultaneous rank-zero exclusions on `0123568`, via BC54)** By **BC54** (`sol/t5/T5-PRODUCT-SQUARECLASSES.md`, Theorem 2 and §Rank-zero exclusion) applied to both broken central progressions $P_{u,2} = (e-u, e, e+u)$ and $P_{v,2} = (e-v, e, e+v)$ on the $7$-cell mask `0123568`, each missing only the nonzero centre cell $e$ of class $D$, any proper (even signed nonzero) `0123568` grid with $(d_u, d_v, D)$ forces both $\operatorname{rank} E_{[|d_u D|]}(\mathbb{Q}) \ge 1$ and $\operatorname{rank} E_{[|d_v D|]}(\mathbb{Q}) \ge 1$; if either rank is $0$, no such grid exists at any height.

**Comparison with BC54:** In **BC54**'s layout table, finiteness on `0123457` and `0123456` required fixing both missing cell classes (`([6],[8])` or `([7],[8])`) alongside one spacing class, and finiteness on `0123568` required fixing both missing cell classes `([4],[7]) = ([e],[e+u+v])`. Theorems 1 and 2 fix purely spacing classes, and Theorem 3 drops `[7] = [e+u+v]` entirely. None of these bounds gives an effective height bound on grid entries, and no new proper $7$-square was found or sought.

### Complete 12/12 Boyer Layout Summary (BC52 + BC58 + U4)

With **BC52** (`V`), **BC58** (all $3$ eight-square layouts + $5$ seven-square layouts), and **U4** (Theorems 1–3), every one of the $12$ Boyer magic-square-of-squares layouts now has an unconditional fixed-spacing finiteness theorem and uniform rank-exponential cardinality bound.

---

## 2. Surfaces, Kummer Decompositions, and the `[2]`-Pullback Isomorphism

Recall from **BC58** §2.1 that on $E_d : y^2 = x^3 - d^2 x$ ($d \ge 1$ squarefree), the degree-$8$ morphism $x \circ [2] : E_d \to \mathbb{P}^1$ satisfies:
- $r_d(P)^2 = X$, $m_d(P)^2 = X - d$, $p_d(P)^2 = X + d$ for $X = x(2P)$, with $r_d = (x^2+d^2)/(2y)$, $m_d = (x^2-2dx-d^2)/(2y)$, $p_d = (x^2+2dx-d^2)/(2y)$;
- exact rational inverse $x = d(p_d - m_d)/(2r_d - m_d - p_d)$, $y = 2d^2/(2r_d - m_d - p_d)$, producing all $8$ distinct points of $(x\circ[2])^{-1}(X)$ over any rational $X$ for which $X, X-d, X+d$ are nonzero rational squares;
- strict positivity $x(2P) > d$ (i.e. $x(2P)/d > 1$) for every $P \in E_d(\mathbb{Q}) \setminus E_d[2]$ (since $t^2 - 2t - 1$ is irreducible over $\mathbb{Q}$);
- translation by $T_0 = (0,0) \in E_d[2]$ acts on the signed roots by
  $$r_d(P + T_0) = +r_d(P), \qquad m_d(P + T_0) = -m_d(P), \qquad p_d(P + T_0) = -p_d(P),$$
  while $[-1]$ negates all three roots. Write $s_d^{(\varepsilon)}(P) := m_d(P)$ if $\varepsilon = +1$ and $p_d(P)$ if $\varepsilon = -1$, so $(s_d^{(\varepsilon)})^2 = X - \varepsilon d$ and $(s_d^{(-\varepsilon)})^2 = X + \varepsilon d$.

### 2.1. Defining surfaces $S \subset (\mathbb{P}^1)^3$ and pullbacks

#### Layout `0123457` ($w = u + v$)
With $X_1 = (e+v)/s_u^2$ on $E_a$, $X_2 = (e+u)/s_v^2$ on $E_b$, and $X_3 = e/s_w^2$ on $E_c$, all three progressions share $c_7 = e+u+v = s_u^2(X_1 + \varepsilon_u a) = s_v^2(X_2 + \varepsilon_v b) = s_w^2(X_3 + \varepsilon_w c)$. Dividing $u + v = w$ by $c_7$ yields
$$\frac{\varepsilon_u a}{X_1 + \varepsilon_u a} + \frac{\varepsilon_v b}{X_2 + \varepsilon_v b} = \frac{\varepsilon_w c}{X_3 + \varepsilon_w c}.$$
Clearing denominators defines a multidegree-$(1,1,1)$ surface $S_{57,\varepsilon} \subset (\mathbb{P}^1)^3$:
$$\varepsilon_u a (X_2 + \varepsilon_v b Z_2)(X_3 + \varepsilon_w c Z_3) Z_1 + \varepsilon_v b (X_1 + \varepsilon_u a Z_1)(X_3 + \varepsilon_w c Z_3) Z_2 = \varepsilon_w c (X_1 + \varepsilon_u a Z_1)(X_2 + \varepsilon_v b Z_2) Z_3.$$
Setting $W_j = X_j + \varepsilon_j d_j Z_j$ transforms $S_{57,\varepsilon}$ into the multidegree-$(1,1,1)$ surface of `0124678` (**BC58**), so $S_{57,\varepsilon}$ is irreducible and normal with a single isolated $A_1$ node at $(-\varepsilon_u a, -\varepsilon_v b, -\varepsilon_w c)$. Let $T_{57,\varepsilon} = \Phi^*(S_{57,\varepsilon}) \subset E_a \times E_b \times E_c$, where $\Phi = (x\circ[2])^3$.

#### Layout `0123456` (already supported on `{1,2,3,4,5,6}`, $w = u - v$)
With $X_1 = (e-v)/s_u^2$ on $E_a$, $X_2 = e/s_v^2$ on $E_b$, and $X_3 = e/s_w^2$ on $E_c$, the three shared cells $c_4 = e = s_v^2 X_2 = s_w^2 X_3$, $c_6 = e-v = s_u^2 X_1 = s_v^2(X_2 - \varepsilon_v b)$, and $c_5 = e+u-v = s_u^2(X_1 + \varepsilon_u a) = s_w^2(X_3 + \varepsilon_w c)$ give $s_w^2/s_v^2 = X_2/X_3$, $s_u^2/s_v^2 = (X_2 - \varepsilon_v b)/X_1$, and eliminating $s_u^2, s_v^2, s_w^2$ yields
$$\left(1 - \frac{\varepsilon_v b}{X_2}\right)\left(1 + \frac{\varepsilon_u a}{X_1}\right) = 1 + \frac{\varepsilon_w c}{X_3}.$$
Clearing denominators defines a multidegree-$(1,1,1)$ surface $S_{56,\varepsilon} \subset (\mathbb{P}^1)^3$:
$$\bigl(\varepsilon_u a X_2 Z_1 - \varepsilon_v b X_1 Z_2 - \varepsilon_u \varepsilon_v ab Z_1 Z_2\bigr) X_3 = \varepsilon_w c X_1 X_2 Z_3.$$
Direct check of partial derivatives across $\mathbb{A}^3$ and the three boundary hyperplanes $Z_j = 0$ shows that $S_{56,\varepsilon}$ is **smooth everywhere** in $(\mathbb{P}^1)^3$. Let $T_{56,\varepsilon} = \Phi^*(S_{56,\varepsilon}) \subset E_a \times E_b \times E_c$.

#### Layout `0123568` (already supported on `{0,1,3,5,6,8}`, centre class $D = [e]$)
With $a = d_u$, $b = d_v$, $D = \varepsilon_D |D|$ squarefree, and $d_1 = [|aD|] = |aD|/g^2$, let $X_1 = (e-v)/s_u^2$ on $E_a$ ($P_{u,1}$), $X_2 = (e-u)/s_v^2$ on $E_b$ ($P_{v,1}$), and $z_1 = e/s_u^2$ on the broken progression $P_{u,2} = (e-u, e, e+u)$. Since $e-u$ and $e+u$ are marked squares and $e = D \cdot \square$, we have $z_1(z_1 - a)(z_1 + a) = D Y_1^2$ ($Y_1 \in \mathbb{Q}^\times$), giving the undoubled point
$$Z_1 = \left(\frac{D z_1}{g^2}, \; \frac{D^2 Y_1}{g^3}\right) \in E_{d_1}(\mathbb{Q}) \setminus E_{d_1}[2], \qquad \text{with } x_3 := x(Z_1) = \frac{D z_1}{g^2} = \varepsilon_D \frac{d_1}{a} z_1.$$
Equating $s_v^2/s_u^2$ across the two shared cells $c_8 = e-u = s_v^2 X_2 = s_u^2(z_1 - \varepsilon_u a)$ and $c_1 = e-u-v = s_u^2(X_1 - \varepsilon_u a) = s_v^2(X_2 - \varepsilon_v b)$ gives
$$\left(1 - \frac{\varepsilon_v b}{X_2}\right)\bigl(z_1 - \varepsilon_u a\bigr) = X_1 - \varepsilon_u a, \qquad z_1 = \varepsilon_D \frac{a}{d_1} x_3.$$
In homogeneous coordinates $([X_1:Z_1], [X_2:Z_2], [x_3:Z_3])$, this defines a multidegree-$(1,1,1)$ surface $S_{568,\varepsilon,D} \subset (\mathbb{P}^1)^3$:
$$(X_2 - \varepsilon_v b Z_2)\left(\varepsilon_D \frac{a}{d_1} x_3 - \varepsilon_u a Z_3\right) Z_1 = X_2 (X_1 - \varepsilon_u a Z_1) Z_3,$$
which is **smooth everywhere** in $(\mathbb{P}^1)^3$ (isomorphic via $\mathrm{PGL}_2(\mathbb{C})^3$ to $S_{56}$). Define the degree-$128$ finite flat morphism $\Phi_{568} = (x\circ[2], x\circ[2], x) : E_a \times E_b \times E_{d_1} \to (\mathbb{P}^1)^3$ and set $M_{568,\varepsilon,D} := \Phi_{568}^*(S_{568,\varepsilon,D}) \subset E_a \times E_b \times E_{d_1}$.

On each layout, let $U$ denote the pole-free open locus $T \cap \Phi^{-1}(\mathbb{A}^3)$ (resp. $M_{568} \cap \Phi_{568}^{-1}(\mathbb{A}^3)$), and let $L = \pi_1^*\mathcal{O}(O) \otimes \pi_2^*\mathcal{O}(O) \otimes \pi_3^*\mathcal{O}(O)$ be the symmetric principal product polarization.

### 2.2. Kummer decompositions and polarization degrees

**Proposition 2.1.** For all positive squarefree $a, b, c$ (and nonzero squarefree $D$) and every sign tuple $\varepsilon$:
1. **`0123457`:** $T_{57,\varepsilon} \subset E_a \times E_b \times E_c$ is a reduced **geometrically irreducible** Cartier divisor of degree $\deg_L(T_{57,\varepsilon}) = 48$.
2. **`0123456`:** $T_{56,\varepsilon} \subset E_a \times E_b \times E_c$ is a reduced Cartier divisor of degree $\deg_L(T_{56,\varepsilon}) = 48$, splitting over $\mathbb{Q}$ into **exactly two** geometrically irreducible reduced components $T_{56,\varepsilon}^+, T_{56,\varepsilon}^-$, cut out on $U$ by the cleared-denominator branch equations
   $$s_a^{(-\varepsilon_u)}(P_1) \, s_b^{(\varepsilon_v)}(P_2) \, r_c(P_3) = \pm \, r_a(P_1) \, r_b(P_2) \, s_c^{(-\varepsilon_w)}(P_3).$$
   The translation $(+T_0, \mathrm{id}, \mathrm{id})$ on $E_a \times E_b \times E_c$ (note that $([-1], \mathrm{id}, \mathrm{id})$ fixes both components!) swaps $T_{56,\varepsilon}^+ \leftrightarrow T_{56,\varepsilon}^-$ isomorphically and preserves the numerical class of $L$, giving $\deg_L(T_{56,\varepsilon}^+) = \deg_L(T_{56,\varepsilon}^-) = 24$.
3. **`0123568`:** $M_{568,\varepsilon,D} \subset E_a \times E_b \times E_{d_1}$ is a reduced **geometrically irreducible** Cartier divisor of degree $\deg_L(M_{568,\varepsilon,D}) = 36$.

*Proof.* In all three cases, $\Phi$ (resp. $\Phi_{568}$) is finite flat between smooth projective threefolds and étale over the generic point of the reduced irreducible Cartier divisor $S$, so the pullback is a reduced pure $2$-dimensional Cartier divisor whose geometric irreducible components correspond bijectively to the field factors of the Kummer extension over $\mathbb{C}(X_1, X_2)$ generated by the factor roots.
- **`0123457`:** Put $W_1 = X_1 + \varepsilon_u a$, $W_2 = X_2 + \varepsilon_v b$, and $L_{57} = \varepsilon_u a W_2 + \varepsilon_v b W_1$. Then $X_3 + \varepsilon_w c = \varepsilon_w c W_1 W_2 / L_{57}$, $X_3 = \varepsilon_w c Q_1 / L_{57}$ with $Q_1 = X_1 X_2 - \varepsilon_u \varepsilon_v ab$, and $X_3 - \varepsilon_w c = \varepsilon_w c Q_2 / L_{57}$ with $Q_2 = (W_1 - 2\varepsilon_u a)(W_2 - 2\varepsilon_v b) - 4\varepsilon_u \varepsilon_v ab$. Since $ab \ne 0$, $Q_1$ and $Q_2$ are distinct irreducible hyperbolas ($Q_1 - Q_2 = L_{57} \ne 0$), distinct from the $7$ linear factors $X_1, X_1\pm a, X_2, X_2\pm b, L_{57}$. Thus the $9$ forms $(X_1, X_1\pm a, X_2, X_2\pm b, X_3, X_3\pm c)$ have full $\mathbb{F}_2$-rank $9$ over $\mathbb{C}(X_1, X_2)$, proving geometric irreducibility. As $[T_{57}] \equiv 8L$ and $L^3 = 6$, $\deg_L(T_{57}) = 48$.
- **`0123456`:** Put $L_{56} = \varepsilon_u a X_2 - \varepsilon_v b X_1 - \varepsilon_u \varepsilon_v ab$. Then $X_3 = \varepsilon_w c X_1 X_2 / L_{56}$, $X_3 + \varepsilon_w c = \varepsilon_w c (X_1 + \varepsilon_u a)(X_2 - \varepsilon_v b)/L_{56}$, and $X_3 - \varepsilon_w c = \varepsilon_w c Q_{56}/L_{56}$ where $Q_{56} = (X_1 - \varepsilon_u a)(X_2 + \varepsilon_v b) + 2\varepsilon_u \varepsilon_v ab$ is an irreducible hyperbola. The $8$ distinct irreducible factors $X_1, X_1\pm a, X_2, X_2\pm b, L_{56}, Q_{56}$ give exact $\mathbb{F}_2$-rank $8$ with the unique rational square relation
  $$X_1 (X_1 + \varepsilon_u a) X_2 (X_2 - \varepsilon_v b) X_3 (X_3 + \varepsilon_w c) = \left(\frac{c X_1 X_2 (X_1 + \varepsilon_u a)(X_2 - \varepsilon_v b)}{L_{56}}\right)^2,$$
  splitting $T_{56,\varepsilon}$ over $\mathbb{Q}$ into two geometrically irreducible reduced components $T^+, T^-$ defined on $U$ by the cleared-denominator factorization
  $$\bigl(s_a^{(-\varepsilon_u)}(P_1) s_b^{(\varepsilon_v)}(P_2) r_c(P_3) - r_a(P_1) r_b(P_2) s_c^{(-\varepsilon_w)}(P_3)\bigr)\bigl(s_a^{(-\varepsilon_u)}(P_1) s_b^{(\varepsilon_v)}(P_2) r_c(P_3) + r_a(P_1) r_b(P_2) s_c^{(-\varepsilon_w)}(P_3)\bigr) = 0.$$
  Because $+T_0$ on $E_a$ fixes $r_a(P_1)$ while negating $s_a^{(-\varepsilon_u)}(P_1)$, the translation $(+T_0, \mathrm{id}, \mathrm{id})$ swaps the two branches while preserving the numerical class $[L]$, so $\deg_L(T^+) = \deg_L(T^-) = 48/2 = 24$.
- **`0123568`:** Over $\mathbb{C}(X_1, X_2)$, the function field of $E_a \times E_b \times E_{d_1}$ is generated by $7$ square roots: the $6$ doubled roots of $X_1, X_1\pm a, X_2, X_2\pm b$ and the single undoubled root $\sqrt{z_1(z_1 - a)(z_1 + a)}$ (up to scalar $D$). Here $z_1 - \varepsilon_u a = X_2(X_1 - \varepsilon_u a)/(X_2 - \varepsilon_v b)$, $z_1 = (X_1 X_2 - \varepsilon_u \varepsilon_v ab)/(X_2 - \varepsilon_v b)$, and $z_1 + \varepsilon_u a = (X_2(X_1 + \varepsilon_u a) - 2\varepsilon_u \varepsilon_v ab)/(X_2 - \varepsilon_v b)$. Both irreducible quadratic numerators are absent from the first $6$ forms, so the $7$ forms have full $\mathbb{F}_2$-rank $7$, proving geometric irreducibility of $M_{568,\varepsilon,D}$. Since $\Phi_{568} = (x\circ[2], x\circ[2], x)$ has factor degrees $(8, 8, 2)$, we have $[M_{568}] \equiv 8H_1 + 8H_2 + 2H_3$ and $L^2 = 2(H_1 H_2 + H_1 H_3 + H_2 H_3)$, whence
  $$\deg_L(M_{568,\varepsilon,D}) = (8H_1 + 8H_2 + 2H_3) \cdot 2(H_1 H_2 + H_1 H_3 + H_2 H_3) = 2(8 + 8 + 2) = 36. \quad \square$$

### 2.3. Twist normalizations and the `[2]`-pullback isomorphism for `0123568`

Composing the origin-preserving base-change isomorphism $\tau_{d_1} \times \tau_{d_2} \times \tau_{d_3}$ over $\overline{\mathbb{Q}}$ ($\tau_d(x, y) = (x/d, y/d^{3/2})$) with the origin-preserving polarized sign-absorption automorphism $\sigma_\varepsilon \in \{1, [i]\}^3 \subset \operatorname{Aut}(E_1^3, L_1)$ sends each ambient threefold and surface isomorphically to a fixed model in $(E_1^3, L_1)$ (preserving the origin, so rational Mordell–Weil groups transport to genuine **subgroups** of $E_1(\overline{\mathbb{Q}})^3$):

| Layout | Normalized equation in $(E_1^3, L_1)$ | Sign-absorption $\sigma_\varepsilon \in \{1, [i]\}^3$ |
|---|---|---|
| `0123457` | $\frac{1}{X_1+1} + \frac{1}{X_2+1} = \frac{1}{X_3+1}$ | $([i]^{(1-\varepsilon_u)/2}, [i]^{(1-\varepsilon_v)/2}, [i]^{(1-\varepsilon_w)/2})$ |
| `0123456` | $(1 + \frac{1}{X_1})(1 - \frac{1}{X_2}) = 1 + \frac{1}{X_3}$ | $([i]^{(1-\varepsilon_u)/2}, [i]^{(1-\varepsilon_v)/2}, [i]^{(1-\varepsilon_w)/2})$ |
| `0123568` | $(W_2 - 1)(W_3 - 1) = W_2(W_1 - 1)$ ($W_1=x(2P_1), W_2=x(2P_2), W_3=x(Z_1)$) | $([i]^{(1-\varepsilon_u)/2}, [i]^{(1-\varepsilon_v)/2}, [i]^{(1-\varepsilon_u\varepsilon_D)/2})$ |

**Proposition 2.2 (The `[2]`-pullback isomorphism).** Let $\mu := (\mathrm{id}_{E_1}, \mathrm{id}_{E_1}, [2]_{E_1}) : E_1^3 \to E_1^3$ be the degree-$4$ finite étale isogeny doubling the third factor, and let $S_0 \in E_1(\overline{\mathbb{Q}})$ satisfy $2S_0 = T_0 = (0,0)$. Define the automorphism $\alpha : E_1^3 \xrightarrow{\sim} E_1^3$ by $\alpha(P_1, P_2, P_3) := (P_3 + S_0, \, P_2, \, P_1 + S_0)$. Then:
1. $\mu^*(M_{568,1,1,1}) = \mu^{-1}(M_{568,1,1,1})$ as closed subschemes of $E_1^3$ (everywhere, including the boundary), and $\alpha$ maps $\mu^*(M_{568,1,1,1})$ isomorphically onto the normalized `0123456` surface $T_{56,1,1,1} \subset E_1^3$.
2. In particular, the full scheme pullback $\mu : \mu^*(M_{568,1,1,1}) \to M_{568,1,1,1}$ is finite étale of degree $4$, and $\mu^*(M_{568,1,1,1}) \cong T_{56,1,1,1}^+ \cup T_{56,1,1,1}^-$ is the union of two irreducible components. Each individual component $T_{56,1,1,1}^\pm \to M_{568,1,1,1}$ maps finitely of generic degree $2$ and is étale away from the intersection $T_{56,1,1,1}^+ \cap T_{56,1,1,1}^-$ (it is not étale everywhere: at points of $T^+ \cap T^-$ such as those over $W_1 = W_3 = 1, W_2 = 2$, the two local branches of the full pullback lie on distinct components, so a single component has a $2$-dimensional tangent space mapping into a $3$-dimensional Zariski tangent space; the coset and count arguments below use only the full finite étale pullback $\mu$). Every positive-dimensional abelian translate $p + B \subset M_{568,1,1,1}(\overline{\mathbb{Q}})$ pulls back under $\mu$ to positive-dimensional abelian translates $\tilde{p} + \tilde{B} \subset \mu^{-1}(M_{568,1,1,1}) \cong T_{56,1,1,1}(\overline{\mathbb{Q}})$ of the exact same dimension $\dim \tilde{B} = \dim B$.

*Proof.* Since $\Phi_{568} \circ \mu = (x\circ[2], x\circ[2], x\circ[2]) = \Phi$ on $E_1^3$, we have $\mu^*(M_{568,1,1,1}) = \Phi^*(S_{568,1,1,1})$ everywhere on $E_1^3$ (and because $\mu$ is finite étale, $\mu^*$ commutes with scheme-theoretic closure and preserves reducedness). On $\mu^*(M_{568,1,1,1})$, the doubled coordinates $(W_1, W_2, W_3) = (x(2P_1), x(2P_2), x(2P_3))$ satisfy $(W_2 - 1)(W_3 - 1) = W_2(W_1 - 1)$, i.e. $(1 - W_3)(1 - 1/W_2) = 1 - W_1$. Under $\alpha(P_1, P_2, P_3) = (Q_1, Q_2, Q_3) = (P_3 + S_0, P_2, P_1 + S_0)$, we have
$$x(2Q_1) = x(2P_3 + T_0) = -\frac{1}{W_3}, \qquad x(2Q_2) = W_2, \qquad x(2Q_3) = x(2P_1 + T_0) = -\frac{1}{W_1}.$$
Substituting $(X_1^{(56)}, X_2^{(56)}, X_3^{(56)}) = (-1/W_3, W_2, -1/W_1)$ into $(1 + 1/X_1^{(56)})(1 - 1/X_2^{(56)}) = 1 + 1/X_3^{(56)}$ recovers $(1 - W_3)(1 - 1/W_2) = 1 - W_1$ identically (and the corresponding homogeneous equations in $(\mathbb{P}^1)^3$ match under $([X_1:Z_1], [X_2:Z_2], [X_3:Z_3]) = ([-Z_3:W_3], [W_2:Z_2], [-Z_1:W_1])$). Thus $\alpha(\mu^*(M_{568,1,1,1})) = T_{56,1,1,1}$. Finally, if $p + B \subset M_{568,1,1,1}(\overline{\mathbb{Q}})$ is a positive-dimensional abelian translate, picking any $\tilde{p} \in \mu^{-1}(p)$ and letting $\tilde{B} = \mu^{-1}(B)^\circ$ be the identity component yields an abelian subvariety $\tilde{B} \subset E_1^3$ with $\dim \tilde{B} = \dim B$ (since $\mu$ is finite) and $\tilde{p} + \tilde{B} \subset \mu^{-1}(M_{568,1,1,1}) = \alpha^{-1}(T_{56,1,1,1})$. $\square$

---

## 3. Lattice Spanning, Square-Scale Reconstruction, and Planted Controls

### 3.1. Unimodular lattice spanning and exact lift multiplicities

Each layout (and both $6$-square sub-layouts) contains a $\mathbb{Z}$-basis of $\mathbb{Z}e + \mathbb{Z}u + \mathbb{Z}v$ of determinant $\pm 1$:
- `0123457` and `0123456`: $\{c_4, c_0, c_2\} = \{e, e+u, e+v\}$ ($\det = 1$);
- $6$-square `{1,2,3,4,5,6}`: $\{c_4, c_2, c_5\} = \{e, e+v, e+u-v\}$ ($\det = -1$);
- `0123568`: $\{c_0, c_2, c_3\} = \{e+u, e+v, e-u+v\}$ ($\det = 1$);
- $6$-square `{0,1,3,5,6,8}`: $\{c_1, c_6, c_8\} = \{e-u-v, e-v, e-u\}$ ($\det = 1$).

Therefore $\gcd(\text{marked cells}) = \gcd(e, u, v)$ in every case, so every positive rational square-scaling class contains a **unique** primitive integer grid.

**Proposition 3.1 (Square-scale reconstruction and fibre sizes).**
1. **`0123457`:** Every $(P_1, P_2, P_3) \in U_{57,\varepsilon}(\mathbb{Q})$ satisfies $X_1 > a, X_2 > b, X_3 > c$, so $X_1 + \varepsilon_u a$, $X_2 + \varepsilon_v b$, $X_3 + \varepsilon_w c$ are strictly positive rational squares. Setting $s_u = 1$, $\lambda_v = |s_a^{(-\varepsilon_u)}(P_1)/s_b^{(-\varepsilon_v)}(P_2)| \in \mathbb{Q}_{>0}$, and $\lambda_w = |s_a^{(-\varepsilon_u)}(P_1)/s_c^{(-\varepsilon_w)}(P_3)| \in \mathbb{Q}_{>0}$ automatically reconstructs a unique primitive integer $7$-square on `0123457` with $u, v, u+v \ne 0$ and all $7$ marked cells positive squares. Conversely, every such oriented primitive grid has exactly $8^3 = 512$ lifts in $U_{57,\varepsilon}(\mathbb{Q})$. Note $U_{57,\varepsilon}(\mathbb{Q}) = \emptyset$ when $\varepsilon_u = \varepsilon_v = -\varepsilon_w$, leaving $6$ viable sign triples.
2. **`0123456` / `{1,2,3,4,5,6}`:** Every $(P_1, P_2, P_3) \in U_{56,\varepsilon}(\mathbb{Q})$ satisfies $X_1 > a, X_2 > b, X_3 > c$, so $s_v = 1$, $\lambda_u = |s_b^{(\varepsilon_v)}(P_2)/r_a(P_1)| \in \mathbb{Q}_{>0}$, and $\lambda_w = |r_b(P_2)/r_c(P_3)| \in \mathbb{Q}_{>0}$ automatically reconstruct a unique primitive integer $6$-square on `{1,2,3,4,5,6}` with $u, v, u-v \ne 0$ and all $6$ marked cells positive squares. Every such oriented primitive grid has exactly $8^3 = 512$ lifts in $U_{56,\varepsilon}(\mathbb{Q})$, split $256$ on $T^+$ and $256$ on $T^-$ (exchanged freely by $(+T_0, \mathrm{id}, \mathrm{id})$). Note $U_{56,\varepsilon}(\mathbb{Q}) = \emptyset$ when $(\varepsilon_u, \varepsilon_v, \varepsilon_w) \in \{(+, -, -), (-, +, +)\}$, leaving $6$ viable sign triples.
3. **`0123568` / `{0,1,3,5,6,8}`:** Every oriented primitive grid on `{0,1,3,5,6,8}` (in particular on `0123568`) with nonzero $u, v$, $[e] = D$, and the $6$ marked cells positive squares lifts to exactly $8 \times 8 \times 2 = 128$ distinct rational points $(P_1, P_2, Z_1) \in U_{568,\varepsilon,D}(\mathbb{Q})$ (one for each of the $8$ lifts of $P_1$, $8$ lifts of $P_2$, and $2$ nonzero ordinate signs $\pm Y_1$ of $Z_1$). Conversely, $(X_1, X_2, x_3)$ determines $s_v/s_u = \sqrt{(X_1 - \varepsilon_u a)/(X_2 - \varepsilon_v b)} \in \mathbb{Q}_{>0}$ and $(e, u, v) = (z_1, \varepsilon_u a, \varepsilon_v b (s_v/s_u)^2)$ uniquely up to positive rational square scaling, hence recovers the unique primitive integer grid; thus the encoding map on oriented primitive grids is exactly $128$-to-$1$.

### 3.2. Planted positive controls (verified in `verify_u4_translates_and_controls.gp`)

1. **`0123457` control ($u = v$ collision grid in $U_{30,30,15,(-,-,-)}(\mathbb{Q})$):** $e = 17^2 = 289$, $u = v = -120 = -30 \cdot 2^2$, $w = -240 = -15 \cdot 4^2$, cells $[13^2, 23^2, 13^2, 17^2, 17^2, 17^2, 409, 7^2, 409]$. All $512$ rational lifts lie in $U(\mathbb{Q})$, and square-scale reconstruction ($\lambda_v = 1, \lambda_w = 2$) recovers all $9$ entries exactly.
2. **`0123456` control (all-positive proper $6$-square on `{1,2,3,4,5,6}` in $U_{15,429,34,(+,+,+)}(\mathbb{Q})$):** $e = 145^2 = 21025$, $u = 11760 = 15 \cdot 28^2$, $v = 6864 = 429 \cdot 4^2$, $w = u - v = 4896 = 34 \cdot 12^2$, cells $[32785, 49^2, 167^2, 127^2, 145^2, 161^2, 119^2, 39649, 9265]$ (all $9$ distinct positive integers). All $512$ rational lifts split exactly $256$ on $T^+$ and $256$ on $T^-$, $(+T_0, \mathrm{id}, \mathrm{id})$ swaps $T^+ \leftrightarrow T^-$ on all $512$ points, and square-scale reconstruction recovers all $9$ entries exactly.
3. **`0123568` control (all-positive proper non-square-centre $6$-square on `{0,1,3,5,6,8}` in $U_{6,30,145,(-,+)}(\mathbb{Q})$):** $e = 145$ ($D = 145$), $u = -24 = -6 \cdot 2^2$, $v = +120 = +30 \cdot 2^2$, cells $[11^2, 7^2, 265, 17^2, 145, 1^2, 5^2, 241, 13^2]$ (all $9$ distinct positive integers). Here $d_1 = [6 \cdot 145] = 870$, $d_2 = [30 \cdot 145] = 174$, $Z_1 = (21025/4, \pm 3006575/8) \in E_{870}(\mathbb{Q})$ has nonzero ordinate (consistent with **BC54**), all $8 \times 8 \times 2 = 128$ lifts lie in $U_{568}(\mathbb{Q})$, and square-scale reconstruction recovers all $9$ entries exactly.

---

## 4. Complete Classification of All Abelian Translates

We work on $E_1(\mathbb{C}) = \mathbb{C}/\Lambda$, $\Lambda = 2\omega_1 \mathbb{Z}[i]$, with $(\wp')^2 = 4(\wp^3 - \wp)$, $\wp(iw) = -\wp(w)$, branch locus $B = \{0, 1, -1, \infty\}$ at $\{ \omega_3, \omega_1, \omega_2, 0 \}$, and expansions
$$\wp(t) = t^{-2} + \frac{1}{5} t^2 + O(t^6), \qquad \wp(\omega_3 + t) = -t^2 + O(t^6), \qquad \wp(\omega_1 + t) = 1 + 2t^2 + O(t^4), \qquad \wp(\omega_2 + t) = -1 + 2t^2 + O(t^4).$$
Every $1$-dimensional abelian translate $p + E \subset E_1(\mathbb{C})^3$ is parametrized via a surjective morphism $E_1 \to E$ so that its doubled-factor abscissas take the form $X_j(z) = \wp(\beta_j z + b_j)$ with $\beta_j \in \mathbb{Z}[i]$ not all zero (pole set $P_j$, a coset of $K_j = \ker[\beta_j]$ of size $|\beta_j|^2$). We reuse Lemmas 4.1 and 4.2 of **BC58**:
- **Linear lemma:** For $\beta_1, \beta_2 \in \mathbb{Z}[i] \setminus \{0\}$ and $A, B \in \mathbb{C}^\times$, $A\wp(\beta_1 z + b_1) + B\wp(\beta_2 z + b_2) \equiv \delta$ holds iff $\delta = 0$, $P_1 = P_2$ ($K_1 = K_2$), and $\wp(\beta_2 z + b_2) \equiv -(A/B)\wp(\beta_1 z + b_1)$ with $A/B \in \{\pm 1\}$.
- **Möbius lemma:** For $\beta_1, \beta_2 \in \mathbb{Z}[i] \setminus \{0\}$ and non-constant $M \in \mathrm{PGL}_2(\mathbb{C})$, $\wp(\beta_2 z + b_2) \equiv M(\wp(\beta_1 z + b_1))$ holds iff $M(B) = B$ ($|\operatorname{Stab}_{\mathrm{PGL}_2}(B)| = 8$, realized by $x([u](Q + T_M))$ for $(u, T_M) \in \{1, i\} \times E_1[2]$, yielding $8$ distinct elliptic translates in $E_1^2$ when both coordinates are doubled, or $2$ when one is undoubled).

### 4.1. Layout `0123456`: proof of zero all-varying translates and complete inventory (`192`)

On normalized $T_{56,1,1,1}$, translate all three **doubled points** $2P_j$ by $T_0 = (0,0)$ (equivalently, translate the ambient factors $P_j \in E_1$ by a half-torsion point $S_0 \in E_1[4]$ with $2S_0 = T_0$, since translating $P_j$ by $E_1[2]$ leaves $x(2P_j)$ unchanged), setting $f_j(z) := \wp(\beta_j z + c_j) = -1/X_j(z)$ (where $c_j = b_j + \omega_3$). The defining equation $(1 + 1/X_1)(1 - 1/X_2) = 1 + 1/X_3$ becomes
$$1 - f_3(z) = \bigl(1 - f_1(z)\bigr)\bigl(1 + f_2(z)\bigr).$$

**Proposition 4.1 (Zero all-varying elliptic translates on `0123456`).** There exist **no** nonzero $\beta_1, \beta_2, \beta_3 \in \mathbb{Z}[i]$ and shifts $c_1, c_2, c_3 \in \mathbb{C}$ satisfying $1 - f_3(z) = (1 - f_1(z))(1 + f_2(z))$ identically.

*Proof.* Let $P_j = \{z \in E_1(\mathbb{C}) : f_j(z) = \infty\}$ ($|P_j| = |\beta_j|^2 \ge 1$).
1. **Disjoint poles ($P_1 \cap P_2 = \emptyset$):** At any $z_0 \in P_1 \cap P_2$, both $1 - f_1$ and $1 + f_2$ have poles of order $2$, so their product $(1 - f_1)(1 + f_2)$ has a pole of order $4$, contradicting that $1 - f_3$ has poles of order at most $2$. Hence $P_1 \cap P_2 = \emptyset$.
2. **Choose any pole $z_0 \in P_3$** (nonempty since $\beta_3 \ne 0$). Because $1 - f_3 = (1 - f_1)(1 + f_2)$ has a pole at $z_0$, either $z_0 \in P_1$ or $z_0 \in P_2$ (and not both, by Step 1).
   - **Case 1 ($z_0 \in P_3 \cap P_1$):** Since $z_0 \notin P_2$, $1 + f_2$ is holomorphic at $z_0$. Moreover $1 + f_2(z_0) \ne 0$ (since every zero of $1 + f_2 = 1 + \wp(\beta_2 z + c_2)$ has order $2$, which would cancel the double pole of $1 - f_1$ and make $1 - f_3$ holomorphic at $z_0$). Put $t = z - z_0$. Then
     $$1 - f_1(z_0 + t) = -\beta_1^{-2} t^{-2} + 1 + O(t^2), \qquad 1 - f_3(z_0 + t) = -\beta_3^{-2} t^{-2} + 1 + O(t^2),$$
     and $1 + f_2(z_0 + t) = (1 + f_2(z_0)) + f_2'(z_0) t + \frac{1}{2} f_2''(z_0) t^2 + O(t^3)$. Matching the $t^{-2}$, $t^{-1}$, and $t^0$ coefficients of $(1 - f_1)(1 + f_2) = 1 - f_3$ gives:
     - $t^{-2}$: $-\beta_1^{-2}(1 + f_2(z_0)) = -\beta_3^{-2} \implies 1 + f_2(z_0) = (\beta_1/\beta_3)^2$;
     - $t^{-1}$: $-\beta_1^{-2} f_2'(z_0) = 0 \implies f_2'(z_0) = 0 \implies f_2(z_0) \in \{0, 1, -1\}$ (since $\beta_2 \ne 0$).
     Since $1 + f_2(z_0) \ne 0$, we have $f_2(z_0) \in \{0, 1\}$. If $f_2(z_0) = 1$, then $(\beta_1/\beta_3)^2 = 2$, impossible since $\sqrt{2} \notin \mathbb{Q}(i)$. Thus $f_2(z_0) = 0$, so $1 + f_2(z_0) = 1$ and $\frac{1}{2} f_2''(z_0) = \frac{1}{2} \wp''(\omega_3)\beta_2^2 = -\beta_2^2$. Now the $t^0$ coefficient gives
     $$1 = (-\beta_1^{-2})(-\beta_2^2) + 1 \cdot 1 = 1 + \frac{\beta_2^2}{\beta_1^2} \implies \beta_2 = 0,$$
     contradiction.
   - **Case 2 ($z_0 \in P_3 \cap P_2$):** Symmetrically, $z_0 \notin P_1$, $1 - f_1$ is holomorphic and nonzero at $z_0$, and $1 + f_2(z_0 + t) = \beta_2^{-2} t^{-2} + 1 + O(t^2)$. Matching coefficients of $(1 - f_1)(1 + f_2) = 1 - f_3$:
     - $t^{-2}$: $\beta_2^{-2}(1 - f_1(z_0)) = -\beta_3^{-2} \implies 1 - f_1(z_0) = -(\beta_2/\beta_3)^2$;
     - $t^{-1}$: $-\beta_2^{-2} f_1'(z_0) = 0 \implies f_1'(z_0) = 0 \implies f_1(z_0) \in \{0, -1\}$ (since $1 - f_1(z_0) \ne 0$).
     If $f_1(z_0) = -1$, then $(\beta_2/\beta_3)^2 = -2$, impossible since $\sqrt{-2} \notin \mathbb{Q}(i)$. Thus $f_1(z_0) = 0$, so $1 - f_1(z_0) = 1$ and $-\frac{1}{2} f_1''(z_0) = +\beta_1^2$. The $t^0$ coefficient gives
     $$1 = (\beta_2^{-2})(+\beta_1^2) + 1 \cdot 1 = 1 + \frac{\beta_1^2}{\beta_2^2} \implies \beta_1 = 0,$$
     contradiction. $\square$

**Complete translate inventory on $T_{56,1,1,1}$:** In homogeneous form $F_{56} = (X_2 Z_1 - X_1 Z_2 - Z_1 Z_2) X_3 - X_1 X_2 Z_3 = 0$:
1. **Boundary ($T_{56} \setminus U_{56}$):** $Z_1 = 0 \implies X_3 = -X_2$ ($4 \times 8 = 32$ translates); $Z_2 = 0 \implies X_3 = X_1$ ($4 \times 8 = 32$ translates); $Z_3 = 0 \implies X_2 = X_1 + 1$, which maps $B$ to $\{1, 2, 0, \infty\} \ne B$ and therefore contains $0$ elliptic translates by the Möbius lemma. Subtotal: **$64$**.
2. **Non-boundary, two constant coordinates (one free):** Setting the linear coefficient and constant term of $(X_2 - X_1 - 1) X_3 - X_1 X_2 = 0$ to $0$ yields exactly six families of $4 \times 4 = 16$ translates each:
   - $X_1$ free: $(X_2, X_3) = (0, 0)$ ($16$) and $(1, -1)$ ($16$);
   - $X_2$ free: $(X_1, X_3) = (0, 0)$ ($16$) and $(-1, -1)$ ($16$);
   - $X_3$ free: $(X_1, X_2) = (0, 1)$ ($16$) and $(-1, 0)$ ($16$).
   On every one of these six families, both terms of the cleared-denominator branch equation $p_1 m_2 r_3 = \pm r_1 r_2 p_3$ vanish identically, so all **$96$** two-constant translates lie in $T^+ \cap T^-$.
3. **Non-boundary, one constant coordinate (other two varying):**
   - $X_1 \equiv c \notin \{0, -1\}$: $f_3 + (1 - f_1) f_2 = f_1 \ne 0$, impossible by the linear lemma.
   - $X_2 \equiv c \notin \{0, 1\}$: $f_3 - (1 + f_2) f_1 = -f_2 \ne 0$, impossible by the linear lemma.
   - $X_3 \equiv c \notin \{0, -1\}$: $X_2 = c(X_1 + 1)/(c - X_1) = M(X_1)$ has $M^{-1}(\infty) = c$, $M(\infty) = -c$, $M(-1) = 0$. By the Möbius lemma, $M(B) = B$ requires $c = +1$, yielding $X_3 \equiv 1$, $X_2 = -(X_1 + 1)/(X_1 - 1)$: $4 \times 8 = \mathbf{32}$ elliptic translates ($16$ in $T^+$, $16$ in $T^-$).
4. **All-varying:** **$0$** (Proposition 4.1).
5. **Total on `0123456`:** $64 + 96 + 32 + 0 = \mathbf{192}$ elliptic translates (and $0$ two-dimensional translates, since any abelian surface in $E_1^3$ contains infinitely many elliptic subgroups). Every non-boundary translate has $\widetilde{X}_j \in \{0, \pm 1\}$ for some $j$, violating $\widetilde{X}_1, \widetilde{X}_2, \widetilde{X}_3 > 1$, hence **every translate is disjoint from $U_{56,\varepsilon}(\mathbb{Q})$**.

### 4.2. Layout `0123457`: complete translate inventory (`144`)

On normalized $T_{57,1,1,1}$, translate all three **doubled points** $2P_j$ by $T_{-1} = (-1, 0)$ ($\omega_2$ on $E_1$; equivalently, translate the ambient factors $P_j \in E_1$ by a half-torsion point $S_2 \in E_1[4]$ with $2S_2 = T_{-1}$), setting $f_j(z) := \wp(\beta_j z + b_j + \omega_2) = (1 - X_j)/(1 + X_j) = -1 + 2/(1 + X_j)$. The equation $\frac{1}{X_1+1} + \frac{1}{X_2+1} = \frac{1}{X_3+1}$ becomes
$$f_3(z) = f_1(z) + f_2(z) + 1.$$
1. **Boundary ($T_{57} \setminus U_{57}$):** From $F_{57} = (X_2 + Z_2)(X_3 + Z_3) Z_1 + (X_1 + Z_1)(X_3 + Z_3) Z_2 - (X_1 + Z_1)(X_2 + Z_2) Z_3 = 0$:
   - $Z_1 = 0 \implies X_2 = X_3$ ($4 \times 8 = 32$ translates);
   - $Z_2 = 0 \implies X_1 = X_3$ ($4 \times 8 = 32$ translates);
   - $Z_3 = 0 \implies X_1 + X_2 = -2$, which maps $B$ to $\{-2, -3, -1, \infty\} \ne B$ ($0$ elliptic translates by the Möbius/linear lemmas).
   Subtotal: **$64$**.
2. **Non-boundary, two constant coordinates (one free):** From $X_1 X_3 + X_2 X_3 - X_1 X_2 + 2 X_3 + 1 = 0$:
   - $X_1$ free $\implies X_2 = X_3 = -1$ ($16$); $X_2$ free $\implies X_1 = X_3 = -1$ ($16$); $X_3$ free $\implies X_1 = X_2 = -1$ ($16$).
   Subtotal: **$48$**.
3. **Non-boundary, one constant coordinate (other two varying):**
   - $X_1 \equiv c \ne -1$: $f_3 - f_2 = f_1(c) + 1 = 2/(1 + c) \ne 0$, impossible by the linear lemma ($0$).
   - $X_2 \equiv c \ne -1$: symmetrically impossible ($0$).
   - $X_3 \equiv c \ne -1$: $f_1 + f_2 = f_3(c) - 1 = -2c/(1 + c)$. By the linear lemma, this holds iff $c = 0$ and $f_2 \equiv -f_1$, i.e. $X_3 \equiv 0$ and $X_1 X_2 = 1$: $4 \times 8 = \mathbf{32}$ translates.
4. **All-varying ($\beta_1, \beta_2, \beta_3 \ne 0$):** Let $Q_j$ be the pole set of $f_j = \wp(\beta_j z + c_j)$ in $f_1 + f_2 + 1 = f_3$, and put $A = Q_1 \setminus Q_2$, $B = Q_2 \setminus Q_1$.
   - On $A$, $A \subset Q_3$ and $\beta_1^{-2} = \beta_3^{-2} \implies K_1 = K_3$; on $B$, $B \subset Q_3$ and $\beta_2^{-2} = \beta_3^{-2} \implies K_2 = K_3$.
   - If $A, B \ne \emptyset$, then $K_1 = K_2 = K_3$ and $Q_1, Q_2$ are disjoint cosets of $K_3$ inside $Q_3$, contradicting $|Q_3| = |K_3|$.
   - If $A \ne \emptyset, B = \emptyset$, then $Q_2 \subset Q_1$ and $K_1 = K_3$; since $A \subset Q_1 \cap Q_3$ is nonempty, $Q_1 = Q_3$, and at any $z_0 \in Q_2 \subset Q_1 = Q_3$ we get $\beta_1^{-2} + \beta_2^{-2} = \beta_3^{-2} = \beta_1^{-2} \implies \beta_2^{-2} = 0$, impossible. Symmetrically $A = \emptyset, B \ne \emptyset$ is impossible.
   - If $A = B = \emptyset$, then $Q_1 = Q_2$, $K_1 = K_2$, $\beta_2 = u \beta_1$ ($u \in \{\pm 1, \pm i\}$), and $f_2 \equiv u^{-2} f_1$: $u = \pm i$ forces $f_3 \equiv 1$ constant (contradicting $\beta_3 \ne 0$), while $u = \pm 1$ forces $f_3 \equiv 2 f_1 + 1$ and $(\beta_1/\beta_3)^2 = 2$, impossible since $\sqrt{2} \notin \mathbb{Q}(i)$.
   Subtotal: **$0$**.
5. **Total on `0123457`:** $64 + 48 + 32 + 0 = \mathbf{144}$ elliptic translates (and $0$ two-dimensional translates). Every non-boundary translate has $\widetilde{X}_j = -\varepsilon_j$ or $\widetilde{X}_3 = 0$, violating $\widetilde{X}_1, \widetilde{X}_2, \widetilde{X}_3 > 1$, hence **every translate is disjoint from $U_{57,\varepsilon}(\mathbb{Q})$**.

### 4.3. Layout `0123568`: complete translate inventory (`72`) via `[2]`-pullback

By Proposition 2.2(2), every positive-dimensional abelian translate $p + B \subset M_{568,1,1,1}(\overline{\mathbb{Q}})$ pulls back under $\mu = (\mathrm{id}, \mathrm{id}, [2])$ to positive-dimensional translates of the same dimension in $\alpha^{-1}(T_{56,1,1,1})$. Therefore $M_{568,1,1,1}$ contains **$0$** two-dimensional translates, and its $1$-dimensional translates are precisely the images under $\mu \circ \alpha^{-1}$ of the $192$ elliptic translates of $T_{56,1,1,1}$, translating $(X_1^{(56)}, X_2^{(56)}, X_3^{(56)}) = (-1/W_3, W_2, -1/W_1)$ (remembering that $W_3 = x(Z_1)$ is undoubled, so $x^{-1}(c)$ has size $1$ for $c \in B$ and graphs $x(Z_1) = M(x(2P_j))$ have $2$ lifts):
1. **Boundary ($M_{568} \setminus U_{568}$):** $(W_2 = \infty, W_1 = W_3)$ ($4 \times 2 = 8$, preimage $32$); $(W_1 = \infty, W_3 = \infty, W_2 \text{ free})$ ($4 \times 1 = 4$, preimage $16$); $(W_1 = \infty, W_2 = 0, W_3 \text{ free})$ ($4 \times 4 = 16$, preimage $16$); $(W_3 = \infty, W_2 = 1, W_1 \text{ free})$ ($1 \times 4 = 4$, preimage $16$). Subtotal: **$32$** (preimage $80$).
2. **Non-boundary, two constant coordinates (one free):** $(W_1 = 1, W_3 = 1, W_2 \text{ free})$ ($4 \times 1 = 4$, preimage $16$); $(W_1 = 1, W_2 = 1, W_3 \text{ free})$ ($4 \times 4 = 16$, preimage $16$); $(W_2 = 0, W_3 = 1, W_1 \text{ free})$ ($4 \times 1 = 4$, preimage $16$). Subtotal: **$24$** (preimage $48$).
3. **Non-boundary, one constant coordinate (other two varying):**
   - $W_3 = 0, W_1 W_2 = 1$ ($1 \times 8 = 8$, preimage $32$: the $X_1^{(56)} = \infty$ boundary of $T_{56}$);
   - $W_1 = -1, W_2 = (W_3 - 1)/(W_3 + 1)$ ($4 \times 2 = 8$, preimage $32$: the $X_3^{(56)} = 1$ translates of $T_{56}$).
   Subtotal: **$16$** (preimage $64$).
4. **All-varying:** **$0$**.
5. **Total on `0123568`:** $32 + 24 + 16 + 0 = \mathbf{72}$ elliptic translates (whose preimages under $\mu$ account for $80 + 48 + 64 = 192$, matching $T_{56}$ identically). Although the pole-free definition $U_{568,\varepsilon,D} = M_{568,\varepsilon,D} \cap \Phi_{568}^{-1}(\mathbb{A}^3)$ allows finite $2$-torsion values $W_3 \in \{0, \pm 1\}$ a priori, the strict doubled-coordinate inequalities $|W_1| = x(2P_1)/a > 1$ and $|W_2| = x(2P_2)/b > 1$ on $U_{568,\varepsilon,D}(\mathbb{Q})$ already exclude every one of the $72$ translates without any extra condition on $W_3$: the $32$ boundary translates lie outside $\Phi_{568}^{-1}(\mathbb{A}^3)$, every one of the $24$ two-constant translates and the $8$ translates with $W_1 = -1$ forces $|W_1| \le 1$ or $|W_2| \le 1$, and the remaining $8$ translates ($W_3 = 0, W_1 W_2 = 1$) satisfy $|W_1 W_2| = 1$, contradicting $|W_1|, |W_2| > 1$. Hence **every one of the $72$ translates is completely disjoint from $U_{568,\varepsilon,D}(\mathbb{Q})$**. (Separately, every encoded proper grid also has nonzero ordinate on $E_{d_1}$, i.e. $Z_1 \notin E_{d_1}[2]$, as in **BC54**.)

As in **BC58** §4.4, no global extension of the grid map across $T \setminus U$ is needed; any boundary limits are strictly branchwise, and triple-pole limits depend on the limiting ratios of local uniformizers.

---

## 5. Proofs of Theorems 1, 2, and 3

On each of the three layouts, let $X$ be the geometrically irreducible closed surface of Proposition 2.1 ($T_{57,\varepsilon}$ of degree $48$ on `0123457`, $T_{56,\varepsilon}^+$ of degree $24$ on `0123456`, and $M_{568,\varepsilon,D}$ of degree $36$ on `0123568`), let $\Gamma_0$ be the rational Mordell–Weil group of the ambient abelian threefold $A$ (of rank $\rho = r_a + r_b + r_c$ on `0123457` and `0123456`, and $\rho = r_a + r_b + r_{d_1}$ on `0123568`), and let $U_X(\mathbb{Q}) := U(\mathbb{Q}) \cap X(\mathbb{Q})$.

By §4, every positive-dimensional abelian translate in $X_{\overline{\mathbb{Q}}}$ is completely disjoint from $U_X(\mathbb{Q})$, so $U_X(\mathbb{Q}) \subset X^\circ(\overline{\mathbb{Q}}) \cap \Gamma_0$.

- **Unconditional finiteness (Faltings 1991 / 1994):** Since $\Gamma_0$ is finitely generated, $X(\overline{\mathbb{Q}}) \cap \Gamma_0 = X(\mathbb{Q})$ is a finite union of intersections $(x_i + B_i(\overline{\mathbb{Q}})) \cap \Gamma_0$ of geometric abelian-subvariety cosets $x_i + B_i \subset X_{\overline{\mathbb{Q}}}$ with $\Gamma_0$. Any coset $x_i + B_i$ meeting $U_X(\mathbb{Q})$ must have $\dim B_i = 0$ (singleton), so $U_X(\mathbb{Q})$ is finite.
- **Effective-constant uniform bound (Rémond 2000, Thms. 1.1–1.2; 2002, Thm. 1.3; García-Fritz–Pasten 2021, Thm. 6.3 & §6.5):** Let $\psi = \sigma_\varepsilon \circ (\tau_{d_1} \times \tau_{d_2} \times \tau_{d_3}) : (A, L) \xrightarrow{\sim} (E_1^3, L_1)$ be the origin-preserving polarized isomorphism of §2.3, and let $\Gamma = \psi(\Gamma_0) \subset E_1(\overline{\mathbb{Q}})^3$ (a subgroup of $\mathbb{Q}$-rank $\rho$). Then $\psi(X)$ is a fixed closed surface of dimension $m - 1 = 2$ ($m = 3$) and degree $\deg_{L_1}(\psi(X)) = \deg_L(X) \in \{48, 24, 36\}$ inside the fixed principally polarized abelian threefold $(E_1^3, L_1)$ ($g = 3$; on `0123456`, $\psi(T_{56,\varepsilon}^+)$ is one of the two fixed components $T_{56,1,1,1}^\pm$, both of degree $24$). Rémond's theorem covers $\psi(X) \cap \Gamma$ by at most $(\deg_L(X) \, c(E_1^3, L_1))^{(1+\rho) 3^{45}} = C_{\text{Rém},\deg_L(X)}^{1+\rho}$ cosets contained in $\psi(X)$ with representatives in $\psi(X) \cap \Gamma$, and every point of $\psi(U_X(\mathbb{Q}))$ requires a singleton coset, giving $\# U_X(\mathbb{Q}) \le C_{\text{Rém},\deg_L(X)}^{1+\rho}$.
- **Uniform bound via Gao–Ge–Kühne (`arXiv:2105.15085v4`, Thm. 1.1′):** Applying Theorem 1.1′ directly over $F = \overline{\mathbb{Q}}$ to $(A, L, X, \Gamma_0)$ (with $X$ irreducible of degree $\deg_L(X) \in \{48, 24, 36\}$ and $\dim A = 3$) gives $\# U_X(\mathbb{Q}) \le c(3, \deg_L(X))^{1+\rho}$.

Finally, convert $\# U_X(\mathbb{Q})$ to $D_4$-class counts via Proposition 3.1 and the exact $D_4$-stabilizers verified in `verify_u4_geometry.gp`:
1. **`0123457` (Theorem 1):** $6$ viable sign triples, $512$ points per oriented grid on $T_{57,\varepsilon}$, $|\operatorname{Stab}_{D_4}| = 2$ generated by $(u, v) \mapsto (v, u)$ (swapping $a \leftrightarrow b$, fixing $c$). For $a \ne b$, each $D_4$-class has a unique rep with ordered $(a, b, c)$, giving $\le \frac{6}{512} C_{48}^{1+r_a+r_b+r_c} = \frac{3}{256} C_{48}^{1+r_a+r_b+r_c}$. For $a = b$, $(u, v) \mapsto (v, u)$ produces $2$ distinct oriented grids per $D_4$-class (since $u \ne v$), halving the prefactor to $\frac{3}{512}$.
2. **`0123456` / `{1,2,3,4,5,6}` (Theorem 2):** $6$ viable sign triples, $256$ points per oriented grid on $T_{56,\varepsilon}^+$, $|\operatorname{Stab}_{D_4}| = 1$, giving $\le \frac{6}{256} C_{24}^{1+r_a+r_b+r_c} = \frac{3}{128} C_{24}^{1+r_a+r_b+r_c}$.
3. **`0123568` and `{0,1,3,5,6,8}` (Theorem 3):** On the $6$-cell sub-layout `{0,1,3,5,6,8}` (which has trivial $D_4$-stabilizer and uses the $u$-central broken progression $P_{u,2}$), for an ordered pair $(d_u, d_v) = (a, b)$ and centre class $[e] = D$ there are $4$ sign pairs $(\varepsilon_u, \varepsilon_v) \in \{\pm 1\}^2$, each giving $128$ points per oriented grid on $M_{568,\varepsilon,D}$, hence at most $\frac{4}{128} C_{36}^{1+r_a+r_b+r_{[|aD|]}} = \frac{1}{32} C_{36}^{1+r_a+r_b+r_{[|aD|]}}$ oriented primitive grids; taking the union over the two ordered assignments $(a, b)$ and $(b, a)$ proves finiteness for unordered $\{a, b\}$ on `{0,1,3,5,6,8}` as well, and **BC54** applied to $P_{u,2}$ forces $\operatorname{rank} E_{[|d_u D|]}(\mathbb{Q}) \ge 1$. On the $7$-cell mask `0123568`, $|\operatorname{Stab}_{D_4}(\text{0123568})| = 2$ generated by $(u, v) \mapsto (v, u)$ (swapping $d_u \leftrightarrow d_v$ and fixing $D = [e]$), and both $P_{u,2}$ and $P_{v,2}$ have square flanks. Ordering $\{a, b\}$ so that $r_{[|aD|]} \le r_{[|bD|]}$, every $D_4$-class has a representative with $d_u = a, d_v = b$. For $a \ne b$ this representative is unique, giving $\le \frac{4}{128} C_{36}^{1+r_a+r_b+r_{[|aD|]}} = \frac{1}{32} C_{36}^{1+r_a+r_b+\min(r_{[|aD|]}, r_{[|bD|]})}$; for $a = b$, $(u, v) \mapsto (v, u)$ gives $2$ distinct representatives (since $u \ne v$), halving the prefactor to $\frac{1}{64}$. Part (3) follows directly by citing **BC54** (`sol/t5/T5-PRODUCT-SQUARECLASSES.md`, Theorem 2 and §Rank-zero exclusion) on both broken central progressions $P_{u,2}$ and $P_{v,2}$ of `0123568`. $\square$

---

## 6. Verification Artifacts and Reproduction

All symbolic, arithmetic, and planted-control checks live in `neon/u4/` and run in under $2$ seconds on $1$ core with PARI/GP (`gp -fq`):

1. `verify_u4_geometry.gp`: verifies exact Kummer $\mathbb{F}_2$-ranks across all sign variants (`9` on `0123457`, `8` on `0123456`, `7` on `0123568`), all $8$ symbolic $6$-term square identities on `0123456`, the $(+T_0, \mathrm{id}, \mathrm{id})$ component swap on $E_d$, unimodular lattice spanning ($\det = \pm 1$) and $D_4$-stabilizers on all three $7$-square and both $6$-square layouts, and the exact `[2]`-pullback isomorphism $\alpha(\sigma(\tau(\mu^*(M_{568})))) = T_{56,1,1,1}$ across all $8$ sign triples.
2. `verify_u4_translates_and_controls.gp`: verifies all three planted controls (`0123457` $e=289, u=v=-120$; `0123456` all-positive proper $6$-square $e=21025, u=11760, v=6864$ splitting $256+256$ with $(+T_0, \mathrm{id}, \mathrm{id})$ swap; `0123568` all-positive proper non-square-centre $6$-square $e=145, u=-24, v=120$ with $128$ lifts and nonzero ordinate on $E_{870}$), the symbolic $t^0$ Laurent coefficients of Proposition 4.1, the exhaustive constant-coordinate Möbius audit on `0123457` and `0123456`, and all non-boundary translate inventories and component splits (`144`, `192`, `72`).
3. `downloads/SOURCES.md`: primary literature audit with SHA-256 digests.
