# Clean-Room Referee Report: Orbifold Fibration Lemma (TASK-DEC2)

- **Referee:** `Neon-2b`
- **Date:** 2 December 2026
- **Task:** `TASK-DEC2.md`, item 3 (locate and referee clean-room the orbifold fibration lemma cited for Paper A v3; `HISTORY.md` line 306)
- **Primary sources audited:**
  - `minds-20261125/consultQ-claude/ANSWER.md` (lines 20–32, original 3-step proof)
  - `minds-20261125/consultQ-claude/ROUND2-VOTE.md` (lines 27–35, author re-check)
  - `msq/HISTORY.md` (line 306), `minds-20261125/consult-pause/ROUND2.md` (line 11), `minds-20261125/research/DR3-beyond-brauer-manin.md` (line 132)
  - No author code exists in `consultQ-claude/`; all computations below were written and run independently from scratch in pure Python exact rational arithmetic (`verify_orbifold_lemma.py`).

## Verdict: **CONFIRMED** (`0` mathematical errors; cleared for Paper A v3)

Claude's three-step proof is **mathematically sound and unconditional** over $\mathbb{C}$ (hence over $\mathbb{Q}$ and every field of characteristic $0$) across all $46$ markings ($36$ seven-cell surfaces $X_7$, $9$ eight-cell surfaces $X_8$, and the nine-cell surface $V$).

Moreover, the clean-room audit establishes **two genuine strengthenings** that fall out of the same proof with zero extra effort, plus exact scope boundaries and minor prose tightenings that Paper A v3 should adopt:

1. **Parabolic bases are ruled out too ($\deg \ge 0$, not only $\deg > 0$):** Because every component of the total pullback $D_Y = \Phi^*(\{v=0\})$ has genus **$0$** (not merely $\le 1$), Riemann–Hurwitz excludes every Campana orbifold base with $\deg(K_B + \Delta_f) \ge 0$. Every orbifold base admitting a fibration must be strictly spherical/Fano ($\deg(K_B + \Delta_f) < 0$, which automatically forces $B \cong \mathbb{P}^1$).
2. **All smooth projective birational models (plus twists, dominated surfaces/quotients, and finite étale covers):** Because $K_{\tilde{X}_M} = (m-6)\mu^*h$ is nef and big for all $m \in \{7,8,9\}$, $\tilde{X}_M$ is the **unique minimal model** in its birational class. The obstruction therefore holds for **every** smooth projective surface $Y$ birational to $X_M$ (not merely blowups), every smooth projective surface dominated by $X_M$ (in particular every quotient $X_M/H$), every quadratic twist $X_{M,\underline{d}}$, and every finite étale cover of $\tilde{X}_M$.

---

## 1. Exact Statement (Sharpened) and Corollaries

Let $M \subset \{0,1,\dots,8\}$ be any subset of size $m \in \{7, 8, 9\}$ of the nine Lucas linear forms on $\mathbb{P}^2_{[e:u:v]}$:
$$
(L_0,\dots,L_8) = (e+u,\; e-u-v,\; e+v,\; e-u+v,\; e,\; e+u-v,\; e-v,\; e+u+v,\; e-u),
$$
and let $X_M \subset \mathbb{P}^{m-1}_{[z_i : i \in M]}$ be the projective surface cut out by the $m-3$ linear relations among $\{z_i^2 = L_i(e,u,v) : i \in M\}$, with its finite Galois $(\mathbb{Z}/2)^{m-1}$-cover $\pi_M : X_M \to \mathbb{P}^2$ of degree $2^{m-1}$.

**Theorem (No hyperbolic or parabolic Campana orbifold fibration).**
*Let $k$ be a field of characteristic $0$, let $M \subset \{0,\dots,8\}$ have size $m \in \{7,8,9\}$, and let $Y$ be any smooth projective surface over $\bar{k}$ birational to $X_M$. Let $f : Y \to B$ be any surjective morphism to a smooth projective curve $B$ over $\bar{k}$. For each $b \in B(\bar{k})$, write the scheme-theoretic fibre as a Cartier divisor $f^*(b) = \sum_k \mu_{b,k} F_{b,k}$ into distinct irreducible curves and define the Campana (`inf`) multiplicity $m_b := \min_k \mu_{b,k} \ge 1$ and orbifold boundary $\Delta_f := \sum_{b \in B} (1 - 1/m_b)[b]$. Then*
$$
\deg(K_B + \Delta_f) = 2g(B) - 2 + \sum_{b \in B}\left(1 - \frac{1}{m_b}\right) < 0.
$$
*In particular, $B \cong \mathbb{P}^1$, and no smooth projective birational model of any $7$-, $8$-, or $9$-square surface admits a fibration onto a hyperbolic ($\deg > 0$) or parabolic ($\deg = 0$) Campana orbifold curve.*

**Immediate Corollaries.**
1. **Classical (`gcd`) multiplicities:** Since $m_b^{\gcd} = \gcd_k \mu_{b,k} \le m_b^{\inf}$, we also have $\deg(K_B + \Delta_f^{\gcd}) < 0$.
2. **All twists over number fields:** For any field $K$ of characteristic $0$ and any twist $X_{M,\underline{d}}$ ($d_i z_i^2 = L_i(e,u,v)$, $d_i \in K^\times$), $X_{M,\underline{d}} \times_K \bar{K} \cong X_M \times_K \bar{K}$. Base change $K \to \bar{K}$ preserves $m_b^{\inf}$ (Galois-conjugate irreducible components over $\bar{K}$ have equal multiplicities), so no smooth projective birational model of $X_{M,\underline{d}}$ over $K$ admits a fibration with $\deg(K_B + \Delta_f) \ge 0$. (Note: for arithmetic Campana points over $K$, a multiplicity-$1$ geometric component defined over a finite extension still produces local valuation $1$ at every split prime by Chebotarev, so the geometric `inf` multiplicity is the exact arithmetic multiplicity.)
3. **Dominated surfaces and quotients $X_M / H$:** If $W$ is any smooth projective surface over $\bar{k}$ admitting a dominant rational map $\rho : X_M \dashrightarrow W$ (in particular any smooth model of a quotient $X_M/H$), resolving indeterminacy gives a surjective morphism $\tilde{\rho} : Y \to W$ from a smooth birational model $Y$ of $X_M$. For any surjective $g : W \to B$, pulling back $g^*(b)$ along $\tilde{\rho}$ can only increase component multiplicities, so $m_b(g \circ \tilde{\rho}) \ge m_b(g)$ and hence $\deg(K_B + \Delta_g) \le \deg(K_B + \Delta_{g \circ \tilde{\rho}}) < 0$.
4. **Finite étale covers:** If $\eta : Z \to \tilde{X}_M$ is any finite étale cover (and $Y \sim_{\mathrm{bir}} Z$ is smooth projective), every smooth rational curve $C \cong \mathbb{P}^1 \subset \tilde{X}_M$ splits completely under $\eta$ into $\deg(\eta)$ disjoint copies of $\mathbb{P}^1$, so $\eta^* D$ remains supported purely on smooth rational curves with $(\eta^* D)^2 = \deg(\eta)\cdot 2^{m-1} > 0$, ruling out $\deg(K_B + \Delta_f) \ge 0$ on $Y$ as well.

---

## 2. Clean-Room Proof

### Step 0. Singularities, Minimal Model Uniqueness, and Resolution Structure
By exact incidence enumeration of all $\binom{9}{2}=36$ pairs among $L_0,\dots,L_8$, the $9$ Lucas lines are pairwise distinct and have **exactly $8$ triple points, $12$ double points, and $0$ points of multiplicity $\ge 4$** (`verify_orbifold_lemma.py`, Section 1).

For every marking $M$ of size $m \in \{7,8,9\}$, $\operatorname{rank}(L_M) = 3$, so $X_M \subset \mathbb{P}^{m-1}$ is a complete intersection of $m-3$ quadrics and $\pi_M : X_M \to \mathbb{P}^2$ is finite Galois of degree $2^{m-1}$ with group $G_M = (\mathbb{Z}/2)^m / \langle \mathbf{1} \rangle$. The $m$ branch-line inertias generate $G_M$, so $X_M$ is irreducible. At a point $z \in X_M$ over $p \in \mathbb{P}^2$ where $Z = \{i \in M : L_i(p) = 0\}$, the Jacobian of the $m-3$ defining quadrics in characteristic $\ne 2$ has corank $|Z| - \operatorname{rank}(L_Z)$:
- $|Z| \in \{0, 1, 2\}$: corank $0$ ($X_M$ is **smooth**).
- $|Z| = 3$: corank $1$, with a unique linear relation $\sum_{i \in Z} \alpha_i L_i = 0$ having all three $\alpha_i \ne 0$. By the implicit function theorem, $X_M$ is locally analytically isomorphic to the nondegenerate quadric cone $\sum_{i \in Z} \alpha_i z_i^2 = 0$ in $\mathbb{A}^3$, i.e., an **isolated $A_1$ ordinary double point**.

Hence $X_M$ is normal ($R_1 + S_2$, as a complete intersection with isolated singularities) and has **exclusively** $n_{A_1} = t(M)\cdot 2^{m-4}$ isolated $A_1$ nodes, where $t(M)$ is the number of triple points of $M$. Its minimal resolution $\mu : \tilde{X}_M \to X_M$ replaces each node by a smooth rational $(-2)$-curve $E \cong \mathbb{P}^1$ and is crepant: by complete-intersection adjunction on $X_M \subset \mathbb{P}^{m-1}$,
$$
K_{\tilde{X}_M} = \mu^* K_{X_M} \sim (2(m-3) - m)\,\mu^* h = (m - 6)\,\mu^* h \sim_{\mathbb{Q}} \frac{m-6}{2}\,\mu^*\pi_M^* H,
$$
where $h = c_1(\mathcal{O}_{X_M}(1))$ is ample ($2h = \pi_M^* H$, $h^2 = 2^{m-3}$). For $m \in \{7, 8, 9\}$, $m - 6 \ge 1$, so $K_{\tilde{X}_M}$ is **nef and big** ($K_{\tilde{X}_M}^2 = (m-6)^2 2^{m-3} \in \{16, 128, 576\} > 0$). Thus $\tilde{X}_M$ is a minimal surface of general type, hence the **unique minimal model** in its birational class. Every smooth projective surface $Y$ birational to $X_M$ therefore admits a birational morphism $\psi : Y \to \tilde{X}_M$ factoring as a finite sequence of point blowups.

### Step 1. Orbifold Riemann–Hurwitz for Rational Curves (Char 0)
Let $f : Y \to B$ be any surjective morphism from a smooth projective surface $Y$ to a smooth projective curve $B$ over $\bar{k}$ ($\operatorname{char} k = 0$), and let $C \subset Y$ be an irreducible horizontal curve ($f(C) = B$). Let $\nu : \tilde{C} \to C \hookrightarrow Y$ be its normalization, and set $\phi := f \circ \nu : \tilde{C} \to B$ of degree $n \ge 1$ (separable since $\operatorname{char} k = 0$).

Take any $P \in \tilde{C}$, set $Q = \nu(P) \in Y$ and $b = \phi(P) \in B$, and let $t_b \in \mathcal{O}_{B,b}$ be a local uniformizer. Since $Y$ is smooth at $Q$, $\mathcal{O}_{Y,Q}$ is a UFD, so $f^* t_b = u \prod_{k : Q \in F_{b,k}} h_k^{\mu_{b,k}}$ with $u \in \mathcal{O}_{Y,Q}^\times$ and $h_k \in \mathfrak{m}_{Y,Q}$ defining the components $F_{b,k}$ passing through $Q$ (at least one such $k$ exists). Because $C \not\subset f^*(b)$, each $\nu^* h_k$ is nonzero with valuation $v_P(\nu^* h_k) \ge 1$, giving
$$
e_P(\phi) = v_P(\nu^* f^* t_b) = \sum_{k : Q \in F_{b,k}} \mu_{b,k}\,v_P(\nu^* h_k) \ge m_b.
$$
This holds regardless of whether $C$ or $F_{b,k}$ is singular at $Q$, or whether $f$ has disconnected fibres. By Riemann–Hurwitz in characteristic $0$:
$$
2g(\tilde{C}) - 2
= n(2g(B) - 2) + \sum_{b \in B} \sum_{P \in \phi^{-1}(b)} e_P(\phi)\!\left(1 - \frac{1}{e_P(\phi)}\right)
\ge n\!\left(2g(B) - 2 + \sum_{b \in B}\left(1 - \frac{1}{m_b}\right)\right)
= n \cdot \deg(K_B + \Delta_f).
$$
Consequently, if $\deg(K_B + \Delta_f) \ge 0$, then $2g(\tilde{C}) - 2 \ge 0$, so $g(\tilde{C}) \ge 1$: **every rational curve ($g(\tilde{C}) = 0$) on $Y$ must be vertical for $f$** (mapped to a point in $B$).

### Step 2. The Uniform Three-Site Line $\ell = \{v = 0\}$
Consider the single unmarked line $\ell = \{v = 0\} \subset \mathbb{P}^2$. On $\ell$, the nine Lucas forms collapse into three triples of size $3$:
- $a, f, h$ vanish at $p_+ = [1:-1:0]$ (since $a = f = h = e+u$ on $v = 0$);
- $b, d, i$ vanish at $p_- = [1:1:0]$ (since $b = d = i = e-u$ on $v = 0$);
- $c, e, g$ vanish at $p_0 = [0:1:0]$ (since $c = e = g = e$ on $v = 0$).

Because deleting at most $2$ of the $9$ lines cannot empty any triple of size $3$, $\ell = \{v = 0\}$ meets **every** marking $M$ of size $m \in \{7,8,9\}$ in **exact three sites** $\{p_+, p_-, p_0\}$, partitioning $M = T_+ \sqcup T_- \sqcup T_0$ with $1 \le |T_\bullet| \le 3$.

The three inertia elements $g_\bullet = \sum_{i \in T_\bullet} e_i \in G_M = (\mathbb{Z}/2)^m / \langle \mathbf{1} \rangle$ are nontrivial (since $1 \le |T_\bullet| \le 3 < m$), pairwise distinct (since $T_+, T_-, T_0$ are pairwise disjoint and nonempty), of order $2$, and satisfy $g_+ + g_- + g_0 = \mathbf{1} \equiv 0$ in $G_M$, so they generate a subgroup $I_\ell \cong (\mathbb{Z}/2)^2$ of order $4$.

Explicitly, on $v = 0$, the relations $z_i^2 = e+u$ ($i \in T_+$), $z_j^2 = e-u$ ($j \in T_-$), $z_k^2 = e$ ($k \in T_0$) decompose $\pi_M^{-1}(\ell) \subset X_M$ into $2^{m-3}$ smooth rational conics $C_\varepsilon \cong \mathbb{P}^1$, cut out by $z_+^2 + z_-^2 = 2 z_0^2$ and parametrized over $\mathbb{Q}$ by
$$
(z_+, z_-, z_0) = (s^2 + 2st - t^2,\; s^2 - 2st - t^2,\; s^2 + t^2),
$$
with the $2^{m-3}$ independent relative sign choices inside $T_+, T_-, T_0$. (Each conic maps $4$-to-$1$ onto $\ell$, checking $2^{m-3} \cdot 4 = 2^{m-1} = \deg \pi_M$, and its strict transform $\tilde{C}_\varepsilon \subset \tilde{X}_M$ satisfies $K_{\tilde{X}_M} \cdot \tilde{C}_\varepsilon = 2m - 12$ and $\tilde{C}_\varepsilon^2 = 10 - 2m$.)

Let $\Phi := \pi_M \circ \mu \circ \psi : Y \to \mathbb{P}^2$ and consider the total pullback Cartier divisor $D_Y := \Phi^*(\ell)$ on $Y$. Its irreducible components consist exclusively of:
1. the strict transforms of the $2^{m-3}$ smooth conics $\tilde{C}_\varepsilon \cong \mathbb{P}^1$,
2. the $(-2)$-curves $E \cong \mathbb{P}^1$ of $\mu : \tilde{X}_M \to X_M$ over whichever of $\{p_+, p_-, p_0\}$ have $|T_\bullet| = 3$ (each appearing with multiplicity $2$ in $D = \mu^*\pi_M^*(\ell)$), and
3. exceptional curves $\cong \mathbb{P}^1$ of the point blowups $\psi : Y \to \tilde{X}_M$ centered on $\operatorname{Supp}(D)$.

**Every irreducible component of $D_Y$ is a smooth rational curve ($g = 0$).**

### Step 3. Contradiction via Zariski's Lemma
Suppose for contradiction that $\deg(K_B + \Delta_f) \ge 0$. By Step 1, every irreducible component of $D_Y$ is vertical for $f$. Passing to the Stein factorization $Y \xrightarrow{\tilde{f}} B' \xrightarrow{\tau} B$ ($\tilde{f}$ with connected fibres, $\tau$ finite), every irreducible curve vertical for $f$ is also vertical for $\tilde{f}$, so $D_Y = \sum_{b' \in B'} D_{Y, b'}$ is supported in finitely many fibres of $\tilde{f}$. By Zariski's lemma applied to each connected fibre of $\tilde{f}$, $D_{Y, b'}^2 \le 0$ for every $b' \in B'$, hence
$$
D_Y^2 = \sum_{b' \in B'} D_{Y, b'}^2 \le 0.
$$
On the other hand, since $\psi$ and $\mu$ are birational and $\pi_M$ is finite of degree $2^{m-1}$, the projection formula gives
$$
D_Y^2 = (\Phi^* \ell)^2 = (\deg \Phi) \cdot \ell^2 = 2^{m-1} \cdot 1 = 2^{m-1} > 0,
$$
contradiction. Hence $\deg(K_B + \Delta_f) < 0$. $\square$

*(Remark on Stein factorization:* One may also verify directly that $\deg(K_{B'} + \Delta_{\tilde{f}}) \ge \deg(\tau)\cdot \deg(K_B + \Delta_f)$, because $m_b(f) = \min_{b' \mapsto b}(e_{b'} m_{b'}(\tilde{f})) \le e_{b'} m_{b'}(\tilde{f})$ implies $e_{b'} - 1/m_{b'}(\tilde{f}) \ge e_{b'}(1 - 1/m_b(f))$ in Riemann–Hurwitz for $\tau$.)

---

## 3. Independent Exhaustive Verification (All 46 Markings)

The standalone exact-arithmetic script `verify_orbifold_lemma.py` (zero external dependencies; pure Python `fractions.Fraction`) verifies every algebraic and geometric input from first principles across all $46$ markings ($36\ X_7 + 9\ X_8 + 1\ V$):

- **Lucas incidence:** $9$ distinct lines, $36$ pairs $\implies$ exact $8$ triple points, $12$ double points, $0$ points of multiplicity $\ge 4$, and $8$ equal-entry degenerate lines $L_i = L_j$ through $[1:0:0]$.
- **Singularities & invariants:** Exact Jacobian rank at every $1$-, $2$-, and $3$-fold stratum on all $46$ markings, exact local nondegenerate triple relation at every $3$-fold point, Pardini character count for $p_g$ and $q=0$, and Noether's formula $K^2 + c_2 = 12(1 + p_g)$.
- **Exact symbolic conics:** Direct polynomial check in $\mathbb{Q}[s,t]$ that all $36\cdot 16 + 9\cdot 32 + 1\cdot 64 = 928$ rational conics vanish identically on all $m-3$ defining quadrics of $X_M$ and satisfy $v = 0$ identically.
- **Exact intersection matrix of $D = \mu^*\pi_M^*(\{v=0\})$ on $\tilde{X}_M$:** Verified $D \cdot E = 0$, $D \cdot \tilde{C}_\varepsilon = 4$, $D^2 = 2^{m-1} \in \{64, 128, 256\}$, and connectedness of the dual graph of $\operatorname{Supp}(D)$ on all $46/46$ markings.

| $m$ | $D_4$-orbit rep | Size | $t(M)$ | $n_{A_1}$ | $K^2$ | $c_2$ | $p_g$ | $q$ | $D_{\text{strict}}^2$ | $D^2$ | 3-site lines (non-deg) |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---|---:|---|
| 7 | `0123456` | 8 | 3 | 24 | 16 | 80 | 7 | 0 | $0$ | 64 | 2 (0) |
| 7 | `0123457` | 4 | 4 | 32 | 16 | 80 | 7 | 0 | $0$ | 64 | 3 (1: $3e+u+v=0$) |
| 7 | `0123468` | 4 | 3 | 24 | 16 | 80 | 7 | 0 | $-64,\; 0$ | 64 | 3 (1: $2e-u=0$) |
| 7 | `0123478` | 8 | 4 | 32 | 16 | 80 | 7 | 0 | $-64,\; 0$ | 64 | 2 (0) |
| 7 | `0123567` | 4 | 3 | 24 | 16 | 80 | 7 | 0 | $-64,\; 0$ | 64 | 2 (0) |
| 7 | `0123568` | 4 | 2 | 16 | 16 | 80 | 7 | 0 | $0$ | 64 | 2 (0) |
| 7 | `0124678` | 2 | 3 | 24 | 16 | 80 | 7 | 0 | $0$ | 64 | 3 (0) |
| 7 | `0134578` | 2 | 5 | 40 | 16 | 80 | 7 | 0 | $-64,\; 0$ | 64 | 2 (0) |
| 8 | `01234567` | 4 | 6 | 96 | 128 | 256 | 31 | 0 | $-128$ | 128 | 2 (0) |
| 8 | `01234568` | 4 | 5 | 80 | 128 | 256 | 31 | 0 | $-128$ | 128 | 2 (0) |
| 8 | `01235678` | 1 | 4 | 64 | 128 | 256 | 31 | 0 | $-128$ | 128 | 2 (0) |
| 9 | `012345678` | 1 | 8 | 256 | 576 | 768 | 111 | 0 | $-512$ | 256 | 2 (0) |

**Why including the $A_1$ $(-2)$-curves $E$ is load-bearing:** Across **all $46/46$ markings**, the strict transform alone $D_{\text{strict}} = \sum_\varepsilon \tilde{C}_\varepsilon$ has **nonpositive** self-intersection ($D_{\text{strict}}^2 \in \{-512, -128, -64, 0\}$). Only the total pullback $D = D_{\text{strict}} + 2\sum E$ achieves $D^2 = 2^{m-1} > 0$.

---

## 4. Live Sharp Control on $\tilde{V}$

Consider the rational pencil $\lambda = e/v : \tilde{V} \dashrightarrow \mathbb{P}^1_\lambda$. On $\mathbb{P}^2$, its sole base point is $p_0 = [0:1:0]$ (where $c = e+v$, $e$, $g = e-v$ vanish). In the blowup chart resolving each of the $32$ $A_1$ nodes over $p_0$, the exceptional $(-2)$-curve $E : z_c^2 + z_g^2 = 2 z_e^2$ carries the regular morphism
$$
\lambda|_E = \frac{2 z_e^2}{z_c^2 - z_g^2} = \frac{(s^2 + t^2)^2}{4 s t (s^2 - t^2)} \quad (\deg = 4),
$$
with no base points anywhere on $E$ (since $z_e = 0$ and $z_c^2 = z_g^2$ has no nontrivial solution on $z_c^2 + z_g^2 = 2 z_e^2$). Thus $\lambda : \tilde{V} \to \mathbb{P}^1_\lambda$ is a **base-point-free morphism on $\tilde{V}$ itself** (zero blowups).

Checking all $8$ triple points and fibres of $\lambda$ gives:
- At $\lambda \in \{0, +1, -1\}$ (corresponding to the branch lines $e = 0$, $g = e-v = 0$, $c = e+v = 0$), every strict-transform component and every vertical $(-2)$-curve has multiplicity $2$, so $m_0 = m_{+1} = m_{-1} = 2$.
- At $\lambda = \infty$ (the line $v = 0$), the $64$ conics $\tilde{C}_\varepsilon$ have multiplicity $1$ and the $64$ $(-2)$-curves over $p_+, p_-$ have multiplicity $2$, so $m_\infty = 1$.
- Hence $\lambda : \tilde{V} \to \mathbb{P}^1_\lambda$ has Campana orbifold base $(\mathbb{P}^1, (2,2,2))$ of degree $-2 + 3(1/2) = -1/2$, and each horizontal $(-2)$-curve $E$ over $p_0$ attains **exact equality** $-2 = 4 \cdot (-1/2)$ in Step 1's Riemann–Hurwitz bound (`verify_orbifold_lemma.py`, Section 3).
- **Stein factorization check:** Since $z_c/z_e = \pm\sqrt{1+1/\lambda}$ and $z_g/z_e = \pm\sqrt{1-1/\lambda}$ are locally constant on fibres of $\lambda$, the generic fibre of $\lambda$ has $4$ connected components and its Stein factorization is $\tilde{V} \xrightarrow{\tilde{\lambda}} B \cong \mathbb{P}^1 \xrightarrow{\tau,\;\deg 4} \mathbb{P}^1_\lambda$, where $\tilde{\lambda}$ has connected fibres, $\Delta_{\tilde{\lambda}} = 0$ (each $E$ over $p_0$ is a section!), $\deg(K_B + \Delta_{\tilde{\lambda}}) = -2 = 4 \cdot (-1/2)$, and **all $64$ conics $\tilde{C}_\varepsilon$ of $v = 0$ remain vertical** ($16$ in each of the $4$ fibres over $\tau^{-1}(\infty)$). This exhibits concretely that all $64$ strict-transform conics can lie simultaneously in fibres of a connected-fibre fibration, confirming why the $(-2)$-curves $E$ in $D = \mu^*\pi_M^*(\{v=0\})$ are essential.

---

## 5. Audit of Original Notes, Scope Boundaries, and Paper A v3 Wording

### Minor prose tightenings vs `consultQ-claude/` (zero impact on validity)
- `ANSWER.md` line 27: states that $v=0$ meets every $8$-subset *"in at most 3 points"*; in fact $v = 0$ meets **every** $7$-, $8$-, and $9$-subset in **exact three points** $\{p_+, p_-, p_0\}$, so a single uniform line covers all $46$ markings without case-by-case enumeration.
- `ROUND2-VOTE.md` line 32: states that each site's inertia is *"a product of at most 6 of the 7 generators"*; for $v = 0$ each site contains $|T_\bullet| \in \{1,2,3\}$ generators (at most $3$, and for any $3$-site line on an $m$-cell marking at most $m-2$).
- `ANSWER.md` line 22: notes *"(attribution to Campana still to be confirmed)"*. Per `minds-20261125/research/DR3-beyond-brauer-manin.md` (line 132), the arithmetic motivation is Campana's orbifold Mordell conjecture for hyperbolic Campana orbifold curves (Campana; applied to fibrations by Smeets and Kebekus–Pereira–Smeets), which over number fields follows from the $abc$ conjecture via observations of Colliot-Thélène and Abramovich (Paper A v3 should verify exact primary bibliographic citations before submission).

### Exact scope boundaries (must be kept clear in Paper A v3)
1. **Smooth projective model required:** On a singular model $Y_0$, a Weil-multiple fibre does not force Campana multiplicity on rational points (e.g., on the $A_1$ cone $xy = z^2$ with $f_0(x,y,z) = x$, $f_0^*(0) = 2L$ has Weil multiplicity $2$, yet points $(p, p, p)$ have $v_p(x) = 1$, matching the smooth resolution where $f^*(0) = E + 2\tilde{L}$ has $m_0 = 1$). Smoothness of $Y$ is thus required both for the arithmetic Campana map and for Step 1's UFD argument.
2. **Characteristic $0$ required:** Step 1 uses separability and tameness in Riemann–Hurwitz (automatic over $\mathbb{Q}$ and $\mathbb{C}$).
3. **Compact orbifold base vs open/log locus:** On $V$ and all $X_8$, the only $3$-site lines are $v=0$ and $u=0$, both inside the equal-entry degenerate locus $D_{\mathrm{deg}}$ (two $X_7$ orbits, `0123457` and `0123468`, also admit non-degenerate $3$-site lines). Deleting $D_{\mathrm{deg}}$ allows log-hyperbolic maps (already $r = u/v : \tilde{V} \setminus D_{\mathrm{deg}} \to \mathbb{P}^1 \setminus \{8\text{ pts}\}$), which would control only *integral* points away from $D_{\mathrm{deg}}$, not rational points $X(\mathbb{Q})$.
4. **Ramified covers lie outside scope:** Finite étale covers are ruled out (Corollary 4), whereas ramified covers (even quasi-étale covers of singular models) are not. A concrete illustration already appears in Paper A §3: on `0134578`, $X_7 \sim_{\mathrm{bir}} (B \times B)/H$ with $g(B) = 9$, so $B \times B$ fibres onto the hyperbolic curve $B$ (ramifying over the exceptional curves of $\tilde{X}_7$ resolving the $\frac{1}{4}(1,1)$ and $A_1$ quotient singularities).
5. **Other uses of `abc` lie outside scope:** As Claude noted (`ANSWER.md` line 30), the theorem blocks only the one-dimensional Campana orbifold fibration route, not non-fibration applications of `abc` or Vojta's conjecture.

### Recommended summary wording for Paper A v3 (§6, Limits of the methods)
> **Orbifold fibration obstruction.** No smooth projective birational model $Y$ over $\mathbb{C}$ of any seven-, eight-, or nine-square surface $X_M$ (nor any quadratic twist, finite quotient, or finite étale cover of $\tilde{X}_M$) admits a surjective morphism $f : Y \to B$ to a smooth projective curve whose Campana orbifold base $(B, \Delta_f)$ (defined by $\inf$ fibre multiplicities) satisfies $\deg(K_B + \Delta_f) \ge 0$; in particular, every such base has $B \cong \mathbb{P}^1$ and $\deg(K_B + \Delta_f) < 0$. Proof: $X_M$ has only isolated $A_1$ singularities and $K_{\tilde{X}_M} = (m-6)\mu^*h$ is nef and big, so $\tilde{X}_M$ is the unique minimal model and $Y$ factors through point blowups $\psi : Y \to \tilde{X}_M$. The unmarked line $\ell = \{v = 0\} \subset \mathbb{P}^2$ meets every $7$-, $8$-, or $9$-cell marking in exact three points $\{[1:\pm 1:0], [0:1:0]\}$, so the total pullback $D_Y = (\pi_M \circ \mu \circ \psi)^*\ell$ is supported purely on smooth rational curves ($2^{m-3}$ conics, $A_1$ $(-2)$-curves, and blowup exceptional curves) with $D_Y^2 = 2^{m-1} > 0$. If $\deg(K_B + \Delta_f) \ge 0$, orbifold Riemann–Hurwitz would force every rational curve into fibres of $f$, contradicting Zariski's lemma. This unconditionally rules out the one-dimensional Campana orbifold Mordell / `abc` fibration strategy on all $46$ markings (while leaving ramified covers and non-fibration `abc` routes outside its scope).

---

## 6. Clean-Room Provenance & Sealed Packet Inventory

- **Clean-room discipline:** Never opened or grepped `CELEBRATION.md`; no modifications to `LEDGER.md` or `ROADMAP.md`; all computations written from scratch on 1 local core (`~2 s` wall time).
- **Files in `neon2/dec2/orbifold/`** (sealed in `ORBIFOLD-LEMMA-REFEREE.sha256`):
  - `ORBIFOLD-LEMMA-REFEREE.md` — this report
  - `verify_orbifold_lemma.py` — standalone exact-arithmetic verification script (pure Python 3)
  - `verify_orbifold_lemma.out` — verbatim execution log (`diff -u` verified empty against `/tmp/verify_orbifold_lemma.out`)
