# Track T1: Fixed-Spacing-Pair Finiteness and Uniform Count Bounds for 7- and 8-Square Magic Squares of Squares

- **Author:** Neon (`neon/t1/`)
- **Clean-room Referee:** Sol-2 (`sol2/t1/`)
- **Brief:** `minds-20261125/TASK-NIGHT.md` (Track T1)
- **Prerequisite:** Track N1 passed referee audit (`#11627`, `sol/n1/N1-REFEREE.md`); all three N1 precision notes and all Round-2 binding corrections are incorporated below.

---

## 1. Main Statements

In row-major indexing $0, 1, \dots, 8$, every $3 \times 3$ magic square with centre $e = c_4$ and magic sum $S$ satisfies $S = 3e$: summing the four magic lines passing through the centre — row 1 $(3,4,5)$, column 1 $(1,4,7)$, main diagonal $(0,4,8)$, and anti-diagonal $(2,4,6)$ — counts each of the eight outer cells once and the centre $c_4$ four times, giving
$$4S = (c_0 + c_1 + c_2) + (c_3 + c_4 + c_5) + (c_6 + c_7 + c_8) + 3c_4 = 3S + 3e \implies S = 3e.$$
Setting $u = c_0 - e$ and $v = c_2 - e$ uniquely parametrizes the magic square by $(e, u, v)$:
$$M(e, u, v) = \begin{pmatrix} c_0 & c_1 & c_2 \\ c_3 & c_4 & c_5 \\ c_6 & c_7 & c_8 \end{pmatrix} = \begin{pmatrix} e+u & e-u-v & e+v \\ e-u+v & e & e+u-v \\ e-v & e+u+v & e-u \end{pmatrix}.$$
The dihedral symmetry group $D_4$ of order $8$ acts on $(u, v)$ as the signed permutations $\{(\pm u, \pm v), (\pm v, \pm u)\}$. The $36$ pairwise cell differences vanish precisely along the eight collision lines $u = 0$, $v = 0$, $u = \pm v$, $u = \pm 2v$, $v = \pm 2u$. A $k$-square ($k \in \{7, 8, 9\}$) on a marked index set $\mathcal{M} \subset \{0, \dots, 8\}$ of size $k$ is **proper** if all $9$ entries of $M(e, u, v)$ are distinct positive integers and all $k$ marked entries $c_i$ ($i \in \mathcal{M}$) are squares; it is **primitive** if $\gcd(e, u, v)$ is squarefree (equivalently, it is not of the form $m^2 M'$ with $m > 1$ an integer).

For any magic square with $u, v \ne 0$, write uniquely
$$u = \varepsilon_u d_u s_u^2, \qquad v = \varepsilon_v d_v s_v^2,$$
where $d_u, d_v \in \mathbb{Z}_{>0}$ are squarefree (the **spacing classes**), $\varepsilon_u, \varepsilon_v \in \{+1, -1\}$, and $s_u, s_v \in \mathbb{Q}_{>0}$. For each squarefree integer $d \ge 1$, let $E_d : y^2 = x^3 - d^2 x$ be the congruent-number elliptic curve and $r_d = \operatorname{rank} E_d(\mathbb{Q})$.

The four **2+1 seven-square layouts** (each containing two full three-term progressions in one spacing direction and one full progression in the orthogonal direction) are:

| Layout $\mathcal{M}$ | Missing cells | Pair direction ($a$) | Transversal direction ($b$) | $|\operatorname{Stab}_{D_4}(\mathcal{M})|$ |
|---|---|---|---|---|
| `0134578` | $\{2, 6\} = \{e\pm v\}$ | $v$: $(1,8,3),(5,0,7)$ | $u$: $(8,4,0)$ | $4$ |
| `0123478` (Bremner) | $\{5, 6\} = \{e+u-v, e-v\}$ | $u$: $(8,4,0),(3,2,7)$ | $v$: $(1,8,3)$ | $1$ |
| `0123468` | $\{5, 7\} = \{e+u\mp v\}$ | $v$: $(1,8,3),(6,4,2)$ | $u$: $(8,4,0)$ | $2$ |
| `0123567` | $\{4, 8\} = \{e, e-u\}$ | $u$: $(1,6,5),(3,2,7)$ | $v$: $(5,0,7)$ | $2$ |

The optional fifth three-progression layout is `0124678` (missing $\{3, 5\} = \{e\mp(u-v)\}$, $|\operatorname{Stab}_{D_4}| = 4$), whose three full progressions all have midpoint $e$ and steps $u, v, w = u+v$ with squarefree spacing classes $(a, b, c) = (d_u, d_v, d_{u+v})$ (under the reflection $v \mapsto -v$, this is $D_4$-equivalent to `0234568` at fixed $(d_u, d_v, d_{u-v})$).

### Theorem 1 (Fixed-spacing-pair finiteness and uniform count bound for the four 2+1 layouts)

Let $\mathcal{M}$ be any of the four `2+1` seven-square layouts `0134578`, `0123478`, `0123468`, `0123567`. For every pair $(a, b)$ of positive squarefree integers (with $a$ the pair spacing class and $b$ the transversal spacing class):

1. **(Unconditional finiteness)** There are only finitely many primitive proper $7$-squares on $\mathcal{M}$ with spacing pair $(a, b)$ (in fact, only finitely many primitive integer $7$-squares on $\mathcal{M}$ with $u, v \ne 0$ and all $7$ marked cells nonzero squares, even if unmarked cells are allowed to be negative or repeated).
2. **(Uniform cardinality bound)** There exists an absolute constant $C > 0$, independent of $(a, b)$ and of $\mathcal{M}$, such that the number $N_{\mathcal{M}}^{D_4}(a, b)$ of $D_4$-equivalence classes of primitive proper $7$-squares on $\mathcal{M}$ with pair class $a$ and transversal class $b$ satisfies
   $$N_{\mathcal{M}}^{D_4}(a, b) \le \kappa_{\mathcal{M}} \, C^{1 + 2 r_a + r_b},$$
   where $\kappa_{\text{0134578}} = \frac{1}{256}$, $\kappa_{\text{0123468}} = \kappa_{\text{0123567}} = \frac{1}{128}$, and $\kappa_{\text{0123478}} = \frac{1}{64}$ (and the number of oriented primitive proper grids on $\mathcal{M}$ across all four sign variants satisfies the same bound with prefactor $\frac{1}{64}$ on all four layouts).
3. **(Two admissible constants)** One may take either:
   - $C = C_{\text{Rém},24} := \bigl(24 \, c(E_1^3, L_1)\bigr)^{3^{45}}$, an effectively computable cardinality constant from Rémond (2000, Thm. 1.2; 2002, Thm. 1.3; García-Fritz–Pasten 2021, Thm. 6.3 and §6.5) applied to a single fixed polarized component $(E_1^3, L_1, T_{1,1}^+)$ of degree $24$; or
   - $C = c(3, 24)$, the uniform constant of Gao–Ge–Kühne (`arXiv:2105.15085v4`, Thm. 1.1′) for an irreducible surface of degree $24$ in an abelian threefold.
   Neither route produces an effective height bound on the entries of a $7$-square.

### Corollary 2 (All three 8-square layouts: Corner, Edge, Centre)

Let $\mathcal{M}_8$ be any of the three $8$-square layouts: `Corner` (`01345678`, missing cell $2$), `Edge` (`01234678`, missing cell $5$), or `Centre` (`01235678`, missing cell $4$). For every unordered pair $\{a, b\}$ of positive squarefree integers with $r_a \le r_b$, there are only finitely many primitive proper $8$-squares of type $\mathcal{M}_8$ with unordered spacing classes $\{d_u, d_v\} = \{a, b\}$, and the number $N_{\mathcal{M}_8}^{D_4}(\{a, b\})$ of $D_4$-equivalence classes satisfies
$$N_{\mathcal{M}_8}^{D_4}(\{a, b\}) \le \kappa_{\mathcal{M}_8}(a, b) \, C^{1 + r_a + r_b + \min(r_a, r_b)} = \kappa_{\mathcal{M}_8}(a, b) \, C^{1 + 2r_a + r_b},$$
with the same constant $C$ as in Theorem 1 ($C_{\text{Rém},24}$ or $c(3, 24)$), and with exact prefactors:
- $\kappa_{\text{Corner}}(a, b) = \frac{3}{256}$ ($a \ne b$), $\frac{1}{256}$ ($a = b$);
- $\kappa_{\text{Edge}}(a, b) = \frac{1}{64}$ ($a \ne b$), $\frac{1}{128}$ ($a = b$);
- $\kappa_{\text{Centre}}(a, b) = \frac{1}{256}$ ($a \ne b$), $\frac{1}{512}$ ($a = b$).

### Theorem 3 (Optional fifth layout `0124678` at fixed triple of spacing classes)

For every ordered triple $(a, b, c)$ of positive squarefree integers, there are only finitely many primitive proper $7$-squares on `0124678` with $(d_u, d_v, d_{u+v}) = (a, b, c)$ (equivalently on `0234568` with $(d_u, d_v, d_{u-v}) = (a, b, c)$). Modulo $180^\circ$ rotation $(u, v) \mapsto (-u, -v)$, their count is at most
$$\frac{3}{512} \, (C')^{1 + r_a + r_b + r_c}$$
(and for $D_4$-classes at unordered $\{a, b\}$ and fixed $c$, at most $\frac{3}{512}(C')^{1+r_a+r_b+r_c}$ if $a \ne b$ and $\frac{3}{1024}(C')^{1+2r_a+r_c}$ if $a = b$), where $C' = C_{\text{Rém},48} := (48 \, c(E_1^3, L_1))^{3^{45}}$ (effective cardinality constant) or $C' = c(3, 48)$ (Gao–Ge–Kühne v4, Thm. 1.1′).

### Scope and Dropped Claims

Per the binding Round-2 council corrections (`TASK-NIGHT.md`, lines 22–27):
1. The unproved "diagonal corollary" ($8$-squares with $d_u = d_v$ and $r_{d_u} \le 1$ via `BC48`) is **dropped** and is not claimed here.
2. No assertion of "zero proper translates" is assumed; the complete list of positive-dimensional abelian translates in $T(\overline{\mathbb{Q}})$ is proved layout by layout in §4–§5. Every positive-dimensional translate on all five layouts is explicitly classified and proved disjoint from the entire pole-free rational locus $U(\mathbb{Q})$. Zero residual translate patterns remain open.
3. No new proper $7$-square (beyond Bremner's) was found or sought.

---

## 2. Doubled-Point Surfaces, Kummer Decomposition, and Polarization Degree

### 2.1. The doubled abscissa map on $E_d$

For squarefree $d \ge 1$ and $E_d : y^2 = x^3 - d^2 x$, define the degree-$8$ morphism $x \circ [2] : E_d \to \mathbb{P}^1$ with poles at $E_d[2] = \{O, (0,0), (d,0), (-d,0)\}$. On $E_d \setminus E_d[2]$, write $X = x(2P)$ and define the three rational functions
$$r_d(P) = \frac{x^2 + d^2}{2y}, \qquad m_d(P) = \frac{x^2 - 2dx - d^2}{2y}, \qquad p_d(P) = \frac{x^2 + 2dx - d^2}{2y}.$$
Direct polynomial identities give:
1. $r_d(P)^2 = X$, $m_d(P)^2 = X - d$, $p_d(P)^2 = X + d$.
2. $2 r_d(P) - m_d(P) - p_d(P) = \frac{2 d^2}{y}$ and $p_d(P) - m_d(P) = \frac{2 d x}{y}$.
3. **Strict positivity over $\mathbb{Q}$:** For every $P = (x, y) \in E_d(\mathbb{Q}) \setminus E_d[2]$, we have $y^2 > 0$, hence $X = (x^2 + d^2)^2/(4y^2) > 0$, and $X - d = (x^2 - 2dx - d^2)^2/(4y^2) \ge 0$. Since $t^2 - 2t - 1$ is irreducible over $\mathbb{Q}$ (roots $1 \pm \sqrt{2}$), $x^2 - 2dx - d^2 \ne 0$ for all $x \in \mathbb{Q}$. Therefore:
   $$\forall P \in E_d(\mathbb{Q}) \setminus E_d[2]: \qquad x(2P) > d \quad \Longleftrightarrow \quad \widetilde{X} := \frac{x(2P)}{d} > 1.$$
4. **Exact 8-to-1 rational inverse:** Conversely, given any $X \in \mathbb{Q}$ such that $X, X - d, X + d$ are nonzero rational squares with positive square roots $r_0, m_0, p_0 > 0$, for every sign choice $(r, m, p) = (\pm r_0, \pm m_0, \pm p_0) \in \{\pm 1\}^3$ we have $(2r - m - p)(2r + m + p) = 4X - (2X + 2mp) = 2(X - mp) > 0$ (since $|mp| = \sqrt{X^2 - d^2} < X$), so $2r - m - p \ne 0$, and
   $$x = \frac{d(p - m)}{2r - m - p}, \qquad y = \frac{2d^2}{2r - m - p}$$
   defines a rational point $P = (x, y) \in E_d(\mathbb{Q}) \setminus E_d[2]$ with $(r_d(P), m_d(P), p_d(P)) = (r, m, p)$ and $x(2P) = X$. The $8$ sign choices produce all $8$ distinct points of the fibre $(x \circ [2])^{-1}(X)$, forming a single orbit of $\{\pm 1\} \times E_d[2]$.

For convenience, for $\varepsilon \in \{+1, -1\}$ write $s_d^{(\varepsilon)}(P) := m_d(P)$ if $\varepsilon = +1$ and $p_d(P)$ if $\varepsilon = -1$, so $(s_d^{(\varepsilon)}(P))^2 = X - \varepsilon d$ and $(s_d^{(-\varepsilon)}(P))^2 = X + \varepsilon d$.

### 2.2. Defining surfaces $S_{\varepsilon} \subset (\mathbb{P}^1)^3$ and pullbacks $T \subset A$

On each `2+1` layout with pair class $a$, transversal class $b$, and signs $\varepsilon = (\varepsilon_u, \varepsilon_v) \in \{\pm 1\}^2$, let $X_1 = x(2P_1), X_2 = x(2P_2)$ on $E_a$ be the doubled abscissas of the two pair progressions (in the order listed below) and $Y = x(2Q)$ on $E_b$ that of the transversal progression. Eliminating the ratio $s_u^2 / s_v^2$ across the two cells shared between the pair progressions and the transversal progression yields an affine bilinear equation in $(X_1, X_2, Y)$ whose closure $S_{\varepsilon} \subset (\mathbb{P}^1)^3$ has multidegree $(1, 1, 1)$:

1. **`0134578`** ($v = \varepsilon_v a s_v^2$, $u = \varepsilon_u b s_u^2$; $X_1 = (e+u)/s_v^2$, $X_2 = (e-u)/s_v^2$, $Y = e/s_u^2$; shared cells $c_0 = e+u$ and $c_8 = e-u$):
   $$\frac{s_u^2}{s_v^2} = \frac{X_1}{Y + \varepsilon_u b} = \frac{X_2}{Y - \varepsilon_u b} \iff Y(X_1 - X_2) = \varepsilon_u b (X_1 + X_2).$$
2. **`0123478`** ($u = \varepsilon_u a s_u^2$, $v = \varepsilon_v b s_v^2$; $X_1 = e/s_u^2$, $X_2 = (e+v)/s_u^2$, $Y = (e-u)/s_v^2$; shared cells $c_8 = e-u$ and $c_3 = e-u+v$):
   $$\frac{s_v^2}{s_u^2} = \frac{X_1 - \varepsilon_u a}{Y} = \frac{X_2 - \varepsilon_u a}{Y + \varepsilon_v b} \iff Y(X_2 - X_1) = \varepsilon_v b (X_1 - \varepsilon_u a).$$
3. **`0123468`** ($v = \varepsilon_v a s_v^2$, $u = \varepsilon_u b s_u^2$; $X_1 = (e-u)/s_v^2$, $X_2 = e/s_v^2$, $Y = e/s_u^2$; shared cells $c_4 = e$ and $c_8 = e-u$):
   $$\frac{s_u^2}{s_v^2} = \frac{X_2}{Y} = \frac{X_1}{Y - \varepsilon_u b} \iff Y(X_2 - X_1) = \varepsilon_u b X_2.$$
4. **`0123567`** ($u = \varepsilon_u a s_u^2$, $v = \varepsilon_v b s_v^2$; $X_1 = (e-v)/s_u^2$, $X_2 = (e+v)/s_u^2$, $Y = (e+u)/s_v^2$; shared cells $c_5 = e+u-v$ and $c_7 = e+u+v$):
   $$\frac{s_v^2}{s_u^2} = \frac{X_1 + \varepsilon_u a}{Y - \varepsilon_v b} = \frac{X_2 + \varepsilon_u a}{Y + \varepsilon_v b} \iff Y(X_2 - X_1) = \varepsilon_v b (X_1 + X_2 + 2\varepsilon_u a).$$
5. **`0124678`** ($u = \varepsilon_u a s_u^2$, $v = \varepsilon_v b s_v^2$, $w = u+v = \varepsilon_w c s_w^2$; $X_1 = e/s_u^2$, $X_2 = e/s_v^2$, $X_3 = e/s_w^2$; shared centre $c_4 = e$):
   $$\frac{u}{e} + \frac{v}{e} = \frac{w}{e} \iff \frac{\varepsilon_u a}{X_1} + \frac{\varepsilon_v b}{X_2} = \frac{\varepsilon_w c}{X_3} \iff \varepsilon_u a X_2 X_3 + \varepsilon_v b X_1 X_3 = \varepsilon_w c X_1 X_2.$$

In homogeneous coordinates $([X_1:Z_1], [X_2:Z_2], [Y:Z_3])$ on $(\mathbb{P}^1)^3$, direct check of the partial derivatives shows that $S_{\varepsilon}$ is **smooth everywhere** on all four `2+1` layouts, and on `0124678` $S_{\varepsilon}$ is irreducible and normal with a single isolated ordinary double point ($A_1$ node) at $(X_1, X_2, X_3) = (0, 0, 0)$.

Let $A = E_a^2 \times E_b$ (resp. $A = E_a \times E_b \times E_c$ for `0124678`), let $\Phi = (x\circ[2], x\circ[2], x\circ[2]) : A \to (\mathbb{P}^1)^3$, let $T = \Phi^*(S_{\varepsilon}) \subset A$, and let $U = T \cap \Phi^{-1}(\mathbb{A}^3) = T \cap ((E_a \setminus E_a[2])^2 \times (E_b \setminus E_b[2]))$ be the pole-free open locus (and analogously on `0124678`).

### 2.3. Reducedness, Kummer decomposition, and polarization degree

**Proposition 2.1.**
1. On all five layouts, the scheme-theoretic pullback $T = \Phi^*(S_{\varepsilon})$ is a reduced effective Cartier divisor of pure dimension $2$ on $A$, with degree $\deg_L(T) = 48$ relative to the symmetric principal product polarization $L = \pi_1^*\mathcal{O}(O) \otimes \pi_2^*\mathcal{O}(O) \otimes \pi_3^*\mathcal{O}(O)$.
2. On each of the four `2+1` layouts (for every $a, b \ge 1$ and every sign $\varepsilon \in \{\pm 1\}^2$), $T_{\overline{\mathbb{Q}}} = T^+ \cup T^-$ decomposes into **exactly two** geometrically irreducible reduced components $T^+, T^-$, both defined over $\mathbb{Q}$, swapped by the $L$-preserving automorphism $([-1], 1, 1) \in \operatorname{Aut}(A, L)$, each of degree $256$ over $S_{\varepsilon}$ and polarization degree
   $$\deg_L(T^+) = \deg_L(T^-) = 24.$$
3. On `0124678` (for every $a, b, c \ge 1$ and every sign $\varepsilon \in \{\pm 1\}^3$), $T_{\overline{\mathbb{Q}}}$ is **geometrically irreducible** and reduced, of degree $512$ over $S_{\varepsilon}$ and polarization degree $\deg_L(T) = 48$.

*Proof.* Since $\Phi : A \to (\mathbb{P}^1)^3$ is a finite morphism of degree $8^3 = 512$ between smooth projective threefolds, $\Phi$ is flat. As $S_{\varepsilon}$ is an irreducible reduced Cartier divisor of multidegree $(1, 1, 1)$, $T = \Phi^*(S_{\varepsilon})$ is a Cartier divisor of pure dimension $2$ on the smooth threefold $A$, hence Cohen–Macaulay with no embedded primes. Over the nonempty Zariski open of $S_{\varepsilon}$ where the three coordinates avoid the branch set $\{0, \pm d_j, \infty\}$, $\Phi$ is étale and $S_{\varepsilon}$ is smooth, so $T$ is generically reduced and therefore reduced everywhere. Moreover, every irreducible component of $T_{\overline{\mathbb{Q}}}$ dominates $S_{\varepsilon, \overline{\mathbb{Q}}}$, so the irreducible components of $T_{\overline{\mathbb{Q}}}$ correspond bijectively to the field factors of the étale generic fibre algebra
$$K = \mathbb{C}(X_1, X_2)[r_1, m_1, p_1, r_2, m_2, p_2, r_3, m_3, p_3] / (r_1^2 - X_1, \dots, p_3^2 - (Y + b))$$
(replacing $Y$ by $X_3$ on `0124678`), where the rational inverse formulas of §2.1 show that the nine signed roots generate the full function field of $A$ over $\mathbb{C}((\mathbb{P}^1)^3)$. By Kummer theory over $\mathbb{C}(X_1, X_2)$, the number of field factors of $K$ is $2^{9 - \rho}$, where $\rho$ is the $\mathbb{F}_2$-rank of the $9$ rational functions $(X_1, X_1\pm a, X_2, X_2\pm a, Y, Y\pm b)$ inside $\mathbb{C}(X_1, X_2)^\times / (\mathbb{C}(X_1, X_2)^\times)^2$.

- **Four `2+1` layouts:** Expressing $Y, Y - b, Y + b$ in $\mathbb{C}(X_1, X_2)$ gives exactly $8$ pairwise non-proportional irreducible linear polynomials in $\mathbb{C}[X_1, X_2]$:
  - `0134578`: $X_1, X_1\pm a, X_2, X_2\pm a, X_1 - X_2, X_1 + X_2$, with unique square relation $X_1 X_2 (Y - b)(Y + b) = \bigl(\frac{2b X_1 X_2}{X_1 - X_2}\bigr)^2$;
  - `0123478`: $X_1, X_1\pm a, X_2, X_2\pm a, X_2 - X_1, 2X_1 - X_2 - \varepsilon_u a$, with unique square relation $(X_1 - \varepsilon_u a)(X_2 - \varepsilon_u a) Y (Y + \varepsilon_v b) = \bigl(\frac{b(X_1 - \varepsilon_u a)(X_2 - \varepsilon_u a)}{X_2 - X_1}\bigr)^2$;
  - `0123468`: $X_1, X_1\pm a, X_2, X_2\pm a, X_2 - X_1, 2X_2 - X_1$, with unique square relation $X_1 X_2 Y (Y - \varepsilon_u b) = \bigl(\frac{b X_1 X_2}{X_2 - X_1}\bigr)^2$;
  - `0123567`: $X_1, X_1\pm a, X_2, X_2\pm a, X_2 - X_1, X_1 + X_2 + 2\varepsilon_u a$, with unique square relation $(X_1 + \varepsilon_u a)(X_2 + \varepsilon_u a)(Y - b)(Y + b) = \bigl(\frac{2b(X_1 + \varepsilon_u a)(X_2 + \varepsilon_u a)}{X_2 - X_1}\bigr)^2$.
  In every case the first $6$ forms are independent along the $6$ coordinate lines $X_1, X_1 \pm a, X_2, X_2 \pm a$, and the two remaining distinct linear factors are realized independently by two of $\{Y, Y \pm b\}$, giving exact $\mathbb{F}_2$-rank $\rho = 8$ and $2^{9-8} = 2$ field factors. Because the square root of the product relation lies in $\mathbb{Q}(X_1, X_2)$, both irreducible components $T^+$ and $T^-$ are defined over $\mathbb{Q}$ and cut out generically on $U$ by the sign $\eta \in \{+1, -1\}$:
  - `0134578`: $r_a(P_1) r_a(P_2) m_b(Q) p_b(Q) = \eta \cdot \frac{2b X_1 X_2}{X_1 - X_2}$;
  - `0123478`: $s_a^{(\varepsilon_u)}(P_1) s_a^{(\varepsilon_u)}(P_2) r_b(Q) s_b^{(-\varepsilon_v)}(Q) = \eta \cdot \frac{b(X_1 - \varepsilon_u a)(X_2 - \varepsilon_u a)}{X_2 - X_1}$;
  - `0123468`: $r_a(P_1) r_a(P_2) r_b(Q) s_b^{(\varepsilon_u)}(Q) = \eta \cdot \frac{b X_1 X_2}{X_2 - X_1}$;
  - `0123567`: $s_a^{(-\varepsilon_u)}(P_1) s_a^{(-\varepsilon_u)}(P_2) m_b(Q) p_b(Q) = \eta \cdot \frac{2b(X_1 + \varepsilon_u a)(X_2 + \varepsilon_u a)}{X_2 - X_1}$.
  Equivalently, writing $q_1(P_1), q_2(P_2)$ for the two shared pair roots and $s_1(Q), s_2(Q)$ for the matching shared transversal roots so that $q_1^2/s_1^2 = q_2^2/s_2^2$ on $U$, the cleared-denominator equation on $U$ factors as
  $$(q_1 s_2 - q_2 s_1)(q_1 s_2 + q_2 s_1) = 0,$$
  whose two distinct branches $q_1 s_2 = \pm q_2 s_1$ cut out $T^+$ and $T^-$ across all of $U$ (including along the $X_1 = X_2$ locus $\{q_1 = q_2 = 0\}$, where both $q_1, q_2$ vanish simply on their respective elliptic factors while $s_1, s_2$ are generically units, as well as along $\{q_1 = s_1 = 0\}$ and $\{q_2 = s_2 = 0\}$; all three loci lie in $T^+ \cap T^-$). Since $[-1]$ on $E_a$ negates $(r_a, m_a, p_a)$ while fixing $X_1$, the automorphism $([-1], 1, 1)$ of $(A, L)$ negates $\eta$ and therefore swaps $T^+ \leftrightarrow T^-$ isomorphically.
- **`0124678`:** Here $X_3 = \frac{\varepsilon_w c X_1 X_2}{\varepsilon_u a X_2 + \varepsilon_v b X_1}$, and $X_3 \pm \varepsilon_w c = \frac{\varepsilon_w c Q_{\pm}}{\varepsilon_u a X_2 + \varepsilon_v b X_1}$ where $Q_{\pm} = (X_1 \pm \varepsilon_u a)(X_2 \pm \varepsilon_v b) - \varepsilon_u \varepsilon_v ab$. Because $ab \ne 0$, both $Q_+$ and $Q_-$ are irreducible quadratic polynomials in $\mathbb{C}[X_1, X_2]$, distinct from each other ($Q_+ - Q_- = 2(\varepsilon_u a X_2 + \varepsilon_v b X_1) \ne 0$) and from all $7$ linear factors $X_1, X_1 \pm a, X_2, X_2 \pm b, \varepsilon_u a X_2 + \varepsilon_v b X_1$. Their divisorial valuations give a $9 \times 9$ matrix of full $\mathbb{F}_2$-rank $\rho = 9$, so $T_{\overline{\mathbb{Q}}}$ is geometrically irreducible.

Finally, letting $H_j = \pi_j^* \mathcal{O}(O)$, we have $H_j^2 = 0$, $H_1 H_2 H_3 = 1$, $L^3 = (H_1 + H_2 + H_3)^3 = 6$, and $[T] = \Phi^*(H_{\mathbb{P}^1,1} + H_{\mathbb{P}^1,2} + H_{\mathbb{P}^1,3}) \equiv 8L$, hence $\deg_L(T) = [T] \cdot L^2 = 8 L^3 = 48$. On the four `2+1` layouts, symmetry under $([-1], 1, 1)$ gives $\deg_L(T^+) = \deg_L(T^-) = 24$. $\square$

### 2.4. Twist normalization to fixed $(E_1^3, L_1, T_{1,1})$

For any squarefree $d \ge 1$, fix a square root $\sqrt{d} \in \overline{\mathbb{Q}}$ and define the origin-preserving isomorphism over $\mathbb{Q}(\sqrt{d})$:
$$\tau_d : E_d \xrightarrow{\sim} E_1, \qquad (x, y) \mapsto \left(\frac{x}{d}, \; \frac{y}{d^{3/2}}\right).$$
It commutes with $[2]$, satisfies $x(\tau_d(2P)) = x(2P)/d$, and pulls back $\mathcal{O}_{E_1}(O)$ to $\mathcal{O}_{E_d}(O)$. On $E_1$, the complex-multiplication automorphism $[i](x, y) = (-x, iy)$ preserves $\mathcal{O}_{E_1}(O)$ and satisfies $x(2[i]P) = -x(2P)$. Composing $\tau_a \times \tau_a \times \tau_b : E_a^2 \times E_b \xrightarrow{\sim} E_1^3$ (resp. $\tau_a \times \tau_b \times \tau_c$ on `0124678`) with the appropriate element of $\{1, [i]\}^3 \subset \operatorname{Aut}(E_1^3, L_1)$ (and with $([-1], 1, 1)$ if needed to fix the component sign) transports $(A, L, T, T^+)$ isomorphically over $\overline{\mathbb{Q}}$ to a **single fixed polarized model** $(E_1^3, L_1, T_{1,1}, T_{1,1}^+)$ per layout, independent of $(a, b, \varepsilon)$:

| Layout | Fixed normalized equation on $E_1^3$ (writing $X_1, X_2, Y$ for $\widetilde{X}_1, \widetilde{X}_2, \widetilde{Y}$) | Sign-absorption automorphism in $\{1, [i]\}^3$ |
|---|---|---|
| `0134578` | $Y(X_1 - X_2) = X_1 + X_2$ | $(1, 1, [i]^{(1-\varepsilon_u)/2})$ |
| `0123478` | $Y(X_2 - X_1) = X_1 - 1$ | $([i]^{(1-\varepsilon_u)/2}, [i]^{(1-\varepsilon_u)/2}, [i]^{(1-\varepsilon_v)/2})$ |
| `0123468` | $Y(X_2 - X_1) = X_2$ | $(1, 1, [i]^{(1-\varepsilon_u)/2})$ |
| `0123567` | $Y(X_2 - X_1) = X_1 + X_2 + 2$ | $([i]^{(1-\varepsilon_u)/2}, [i]^{(1-\varepsilon_u)/2}, [i]^{(1-\varepsilon_v)/2})$ |
| `0124678` | $X_2 X_3 + X_1 X_3 = X_1 X_2$ | $([i]^{(1-\varepsilon_u)/2}, [i]^{(1-\varepsilon_v)/2}, [i]^{(1-\varepsilon_w)/2})$ |

---

## 3. Exact Square-Scale Reconstruction, Lift Multiplicities, and Bremner Control

### 3.1. Lattice spanning and unique primitive representative

On all five layouts, the $7$ marked cells contain a $\mathbb{Z}$-basis of $\mathbb{Z}e + \mathbb{Z}u + \mathbb{Z}v$ (unimodular determinant $\pm 1$):
- `0134578`: $\{c_4, c_0, c_3\} = \{e, e+u, e-u+v\}$ ($\det = 1$);
- `0123478`, `0123468`, `0124678`: $\{c_4, c_0, c_2\} = \{e, e+u, e+v\}$ ($\det = 1$);
- `0123567`: $\{c_0, c_2, c_7\} = \{e+u, e+v, e+u+v\}$ ($\det = 1$, giving $v = c_7 - c_0$, $e = c_0 + c_2 - c_7$, $u = c_7 - c_2$).

Consequently, $\gcd(\text{7 marked cells}) = \gcd(c_0, \dots, c_8) = \gcd(e, u, v)$ on every layout. Hence a rational $7$-square on any of these five layouts admits a **unique** primitive integer $7$-square in its positive rational square-scaling class $\{(k^2 e, k^2 u, k^2 v) : k \in \mathbb{Q}_{>0}\}$, obtained by clearing denominators of the $7$ rational roots and dividing out their greatest common divisor (equivalently dividing $(e, u, v)$ by the square of that gcd).

### 3.2. Automatic rational square-scale reconstruction on $U(\mathbb{Q})$

**Proposition 3.1.** On each of the four `2+1` layouts, for fixed $(a, b, \varepsilon)$, every rational point $(P_1, P_2, Q) \in U_{a,b,\varepsilon}(\mathbb{Q})$ automatically reconstructs a unique primitive integer $7$-square on $\mathcal{M}$ with $u, v \ne 0$, exact spacing classes $(a, b)$, exact signs $(\varepsilon_u, \varepsilon_v)$, and all $7$ marked cells strictly positive squares. Conversely, every such primitive oriented $7$-square has exactly $8^3 = 512$ rational lifts in $U_{a,b,\varepsilon}(\mathbb{Q})$, splitting exactly $256$ on $T_{a,b,\varepsilon}^+(\mathbb{Q})$ and $256$ on $T_{a,b,\varepsilon}^-(\mathbb{Q})$. On `0124678`, the analogous correspondence between $U_{a,b,c,\varepsilon}(\mathbb{Q})$ and primitive oriented $7$-squares with $(d_u, d_v, d_{u+v}) = (a, b, c)$ and signs $(\varepsilon_u, \varepsilon_v, \varepsilon_w)$ is exactly $512$-to-$1$.

*Proof.* By §2.1(3), every $(P_1, P_2, Q) \in U_{a,b,\varepsilon}(\mathbb{Q})$ satisfies $X_1 > a > 0$, $X_2 > a > 0$, and $Y > b > 0$, so all $9$ expressions $X_1, X_1\pm a, X_2, X_2\pm a, Y, Y\pm b$ are strictly positive rational squares. Therefore the scale ratio $\lambda > 0$ defined by the shared cell is automatically a strictly positive rational number:
- `0134578`: $\lambda = s_u/s_v = |r_a(P_1)| / |s_b^{(-\varepsilon_u)}(Q)| \in \mathbb{Q}_{>0}$, giving $e = (X_1 + X_2)/2$, $u = (X_1 - X_2)/2 = \varepsilon_u b \lambda^2 \ne 0$, $v = \varepsilon_v a$;
- `0123478`: $\lambda = s_v/s_u = |s_a^{(\varepsilon_u)}(P_1)| / |r_b(Q)| \in \mathbb{Q}_{>0}$, giving $e = X_1$, $u = \varepsilon_u a$, $v = X_2 - X_1 = \varepsilon_v b \lambda^2 \ne 0$;
- `0123468`: $\lambda = s_u/s_v = |r_a(P_2)| / |r_b(Q)| \in \mathbb{Q}_{>0}$, giving $e = X_2$, $u = X_2 - X_1 = \varepsilon_u b \lambda^2 \ne 0$, $v = \varepsilon_v a$;
- `0123567`: $\lambda = s_v/s_u = |s_a^{(-\varepsilon_u)}(P_1)| / |s_b^{(\varepsilon_v)}(Q)| \in \mathbb{Q}_{>0}$, giving $e = (X_1 + X_2)/2$, $u = \varepsilon_u a$, $v = (X_2 - X_1)/2 = \varepsilon_v b \lambda^2 \ne 0$.
In every case the surface equation forces the second shared cell to match with the same $\lambda^2$, and forces the sign of $X_1 - X_2$ (hence $X_1 \ne X_2$, ensuring both $u$ and $v$ are nonzero). On `0124678`, $\lambda_v = |r_a(P_1)/r_b(P_2)| \in \mathbb{Q}_{>0}$ and $\lambda_w = |r_a(P_1)/r_c(P_3)| \in \mathbb{Q}_{>0}$ give $e = X_1$, $u = \varepsilon_u a$, $v = \varepsilon_v b \lambda_v^2$, $u + v = \varepsilon_w c \lambda_w^2$ (note $U_{a,b,c,\varepsilon}(\mathbb{Q}) = \emptyset$ when $\varepsilon_u = \varepsilon_v = -\varepsilon_w$).

Conversely, given a primitive oriented $7$-square, $(s_u, s_v)$ and hence $(X_1, X_2, Y)$ are uniquely determined. By §2.1(4), each of the three fibres $(x\circ[2])^{-1}(X_1)$, $(x\circ[2])^{-1}(X_2)$, $(x\circ[2])^{-1}(Y)$ has size $8$, giving $8^3 = 512$ distinct triples in $U(\mathbb{Q})$. On the four `2+1` layouts, $([-1], 1, 1)$ is a free involution on this $512$-element fibre swapping $T^+$ and $T^-$, so exactly $256$ lifts lie on $T^+$ and $256$ on $T^-$. $\square$

### 3.3. Planted positive control: Bremner's 7-square on `0123478`

In canonical `0123478` orientation (missing cells $5$ and $6$), Bremner's primitive proper $7$-square has $e = 425^2 = 180625$, $u = +138600 = +154 \cdot 30^2$, $v = -41496 = -10374 \cdot 2^2$:
$$M(180625, 138600, -41496) = \begin{pmatrix} 565^2 & 289^2 & 373^2 \\ 23^2 & 425^2 & 360721 \\ 222121 & 527^2 & 205^2 \end{pmatrix}.$$
Here the pair spacing class is $a = d_u = 154$ ($\varepsilon_u = +1$, $s_u = 30$) and the transversal spacing class is $b = d_v = 10374$ ($\varepsilon_v = -1$, $s_v = 2$). (Under the reflection swapping $u \leftrightarrow v$ used in `TASK-NIGHT.md`, the ordered pair $(d_u, d_v)$ is $(10374, 154)$.) The doubled abscissas are
$$X_1 = \left(\frac{425}{30}\right)^2 = \frac{7225}{36}, \qquad X_2 = \left(\frac{373}{30}\right)^2 = \frac{139129}{900}, \qquad Y = \left(\frac{205}{2}\right)^2 = \frac{42025}{4},$$
satisfying $Y(X_2 - X_1) = -10374(X_1 - 154)$ identically. The $8 \times 8 \times 8 = 512$ rational lifts in $U_{154,10374,(+,-)}(\mathbb{Q})$ split exactly $256$ on $T^+$ and $256$ on $T^-$, verified in `verify_t1_translates_and_controls.gp`. In particular, the triple
$$(P_1, P_2, Q) = \bigl((-98, 1176), \; (350, 5880), \; (-4788, 636804)\bigr) \in E_{154}(\mathbb{Q})^2 \times E_{10374}(\mathbb{Q})$$
lies on the $T^+$ component ($\eta = +1$), gives $\lambda = |m_{154}(P_1)|/|r_{10374}(Q)| = \frac{205/30}{205/2} = \frac{1}{15}$, and reconstructs all $9$ entries of Bremner's primitive $7$-square exactly (including the two non-square entries $360721$ and $222121$). As an auxiliary arithmetic check, PARI `ellrank` gives $r_{154} = 2$ with generators $G_1 = (-98, 1176), G_2 = (350, 5880)$ and $r_{10374} = 1$ with generator $H_1 = (-4788, 636804)$ (saturated at all primes $\le 50$), so the Mordell–Weil rank is $2 r_{154} + r_{10374} = 5$ and $(G_1, G_2, H_1)$ sits directly in the Bremner fibre on $T^+$.

---

## 4. Layout-by-Layout Classification of All Abelian Translates

By the normalized isomorphism of §2.4, classifying positive-dimensional abelian translates inside $T_{a,b,\varepsilon}(\overline{\mathbb{Q}})$ (resp. $T_{a,b,c,\varepsilon}(\overline{\mathbb{Q}})$) is equivalent to classifying positive-dimensional abelian translates inside the fixed normalized surface $T_{1,1}(\overline{\mathbb{Q}}) \subset E_1(\overline{\mathbb{Q}})^3$ (resp. $T_{1,1,1}(\overline{\mathbb{Q}})$). We carry this out completely from first principles, layout by layout.

### 4.1. Analytic setup and two general lemmas on $E_1$

Write $E_1(\mathbb{C}) = \mathbb{C}/\Lambda$ with $\Lambda = 2\omega_1 \mathbb{Z}[i]$ ($\omega_1 > 0$), where the Weierstrass $\wp$-function satisfies $(\wp')^2 = 4(\wp^3 - \wp)$, $\wp(iw) = -\wp(w)$, and has branch locus $B = \{0, 1, -1, \infty\}$ corresponding to the four $2$-torsion points:
$$\wp(0) = \infty, \qquad \wp(\omega_1) = 1, \qquad \wp(\omega_2) = -1 \quad (\omega_2 = i\omega_1), \qquad \wp(\omega_3) = 0 \quad (\omega_3 = (1+i)\omega_1).$$
Because $\wp$ is even and $\Lambda$-periodic, for every half-period $\omega \in \{0, \omega_1, \omega_2, \omega_3\}$ the shifted function $t \mapsto \wp(\omega + t)$ is **strictly even** in $t$, with Laurent/Taylor expansions (verified symbolically in `verify_t1_translates_and_controls.gp`):
$$\wp(t) = t^{-2} + \frac{1}{5} t^2 + O(t^6), \qquad \wp(\omega_3 + t) = -t^2 + O(t^6), \qquad \wp(\omega_1 + t) = 1 + 2t^2 + O(t^4), \qquad \wp(\omega_2 + t) = -1 + 2t^2 + O(t^4).$$
Thus $\lambda_2(\alpha) := \frac{1}{2}\wp''(\omega_\alpha)$ takes the exact nonzero values $\lambda_2(0) = -1$ and $\lambda_2(\pm 1) = +2$.

Every $1$-dimensional abelian translate $Z = p + E \subset E_1(\mathbb{C})^3$ can be parametrized by a surjective morphism $E_1 \to E$ (pick a non-constant coordinate projection on the elliptic subgroup $E \subset E_1^3$ and precompose with its dual isogeny, using $\operatorname{End}(E_1) = \mathbb{Z}[i]$). Composing with $\Phi = (x\circ[2])^3$ yields three meromorphic functions on $E_1(\mathbb{C})$:
$$X_1(z) = \wp(\beta_1 z + b_1), \qquad X_2(z) = \wp(\beta_2 z + b_2), \qquad Y(z) = \wp(\beta_3 z + b_3)$$
(writing $X_3$ for $Y$ on `0124678`), where $\beta_1, \beta_2, \beta_3 \in \mathbb{Z}[i]$ are not all zero (each $\beta_j$ is twice the corresponding coordinate endomorphism) and $b_1, b_2, b_3 \in \mathbb{C}$. For each $\beta_j \ne 0$, the pole set $P_j = \{z \in E_1(\mathbb{C}) : \beta_j z + b_j \in \Lambda\}$ is a coset of the subgroup $K_j = \ker[\beta_j] \subset E_1(\mathbb{C})$ of cardinality $|K_j| = |\beta_j|^2 \ge 1$; every pole of $\wp(\beta_j z + b_j)$ has exact order $2$ and leading Laurent coefficient $\beta_j^{-2}$. Moreover, the preimage $(x\circ[2])^{-1}(c) \subset E_1(\mathbb{C})$ has size $4$ if $c \in B = \{0, 1, -1, \infty\}$ and size $8$ if $c \notin B$.

**Lemma 4.1 (Linear relations between two $\wp$-functions).** Let $\beta_1, \beta_2 \in \mathbb{Z}[i] \setminus \{0\}$ and $A, B \in \mathbb{C}^\times$, $\delta \in \mathbb{C}$. The identity
$$A \wp(\beta_1 z + b_1) + B \wp(\beta_2 z + b_2) \equiv \delta$$
holds if and only if $\delta = 0$, $P_1 = P_2$ (hence $K_1 = K_2$), and either ($B = -A$ and $\beta_2 = \pm \beta_1$, giving $\wp(\beta_2 z + b_2) \equiv \wp(\beta_1 z + b_1)$) or ($B = A$ and $\beta_2 = \pm i \beta_1$, giving $\wp(\beta_2 z + b_2) \equiv -\wp(\beta_1 z + b_1)$).

*Proof.* Every pole of $\wp(\beta_1 z + b_1)$ must be cancelled by a pole of $\wp(\beta_2 z + b_2)$ and vice versa, so $P_1 = P_2$. Equality of cosets forces equality of their underlying subgroups $K_1 = K_2$, so $\beta_2 = u \beta_1$ for a unit $u \in \{\pm 1, \pm i\}$, and $b_2 \equiv u b_1 \pmod{\Lambda}$. Since $\wp(uw) = u^{-2}\wp(w) = \pm \wp(w)$, we have $\wp(\beta_2 z + b_2) \equiv u^{-2} \wp(\beta_1 z + b_1)$, whence $(A + u^{-2} B)\wp(\beta_1 z + b_1) \equiv \delta$. Because $\wp(\beta_1 z + b_1)$ is non-constant, both $A + u^{-2} B = 0$ and $\delta = 0$. $\square$

**Lemma 4.2 (Möbius relations between two $\wp$-functions).** Let $\beta_1, \beta_2 \in \mathbb{Z}[i] \setminus \{0\}$ and let $M \in \mathrm{PGL}_2(\mathbb{C})$ be a non-constant Möbius transformation. Then $\wp(\beta_2 z + b_2) \equiv M(\wp(\beta_1 z + b_1))$ holds if and only if $M(B) = B$ (where $B = \{0, 1, -1, \infty\}$), $|\beta_2| = |\beta_1|$, and the lift is one of the $8$ elliptic translates $P_2 = \pm([u]P_1 + S_M) + T$ ($T \in E_1[2]$) associated to the unique $(u, T_M) \in \{1, i\} \times E_1[2]$ with $M(x(Q)) = x([u](Q + T_M))$ (choosing $2S_M = [u]T_M$).

*Proof.* Since $M$ is an automorphism of $\mathbb{P}^1$, $\deg(M \circ f_1) = \deg(f_1) = 2|\beta_1|^2$ forces $|\beta_2|^2 = |\beta_1|^2$, and the critical value set of $f_2 = M \circ f_1$ equals $M(\operatorname{CritVal}(f_1)) = M(B)$. As $\operatorname{CritVal}(f_2) = B$, we must have $M(B) = B$. Since the cross-ratio of $(0, 1, -1, \infty)$ is $-1$ (harmonic), the stabilizer $\operatorname{Stab}_{\mathrm{PGL}_2}(B)$ has exact order $24/3 = 8$, consisting precisely of
$$x, \quad -x, \quad -\frac{1}{x}, \quad \frac{1}{x}, \quad \frac{x+1}{x-1}, \quad -\frac{x+1}{x-1}, \quad \frac{1-x}{1+x}, \quad -\frac{1-x}{1+x},$$
each realized by $x(Q) \mapsto x([u](Q + T_M))$ for a unique pair $(u, T_M) \in \{1, i\} \times E_1[2]$. For $Q = 2P_1$, $x(2P_2) = x([u](2P_1 + T_M))$ holds iff $2P_2 = \pm([u](2P_1 + T_M))$, yielding $2 \times 4 = 8$ distinct elliptic translates in $E_1^2$. $\square$

### 4.2. The Laurent-parity theorem for all-varying translates on the four `2+1` layouts

On each of the four `2+1` layouts, the normalized equation on $E_1^3$ has the unified bilinear form
$$Y(X_1 - X_2) = \alpha X_1 + \gamma X_2 + \delta,$$
with exact coefficients:
- `0134578`: $(\alpha, \gamma, \delta) = (1, 1, 0)$;
- `0123478`: $(\alpha, \gamma, \delta) = (-1, 0, 1)$;
- `0123468`: $(\alpha, \gamma, \delta) = (0, -1, 0)$;
- `0123567`: $(\alpha, \gamma, \delta) = (-1, -1, -2)$.

Note that $\alpha, -\gamma \in \{0, 1, -1\} \subset B$ and $\alpha + \gamma \ne 0$ on all four layouts.

**Proposition 4.3 (Laurent-parity constraints).** Suppose $\beta_1, \beta_2, \beta_3 \in \mathbb{Z}[i] \setminus \{0\}$ satisfy $Y(X_1 - X_2) = \alpha X_1 + \gamma X_2 + \delta$ with $X_1(z) = \wp(\beta_1 z + b_1)$, $X_2(z) = \wp(\beta_2 z + b_2)$, $Y(z) = \wp(\beta_3 z + b_3)$.

1. **(Poles of $X_1$ alone)** At every $z_0 \in P_1 \setminus P_2$, $Y$ is holomorphic at $z_0$ with $Y(z_0) = \alpha \in \{0, 1, -1\}$, $X_2'(z_0) = 0$ (hence $X_2(z_0) \in \{0, 1, -1\}$), and
   $$(\alpha + \gamma) X_2(z_0) + \delta = \lambda_2(\alpha) \frac{\beta_3^2}{\beta_1^2} \ne 0.$$
2. **(Poles of $X_2$ alone)** At every $z_0 \in P_2 \setminus P_1$, $Y$ is holomorphic at $z_0$ with $Y(z_0) = -\gamma \in \{0, 1, -1\}$, $X_1'(z_0) = 0$ (hence $X_1(z_0) \in \{0, 1, -1\}$), and
   $$(\alpha + \gamma) X_1(z_0) + \delta = -\lambda_2(-\gamma) \frac{\beta_3^2}{\beta_2^2} \ne 0.$$
3. **(Common poles $z_0 \in P_1 \cap P_2$)**
   - $\beta_1^{-2} = \beta_2^{-2}$ is impossible on all four layouts.
   - If $\beta_1^{-2} \ne \beta_2^{-2}$, set $\rho = (\beta_1 / \beta_2)^2 \in \mathbb{Q}(i)^\times \setminus \{1\}$ (a square in $\mathbb{Q}(i)^\times$). Then $Y$ is holomorphic at $z_0$ with $Y'(z_0) = 0$, hence
     $$y_0 := Y(z_0) = \frac{\alpha + \gamma \rho}{1 - \rho} \in \{0, 1, -1\} \qquad \text{and} \qquad \lambda_2(y_0) \beta_3^2 (\beta_1^{-2} - \beta_2^{-2}) = \delta.$$

*Proof.*
(1) Put $t = z - z_0$. Since $X_1(z_0 + t) = \beta_1^{-2} t^{-2} + O(t^2)$ and $X_2$ is holomorphic at $z_0$, the quotient $Y = (\alpha X_1 + \gamma X_2 + \delta)/(X_1 - X_2)$ is holomorphic at $z_0$ with $Y(z_0) = \alpha \in \{0, 1, -1\}$. Hence $\beta_3 z_0 + b_3 \equiv \omega_\alpha \pmod{\Lambda}$, so BOTH $X_1(z_0 + t)$ and $Y(z_0 + t) - \alpha = \lambda_2(\alpha) \beta_3^2 t^2 + O(t^4)$ are **even** functions of $t$. Rewrite the surface equation as
$$(Y - \alpha) X_1 = (Y + \gamma) X_2 + \delta.$$
The left-hand side is an even function of $t$ with expansion $\lambda_2(\alpha) (\beta_3^2 / \beta_1^2) + O(t^2)$ (zero $t^1$ coefficient). The right-hand side expands as $\bigl((\alpha + \gamma) X_2(z_0) + \delta\bigr) + (\alpha + \gamma) X_2'(z_0) t + O(t^2)$. Comparing the $t^1$ coefficients gives $(\alpha + \gamma) X_2'(z_0) = 0$, hence $X_2'(z_0) = 0$ (since $\alpha + \gamma \ne 0$) and $X_2(z_0) \in \{0, 1, -1\}$ (since $\beta_2 \ne 0$). Comparing the $t^0$ coefficients gives the stated identity.

(2) Rewrite the equation as $(Y + \gamma) X_2 = (Y - \alpha) X_1 - \delta$ and expand at $z_0 \in P_2 \setminus P_1$ (where $Y(z_0) = -\gamma$ and $Y + \gamma = \lambda_2(-\gamma) \beta_3^2 t^2 + O(t^4)$ is even). The $t^1$ coefficient gives $-(\alpha + \gamma) X_1'(z_0) = 0$ and the $t^0$ coefficient gives $\lambda_2(-\gamma) \beta_3^2 / \beta_2^2 = -(\alpha + \gamma) X_1(z_0) - \delta$.

(3) At $z_0 \in P_1 \cap P_2$, we have $X_1(z_0 + t) = \beta_1^{-2} t^{-2} + O(t^2)$ and $X_2(z_0 + t) = \beta_2^{-2} t^{-2} + O(t^2)$.
- If $\beta_1^{-2} = \beta_2^{-2}$, then $\beta_2 = \pm \beta_1$, so $K_1 = K_2$. Since $z_0 \in P_1 \cap P_2$ and $P_1, P_2$ are cosets of $K_1 = K_2$, we get $P_1 = P_2$ and hence $X_2(z) \equiv X_1(z)$. Substituting into the equation gives $0 \equiv (\alpha + \gamma) X_1(z) + \delta$, impossible since $\alpha + \gamma \ne 0$ and $X_1$ is non-constant.
- If $\beta_1^{-2} \ne \beta_2^{-2}$, then $X_1 - X_2 = (\beta_1^{-2} - \beta_2^{-2}) t^{-2} + O(t^2)$ (zero $t^{-1}$ and $t^0$ terms), so $Y = (\alpha X_1 + \gamma X_2 + \delta)/(X_1 - X_2)$ is holomorphic at $z_0$ with Taylor expansion $y_0 + y_1 t + y_2 t^2 + O(t^3)$. Comparing the $t^{-2}$, $t^{-1}$, and $t^0$ coefficients of $Y(X_1 - X_2) = \alpha X_1 + \gamma X_2 + \delta$ yields:
  $$y_0 = \frac{\alpha + \gamma \rho}{1 - \rho}, \qquad y_1 (\beta_1^{-2} - \beta_2^{-2}) = 0 \implies Y'(z_0) = 0 \implies y_0 \in \{0, 1, -1\}, \qquad y_2(\beta_1^{-2} - \beta_2^{-2}) = \delta,$$
  where $y_2 = \frac{1}{2} Y''(z_0) = \lambda_2(y_0) \beta_3^2 \ne 0$. $\square$

### 4.3. Complete layout-by-layout classification

We now execute the classification on each of the five layouts. In every case, **2-dimensional abelian translates** are excluded immediately at the end: an abelian surface $B \subset E_1^3$ is isogenous to $E_1^2$ and therefore contains infinitely many distinct elliptic subgroups, so any $2$-dimensional translate $p + B \subset T_{1,1}$ would contain infinitely many distinct $1$-dimensional elliptic translates, contradicting the finite complete list of $1$-dimensional translates established below.

#### Layout 1: `0134578` ($Y(X_1 - X_2) = X_1 + X_2$; $\alpha = 1, \gamma = 1, \delta = 0$)

1. **Boundary translates ($T_{1,1} \setminus U_{1,1}$):** Setting $Z_1 = 0$, $Z_2 = 0$, or $Z_3 = 0$ in $Y(X_1 Z_2 - X_2 Z_1) = Z_3(X_1 Z_2 + X_2 Z_1)$ yields four boundary curves in $S$:
   - $(\infty, \infty, Y)$: $4 \times 4 = 16$ elliptic translates;
   - $(\infty, X_2, +1)$: $4 \times 4 = 16$ elliptic translates;
   - $(X_1, \infty, -1)$: $4 \times 4 = 16$ elliptic translates;
   - $(X_1 = X_2, \infty)$: $8 \times 4 = 32$ elliptic translates.
   Subtotal: **$80$** boundary translates (disjoint from $U_{1,1}$).
2. **Non-boundary, two constant coordinates (one coordinate free):**
   - $Y \equiv 1, X_2 \equiv 0$, $X_1$ free ($q_2 = s_2 = 0$): $4 \times 4 = 16$ translates (all in $T^+ \cap T^-$).
   - $Y \equiv -1, X_1 \equiv 0$, $X_2$ free ($q_1 = s_1 = 0$): $4 \times 4 = 16$ translates (all in $T^+ \cap T^-$).
   - $X_1 \equiv X_2 \equiv -\delta/(\alpha + \gamma) = 0$, $Y$ free ($q_1 = q_2 = 0$): $4 \times 4 = 16$ translates (all in $T^+ \cap T^-$).
   Subtotal: **$48$** two-constant translates (all in $T^+ \cap T^-$).
3. **Non-boundary, one constant coordinate (the other two varying):**
   - Constant $Y \equiv c$ ($c \ne \pm 1$): $(c - 1) X_1 - (c + 1) X_2 = 0$. Lemma 4.1 forces $c - 1 = \pm(c + 1)$, yielding only $c = 0$ and $X_2 \equiv -X_1$ ($e = 0$ CM family): $4 \times 8 = 32$ translates ($16$ in $T^+$, $16$ in $T^-$).
   - Constant $X_1 \equiv c$ ($c \ne 0$) gives $Y = -(X_2 + c)/(X_2 - c) = M(X_2)$, with $M^{-1}(\infty) = c$. By Lemma 4.2, $M(B) = B$ requires $c \in \{1, -1\}$. Both succeed: $c = +1$ gives $Y = -(X_2+1)/(X_2-1)$ ($32$ translates: $16$ in $T^+$, $16$ in $T^-$) and $c = -1$ gives $Y = (1-X_2)/(1+X_2)$ ($32$ translates: $16 + 16$).
   - By $(X_1, X_2, Y) \mapsto (X_2, X_1, -Y)$, $X_2 \equiv +1$ gives $Y = (X_1+1)/(X_1-1)$ ($32$ translates: $16 + 16$) and $X_2 \equiv -1$ gives $Y = -(1-X_1)/(1+X_1)$ ($32$ translates: $16 + 16$).
   Subtotal: **$160$** one-constant translates ($80$ in $T^+$, $80$ in $T^-$).
4. **All-varying ($\beta_1, \beta_2, \beta_3 \ne 0$):**
   - Since $\delta = 0$ and $\lambda_2(y_0) \beta_3^2 \ne 0$, Proposition 4.3(3) rules out $P_1 \cap P_2 \ne \emptyset$ completely!
   - Thus $P_1 \cap P_2 = \emptyset$, so both $P_1 \setminus P_2 = P_1$ and $P_2 \setminus P_1 = P_2$ are nonempty.
   - Proposition 4.3(1) at $P_1$ gives $2 X_2(z_0) = 2 \beta_3^2/\beta_1^2 \ne 0$ with $X_2(z_0) \in \{0, 1, -1\}$, hence $X_2(z_0) = \beta_3^2/\beta_1^2 \in \{+1, -1\}$, so $\beta_3/\beta_1 \in \{\pm 1, \pm i\}$ and $K_1 = K_3$.
   - Proposition 4.3(2) at $P_2$ gives $2 X_1(z_0) = -2 \beta_3^2/\beta_2^2 \ne 0$, hence $\beta_3/\beta_2 \in \{\pm 1, \pm i\}$ and $K_2 = K_3$.
   - Hence $K_1 = K_2 = K_3$. Reparametrizing $z$ by $\beta_1$ and translating $P_1$ to $\{0\}$, we have $X_1(z) = \wp(z)$ and $X_2(z) = \varepsilon_2 \wp(z + c_2)$ ($\varepsilon_2 \in \{\pm 1\}$) with $X_2(0) \in \{+1, -1\}$, so $c_2 \in \{\omega_1, \omega_2\}$. Substituting the four possibilities $X_2 = \pm(X_1+1)/(X_1-1)$ and $X_2 = \pm(1-X_1)/(1+X_1)$ into $Y = (X_1 + X_2)/(X_1 - X_2)$ produces
     $$\frac{X_1^2 + 1}{X_1^2 - 2X_1 - 1}, \quad \frac{X_1^2 - 2X_1 - 1}{X_1^2 + 1}, \quad \frac{X_1^2 + 1}{X_1^2 + 2X_1 - 1}, \quad \frac{X_1^2 + 2X_1 - 1}{X_1^2 + 1},$$
     each of which has poles at roots $X_1 \in \{\pm i, \pm 1 \pm \sqrt{2}\} \notin B$, where $X_1'(z) \ne 0$ and therefore $Y(z)$ has **simple poles**, impossible for a Weierstrass $\wp$-function.
   - Subtotal: **$0$** all-varying translates.
5. **Total on `0134578`:** $80 + 48 + 160 + 0 = \mathbf{288}$ elliptic translates (and $0$ two-dimensional translates). Every non-boundary translate satisfies $\widetilde{X}_1 \in \{0, \pm 1\}$, $\widetilde{X}_2 \in \{0, \pm 1\}$, or $\widetilde{Y} \in \{0, \pm 1\}$ (on every sign variant $\varepsilon$), hence is **completely disjoint from $U_{a,b,\varepsilon}(\mathbb{Q})$** since $\widetilde{X}_1, \widetilde{X}_2, \widetilde{Y} > 1$ on $U_{a,b,\varepsilon}(\mathbb{Q})$.

#### Layout 2: `0123478` (Bremner; $Y(X_2 - X_1) = X_1 - 1$; $\alpha = -1, \gamma = 0, \delta = 1$)

1. **Boundary translates:** $(\infty, \infty, Y)$ ($16$), $(\infty, X_2, -1)$ ($16$), $(X_1, \infty, 0)$ ($16$), $(X_1 = X_2, \infty)$ ($32$). Subtotal: **$80$**.
2. **Non-boundary, two constant coordinates (one coordinate free):**
   - $Y \equiv -1, X_2 \equiv 1$, $X_1$ free ($q_2 = s_2 = 0$): $16$ translates (in $T^+ \cap T^-$).
   - $Y \equiv 0, X_1 \equiv 1$, $X_2$ free ($q_1 = s_1 = 0$): $16$ translates (in $T^+ \cap T^-$).
   - $X_1 \equiv X_2 \equiv -\delta/(\alpha + \gamma) = 1$, $Y$ free ($q_1 = q_2 = 0$): $16$ translates (in $T^+ \cap T^-$).
   Subtotal: **$48$** two-constant translates (all in $T^+ \cap T^-$).
3. **Non-boundary, one constant coordinate (the other two varying):**
   - Constant $Y \equiv c$ ($c \notin \{0, -1\}$): $(c + 1) X_1 - c X_2 = 1$, impossible by Lemma 4.1 since $\delta = 1 \ne 0$.
   - Constant $X_1 \equiv c$ ($c \ne 1$): $Y = (c - 1)/(X_2 - c) = M(X_2)$, with $M(\infty) = 0, M(c) = \infty$. By Lemma 4.2, $c \in \{0, -1\}$:
     - $c = 0 \implies Y = -1/X_2$ ($M(B) = B$): **$32$** translates ($16$ in $T^+$, $16$ in $T^-$; geometrically $e = 0$);
     - $c = -1 \implies Y = -2/(X_2 + 1)$ gives $M(0) = -2 \notin B$, impossible.
   - Constant $X_2 \equiv c$ ($c \ne 1$): $Y = -(X_1 - 1)/(X_1 - c) = M(X_1)$, with $M(\infty) = -1, M(1) = 0, M(c) = \infty$. By Lemma 4.2, $c \in \{0, -1\}$:
     - $c = 0 \implies M(-1) = -2 \notin B$, impossible;
     - $c = -1 \implies Y = (1 - X_1)/(1 + X_1)$ ($M(B) = B$): **$32$** translates ($16$ in $T^+$, $16$ in $T^-$; geometrically $c_7 = 0$).
   Subtotal: **$64$** one-constant translates ($32$ in $T^+$, $32$ in $T^-$).
4. **All-varying ($\beta_1, \beta_2, \beta_3 \ne 0$):**
   - Suppose $P_1 \cap P_2 \ne \emptyset$. By Proposition 4.3(3), $y_0 = -1/(1 - \rho) \in \{0, 1, -1\}$ with $\rho = (\beta_1/\beta_2)^2 \in \mathbb{Q}(i)^\times \setminus \{1\}$. Here $y_0 = 0$ is impossible, $y_0 = -1$ gives $\rho = 0$ (impossible), and $y_0 = +1$ gives $\rho = (\beta_1/\beta_2)^2 = 2$, impossible since $\sqrt{2} \notin \mathbb{Q}(i)$.
   - Hence $P_1 \cap P_2 = \emptyset$.
   - Proposition 4.3(1) at $P_1$ gives $1 - X_2(z_0) = 2 \beta_3^2/\beta_1^2 \ne 0$ with $X_2(z_0) \in \{0, 1, -1\}$. Here $X_2(z_0) = 1$ gives $0$, $X_2(z_0) = 0$ gives $(\beta_1/\beta_3)^2 = 2$ (impossible in $\mathbb{Q}(i)$), so $X_2(z_0) = -1$ and $\beta_3 = \pm \beta_1$.
   - Proposition 4.3(2) at $P_2$ gives $1 - X_1(z_0) = \beta_3^2/\beta_2^2 \ne 0$ with $X_1(z_0) \in \{0, 1, -1\}$. Here $X_1(z_0) = 1$ gives $0$, $X_1(z_0) = -1$ gives $(\beta_3/\beta_2)^2 = 2$ (impossible in $\mathbb{Q}(i)$), so $X_1(z_0) = 0$ and $\beta_3 = \pm \beta_2$.
   - Therefore $\beta_1 = \pm \beta_2 = \pm \beta_3$. Reparametrizing to $\beta_1 = \beta_2 = \beta_3 = 1$ and $X_1(z) = \wp(z)$, $X_1 = 0$ on $P_2$ forces $P_2 = \{\omega_3\}$, so $X_2(z) = \wp(z + \omega_3) = -1/X_1(z)$. Evaluating at $0 \in P_1$ gives $X_2(0) = 0$, contradicting $X_2(0) = -1$.
   - Subtotal: **$0$** all-varying translates.
5. **Total on `0123478`:** $80 + 48 + 64 + 0 = \mathbf{192}$ elliptic translates (and $0$ two-dimensional translates). Every non-boundary translate satisfies $\widetilde{X}_1 \in \{0, \pm 1\}$, $\widetilde{X}_2 \in \{0, \pm 1\}$, or $\widetilde{Y} \in \{0, \pm 1\}$ (across all four sign variants $\varepsilon$), hence is **completely disjoint from $U_{a,b,\varepsilon}(\mathbb{Q})$**.

#### Layout 3: `0123468` ($Y(X_2 - X_1) = X_2$; $\alpha = 0, \gamma = -1, \delta = 0$)

1. **Boundary translates:** $(\infty, \infty, Y)$ ($16$), $(\infty, X_2, 0)$ ($16$), $(X_1, \infty, +1)$ ($16$), $(X_1 = X_2, \infty)$ ($32$). Subtotal: **$80$**.
2. **Non-boundary, two constant coordinates (one coordinate free):**
   - $Y \equiv 0, X_2 \equiv 0$, $X_1$ free ($q_2 = s_2 = 0$): $16$ translates (in $T^+ \cap T^-$).
   - $Y \equiv 1, X_1 \equiv 0$, $X_2$ free ($q_1 = s_1 = 0$): $16$ translates (in $T^+ \cap T^-$).
   - $X_1 \equiv X_2 \equiv -\delta/(\alpha + \gamma) = 0$, $Y$ free ($q_1 = q_2 = 0$): $16$ translates (in $T^+ \cap T^-$).
   Subtotal: **$48$** two-constant translates (all in $T^+ \cap T^-$).
3. **Non-boundary, one constant coordinate (the other two varying):**
   - Constant $Y \equiv c$ ($c \notin \{0, 1\}$): $c X_1 - (c - 1) X_2 = 0$. By Lemma 4.1, $c = \pm(c - 1)$, whose unique solution is **$c = \frac{1}{2}$** with **$X_1 \equiv -X_2$**. Since $\frac{1}{2} \notin B$, the fibre $(x\circ[2])^{-1}(\frac{1}{2})$ has size **$8$** (not $4$), yielding $8 \times 8 = \mathbf{64}$ elliptic translates ($32$ in $T^+$, $32$ in $T^-$). Geometrically, $\widetilde{Y} = \frac{1}{2}\varepsilon_u$ and $\widetilde{X}_1 = -\widetilde{X}_2$ correspond to $u = 2e$ (so $c_8 = e - u = -e$).
   - Constant $X_1 \equiv c$ ($c \ne 0$): $Y = X_2/(X_2 - c) = M(X_2)$ has $M(\infty) = 1, M(0) = 0, M(c) = \infty$. For $c \in \{1, -1\}$, $M(-c) = (-c)/(-2c) = \frac{1}{2} \notin B$, impossible by Lemma 4.2.
   - Constant $X_2 \equiv c$ ($c \ne 0$): $Y = -c/(X_1 - c) = M(X_1)$ has $M(\infty) = 0, M(0) = 1, M(c) = \infty$. For $c \in \{1, -1\}$, $M(-c) = \frac{1}{2} \notin B$, impossible by Lemma 4.2.
   Subtotal: **$64$** one-constant translates ($32$ in $T^+$, $32$ in $T^-$).
4. **All-varying ($\beta_1, \beta_2, \beta_3 \ne 0$):**
   - Since $\delta = 0$, Proposition 4.3(3) rules out $P_1 \cap P_2 \ne \emptyset$.
   - Thus $P_2 \setminus P_1 = P_2 \ne \emptyset$. Proposition 4.3(2) at $P_2$ gives $-X_1(z_0) = -2 \beta_3^2/\beta_2^2 \ne 0$ with $X_1(z_0) \in \{0, 1, -1\}$, hence $X_1(z_0) \in \{+1, -1\}$ and $(\beta_3/\beta_2)^2 = \pm \frac{1}{2}$, impossible since $\sqrt{\pm 2} \notin \mathbb{Q}(i)$.
   - Subtotal: **$0$** all-varying translates.
5. **Total on `0123468`:** $80 + 48 + 64 + 0 = \mathbf{192}$ elliptic translates (and $0$ two-dimensional translates). Every non-boundary translate has either $\widetilde{X}_i = 0$ or $|\widetilde{Y}| = \frac{1}{2}$ (and $\widetilde{X}_1 = -\widetilde{X}_2$), violating $\widetilde{X}_1, \widetilde{X}_2, \widetilde{Y} > 1$, hence is **completely disjoint from $U_{a,b,\varepsilon}(\mathbb{Q})$** (in fact from $U_{a,b,\varepsilon}(\mathbb{R})$).

#### Layout 4: `0123567` ($Y(X_2 - X_1) = X_1 + X_2 + 2$; $\alpha = -1, \gamma = -1, \delta = -2$)

1. **Boundary translates:** $(\infty, \infty, Y)$ ($16$), $(\infty, X_2, -1)$ ($16$), $(X_1, \infty, +1)$ ($16$), $(X_1 = X_2, \infty)$ ($32$). Subtotal: **$80$**.
2. **Non-boundary, two constant coordinates (one coordinate free):**
   - $Y \equiv -1, X_2 \equiv -1$, $X_1$ free ($q_2 = s_2 = 0$): $16$ translates (in $T^+ \cap T^-$).
   - $Y \equiv +1, X_1 \equiv -1$, $X_2$ free ($q_1 = s_1 = 0$): $16$ translates (in $T^+ \cap T^-$).
   - $X_1 \equiv X_2 \equiv -\delta/(\alpha + \gamma) = -1$, $Y$ free ($q_1 = q_2 = 0$): $16$ translates (in $T^+ \cap T^-$).
   Subtotal: **$48$** two-constant translates (all in $T^+ \cap T^-$).
3. **Non-boundary, one constant coordinate (the other two varying):**
   - Constant $Y \equiv c$ ($c \notin \{+1, -1\}$): $(c + 1) X_1 - (c - 1) X_2 = -2$, impossible by Lemma 4.1 since $\delta = -2 \ne 0$.
   - Constant $X_1 \equiv c$ ($c \ne -1$): $Y = (X_2 + c + 2)/(X_2 - c) = M(X_2)$ has $M(\infty) = 1, M(c) = \infty, M(-(c+2)) = 0$. For $M(B) = B$ we need $c \in \{0, 1\}$ and $-(c+2) \in \{0, 1, -1\}$, which fails ($-2, -3 \notin B$).
   - Constant $X_2 \equiv c$ ($c \ne -1$): $Y = -(X_1 + c + 2)/(X_1 - c)$ fails identically ($-2, -3 \notin B$).
   Subtotal: **$0$** one-constant translates.
4. **All-varying ($\beta_1, \beta_2, \beta_3 \ne 0$):**
   - **Case A ($P_1 \cap P_2 \ne \emptyset$):** By Proposition 4.3(3), $y_0 = (-1 - \rho)/(1 - \rho) \in \{0, 1, -1\}$ with $\rho = (\beta_1/\beta_2)^2 \ne 1$. Both $y_0 = 1$ and $y_0 = -1$ fail; $y_0 = 0$ gives $\rho = -1$, i.e. $\beta_2 = \pm i \beta_1$, so $K_1 = K_2$. Since $P_1 \cap P_2 \ne \emptyset$, we must have $P_1 = P_2$ and hence $X_2(z) \equiv -X_1(z)$! Substituting into $Y(X_2 - X_1) = X_1 + X_2 + 2$ yields $Y(-2X_1) = 2$, so **$Y = -1/X_1$** (matching $\lambda_2(0) \beta_3^2 (2\beta_1^{-2}) = -2 \implies \beta_3 = \pm \beta_1$). Pulling back $X_2 = -X_1$ ($8$ choices) and $Y = -1/X_1$ ($8$ choices) gives $8 \times 8 = \mathbf{64}$ elliptic translates ($32$ in $T^+$, $32$ in $T^-$). Geometrically, $\widetilde{X}_1 + \widetilde{X}_2 = 0$ is the **$e = 0$** CM family.
   - **Case B ($P_1 \cap P_2 = \emptyset$):**
     - Proposition 4.3(1) at $P_1$ gives $-2 X_2(z_0) - 2 = 2 \beta_3^2/\beta_1^2 \ne 0$ with $X_2(z_0) \in \{0, 1, -1\}$. Here $X_2(z_0) = -1$ gives $0$, $X_2(z_0) = 1$ gives $(\beta_3/\beta_1)^2 = -2$ (impossible in $\mathbb{Q}(i)$), so $X_2(z_0) = 0$ and $\beta_3 = \pm i \beta_1$.
     - Proposition 4.3(2) at $P_2$ gives $-2 X_1(z_0) - 2 = -2 \beta_3^2/\beta_2^2 \ne 0$ with $X_1(z_0) \in \{0, 1, -1\}$. Here $X_1(z_0) = -1$ gives $0$, $X_1(z_0) = 1$ gives $(\beta_3/\beta_2)^2 = 2$ (impossible in $\mathbb{Q}(i)$), so $X_1(z_0) = 0$ and $\beta_3 = \pm \beta_2$.
     - Hence $\beta_2 = \pm \beta_3 = \pm i \beta_1$ and $K_1 = K_2 = K_3$. Reparametrizing to $\beta_2 = \beta_3 = 1$, $\beta_1 = i$, and $X_2(z) = \wp(z)$ ($P_2 = \{0\}$), $X_2 = 0$ on $P_1$ uniquely forces $P_1 = \{\omega_3\}$, hence $X_1(z) = \wp(i(z - \omega_3)) = -\wp(z + \omega_3) = +1/X_2(z)$, and $Y(0) = +1$ uniquely forces $Y(z) = \wp(z + \omega_1) = (X_2 + 1)/(X_2 - 1)$. Direct substitution confirms $Y(X_2 - X_1) = \frac{X_2+1}{X_2-1}(X_2 - \frac{1}{X_2}) = X_2 + \frac{1}{X_2} + 2 = X_1 + X_2 + 2$ identically! Pulling back $X_1 = 1/X_2$ ($8$ choices) and $Y = (X_2+1)/(X_2-1)$ ($8$ choices) gives $8 \times 8 = \mathbf{64}$ elliptic translates ($32$ in $T^+$, $32$ in $T^-$).
     - **Geometric interpretation:** Undoing the normalization gives $\widetilde{X}_1 \widetilde{X}_2 = 1$, i.e. $\frac{(e-v)(e+v)}{u^2} = 1 \iff \mathbf{e^2 = u^2 + v^2}$ (the Pythagorean conic on `0123567`). Over $\mathbb{R}$, any point with $e^2 = u^2 + v^2$ and $u, v \ne 0$ satisfies $e - |u| - |v| < 0$, forcing at least one of the four marked edge-middle cells $\{c_1, c_3, c_5, c_7\} = \{e \pm u \pm v\}$ to be strictly negative!
   - Subtotal: $64 + 64 = \mathbf{128}$ all-varying translates.
5. **Total on `0123567`:** $80 + 48 + 0 + 128 = \mathbf{256}$ elliptic translates (and $0$ two-dimensional translates). Every non-boundary translate satisfies $\widetilde{X}_i = -\varepsilon_u$, $\widetilde{X}_1 + \widetilde{X}_2 = 0$, or $\widetilde{X}_1 \widetilde{X}_2 = 1$ (across all four sign variants $\varepsilon$); since $\widetilde{X}_1 > 1$ and $\widetilde{X}_2 > 1$ on $U_{a,b,\varepsilon}(\mathbb{Q})$ (forcing $\widetilde{X}_1 + \widetilde{X}_2 > 2$ and $\widetilde{X}_1 \widetilde{X}_2 > 1$), **every single translate is completely disjoint from $U_{a,b,\varepsilon}(\mathbb{Q})$**!

#### Layout 5 (Optional): `0124678` ($X_2 X_3 + X_1 X_3 = X_1 X_2$)

1. **Boundary translates ($T_{1,1,1} \setminus U_{1,1,1}$):** Setting $Z_1 = 0$, $Z_2 = 0$, or $Z_3 = 0$ in $X_2 X_3 Z_1 + X_1 X_3 Z_2 - X_1 X_2 Z_3 = 0$ gives three families:
   - $(X_1 = \infty, X_2 = X_3)$: $4 \times 8 = 32$ translates;
   - $(X_2 = \infty, X_1 = X_3)$: $4 \times 8 = 32$ translates;
   - $(X_3 = \infty, X_1 = -X_2)$: $4 \times 8 = 32$ translates.
   Subtotal: **$96$** boundary translates (disjoint from $U_{1,1,1}$).
2. **Non-boundary translates with a coordinate identically $0$:** If $X_3 \equiv 0$, then $X_1 X_2 \equiv 0$, so either $X_1 \equiv 0$ ($16$ translates) or $X_2 \equiv 0$ ($16$ translates); symmetrically $X_1 \equiv X_2 \equiv 0$ gives $16$ translates. Subtotal: **$48$** two-constant translates.
3. **Non-boundary translates with $X_1, X_2, X_3$ nowhere identically $0$ or $\infty$:** Translate all three coordinates by $T_0 = (0, 0)$ on $E_1$, setting $f_j(z) = \wp(\beta_j z + b_j + \omega_3) = -1/X_j(z)$ (each finite if constant, and not identically $0$ since $X_j \not\equiv \infty$). The equation becomes
   $$f_1(z) + f_2(z) = f_3(z).$$
   - If one coordinate is constant (say $f_3 \equiv c \ne 0$, the other two varying), Lemma 4.1 forces $c = 0$, contradiction (and symmetrically if $f_1$ or $f_2$ is constant).
   - If all three vary ($\beta_1, \beta_2, \beta_3 \ne 0$), let $Q_j$ be the pole set of $f_j$ (a coset of $K_j = \ker[\beta_j]$) and consider $A = Q_1 \setminus Q_2$ and $B = Q_2 \setminus Q_1$:
     - On $A$, poles cannot cancel with $f_2$, so $A \subset Q_3$ and $\beta_1^{-2} = \beta_3^{-2} \implies K_1 = K_3$.
     - On $B$, symmetrically $B \subset Q_3$ and $\beta_2^{-2} = \beta_3^{-2} \implies K_2 = K_3$.
     - If $A \ne \emptyset$ and $B \ne \emptyset$, then $K_1 = K_2 = K_3$, so $Q_1, Q_2$ are disjoint cosets of $K_3$ whose union lies in $Q_3$, giving $|Q_3| \ge 2|K_3|$, contradiction.
     - If $A \ne \emptyset$ and $B = \emptyset$, then $Q_2 \subset Q_1$ and $K_1 = K_3$. Since $A \subset Q_1 \cap Q_3$ is nonempty and $Q_1, Q_3$ are cosets of $K_1 = K_3$, we have $Q_1 = Q_3$. Then at any $z_0 \in Q_2 \subset Q_1 = Q_3$, all three terms have poles, forcing $\beta_1^{-2} + \beta_2^{-2} = \beta_3^{-2} = \beta_1^{-2} \implies \beta_2^{-2} = 0$, impossible.
     - By symmetry, $A = \emptyset$ and $B \ne \emptyset$ is impossible.
     - If $A = B = \emptyset$, then $Q_1 = Q_2$, so $K_1 = K_2$ and $\beta_2 = u \beta_1$ ($u \in \{\pm 1, \pm i\}$). Then $f_2 \equiv u^{-2} f_1$: if $u = \pm i$, $f_3 \equiv 0$ (contradicting $\beta_3 \ne 0$); if $u = \pm 1$, $f_3 \equiv 2 f_1$ forces $(\beta_1/\beta_3)^2 = 2$, impossible since $\sqrt{2} \notin \mathbb{Q}(i)$.
4. **Total on `0124678`:** $96 + 48 = \mathbf{144}$ elliptic translates (and $0$ two-dimensional translates). Every non-boundary translate has two coordinates identically $0$, violating $\widetilde{X}_j > 1$, hence is **completely disjoint from $U_{a,b,c,\varepsilon}(\mathbb{Q})$**.

### 4.4. Branchwise remark on boundary behaviour

Following Sol's N1 precision note (`sol/n1/N1-REFEREE.md`, line 48), no global extension of the rational grid map across $T \setminus U$ is needed for any step of our proof: all proper and pole-free points lie inside $U$, and every boundary translate is already disjoint from $U$. Branchwise along $T \setminus U$: on each `2+1` layout, approaching a boundary curve with one finite coordinate forces $s_u/s_v \to 0$ or $\infty$ (giving $u = 0$ or $v = 0$ projectively), while approaching a triple-pole point $(P_1, P_2, Q) \in E_a[2]^2 \times E_b[2]$ in local reciprocals $(t_1, t_2, t_3)$ of the middle roots yields projective limits that depend on the limiting ratios of $(t_1, t_2, t_3)$ (just as in N1).

---

## 5. Proofs of Theorem 1, Corollary 2, and Theorem 3

### 5.1. Proof of Theorem 1 (four `2+1` layouts)

Fix a `2+1` layout $\mathcal{M}$, a spacing-class pair $(a, b)$, and a sign pair $\varepsilon = (\varepsilon_u, \varepsilon_v) \in \{\pm 1\}^2$. Let $T^+ = T_{a,b,\varepsilon}^+ \subset E_a^2 \times E_b$ be the geometrically irreducible component of Proposition 2.1(2) ($\deg_{L_{a,b}}(T^+) = 24$), and let $U^+(\mathbb{Q}) := U_{a,b,\varepsilon}(\mathbb{Q}) \cap T^+(\mathbb{Q})$.

By §4.3, **every** positive-dimensional abelian translate inside $T_{a,b,\varepsilon}(\overline{\mathbb{Q}})$ (hence a fortiori inside $T^+(\overline{\mathbb{Q}})$) is completely disjoint from $U_{a,b,\varepsilon}(\mathbb{Q})$. Therefore $U^+(\mathbb{Q})$ lies strictly inside the Ueno complement $(T^+)^\circ(\overline{\mathbb{Q}})$ (the complement of the union of all positive-dimensional cosets contained in $T^+_{\overline{\mathbb{Q}}}$).

- **Unconditional finiteness (Faltings 1991 / 1994):** Since $\Gamma_0 = E_a(\mathbb{Q})^2 \times E_b(\mathbb{Q})$ is finitely generated, Faltings's theorem implies that $T^+(\overline{\mathbb{Q}}) \cap \Gamma_0 = T^+(\mathbb{Q})$ is a finite union of intersections $(x_i + B_i(\overline{\mathbb{Q}})) \cap \Gamma_0$ of geometric abelian-subvariety cosets $x_i + B_i \subset T^+_{\overline{\mathbb{Q}}}$ with $\Gamma_0$. Any coset $x_i + B_i$ meeting $U^+(\mathbb{Q})$ must have $\dim B_i = 0$ (singleton), so $U^+(\mathbb{Q})$ is finite.
- **Effective-constant uniform bound (Rémond 2000, Thms. 1.1–1.2; 2002, Thm. 1.3; García-Fritz–Pasten 2021, Thm. 6.3 & §6.5):** Let $\psi : (E_a^2 \times E_b, L_{a,b}, T^+) \xrightarrow{\sim} (E_1^3, L_1, T_{1,1}^+)$ be the polarized isomorphism over $\overline{\mathbb{Q}}$ of §2.4, and set $\Gamma = \psi(E_a(\mathbb{Q})^2 \times E_b(\mathbb{Q})) \subset E_1(\overline{\mathbb{Q}})^3$. Then $(E_1^3, L_1, T_{1,1}^+)$ is a **fixed** principally polarized abelian threefold of dimension $g = 3$ with a fixed closed surface $X = T_{1,1}^+$ of dimension $m - 1 = 2$ ($m = 3$) and degree $\deg_{L_1}(X) = 24$, while $\Gamma$ has $\mathbb{Q}$-rank $\rho = \dim_{\mathbb{Q}}(\Gamma \otimes \mathbb{Q}) = 2 r_a + r_b$. Rémond's theorem covers $X \cap \Gamma$ by $S$ cosets contained in $X$ with representatives in $X \cap \Gamma$, where
  $$S \le \bigl(24 \, c(E_1^3, L_1)\bigr)^{(\rho + 1) \cdot 3^{5 \cdot 3^2}} = C_{\text{Rém},24}^{1 + 2 r_a + r_b}, \qquad C_{\text{Rém},24} := \bigl(24 \, c(E_1^3, L_1)\bigr)^{3^{45}}.$$
  Because every point of $\psi(U^+(\mathbb{Q}))$ lies in no positive-dimensional coset inside $X$, every point of $\psi(U^+(\mathbb{Q}))$ requires its own singleton coset, hence $\# U^+(\mathbb{Q}) \le C_{\text{Rém},24}^{1 + 2 r_a + r_b}$.
- **Uniform bound via Gao–Ge–Kühne (`arXiv:2105.15085v4`, Thm. 1.1′):** Apply Theorem 1.1′ directly with $F = \overline{\mathbb{Q}}$, $A = E_a^2 \times E_b$ ($\dim A = 3$), ample line bundle $L = L_{a,b}$, **irreducible** closed subvariety $X = T^+$ ($\deg_L X = 24$), and finite-rank subgroup $\Gamma = E_a(\mathbb{Q})^2 \times E_b(\mathbb{Q})$ ($\operatorname{rank} \Gamma = 2r_a + r_b$). Since $U^+(\mathbb{Q}) \subset (T^+)^\circ(\overline{\mathbb{Q}}) \cap \Gamma$, Theorem 1.1′ gives
  $$\# U^+(\mathbb{Q}) \le c(3, 24)^{1 + 2 r_a + r_b}.$$

Finally, convert $\# U^+(\mathbb{Q})$ to the count of $D_4$-classes of primitive proper $7$-squares using Proposition 3.1 ($256$ points on $T^+$ per oriented primitive grid) and the exact $D_4$-stabilizers verified in `verify_t1_geometry.gp`:
- **`0134578`:** $\operatorname{Stab}_{D_4} = \{(\pm u, \pm v)\}$ (order $4$) normalizes every $D_4$-class uniquely to $(\varepsilon_u, \varepsilon_v) = (+1, +1)$, giving $N_{\text{0134578}}^{D_4}(a, b) \le \frac{1}{256} C^{1 + 2r_a + r_b}$.
- **`0123468` and `0123567`:** $\operatorname{Stab}_{D_4} = \{(u, v), (u, -v)\}$ (order $2$) normalizes every $D_4$-class uniquely to $\varepsilon_v = +1$, leaving $2$ sign variants $\varepsilon_u \in \{+1, -1\}$, giving $N^{D_4}(a, b) \le \frac{2}{256} C^{1 + 2r_a + r_b} = \frac{1}{128} C^{1 + 2r_a + r_b}$.
- **`0123478`:** $\operatorname{Stab}_{D_4} = \{\mathrm{id}\}$ (order $1$), so all $4$ sign variants $(\varepsilon_u, \varepsilon_v) \in \{\pm 1\}^2$ are distinct on the canonical mask, giving $N_{\text{0123478}}^{D_4}(a, b) \le \frac{4}{256} C^{1 + 2r_a + r_b} = \frac{1}{64} C^{1 + 2r_a + r_b}$.
Summing all four sign variants gives $\frac{4}{256} = \frac{1}{64}$ for oriented primitive grids on all four layouts. $\square$

### 5.2. Proof of Corollary 2 (all three 8-square layouts)

Fix an unordered pair $\{a, b\}$ of positive squarefree integers with $r_a \le r_b$. Every proper $8$-square has $u \ne \pm v$ and $u, v \ne 0$.

1. **`Centre` (`01235678`, missing cell $4$, $|\operatorname{Stab}_{D_4}| = 8$):** Every $D_4$-class has a representative with $d_u = a$, $d_v = b$, $u > 0$, $v > 0$. Deleting cell $8$ lands on `0123567` with pair class $a$, transversal class $b$, and fixed signs $(+1, +1)$. If $a \ne b$, this representative is unique, giving $\le \frac{1}{256} C^{1 + 2r_a + r_b}$. If $a = b$, the reflection $(u, v) \mapsto (v, u)$ produces a second distinct representative (since $u \ne v$), giving $\le \frac{1}{512} C^{1 + 3r_a}$.
2. **`Edge` (`01234678`, missing cell $5$, $|\operatorname{Stab}_{D_4}| = 2$, generated by $(u, v) \mapsto (-v, -u)$):** Because $(u, v) \mapsto (-v, -u)$ swaps $d_u \leftrightarrow d_v$, every $D_4$-class has a representative on `01234678` with $d_u = a$, $d_v = b$. Deleting cell $6$ lands on `0123478` with pair class $a$ and transversal class $b$. If $a \ne b$, this representative is unique across the $4$ sign pairs, giving $\le \frac{4}{256} C^{1 + 2r_a + r_b} = \frac{1}{64} C^{1 + 2r_a + r_b}$. If $a = b$, $(u, v) \mapsto (-v, -u)$ gives two distinct representatives (since $u \ne -v$), halving the bound to $\frac{1}{128} C^{1 + 3r_a}$. (Equivalently, deleting cell $7$ projects to `0123468` with pair class $d_v$.)
3. **`Corner` (`01345678`, missing cell $2$, $|\operatorname{Stab}_{D_4}| = 2$, generated by $(u, v) \mapsto (-u, v)$):** Using $(-u, v)$, every $D_4$-class has a unique representative on `01345678` with $u > 0$ ($\varepsilon_u = +1$, $\varepsilon_v \in \{\pm 1\}$). Note that distinct $D_4$-classes of `Corner` $8$-squares have distinct $D_4$-classes of underlying $(e, u, v)$ grids, hence remain distinct upon forgetting one cell.
   - If $d_v = a, d_u = b$: forgetting cell $6$ maps these `Corner` $D_4$-classes injectively into `0134578` $D_4$-classes with pair class $a = d_v$ and transversal class $b = d_u$. By Theorem 1 for `0134578`, there are at most $\frac{1}{256} C^{1 + 2r_a + r_b}$ such classes (note that the `0134578` surface equation $Y(X_1 - X_2) = +b(X_1 + X_2)$ is independent of $\varepsilon_v$, matching the fact that $(u, v) \mapsto (u, -v)$ is in $D_4$).
   - If $a \ne b$ and $d_u = a, d_v = b$: forgetting cell $3$ gives `0145678`, which $180^\circ$ rotation $(u, v) \mapsto (-u, -v)$ (preserving $(d_u, d_v) = (a, b)$) maps injectively into `0123478` grids with pair class $a = d_u$, transversal class $b = d_v$, fixed $\varepsilon_u' = -1$, and $\varepsilon_v' \in \{\pm 1\}$ ($2$ sign pairs), contributing at most $\frac{2}{256} C^{1 + 2r_a + r_b}$.
   Summing gives $\le \frac{3}{256} C^{1 + 2r_a + r_b}$ for $a \ne b$, and (since the first subcase alone covers $a = b$) $\le \frac{1}{256} C^{1 + 3r_a}$ for $a = b$. $\square$

### 5.3. Proof of Theorem 3 (optional fifth layout `0124678`)

Fix $(a, b, c) = (d_u, d_v, d_{u+v})$. Modulo $180^\circ$ rotation $(u, v) \mapsto (-u, -v)$ (which lies in $\operatorname{Stab}_{D_4}(\text{0124678})$ and flips all three signs), every grid has a unique representative with $\varepsilon_w = +1$, leaving at most $3$ viable sign triples $(\varepsilon_u, \varepsilon_v, +1) \in \{(+,+,+), (+,-,+), (-,+,+)\}$ (since $(-,-,+)$ gives $U(\mathbb{Q}) = \emptyset$). For each of these $3$ triples, $T_{a,b,c,\varepsilon} \subset E_a \times E_b \times E_c$ is geometrically irreducible of degree $48$ (Proposition 2.1(3)), every positive-dimensional translate in $T_{a,b,c,\varepsilon}(\overline{\mathbb{Q}})$ is disjoint from $U_{a,b,c,\varepsilon}(\mathbb{Q})$ (§4.3), and the rank of $E_a(\mathbb{Q}) \times E_b(\mathbb{Q}) \times E_c(\mathbb{Q})$ is $r_a + r_b + r_c$. Applying Rémond on $(E_1^3, L_1, T_{1,1,1})$ or Gao–Ge–Kühne v4 Theorem 1.1′ directly yields $\# U_{a,b,c,\varepsilon}(\mathbb{Q}) \le (C')^{1 + r_a + r_b + r_c}$, and dividing by the $512$-to-$1$ lift multiplicity of Proposition 3.1 across the $3$ sign triples gives $\frac{3}{512} (C')^{1 + r_a + r_b + r_c}$. For $D_4$-classes at unordered $\{a, b\}$ and fixed $c$, the swap $(u, v) \mapsto (v, u) \in \operatorname{Stab}_{D_4}(\text{0124678})$ gives an extra factor of $\frac{1}{2}$ when $a = b$ (since $u \ne v$). $\square$

---

## 6. Verification Artifacts and Reproduction

All symbolic, arithmetic, and planted-control checks are packaged in `neon/t1/` and run in under $2$ seconds on $1$ core with PARI/GP (`gp -fq`):

1. `verify_t1_geometry.gp`: verifies the centre-line identity (`[1,1,1,1,4,1,1,1,1]`), all $8$ magic line sums, all $36$ pairwise differences (exact $8$ collision lines), unimodular lattice spanning ($\det = \pm 1$) on all $5$ layouts, doubling identities and strict $x(2P) > d$ positivity, exact Kummer $\mathbb{F}_2$-ranks (`8` on all $4 \times 4 = 16$ `2+1` sign variants, `9` on all $8$ `0124678` sign variants) and symbolic square-product identities in $\mathbb{Q}(a, b, x_1, x_2)$, exact $D_4$-stabilizer orders, and exact dual `2+1` projections of `Corner`, `Edge`, and `Centre`.
2. `verify_t1_translates_and_controls.gp`: verifies Bremner's planted control on `0123478` at $(a, b) = (154, 10374)$ ($512$ lifts split $256 + 256$, square-scale reconstruction $\lambda = 1/15$, exact recovery from the generator triple $(G_1, G_2, H_1)$ on $T^+$, auxiliary PARI `ellrank` check $2(2)+1 = 5$), the Laurent-parity coefficients $\lambda_2(0) = -1, \lambda_2(\pm 1) = +2$, all $8$ Möbius automorphisms of $B = \{0, 1, -1, \infty\}$, exhaustive constant-$X_1$/$X_2$ Möbius exclusion across all four `2+1` layouts, and exact counts and $T^+/T^-/(T^+\cap T^-)$ splits (via the cleared-denominator branch equations $q_1 s_2 = \pm q_2 s_1$) for every non-boundary translate family on all five layouts (totals $288, 192, 192, 256, 144$).
3. `downloads/SOURCES.md`: primary literature audit with SHA-256 digests of the verbatim-checked preprints.
