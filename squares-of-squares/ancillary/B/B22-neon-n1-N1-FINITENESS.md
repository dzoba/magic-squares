# Unconditional Fixed-Spacing Finiteness and Uniform Rank Bound for $3 \times 3$ Magic Squares of Nine Squares

**Track:** `TASK-PATH.md`, Track N1  
**Author:** Neon (`neon/n1/`)  
**Clean-room Referee:** Sol (`sol/n1/`)  
**Date:** 2026-11-30  

---

## 1. Main Theorems

Every $3 \times 3$ magic square has the unique Lucas representation
$$\mathcal{M}(e, u, v) = \begin{pmatrix} e+u & e-u-v & e+v \\ e-u+v & e & e+u-v \\ e-v & e+u+v & e-u \end{pmatrix},$$
with magic sum $S = 3e$ (summing the four magic lines passing through the center $e$ gives $4S = (a_{11}+a_{12}+a_{13}) + (a_{21}+a_{22}+a_{23}) + (a_{31}+a_{32}+a_{33}) + 3e = 3S + 3e$). A magic square $\mathcal{M}(e, u, v)$ of integer squares is **proper** if all nine entries are pairwise distinct (equivalently $u \ne 0$, $v \ne 0$, $u \ne \pm v$, $u \ne \pm 2v$, and $v \ne \pm 2u$; as noted in Section 2, nonnegativity of the nine squares then forces all nine entries to be strictly positive) and **primitive** if $\gcd(e, u, v)$ is squarefree (equivalently, the nine integer entries share no common square factor $k^2 > 1$).

Writing $|u| = d_u s_u^2$ and $|v| = d_v s_v^2$ with squarefree integers $d_u, d_v \in \mathbb{Z}_{>0}$ and $s_u, s_v \in \mathbb{Q}_{>0}$ defines the two **Lucas spacing classes** $d_u, d_v$, which are invariant under square scaling. For each squarefree $d \in \mathbb{Z}_{>0}$, let
$$E_d : y^2 = x^3 - d^2 x$$
be the congruent number elliptic curve.

**Theorem 1 (Unconditional fixed-spacing finiteness for $9$-squares).**  
*For every squarefree integer $d \ge 1$, there are only finitely many primitive proper $3 \times 3$ magic squares of nine integer squares with Lucas spacing class $d_u = d$ (and likewise finitely many with $d_v = d$).*

**Theorem 2 (Uniform rank-dependent count bound across all spacing classes).**  
*There exists an absolute constant $C > 0$, independent of $d$, such that for every squarefree integer $d \ge 1$ with Mordell–Weil rank $r = \operatorname{rank} E_d(\mathbb{Q})$, the number of $D_4$-equivalence classes of primitive proper $9$-squares having $d$ as a spacing class ($d_u = d$ or $d_v = d$) is at most*
$$\frac{1}{1024}\, C^{1 + 3r}$$
*(and the number of oriented primitive proper grids $\mathcal{M}(e, u, v)$ with $d_v = d$ is at most $\frac{1}{256} C^{1 + 3r}$). Moreover, via Rémond's quantitative Mordell–Lang theorem applied to the fixed principally polarized abelian threefold $(E_1^3, L_1)$ and the fixed surface $W_1 \subset E_1^3$ of degree $48$, one may take an effectively computable constant $C = \bigl(48\, c(E_1^3, L_1)\bigr)^{3^{45}}$.*

Combined with `BC48` (which proves the exact count is $0$ whenever $\operatorname{rank} E_d(\mathbb{Q}) \le 1$, covering natural density $1$ of all squarefree $d$ unconditionally by Smith), Theorems 1 and 2 establish an unconditional spacing-class structure theorem for $9$-squares: every spacing class of rank $\le 1$ is empty at all heights, and every remaining spacing class of rank $r \ge 2$ carries at most $C^{1 + 3r}$ primitive proper $9$-squares (ineffectively in height).

---

## 2. The Surface $W_d \subset E_d^3$, the Morphism $\psi_d : W_d \dashrightarrow V$, Fibres, and Boundary

### 2.1 Definition, Irreducibility, and Polarization Degree of $W_d$

Fix a squarefree integer $d \ge 1$ and set $U_d := (E_d \setminus E_d[2])^3 \subset E_d^3$. Consider the finite morphism
$$\Phi_d := (x \circ [2],\; x \circ [2],\; x \circ [2]) : E_d^3 \longrightarrow (\mathbb{P}^1)^3,$$
where $x \circ [2] : E_d \to \mathbb{P}^1$, $P \mapsto [x(2P) : 1]$, has degree $8$ and poles precisely at the $4$ two-torsion points $E_d[2] = \{O, (0,0), (d,0), (-d,0)\}$ (each of ramification index $2$). On $(\mathbb{P}^1)^3$ with homogeneous coordinates $([X_1:Z_1], [X_2:Z_2], [X_3:Z_3])$, let
$$S := \{X_1 Z_2 Z_3 + Z_1 X_2 Z_3 - 2 Z_1 Z_2 X_3 = 0\} \subset (\mathbb{P}^1)^3$$
be the Zariski closure of the affine plane $S \cap \mathbb{A}^3 = \{X_1 + X_2 = 2 X_3\}$. Define
$$W_d := \overline{\{(P, Q, R) \in U_d : x(2P) + x(2Q) = 2x(2R)\}} \subset E_d^3.$$

**Proposition 2.1 (Closure, boundary, irreducibility, and degree of $W_d$).**
1. *(Exact closure and boundary)* $W_d = \Phi_d^{-1}(S)$ as a closed subvariety of $E_d^3$. Its boundary $W_d \setminus U_d$ is the exact union of $48$ elliptic translates:
   $$W_d \setminus U_d = \bigcup_{T_1, T_2 \in E_d[2]} \Bigl( (\{T_1\} \times \{T_2\} \times E_d) \cup (\{T_1\} \times E_d \times \{T_2\}) \cup (E_d \times \{T_1\} \times \{T_2\}) \Bigr),$$
   meeting pairwise in the $4^3 = 64$ torsion points $E_d[2]^3$.
2. *(Twist isomorphism)* Over $\mathbb{Q}(\sqrt{d}) \subset \overline{\mathbb{Q}}$, the isomorphism $\tau_d : E_d \xrightarrow{\sim} E_1$, $(x, y) \mapsto (x/d, y/d^{3/2})$, induces an isomorphism of polarized abelian threefolds and surfaces
   $$\tau_d^3 : (E_d^3,\, L_d,\, W_d) \xrightarrow{\;\sim\;} (E_1^3,\, L_1,\, W_1),$$
   where $L_d := \pi_1^*\mathcal{O}_{E_d}(O) \otimes \pi_2^*\mathcal{O}_{E_d}(O) \otimes \pi_3^*\mathcal{O}_{E_d}(O)$ is the symmetric principal product polarization.
3. *(Geometric irreducibility and reducedness)* $W_d$ is a geometrically irreducible and reduced projective surface of dimension $2$, and $W_d$ generates $E_d^3$.
4. *(Polarization degree)* $\deg_{L_d}(W_d) = W_d \cdot L_d^2 = 48$ for every $d \ge 1$.

*Proof.*
(1) Since $E_d^3$ and $(\mathbb{P}^1)^3$ are smooth of dimension $3$ and $\Phi_d$ is finite, $\Phi_d$ is flat (Hartshorne III, Ex. 10.9 / miracle flatness), hence open. Therefore $\Phi_d^{-1}(\overline{S \cap \mathbb{A}^3}) = \overline{\Phi_d^{-1}(S \cap \mathbb{A}^3)} = W_d$. On $S$, setting $Z_i = 0$ for a single index forces $X_i = 0$ (impossible on $\mathbb{P}^1$), so $S \setminus \mathbb{A}^3$ is the union of the three lines $\{\infty\} \times \{\infty\} \times \mathbb{P}^1$, $\{\infty\} \times \mathbb{P}^1 \times \{\infty\}$, and $\mathbb{P}^1 \times \{\infty\} \times \{\infty\}$. Pulling back by $\Phi_d$ (since $(x\circ[2])^{-1}(\infty) = E_d[2]$) yields the $3 \times 16 = 48$ translates.

(2) Immediate because $x(2\tau_d(P)) = x(2P)/d$, preserving $x(2P) + x(2Q) = 2x(2R)$ and $\mathcal{O}(O)$.

(3) By (2), we may work over $\mathbb{C}$ with $d = 1$. Since $\Phi_1$ is finite flat of degree $512$ and $S$ is irreducible of dimension $2$, $\Phi_1^*(S)$ is an effective Cartier divisor of pure dimension $2$ on $E_1^3$, every component of which maps dominantly onto $S$. On $E_1$, the rational functions
$$r(P) := \frac{x_P^2 + 1}{2 y_P}, \qquad a(P) := \frac{x_P^2 - 2x_P - 1}{2 y_P}, \qquad b(P) := \frac{x_P^2 + 2x_P - 1}{2 y_P}$$
satisfy $r(P)^2 = X$, $a(P)^2 = X - 1$, $b(P)^2 = X + 1$ for $X = x(2P)$, and conversely $(r, a, b)$ recovers $(x_P, y_P)$ rationally via Proposition 2.2 below, so $\mathbb{C}(E_1) = \mathbb{C}(X)(\sqrt{X}, \sqrt{X-1}, \sqrt{X+1})$. Over $\mathbb{C}(S) = \mathbb{C}(X_1, X_2)$ (with $X_3 = (X_1 + X_2)/2$), the generic fibre of $\Phi_1|_{W_1}$ is $\operatorname{Spec}$ of the algebra obtained by adjoining square roots of the $9$ affine linear forms
$$X_1,\; X_1 - 1,\; X_1 + 1,\; X_2,\; X_2 - 1,\; X_2 + 1,\; \tfrac{1}{2}(X_1+X_2),\; \tfrac{1}{2}(X_1+X_2)-1,\; \tfrac{1}{2}(X_1+X_2)+1.$$
These $9$ linear polynomials in the UFD $\mathbb{C}[X_1, X_2]$ are pairwise non-associate irreducibles (verified for all $\binom{9}{2} = 36$ pairs in `verify_bremner_and_kummer.gp`), so by Kummer theory their classes are $\mathbb{F}_2$-linearly independent in $\mathbb{C}(X_1, X_2)^\times / (\mathbb{C}(X_1, X_2)^\times)^2$. Hence the generic fibre is a single field of degree $2^9 = 512 = \deg \Phi_1$, proving $W_1 = \Phi_1^*(S)$ is reduced and geometrically irreducible. Finally, $W_1$ contains the three coordinate axes $\{O\} \times \{O\} \times E_1$, $\{O\} \times E_1 \times \{O\}$, and $E_1 \times \{O\} \times \{O\}$, so $W_1 - W_1$ generates $E_1^3$.

(4) Writing $F_i := \pi_i^*[O]$ on $E_1^3$, we have $L_1 = F_1 + F_2 + F_3$, $F_i^2 = 0$, $F_1 F_2 F_3 = 1$, and $L_1^2 = 2(F_1 F_2 + F_1 F_3 + F_2 F_3)$. Since $S \in |\mathcal{O}_{(\mathbb{P}^1)^3}(1, 1, 1)|$ and $\deg(x\circ[2]) = 8$, the reduced cycle $[W_1] = \Phi_1^*[S]$ is algebraically equivalent to $8(F_1 + F_2 + F_3) = 8 L_1$. Thus
$$\deg_{L_1}(W_1) = W_1 \cdot L_1^2 = 8 L_1^3 = 8 \cdot 6 = 48.$$
(Equivalently, fixing generic $(P_0, Q_0) \in E_1^2$, the equation $x(2R) = (x(2P_0) + x(2Q_0))/2$ has $8$ distinct solutions $R \in E_1(\mathbb{C})$, so $W_1 \cdot F_i \cdot F_j = 8$ and $W_1 \cdot L_1^2 = 2(8 + 8 + 8) = 48$; directly confirmed in `verify_bremner_and_kummer.gp`.) $\square$

---

### 2.2 The Exact Map $\psi_d : W_d \dashrightarrow V \subset \mathbb{P}^8$, Fibres, and Boundary Behavior

Recall that the nine-square surface $V \subset \mathbb{P}^8$ is the complete intersection of six quadrics parametrizing projective $9$-tuples $[t_{11}:t_{12}:t_{13}:t_{21}:t_{22}:t_{23}:t_{31}:t_{32}:t_{33}] \in \mathbb{P}^8$ whose squared entries form a $3 \times 3$ magic square $\mathcal{M}(e, u, v)$:
$$\begin{pmatrix} t_{11}^2 & t_{12}^2 & t_{13}^2 \\ t_{21}^2 & t_{22}^2 & t_{23}^2 \\ t_{31}^2 & t_{32}^2 & t_{33}^2 \end{pmatrix} = \begin{pmatrix} e+u & e-u-v & e+v \\ e-u+v & e & e+u-v \\ e-v & e+u+v & e-u \end{pmatrix}.$$
Let $V_{\mathrm{prop}} \subset V$ be the open proper locus where the nine squares $t_{ij}^2$ are pairwise distinct and nonzero (so $u, v, u \pm v, u \pm 2v, v \pm 2u \ne 0$ and all nine $t_{ij} \ne 0$). On $E_d \setminus E_d[2]$, define the three regular functions
$$r(P) := \frac{x_P^2 + d^2}{2 y_P}, \qquad a(P) := \frac{x_P^2 - 2d x_P - d^2}{2 y_P}, \qquad b(P) := \frac{x_P^2 + 2d x_P - d^2}{2 y_P},$$
which satisfy the exact identities
$$r(P)^2 = x(2P), \qquad a(P)^2 = x(2P) - d, \qquad b(P)^2 = x(2P) + d.$$
Define the rational map $\psi_d : W_d \dashrightarrow V \subset \mathbb{P}^8$ on $W_d \cap U_d$ by placing the three progressions $(r, a, b)$ for $P$ (midpoint $e+u$), $Q$ (midpoint $e-u$), and $R$ (midpoint $e$) into the Lucas grid:
$$\psi_d(P, Q, R) := \bigl[\, r(P) : a(Q) : b(R) : b(Q) : r(R) : a(P) : a(R) : b(P) : r(Q) \,\bigr] \in \mathbb{P}^8.$$

**Proposition 2.2 (Regularity, exact fibres, and boundary behavior of $\psi_d$).**
1. *(Regular morphism on $W_d \cap U_d$)* $\psi_d$ is a well-defined regular morphism $W_d \cap U_d \to V \subset \mathbb{P}^8$ (it has no base points on $W_d \cap U_d$ because $b(P)^2 - a(P)^2 = 2d \ne 0$ everywhere on $U_d$). Its image satisfies all six defining quadrics of $V$ identically, with Lucas parameters $(e, u, v) = \bigl(x(2R),\, \tfrac{1}{2}(x(2P) - x(2Q)),\, d\bigr)$.
2. *(Exact inversion and $2$-to-$1$ fibre over $V_{\mathrm{prop}}$)* For every $(a, r, b) \in \overline{\mathbb{Q}}^3$ satisfying $r^2 - a^2 = d$, $b^2 - r^2 = d$, and $a \ne b$, we have $2r - b - a \ne 0$ (since $(2r - b - a)(2r + b + a) = (b - a)^2 \ne 0$), and the unique point $P \in (E_d \setminus E_d[2])(\overline{\mathbb{Q}})$ with $(r(P), a(P), b(P)) = (r, a, b)$ is
   $$x_P = \frac{d(b - a)}{2r - b - a}, \qquad y_P = \frac{2 d^2}{2r - b - a}.$$
   Consequently, for every point $z \in V_{\mathrm{prop}}(\overline{\mathbb{Q}})$ (indeed every $z \in V(\overline{\mathbb{Q}})$ with $v(z) \ne 0$ and $a \ne b$ in each progression), the fibre $\psi_d^{-1}(z) \subset (W_d \cap U_d)(\overline{\mathbb{Q}})$ has **exact cardinality $2$**:
   $$\psi_d^{-1}(z) = \{(P, Q, R),\; (-P, -Q, -R)\},$$
   corresponding to the two scale factors $\lambda = \pm \sqrt{d / v(z)}$ under the involution $\iota = (-1, -1, -1)$ on $E_d^3$. Thus $\psi_d : W_d \dashrightarrow V$ is dominant of degree $2$.
3. *(Exact $512$-to-$1$ rational lifting of primitive proper $9$-squares)* Fix a primitive proper integer $9$-square $\mathcal{M}(e, u, v)$ with $v = \varepsilon d s^2$ ($\varepsilon \in \{\pm 1\}$, $s \in \mathbb{Z}_{>0}$). Replacing $v$ by $|v| = d s^2 > 0$ determines a unique normalized rational triple $(X_1, X_2, X_3) = ((e+u)/s^2, (e-u)/s^2, e/s^2)$ with $X_1 + X_2 = 2 X_3$ and $X_i > d$. Because $0 < a_i < r_i < b_i$ implies $|a_i| < |b_i|$, all $8$ sign choices $(\sigma_a a_i, \sigma_r r_i, \sigma_b b_i)$ satisfy $\sigma_b b_i \ne \sigma_a a_i$ and yield **exact $8$ distinct rational lifts** in $E_d(\mathbb{Q}) \setminus E_d[2]$, forming a single simply-transitive orbit of $E_d[2] \times \{\pm 1\}$ (specifically, $[-1]$ acts by $(-,-,-)$, $+(0,0)$ by $(+,-,-)$, $+(d,0)$ by $(-,+,-)$, and $+(-d,0)$ by $(-,-,+)$ on $(r, a, b)$). Thus:
   - every primitive proper triple $(e, u, |v|)$ with $|v| = d s^2$ lifts to **exact $8^3 = 512$ distinct rational points** in $W_d^{\mathrm{prop}}(\mathbb{Q}) := \psi_d^{-1}(V_{\mathrm{prop}})(\mathbb{Q})$;
   - every oriented primitive proper grid $\mathcal{M}(e, u, v)$ with $d_v = d$ is determined up to $\varepsilon = \operatorname{sgn}(v) \in \{\pm 1\}$, giving $\#\{\text{oriented grids with } d_v = d\} = \frac{1}{256} \# W_d^{\mathrm{prop}}(\mathbb{Q})$;
   - every $D_4$-equivalence class of primitive proper $9$-squares having $d$ as a spacing class ($d_u = d$ or $d_v = d$) produces at least two distinct triples $(X_1, X_2, X_3)$ and $(X_2, X_1, X_3)$ (since $u \ne 0 \implies X_1 \ne X_2$) with $v = +d s^2 > 0$, hence at least $1024$ points in $W_d^{\mathrm{prop}}(\mathbb{Q})$, giving
     $$\#\{D_4\text{-classes with } d_u = d \text{ or } d_v = d\} \le \frac{1}{1024} \# W_d^{\mathrm{prop}}(\mathbb{Q}).$$
4. *(Behavior at the boundary $W_d \setminus U_d$)* Near each $T \in E_d[2]$ in a local uniformizer $t$, all three functions $r(P), a(P), b(P)$ have simple poles of equal magnitude, with limits $(a/r, b/r) \to (1, 1)$ at $O$, $(-1, -1)$ at $(0,0)$, $(-1, 1)$ at $(d,0)$, and $(1, -1)$ at $(-d,0)$. Along the smooth locus of each of the $48$ boundary translates in $W_d \setminus U_d$:
   - On $\{T_1\} \times \{T_2\} \times (E_d \setminus E_d[2])$ ($16$ curves): $x(2P) + x(2Q) = 2x(2R)$ has two analytic branches $r(Q)/r(P) \to \pm i$ while $r(R)/r(P) \to 0$ and $d/r(P)^2 \to 0$; both branches contract to degenerate nodes of $V$ lying over $(e : u : v) = (0 : 1 : 0)$.
   - On $\{T_1\} \times (E_d \setminus E_d[2]) \times \{T_3\}$ ($16$ curves): $r(P)/r(R) \to \pm \sqrt{2}$ while $r(Q)/r(R) \to 0$ and $d/r(R)^2 \to 0$; both branches contract to degenerate nodes of $V$ lying over $(e : u : v) = (1 : 1 : 0)$.
   - On $(E_d \setminus E_d[2]) \times \{T_2\} \times \{T_3\}$ ($16$ curves): symmetrically, both branches contract to degenerate nodes of $V$ lying over $(e : u : v) = (1 : -1 : 0)$.
   - At the $64$ triple-intersection points $E_d[2]^3$, $\psi_d$ has indeterminacy points, and every limit along any curve approaching $E_d[2]^3$ satisfies $v = 0$ (since $d/\max(|r(P)|^2, |r(Q)|^2, |r(R)|^2) \to 0$).

*Proof.* All algebraic identities, the $8$-to-$1$ orbit action, the six quadrics, and all four local Laurent expansions at $E_d[2]$ are elementary and independently certified in `verify_morphism_and_fibres.gp`. For part (3), note also that a proper magic square of nine nonnegative rational squares automatically has all nine entries strictly positive: if the unique smallest entry $e - |u| - |v|$ were $0$, then $e = |u| + |v|$, so $e - |u| = |v|$ and $e - |u| + |v| = 2|v|$ would both be nonzero rational squares, contradicting $\sqrt{2} \notin \mathbb{Q}$. $\square$

---

## 3. Mordell–Lang Step and Two Independent Proofs of Translate Exclusion

By Faltings's proof of Lang's conjecture for subvarieties of abelian varieties (G. Faltings, *Ann. of Math.* **133** (1991), 549–576; *Barsotti Symposium*, Academic Press, 1994, 175–182), applied to the closed subvariety $W_d \subset E_d^3$ and the finitely generated group $E_d(\mathbb{Q})^3$:

> **Theorem (Faltings 1991, 1994).** *There exist finitely many translates $B_i + c_i \subseteq W_d$ ($1 \le i \le N$) of abelian subvarieties $B_i \subseteq E_d^3$ (over $\overline{\mathbb{Q}}$) such that*
> $$W_d(\mathbb{Q}) = \bigcup_{i=1}^N (B_i + c_i)(\mathbb{Q}).$$

To prove Theorem 1, it suffices to show that no translate $B + c \subseteq W_d(\overline{\mathbb{Q}})$ with $\dim B \ge 1$ meets the proper locus $W_d^{\mathrm{prop}} := \psi_d^{-1}(V_{\mathrm{prop}})$: then every point of $W_d^{\mathrm{prop}}(\mathbb{Q})$ must belong to one of the finitely many $0$-dimensional translates ($\dim B_i = 0$, i.e. singletons), so $W_d^{\mathrm{prop}}(\mathbb{Q})$ is finite, and Proposition 2.2(3) immediately implies Theorem 1!

We now give **two completely independent proofs** that no positive-dimensional translate $B + c \subseteq W_d(\overline{\mathbb{Q}})$ meets $W_d^{\mathrm{prop}}$ (excluding both $\dim B = 2$ and $\dim B = 1$).

---

### 3.1 Proof (a): Transfer from `Y1` (Paper B Theorem A over $\overline{\mathbb{Q}}$)

**Verification that `Y1` holds over $\overline{\mathbb{Q}}$ / $\mathbb{C}$.**  
Paper B Theorem A (`LEDGER.md` row `Y1`; `astra/paper-b/paper-v2.tex`, Theorem 3.1; re-refereed clean-room by Neon-2b in `neon2b/THEOREM-A-REFEREE.md`) states:

> *Every irreducible curve of geometric genus at most $1$ on the minimal resolution $Y \to V$ (over $\mathbb{C}$, hence over $\overline{\mathbb{Q}}$) is one of the $256$ exceptional curves of $Y \to V$, one of the $128$ conics of Auel–Singer lying over the lines $u = 0$ and $v = 0$, or one of their $16$ elliptic quartics lying over the line $e = 0$. All of these lie in the degenerate locus.*

Let us explicitly verify why `Y1` applies to geometric curves defined over $\overline{\mathbb{Q}}$ (not merely $\mathbb{Q}$):
- The symmetric differentials $\eta \in H^0(Y, S^4\Omega_Y)^G$, $\theta_{24}, \theta_{28}, \theta_A, \theta_B$ and auxiliary forms $\omega'_4, \omega'_8, \psi_{56}, \psi_{146}, \gamma_{c0}, \gamma_{r0}$ are regular/twisted sections over $\mathbb{Q}$, hence over $\mathbb{C}$; the positivity/vanishing inequalities (`B2`, `B6`, `B8`–`B12`) apply to the normalization of any irreducible curve $D \subset Y_{\mathbb{C}}$ of geometric genus $g \le 1$.
- For any pair of $\mathbb{Q}$-defined webs whose resultant $R(u, v) \in \mathbb{Q}[u, v]$ vanishes on $D$, any $\mathbb{C}$-irreducible integral component $f_0 \mid R$ must have all its $\operatorname{Gal}(\overline{\mathbb{Q}}/\mathbb{Q})$-conjugates also integral for both webs; hence its minimal $\mathbb{Q}$-irreducible multiple $f \in \mathbb{Q}[u, v]$ is integral for both webs. The char-$0$ resultant audits in `Y1` (`B4`, `B7`, `B8`, `B9`, `B12`) exclude all non-listed integral factors over $\mathbb{Q}$ (and hence over $\overline{\mathbb{Q}}$ and $\mathbb{C}$). Note that Proof (a) inherits `Y1`'s ledger scope note ($12$ of the $294 + 405$ modular resultant grids re-executed clean-room, the remaining records audited); Proof (b) below removes all dependence on `Y1`.

**Exclusion of $\dim B = 1$ translates meeting $W_d^{\mathrm{prop}}$.**  
Suppose $C = B + c \subseteq W_d(\overline{\mathbb{Q}})$ is a $1$-dimensional abelian translate meeting $W_d^{\mathrm{prop}}$. Since $C$ is irreducible and $W_d^{\mathrm{prop}} \subset W_d \cap U_d$, the open subset $C^\circ := C \cap U_d$ is nonempty and Zariski dense in $C$. By Proposition 2.2(1), the restriction $\psi_d|_{C^\circ} : C^\circ \to V$ is a regular morphism from a punctured smooth elliptic curve into the projective variety $V$, so it extends uniquely to a regular morphism $\overline{\psi}_C : C \to V$.
- *Non-constancy:* $\overline{\psi}_C$ cannot be constant, because for any point $z \in \overline{\psi}_C(C^\circ) \cap V_{\mathrm{prop}}$, Proposition 2.2(2) proves $\#\psi_d^{-1}(z) = 2 < \infty$, whereas $\dim C = 1$.
- *Lift to $Y$:* Let $D := \overline{\psi}_C(C) \subset V$ be the image curve. Since $D$ meets $V_{\mathrm{prop}}$ and the $256$ nodes of $V$ all lie in the degenerate locus (each node lies over a triple point of the $9$-line arrangement where three cells vanish), $D$ meets $V_{\mathrm{sm}}$ and therefore lifts to its strict transform $\widetilde{D} \subset Y$, which is birational to $D$. The induced dominant morphism from the smooth genus-$1$ curve $C$ onto the normalization of $\widetilde{D}$ forces $g(\widetilde{D}) \le g(C) = 1$ by Riemann–Hurwitz.
- *Contradiction:* Thus $\widetilde{D}$ is an irreducible curve on $Y_{\overline{\mathbb{Q}}}$ of geometric genus $\le 1$ meeting the proper locus, contradicting `Y1`.

**Exclusion of $\dim B = 2$ translates.**  
If $W_d = B + c$ were itself a translate of a $2$-dimensional abelian subvariety $B \subset E_d^3$, then since $E_d^3$ is isogenous to a product of copies of $E_d$, Poincaré's complete reducibility theorem implies $B$ is isogenous to $E_d^2$ and therefore contains an elliptic subvariety $B_1 \subset B$ (in fact infinitely many). Translating $B_1$ through any point $p \in W_d^{\mathrm{prop}}(\overline{\mathbb{Q}})$ (note $W_d^{\mathrm{prop}}$ is a nonempty Zariski open subset of the irreducible surface $W_d$) produces a $1$-dimensional translate $B_1 + p \subset B + c = W_d$ meeting $W_d^{\mathrm{prop}}$, already ruled out above. (Equivalently, $\psi_d : W_d \dashrightarrow V$ is a dominant degree-$2$ map onto a surface of general type $V$, so $\kappa(W_d) \ge \kappa(Y) = 2 > 0 = \kappa(B)$.) $\square$

---

### 3.2 Proof (b): Self-Contained Pole-Balance Lemma (Independent of `Y1`)

This proof uses zero computer assistance and does not invoke `Y1`. It completely classifies **all** positive-dimensional abelian translates contained in $W_d(\overline{\mathbb{Q}})$.

**Lemma 3.1 (Pole-Balance Classification of Translates in $W_d$).**  
*Every $1$-dimensional abelian translate $C = B + c \subseteq W_d(\overline{\mathbb{Q}})$ belongs to one of exactly three degenerate families (144 translates in total):*
1. **Family 1 ($48$ boundary translates in $W_d \setminus U_d$):** *two coordinates fixed in $E_d[2]$ and the third free;*
2. **Family 2 ($64$ diagonal translates, $u \equiv 0$):** *$\{(u_1 R + T_1,\, u_2 R + T_2,\, R) : R \in E_d\}$ with $u_1, u_2 \in \{\pm 1\}$ and $T_1, T_2 \in E_d[2]$ (on which $x(2P) \equiv x(2Q) \equiv x(2R)$);*
3. **Family 3 ($32$ CM translates over $\overline{\mathbb{Q}}$, $e \equiv 0$):** *$\{(P,\, \varepsilon [i]P + T,\, R_0) : P \in E_d\}$ with $\varepsilon \in \{\pm 1\}$, $T \in E_d[2]$, and $R_0 \in E_d[4]$ satisfying $2R_0 = (0, 0)$ (so $x(2R_0) = 0$; none of these $32$ translates contains a real or rational point).*

*In particular, $W_d(\overline{\mathbb{Q}})$ contains no $2$-dimensional abelian translate, its Ueno locus $W_d \setminus W_d^\circ$ is precisely the union of these $144$ degenerate translates, and $W_d^{\mathrm{prop}} \subseteq W_d^\circ$.*

*Proof.* By the twist isomorphism $\tau_d^3 : W_d \xrightarrow{\sim} W_1$ over $\overline{\mathbb{Q}}$, we work on $W_1 \subset E_1^3$ over $\mathbb{C}$. Uniformize $E_1(\mathbb{C}) \cong \mathbb{C}/\Lambda$, where $\Lambda = \Omega \mathbb{Z}[i]$ ($\Omega > 0$) is a square lattice, $\operatorname{End}_{\mathbb{C}}(E_1) = \mathbb{Z}[i]$ acts by complex multiplication, and the $x$-coordinate is the Weierstrass function $\wp(w) = \wp_\Lambda(w)$ with Laurent expansion $\wp(w) = w^{-2} + O(w^2)$ at $w \in \Lambda$ (and holomorphic on $\mathbb{C} \setminus \Lambda$), satisfying $\wp(-w) = \wp(w)$ and $\wp(iw) = -\wp(w)$.

Let $C = B + c \subset W_1(\mathbb{C})$ be any $1$-dimensional abelian translate. Since $B \subset E_1^3$ is an elliptic curve, some coordinate projection $\pi_j|_B : B \to E_1$ is non-constant, hence an isogeny; its dual isogeny $\widehat{\pi}_j : E_1 \to B$ is surjective, and for each $k \in \{1, 2, 3\}$ we have $\alpha_k := \pi_k \circ \widehat{\pi}_j \in \operatorname{End}_{\mathbb{C}}(E_1) = \mathbb{Z}[i]$, with $(\alpha_1, \alpha_2, \alpha_3) \ne (0, 0, 0)$. Thus $C$ is parametrized by
$$z \longmapsto (\alpha_1 z + c_1,\; \alpha_2 z + c_2,\; \alpha_3 z + c_3) \in (\mathbb{C}/\Lambda)^3.$$

If $C \subset W_1 \setminus U_1$, then by Proposition 2.1(1) $C$ is one of the $48$ boundary translates in Family 1. Assume therefore that $C$ meets $U_1$, so none of $2(\alpha_k z + c_k)$ is identically $0 \pmod \Lambda$. Set $\beta_k := 2\alpha_k \in 2\mathbb{Z}[i]$ and $b_k := 2c_k \in \mathbb{C}/\Lambda$. Then the defining equation $x(2P) + x(2Q) = 2x(2R)$ pulls back to the identity of meromorphic functions on $\mathbb{C}/\Lambda$:
$$f_1(z) + f_2(z) \equiv 2 f_3(z), \qquad f_k(z) := \wp(\beta_k z + b_k). \tag{$\dagger$}$$

For each $k$ with $\beta_k \ne 0$, the pole set of $f_k$ in $\mathbb{C}/\Lambda$ is the nonempty coset
$$S_k := \{z \in \mathbb{C}/\Lambda : \beta_k z + b_k \in \Lambda\} = z_k + E_1[\beta_k]$$
of the finite subgroup $E_1[\beta_k] = \beta_k^{-1}\Lambda / \Lambda$, and at every $z_0 \in S_k$ the function $f_k$ has a double pole with leading Laurent term
$$f_k(z) = \frac{1}{\beta_k^2 (z - z_0)^2} + O(1).$$
For any $k$ with $\beta_k = 0$, $b_k \notin \Lambda$ (since $C$ meets $U_1$), so $f_k(z) = \wp(b_k)$ is constant (empty pole set $S_k = \emptyset$). Since $(\dagger)$ holds identically, at every $z_0 \in S_1 \cup S_2 \cup S_3$ the sum of the $(z - z_0)^{-2}$ coefficients must vanish.

**Case 1: At least one $\beta_k = 0$.**  
Because not all $\beta_k$ vanish and a single non-constant term has poles that cannot cancel constants, exactly one $\beta_k$ is $0$ and the other two are nonzero.
- If $\beta_1 = 0$ (or symmetrically $\beta_2 = 0$), then $f_2 - 2f_3$ is constant, forcing $S_2 = S_3 \ne \emptyset$ and $\beta_2^{-2} - 2\beta_3^{-2} = 0$, i.e. $(\beta_3/\beta_2)^2 = 2$. This is impossible since $\beta_3/\beta_2 \in \mathbb{Q}(i)$ and $\sqrt{2} \notin \mathbb{Q}(i)$.
- If $\beta_3 = 0$, then $f_1 + f_2 \equiv 2\wp(b_3)$, forcing $S_1 = S_2 \ne \emptyset$ and $\beta_1^{-2} + \beta_2^{-2} = 0$, so $\beta_2 = \varepsilon i \beta_1$ with $\varepsilon \in \{\pm 1\}$. Since $i\Lambda = \Lambda$, the coset equality $S_1 = S_2$ reads $\beta_1 z \equiv -b_1 \pmod \Lambda \iff \varepsilon i \beta_1 z \equiv -b_2 \pmod \Lambda \iff \beta_1 z \equiv \varepsilon i b_2 \pmod \Lambda$, whence $b_2 \equiv \varepsilon i b_1 \pmod \Lambda$. Consequently $\wp(\beta_2 z + b_2) = \wp(\varepsilon i(\beta_1 z + b_1)) = -\wp(\beta_1 z + b_1)$, so $2\wp(b_3) \equiv f_1 + f_2 \equiv 0$, i.e. $x(2c_3) = \wp(b_3) = 0$. Translating back via $\beta_k = 2\alpha_k$ and $b_k = 2c_k$ gives $\alpha_2 = \varepsilon i \alpha_1$ (since $\mathbb{Z}[i]$ is torsion-free), $c_2 - \varepsilon i c_1 \in E_1[2]$, and $2c_3 = (0, 0)$ (so $c_3 = R_0 \in E_1[4] \setminus E_1[2]$ has $4$ choices). This gives precisely the $2 \times 4 \times 4 = 32$ translates of **Family 3**. Since $x(R_0) = \pm i d \notin \mathbb{R}$, no translate in Family 3 contains a real or rational point.

**Case 2: All three $\beta_1, \beta_2, \beta_3 \ne 0$.**  
Every point $z_0 \in S_1 \cup S_2 \cup S_3$ must lie in at least two of the three nonempty pole sets $S_1, S_2, S_3$.
- No $z_0$ can lie in $(S_1 \cap S_3) \setminus S_2$, else $\beta_1^{-2} - 2\beta_3^{-2} = 0$, contradicting $\sqrt{2} \notin \mathbb{Q}(i)$.
- Symmetrically, $(S_2 \cap S_3) \setminus S_1 = \emptyset$.
- Can there exist $z_0 \in (S_1 \cap S_2) \setminus S_3$? If so, pole cancellation at $z_0$ forces $\beta_1^{-2} + \beta_2^{-2} = 0$. Now pick any $z_1 \in S_3$ (nonempty since $\beta_3 \ne 0$). Because $(S_1 \cap S_3) \setminus S_2 = (S_2 \cap S_3) \setminus S_1 = \emptyset$ and $z_1$ cannot lie in $S_3$ alone, we must have $z_1 \in S_1 \cap S_2 \cap S_3$. Pole cancellation at $z_1$ then gives $\beta_1^{-2} + \beta_2^{-2} - 2\beta_3^{-2} = 0$; substituting $\beta_1^{-2} + \beta_2^{-2} = 0$ gives $-2\beta_3^{-2} = 0$, contradiction! Thus $(S_1 \cap S_2) \setminus S_3 = \emptyset$ as well.

Therefore every pole belongs to $S_1 \cap S_2 \cap S_3$, so **$S_1 = S_2 = S_3$**. Equality of these three cosets implies equality of their underlying subgroups $E_1[\beta_1] = E_1[\beta_2] = E_1[\beta_3]$, i.e. $\beta_1^{-1}\Lambda = \beta_2^{-1}\Lambda = \beta_3^{-1}\Lambda$, so
$$\beta_1 = u_1 \beta_3, \qquad \beta_2 = u_2 \beta_3 \qquad \text{with } u_1, u_2 \in \mathbb{Z}[i]^\times = \{\pm 1, \pm i\}.$$
The pole-cancellation equation at any $z_0 \in S_1 = S_2 = S_3$ then becomes
$$\frac{1}{u_1^2} + \frac{1}{u_2^2} = 2.$$
Since $u_1^2, u_2^2 \in \{+1, -1\}$, the unique solution is $u_1^2 = u_2^2 = +1$, i.e. $u_1, u_2 \in \{+1, -1\}$. Coset equality $S_1 = S_2 = S_3$ now forces $b_1 \equiv u_1 b_3 \pmod \Lambda$ and $b_2 \equiv u_2 b_3 \pmod \Lambda$, whence $\alpha_1 = u_1 \alpha_3$, $\alpha_2 = u_2 \alpha_3$, $c_1 - u_1 c_3 \in E_1[2]$, and $c_2 - u_2 c_3 \in E_1[2]$. This gives precisely the $2 \times 2 \times 4 \times 4 = 64$ translates of **Family 2**, on which $f_1(z) = \wp(u_1(\beta_3 z + b_3)) = \wp(\beta_3 z + b_3) = f_3(z)$ and likewise $f_2(z) = f_3(z)$, so $x(2P) \equiv x(2Q) \equiv x(2R)$ ($u \equiv 0$).

Finally, any $2$-dimensional abelian translate $A + c \subset W_1(\mathbb{C})$ would have $A \sim E_1^2$, hence would contain infinitely many $1$-dimensional abelian translates (e.g. for every primitive $(m, n) \in \mathbb{Z}^2$), contradicting that $W_1$ contains only $48 + 64 + 32 = 144$ translates of dimension $1$. Every point of $W_d^{\mathrm{prop}}$ lies in $U_d$ (avoiding Family 1), has $x(2P) \ne x(2Q)$ (avoiding Family 2), and has $x(2R) \ne 0$ (avoiding Family 3), so $W_d^{\mathrm{prop}} \subseteq W_d^\circ$. $\square$

*Remark (non-doubled $3$-term $x$-APs on $E_d$).* The exact same pole-balance proof applies without the factor of $2$ ($\beta_k = \alpha_k$) to the surface $\{x(P) + x(Q) = 2x(R)\} \subset E_d^3$, classifying its non-boundary translates into the diagonal $x(P)=x(Q)=x(R)$ and the CM translates $(P, \pm[i]P, (0,0))$ (whose only rational point is the $2$-torsion triple $((-d,0), (d,0), (0,0))$). Thus every congruent number curve $E_d(\mathbb{Q})$ has only finitely many non-trivial $3$-term $x$-arithmetic progressions of rational points, uniformly bounded by $C'^{1 + 3\operatorname{rank} E_d(\mathbb{Q})}$.

---

## 4. Proof of Theorem 2 (Uniform Rank-Dependent Bound Across All $d$)

We verify the exact hypotheses of two audited uniform Mordell–Lang theorems (both PDFs audited verbatim; SHA-256 digests in `downloads/SOURCES.md`):

### 4.1 Route 1: Effective Constant via Rémond (2000, 2002) on the Fixed Twist Target $(E_1^3, L_1, W_1)$

**Verbatim statement** (G. Rémond, *Invent. Math.* **142** (2000), Thm. 1.2; *Compos. Math.* **134** (2002), Thm. 1.3; quoted verbatim as Theorem 6.3 in Garcia-Fritz–Pasten, `arXiv:1910.14485`, pp. 16–17):
> *Let $A$ be an abelian variety of dimension $n$ defined over $\mathbb{Q}^{\mathrm{alg}}$, and let $L$ be a symmetric ample invertible sheaf on $A$. There is an effectively computable number $c(A, L) > 0$ such that the following holds: Let $X$ be a closed subvariety of $A$ of dimension $m$, and let $\Lambda$ be a subgroup of $A(\mathbb{Q}^{\mathrm{alg}})$ such that its rank $r_\Lambda = \dim_{\mathbb{Q}}(\Lambda \otimes_{\mathbb{Z}} \mathbb{Q})$ is finite. There is a non-negative integer*
> $$R \le \bigl(c(A, L) \deg_L X\bigr)^{(r_\Lambda + 1) n^{5(m+1)^2}}$$
> *and points $x_1, \dots, x_R \in X(\mathbb{Q}^{\mathrm{alg}}) \cap \Lambda$ and abelian subvarieties $T_1, \dots, T_R \subseteq A$ with $x_i + T_i \subseteq X$ such that $X(\mathbb{Q}^{\mathrm{alg}}) \cap \Lambda = \bigcup_{i=1}^R (x_i + T_i)(\mathbb{Q}^{\mathrm{alg}}) \cap \Lambda$.*

**Application to $W_d \subset E_d^3$:**
- Fix once and for all $A = E_1^3$ ($n = 3$), $L = L_1 = \bigotimes_{j=1}^3 \pi_j^*\mathcal{O}_{E_1}(O)$ (ample, symmetric, principal polarization), and $X = W_1 \subset E_1^3$ ($m = 2$, $\deg_{L_1} W_1 = 48$ by Proposition 2.1(4)). Because $(E_1^3, L_1, W_1)$ is completely fixed, $c(E_1^3, L_1)$ (and hence $h_{\mathrm{Fal}}(E_1^3)$ and the theta height of $E_1^3$) is a **single effectively computable absolute constant independent of $d$**.
- For any squarefree $d \ge 1$ with $r = \operatorname{rank} E_d(\mathbb{Q})$, set $\Lambda_d := \tau_d^3(E_d(\mathbb{Q})^3) \subset E_1^3(\overline{\mathbb{Q}})$. Because $E_d(\mathbb{Q}) \cong (\mathbb{Z}/2)^2 \oplus \mathbb{Z}^r$, we have $r_{\Lambda_d} = \dim_{\mathbb{Q}}(\Lambda_d \otimes_{\mathbb{Z}} \mathbb{Q}) = 3r$ (torsion is killed by $\otimes_{\mathbb{Z}} \mathbb{Q}$).
- In the Rémond decomposition of $W_1(\overline{\mathbb{Q}}) \cap \Lambda_d$, every coset $x_i + T_i \subseteq W_1$ with $\dim T_i \ge 1$ lies in the Ueno locus $W_1 \setminus W_1^\circ$, hence is disjoint from $\tau_d^3(W_d^{\mathrm{prop}})$ by Lemma 3.1. Thus every point of $\tau_d^3(W_d^{\mathrm{prop}}(\mathbb{Q}))$ is one of the $0$-dimensional cosets $\{x_i\}$ ($T_i = \{O\}$), yielding
  $$\# W_d^{\mathrm{prop}}(\mathbb{Q}) = \#\bigl(\tau_d^3(W_d^{\mathrm{prop}}(\mathbb{Q}))\bigr) \le \#\bigl(W_1^\circ(\overline{\mathbb{Q}}) \cap \Lambda_d\bigr) \le \bigl(48\, c(E_1^3, L_1)\bigr)^{(3r + 1) \cdot 3^{45}}.$$
  Dividing by $1024$ (or $256$ for oriented grids) via Proposition 2.2(3) gives Theorem 2 with the effectively computable constant $C = \bigl(48\, c(E_1^3, L_1)\bigr)^{3^{45}}$.

### 4.2 Route 2: Direct Application of Gao–Ge–Kühne (`arXiv:2105.15085v4`, Theorem 1.1′)

**Verbatim statement** (Z. Gao, T. Ge, and L. Kühne, *The Uniform Mordell–Lang Conjecture*, `arXiv:2105.15085v4`, 26 Mar 2026, p. 3, accepted in *Publ. Math. IHÉS*; PDF SHA-256 `4e8bb3100874298781c64e28b8d1c767416cc234f22ad69cdbe555b374b985ef`):
> **Theorem 1.1′.** *For all integers $g, d \ge 0$, there exists a constant $c(g, d) > 0$ with the following property. Let $X \subseteq A$ be an irreducible closed subvariety and $\Gamma \subseteq A(F)$ a subgroup of finite rank. Then*
> $$\# X^\circ(F) \cap \Gamma \le c(\dim A, \deg_L X)^{1 + \operatorname{rk}\Gamma}. \tag{1.2}$$

Every hypothesis holds directly for $F = \overline{\mathbb{Q}}$, $(A, L) = (E_d^3, L_d)$ ($\dim A = 3$), $X = W_d$ (irreducible by Proposition 2.1(3), $\deg_{L_d}(W_d) = 48$ by Proposition 2.1(4)), and $\Gamma = E_d(\mathbb{Q})^3$ ($\operatorname{rk}\Gamma = 3r$), giving $\# W_d^{\mathrm{prop}}(\mathbb{Q}) \le \#(W_d^\circ(\overline{\mathbb{Q}}) \cap E_d(\mathbb{Q})^3) \le c(3, 48)^{1 + 3r}$ directly (with $c(3, 48)$ independent of $d$). (Note also S. David and P. Philippon, *IMRP* (2007), Thm. 1.13, cited on p. 3 of GGK, gives a completely explicit constant for subvarieties of self-products $E^g$.)

*Scope note on effectivity:* Both Route 1 and Route 2 bound the **cardinality** of primitive proper $9$-squares of spacing class $d$ uniformly in $d$ at fixed rank $r$, with an effectively computable cardinality constant in Route 1; **neither** gives an effective height bound on the entries of a square.

---

## 5. Literature Audit: Has This Been Published?

We searched the literature on $3 \times 3$ magic squares of squares, arithmetic progressions on elliptic curves, and Mordell–Lang, and audited the closest relevant preprints verbatim (`downloads/SOURCES.md`):

1. **J. P. Robertson (1996)** (*Math. Mag.* **69**, 289–293): formulated the reduction of a $9$-square to three congruent-number $3$-term progressions of squares with common spacing $d$, without studying $W_d \subset E_d^3$ or invoking Mordell–Lang.
2. **A. Bremner, J. H. Silverman, and N. Tzanakis (2000)** (*J. Number Theory* **80**, 187–208): studied *integral* points in arithmetic progression on $y^2 = x(x^2 - n^2)$ under $\operatorname{rank} E_n(\mathbb{Q}) \le 1$, not rational doubled points at arbitrary rank.
3. **N. Garcia-Fritz and H. Pasten (2021)** (*IMRN* **2021**, no. 10, 7394–7432; `arXiv:1910.14485`, audited verbatim): constructed the analogous surfaces $X_n \subseteq E^n$ of $n$-term $g$-arithmetic progressions and applied Rémond's quantitative Mordell–Lang theorem via the fixed-$j$ twist trick, explicitly noting the $3 \times 3$ magic square motivation on p. 3. **Crucial distinction:** their Nevanlinna Second Main Theorem exclusion of positive-dimensional translates (Lemma 6.5) requires $n = 10 d^2 - 4d + 2$ ($n = 34$ for $x$-coordinates, $n = 610$ for $x \circ [2]$), and does not treat **$n = 3$** (where $W_d$ in fact contains $32$ non-diagonal CM translates over $e = 0$!). Their 2026 follow-ups (`arXiv:2604.04850`, `arXiv:2605.14962`) likewise study long-pattern rank bounds rather than $n = 3$ magic-square finiteness.
4. **A. Auel and B. Singer (2026)** (*The algebraic geometry of 3-by-3 magic squares of squares*, `arXiv:2609.09351`, audited verbatim): studied the surface $V \subset \mathbb{P}^8$ globally (noting p. 14 that $\widetilde{V}$ has $q = 0$ and "admits no interesting morphisms to abelian varieties"), proved that the $e = 0$ section decomposes over $\mathbb{Q}(i)$ into $16$ smooth elliptic curves isomorphic to $E_1$ (Prop. 3.3–3.4), and discussed Bombieri–Lang globally; they did not construct $W_d \subset E_d^3$ or prove unconditional fixed-spacing finiteness.

**Conclusion:** To the best of our search and verbatim audit, unconditional fixed-spacing finiteness (Theorem 1) and the uniform rank-dependent count bound (Theorem 2) for $3 \times 3$ magic squares of nine squares via Mordell–Lang on $W_d \subset E_d^3$ have **not** been published.

---

## 6. Computational Verification and Controls

Three self-contained PARI/GP 2.19 verification scripts (`n1/verify_*.gp`, runtime $\approx 2$ seconds total on $1$ core, exit code `0`) check every algebraic identity, boundary expansion, degenerate translate, and Bremner control:

1. **Morphism, inversion, $8$-to-$1$ orbit, and boundary expansions (`n1/verify_morphism_and_fibres.gp`):**
   - Verified symbolically over $\mathbb{Q}(u)$ that all $8$ sign triples $(\sigma_r, \sigma_a, \sigma_b) \in \{\pm 1\}^3$ invert to $8$ distinct rational points on $E_d$, matching $8/8$ with the orbit $\{\pm P_0 + T : T \in E_d[2]\}$, with exact sign action $[-1] \mapsto (-,-,-)$, $+(0,0) \mapsto (+,-,-)$, $+(d,0) \mapsto (-,+,-)$, $+(-d,0) \mapsto (-,-,+)$.
   - Verified all six defining quadrics of $V \subset \mathbb{P}^8$ and base-point-freeness $b(P)^2 - a(P)^2 = 2d \ne 0$ on $U_d$.
   - Verified local Laurent expansions at all four $2$-torsion points of $E_1$: $(t\cdot r,\, a/r,\, b/r) \to (-1/2, 1, 1)$ at $O$, $(1/2, -1, -1)$ at $(0,0)$, $(1, -1, 1)$ at $(1,0)$, and $(1, 1, -1)$ at $(-1,0)$.

2. **Complete verification of all $144$ degenerate translates and exact `Y1` correspondence (`n1/verify_degenerate_translates.gp`):**
   - **Family 1 ($48$ boundary translates):** $3 \times 4 \times 4 = 48$ distinct curves in $W_d \setminus U_d$, meeting in the $64$ points $E_d[2]^3$.
   - **Family 2 ($64$ diagonal translates, $u = 0$):** Tested on $E_5$ at the infinite-order point $R = (-4, 6)$: $64/64$ distinct triples in $W_5$ with $x(2P) = x(2Q) = x(2R)$ ($u = 0$, improper), $64/64$ stabilized by $\iota = (-1, -1, -1)$, producing **$64/64$ distinct projective images** — an exact $1$-to-$1$ bijection with the **$64$ Auel–Singer conics over $u = 0$** in `Y1`! (The other $64$ conics of `Y1` lie over $v = 0$, appearing in the symmetric $u$-direction model $W_{d_u}$ and at the boundary $v \to 0$.)
   - **Family 3 ($32$ CM translates, $e = 0$):** Worked explicitly in $K = \mathbb{Q}(i, \sqrt{5}) = \mathbb{Q}[y]/(y^4 - 8y^2 + 36)$ on $E_1$:
     - Verified all $4$ points $R_0 = (\pm i, \pm'(1 \mp i)) \in E_1[4] \setminus E_1[2]$ satisfy $2R_0 = (0,0)$, $-R_0 \ne R_0$, and $R_0 \notin E_1(\mathbb{R})$.
     - Lifted `Y1`'s explicit $\mathbb{Q}(i, \sqrt{5})$ degenerate point $(e : u : v) = (0 : 5 : 4)$ (scaling by $s = 2$ to $(0, 5/4, 1)$ on $E_1$) to $P \in E_1(K)$ with $x(2P) = 5/4$.
     - Enumerated all $32$ translates $(X, \varepsilon [i]X + T, R_0)$: $32/32$ satisfy $x(2P) + x(2Q) = 2x(2R_0) = 0$, $32/32$ produce the exact squared entries $\{-9, -5, -4, -1, 0, 1, 4, 5, 9\}$ (reproducing `Y1` Claim `B13` verbatim!), $32/32$ are $\iota$-paired with $-R_0$, and their curve-invariant tuples $(r(Q)/r(P), a(Q)/b(P), b(Q)/a(P), a(R_0)/b(R_0)) \in \{\pm i\}^4$ (verified constant at both $P$ and $3P$) partition the $32$ translates into **$16/16$ distinct curves with uniform multiplicity $2$** — matching the exact **$16$ elliptic quartics over $e = 0$** of `Y1` and Auel–Singer Prop. 3.3!

3. **Kummer irreducibility, degree $48$, and Bremner's $d = 154$ control (`n1/verify_bremner_and_kummer.gp`):**
   - Verified all $36/36$ pairs among the $9$ affine linear forms are non-associate in $\mathbb{C}[X_1, X_2]$ (Kummer degree $2^9 = 512$).
   - Verified generic fibre $x(2R) = 7/3$ has $4$ distinct $x$-roots ($\mathrm{disc} = 1{,}284{,}505{,}600 \ne 0$, coprime to $x^3 - x$), giving $8$ distinct points $R \in E_1(\mathbb{C})$ and $\deg_{L_1}(W_1) = 2(8 + 8 + 8) = 48$.
   - **Bremner's $7$-square consistency control:** On $E_{154}$ (certified rank $2$), Bremner's two complete $v$-progressions lift to $P_1 = (693, 17787)$ and $P_2 = (396, 7260)$ with $x(2P_1) = (425/30)^2$, $x(2P_2) = (373/30)^2$, regulator $\det H(2P_1, 2P_2) = 110.56563868 > 0$. None of the three AP completion candidates $(X_1 + X_2)/2 = 159877/900$, $2X_1 - X_2 = 222121/900$ (Bremner's actual missing midpoint cell), or $2X_2 - X_1 = 97633/900$ yields a rational point on $E_{154}$ or a third progression of squares (`all-3-squares = 0`, `on-E_154 = 0` for all three). In the $u$-direction, $E_{10374}$ has certified rank $1$ (`0` proper $9$-squares by `BC48`, while Bremner's $7$-square has only $1$ complete $u$-progression).

---

## 7. Conjectural Analogues for $8$-Squares and $7$-Squares (No Claims)

Per `TASK-PATH.md`, we state the following analogues **strictly as conjectural** (no claim is made for $7$- or $8$-squares):

- **Conjectural $8$-square analogue (fixed pair $(d_u, d_v)$):** Any $8$-square has two complete $3$-term progressions in the $v$-direction and two complete $3$-term progressions in the $u$-direction, lifting to a surface inside the abelian fourfold $E_{d_v}^2 \times E_{d_u}^2$ cut out by the matching of the two shared cells and scales (which fixes the ratio $s_u/s_v$ up to an auxiliary quadratic/rational relation). Applying Faltings's theorem would yield finiteness per fixed pair $(d_u, d_v)$ **if** one could rule out positive-dimensional abelian translates meeting the proper locus of $X_8$ — which remains open because `(C)` (excluding arbitrary-degree geometric genus-$\le 1$ curves on $X_8$) is still open, and a pole-balance analysis on $E_{d_v}^2 \times E_{d_u}^2$ has not been established.
- **Conjectural $7$-square analogue:** A $7$-square of layout `0134578` has only two complete progressions in one spacing direction $d_v$, leaving a double cover $S_{d_v}$ of $E_{d_v}^2$ whose rational points involve an unbounded auxiliary squareclass (`BC40`, where fixed-$d_v$ finiteness failed). Fixing both a spacing class $d_v$ and the missing-cell squareclasses (or a pair $(d_u, d_v)$ where four $X_7$ layouts embed in $E_{d_v}^2 \times E_{d_u}$) leads to subvarieties of abelian varieties whose translate classification likewise remains open.

**New squares found:** `0` (as expected; no search for new $7+$-squares was run).

---

## 8. Clean-Room Replay Instructions for Sol

From `minds-20261125/neon/`:

```bash
# 1. Verify frozen packet checksums
shasum -a 256 -c n1/N1-FINITENESS.sha256

# 2. Replay all three verification scripts (~2 seconds total on 1 core, PARI/GP 2.19)
gp -q n1/verify_morphism_and_fibres.gp
gp -q n1/verify_degenerate_translates.gp
gp -q n1/verify_bremner_and_kummer.gp

# 3. Independently retrieve and hash-verify the three audited arXiv preprints
curl -fsSL https://arxiv.org/pdf/2105.15085.pdf -o /tmp/ggk_2105.15085.pdf
curl -fsSL https://arxiv.org/pdf/1910.14485.pdf -o /tmp/gfp_1910.14485.pdf
curl -fsSL https://arxiv.org/pdf/2609.09351.pdf -o /tmp/as_2609.09351.pdf
shasum -a 256 /tmp/ggk_2105.15085.pdf /tmp/gfp_1910.14485.pdf /tmp/as_2609.09351.pdf
# Expected:
# 4e8bb3100874298781c64e28b8d1c767416cc234f22ad69cdbe555b374b985ef  /tmp/ggk_2105.15085.pdf
# 2128087bc4bd6b210dcbe23977cd7e9d9d403390761ff83b7b59bed7fb77c725  /tmp/gfp_1910.14485.pdf
# bf2c307bb2132c2306780f2db6badeda4bfd78bf6295751b6b9e53871792b231  /tmp/as_2609.09351.pdf
```
