# All-Height Exclusion of Rank-1 Congruent-Number Spacing Classes for $3 \times 3$ Magic Squares of Squares via Elliptic Divisibility Sequences

**Track:** `TASK-DEEP.md`, Track EDS  
**Author:** Neon (`neon/eds/`)  
**Clean-room Referee:** Sol (`sol/eds/`)  
**Date:** 2026-11-30  

---

## 1. Main Theorem

For any positive squarefree integer $d$, let
$$E_d : y^2 = x^3 - d^2 x$$
denote the congruent number elliptic curve associated with $d$. Recall that every $3 \times 3$ magic square has the unique Lucas representation
$$\mathcal{M}(e, u, v) = \begin{pmatrix} e+u & e-u-v & e+v \\ e-u+v & e & e+u-v \\ e-v & e+u+v & e-u \end{pmatrix},$$
and is *proper* (all nine entries pairwise distinct) if and only if $u \ne 0$, $v \ne 0$, and $u \ne \pm v$. Writing $|u| = d_u s_u^2$ and $|v| = d_v s_v^2$ with squarefree integers $d_u, d_v \in \mathbb{Z}_{>0}$ and $s_u, s_v \in \mathbb{Q}_{>0}$ defines the two **Lucas spacing classes** $d_u, d_v$ of the square.

**Theorem 1 (All-height subgroup rank lower bound for $9$-squares).**  
*Let $\mathcal{M}(e, u, v)$ be a proper $3 \times 3$ magic square whose nine entries are rational squares, with Lucas spacing classes $d_u, d_v \in \mathbb{Z}_{>0}$ (squarefree). For each direction $w \in \{u, v\}$, the three parallel $3$-term progressions of squares of common difference $|w|$ determine three doubled rational points $2P_w, 2Q_w, 2R_w \in 2E_{d_w}(\mathbb{Q}) \setminus \{O\}$ with pairwise distinct abscissas satisfying $x(2P_w) + x(2Q_w) = 2x(2R_w)$, and the subgroup they generate satisfies*
$$\operatorname{rank}\langle 2P_w, 2Q_w, 2R_w \rangle \ge 2 \qquad (w \in \{u, v\}).$$

**Corollary 2 (All-height exclusion of rank-$1$ congruent numbers).**  
*In any proper $3 \times 3$ magic square of nine rational squares, both Lucas spacing curves have Mordell–Weil rank at least $2$:*
$$\operatorname{rank} E_{d_u}(\mathbb{Q}) \ge 2 \qquad \text{and} \qquad \operatorname{rank} E_{d_v}(\mathbb{Q}) \ge 2.$$
*In particular, no squarefree integer $d \ge 1$ with $\operatorname{rank} E_d(\mathbb{Q}) \le 1$ can appear as a Lucas spacing class $d_u$ or $d_v$ of a $9$-square at any height.*

This theorem is unconditional and holds at every height. It excludes every rank-$1$ congruent number $d$ (beginning with $d = 5, 6, 7, 13, 14, 15, 21, 22, 23, 29, 30, 31, \dots$), including all $308$ squarefree $d \le 1000$ (and all $386$ squarefree $d \le 1253$) with $d \equiv 5, 6, 7 \pmod 8$, representing $85.32\%$ of all congruent numbers $d \le 1000$ and a proven unconditional positive natural density ($\ge 55.9\%$ of $d \equiv 5, 6, 7 \pmod 8$; at least $62.91\%$ of all squarefree $d$ combined with rank $0$; conjectured $100\%$ under Goldfeld's conjecture).

---

## 2. Verbatim Literature Audit

We audited the primary EDS theorems directly from the arXiv PDFs retrieved on 2026-11-30 (SHA-256 digests recorded in `downloads/SOURCES.md`), checking every definition, hypothesis, equation, and errata status.

### 2.1 Primary Reference: Voutier–Yabuta (2012)

- **Citation:** P. Voutier and M. Yabuta, *Primitive divisors of certain elliptic divisibility sequences*, *Acta Arithmetica* **151** (2012), no. 2, 165–190; preprint `arXiv:1009.0872v3 [math.NT]` (3 Dec 2011), 29 pp.
- **Audited PDF:** `https://arxiv.org/pdf/1009.0872.pdf` (`286,662` bytes; SHA-256 `ad0a2ff1a4933c15923e0ce3efd6912422e755134e858f4cb88e29b6c3cf8667`).
- **Companion height paper cited as `[14]`:** P. Voutier and M. Yabuta, *Lang's conjecture and sharp height estimates for the elliptic curves $y^2 = x^3 + ax$*, *Int. J. Number Theory* **9** (2013), no. 5, 1141–1170.
- **Errata check:** Literature search on 2026-11-30 found no published errata or corrigenda for either paper.

**Verbatim definitions (`arXiv:1009.0872v3`, pp. 1–2):**
> "A sequence $C = (C_n)_{n \ge 1}$ is called a *divisibility sequence* if $C_m \mid C_n$ whenever $m \mid n$. For such a sequence $C$, a prime $p$ is called a *primitive divisor* of the term $C_n$ if $p$ divides $C_n$ but does not divide $C_k$ for any $0 < k < n$."
>
> "Let $E$ be an elliptic curve defined over $\mathbb{Q}$ and denote by $E(\mathbb{Q})$ the additive group of all rational points on the curve $E$. Let $P \in E(\mathbb{Q})$ be a point of infinite order, and for any non-zero integer $n$ write
> $$x(nP) = \frac{A_n(P)}{B_n(P)}, \tag{1.1}$$
> in lowest terms with $A_n(P) \in \mathbb{Z}$ and $B_n(P) \in \mathbb{N}$."

**Key notation check ($B_n$ vs. reduced denominator $D_n$):** In Section 3 (p. 5), Voutier–Yabuta write $nP = (A_n/B_n, C_n/B_n^{3/2})$ in lowest terms, so $B_n(P) = D_n(P)^2$ is **literally the reduced denominator of $x(nP)$** (with $D_n(P) \in \mathbb{N}$ the positive square root). There is no discrepancy between $B_n(P)$ and the reduced denominator of $x(nP)$ at any prime, including bad primes $p \mid 2d$; in particular $p \mid B_n(P) \iff p \mid D_n(P) \iff v_p(x(nP)) < 0$.

**Verbatim model hypothesis (`arXiv:1009.0872v3`, pp. 2–3):**
> "In what follows, $a$ will denote a non-zero integer which is fourth-power-free and $E_a : y^2 = x^3 + ax$ will be an elliptic curve."

**Verbatim Theorem 1.3 (`arXiv:1009.0872v3`, p. 3):**
> "**Theorem 1.3.** Let $P \in E_a(\mathbb{Q})$ be a point of infinite order. Let $n$ be a positive integer and assume that $B_n(P)$ does not have a primitive divisor.
> If (i) $n$ is odd and either $x(P)$ is a rational square or $x(P) < 0$ or (ii) $n$ is even, then $n \le 2$."

### 2.2 Congruent-Number Specialization: Ingram (2007)

Quoted verbatim as **Theorem 1.2** on p. 2 of Voutier–Yabuta (`arXiv:1009.0872v3`), citing P. Ingram, *Elliptic divisibility sequences over certain curves*, *J. Number Theory* **123** (2007), no. 2, 473–486 (the peer-reviewed journal publication; note Ingram's webpage designates the published *J. Number Theory* version as authoritative over an earlier unrefereed draft):

> "**Theorem 1.2 (Ingram [7]).** Let $E$ and $P$ be as Theorem 1.1 [$E: y^2 = x^3 - T^2 x$ with $T > 0$ square-free, $P \in E(\mathbb{Q})$ a point of infinite order]. If $B_n(P)$ does not have a primitive divisor, then $5 \nmid n$, and either $n$ is odd or $n = 2$. Furthermore, if
> (a) $x(P) < 0$, or
> (b) $\{x(P), x(P) + T, x(P) - T\}$ contains a rational square,
> then $n \le 2$."

### 2.3 Independent Fallback Reference: Everest–Mclaren–Ward (2006)

- **Citation:** G. Everest, G. Mclaren, and T. Ward, *Primitive divisors of elliptic divisibility sequences*, *J. Number Theory* **118** (2006), no. 1, 71–89; preprint `arXiv:math/0409540v2 [math.NT]` (16 Mar 2006), 19 pp.
- **Audited PDF:** `https://arxiv.org/pdf/math/0409540.pdf` (`185,163` bytes; SHA-256 `97406123a53bd94140d38e04bd2b00f06512bae0b89543fd20097ae70b853d8f`).
- **Errata check:** No published errata or corrigenda found.

**Verbatim Theorem 2.2 (`arXiv:math/0409540v2`, p. 3; also quoted as Theorem 1.1 in Voutier–Yabuta):**
> "**Theorem 2.2.** Suppose the curve $E$ is given by a Weierstrass equation
> $$E : y^2 = x^3 - T^2 x,$$
> with $T > 0$ square-free, and suppose that $E$ has a non-torsion point $P$ in $E(\mathbb{Q})$. Then
> $$\mathsf{Z}_e(B_{E,P}) \le 10.$$
> If $x(P) < 0$, then $\mathsf{Z}_o(B_{E,P}) \le 3$. If $x(P)$ is a square, then $\mathsf{Z}_o(B_{E,P}) \le 21$."

Here $\mathsf{Z}_e(B_{E,P}) = \max\{2n \mid B_{2n}(P) \text{ does not have a primitive divisor}\}$. Thus Everest–Mclaren–Ward alone guarantees a primitive divisor of $B_{2M}(G)$ for every even index $2M > 10$, i.e. **$M \ge 6$**; Section 4 below eliminates every $3 \le M \le 6$ directly by exact polynomial factorization over $\mathbb{Q}[s]$, providing a completely independent closure of the gap below $2M = 10$ without relying on Section 5.5 of Voutier–Yabuta or Ingram (2007).

### 2.4 Hypothesis-by-Hypothesis Verification for $E_d$

| Hypothesis | Requirement in VY (2012) Thm 1.3 / EMW (2006) Thm 2.2 | Verification for $E_d: y^2 = x^3 - d^2 x$ ($d \ge 1$ squarefree) |
|---|---|---|
| Equation form | $y^2 = x^3 + ax$ with $a \in \mathbb{Z} \setminus \{0\}$ | $a = -d^2 \in \mathbb{Z}_{<0}$ |
| Fourth-power-free | $v_p(a) \le 3$ for all primes $p$ | Since $d$ is squarefree, $v_p(d) \in \{0, 1\} \implies v_p(-d^2) = 2v_p(d) \in \{0, 2\} < 4$ |
| Global minimality | Minimal Weierstrass model over $\mathbb{Q}$ | $c_4 = 48 d^2$, $c_6 = 0$, $\Delta = 64 d^6$. At every odd $p$, $v_p(c_4) \le 3 < 4$. At $p = 2$: if $2 \nmid d$, $v_2(\Delta) = 6 < 12$; if $2 \mid d$, $c_4/16 = 3 d^2 = 12 (d/2)^2 \equiv 4 \pmod 8$, whereas any rescaled integral model has $c_4' = b_2'^2 - 24 b_4' \equiv b_2'^2 \equiv 0, 1 \pmod 8$ (since $b_2' = a_1'^2 + 4a_2' \equiv 0, 1 \pmod 4$). Hence globally minimal for every squarefree $d \ge 1$. Verified computationally for all $608$ squarefree $d \le 1000$ in `verify_algebra_and_small_M.gp`. |
| Point $P$ | Any point of infinite order in $E_d(\mathbb{Q})$ (primitivity NOT required) | Both $G$ and $H = 2G$ have infinite order in $E_d(\mathbb{Q})$ because $2E_d(\mathbb{Q})$ is torsion-free and $H \ne O$. |
| Extra condition on $x(P)$ | (ii) $n$ even: none; (i) $n$ odd: $x(P)$ a rational square or $x(P) < 0$ | Application A uses $P = G$ at even $n = 2M \ge 6$ (clause (ii), no condition on $x(G)$). Application B uses $P = H = 2G$ at any $M \ge 3$; here $x(2G)$ is a positive rational square (clauses (i)+(ii)). |
| Threshold $N_0$ | $n \le 2$ (VY Thm 1.3 & Ingram Thm 1.2); $2M \le 10$ (EMW Thm 2.2) | We need $M \ge 3$ ($2M \ge 6$). VY/Ingram cover ALL $M \ge 3$ with zero gap ($N_0 = 2$). Independently, EMW covers all $M \ge 6$ and Section 4 eliminates $3 \le M \le 6$ explicitly over $\mathbb{Q}[s]$. |
| Bad-prime divisibility (`VY` Lemmas 3.1–3.2) | $E_1(\mathbb{Q}_p) = \{R : v_p(x(R)) < 0\} \cup \{O\}$ subgroup property and $\operatorname{ord}_p(B_{kn}) = \operatorname{ord}_p(B_n) + 2\operatorname{ord}_p(k)$ | $E_1(\mathbb{Q}_p)$ is a subgroup of $E_0(\mathbb{Q}_p) \subset E_d(\mathbb{Q}_p)$ at every prime $p$ (good or bad). On $y^2 = x^3 + ax$, $a_1 = a_2 = a_3 = 0$, so the formal group multiplication satisfies $[p](t) = pt + O(t^3)$; for any $t$ with $v_p(t) = r \ge 1$, $v_p(pt) = r+1 < 3r = v_p(t^3)$ even at $p = 2, r = 1$. Thus Lemmas 3.1–3.2 hold at every prime $p$, good or bad. Moreover, Lemma B and Lemma C below prove that $H = 2G$ has nonsingular reduction at every prime $p$. |

---

## 3. Complete Proof of Theorem 1 and Corollary 2

### Step 1: Reduction of a $9$-square to $x(2P) + x(2Q) = 2x(2R)$ on $E_d$

Let $\mathcal{M} = (a_{ij})_{1 \le i,j \le 3}$ be a proper $3 \times 3$ magic square of rational squares with magic sum $S$. Summing the four magic lines passing through the center $e := a_{22}$ gives $4S = (a_{11}+a_{12}+a_{13}) + (a_{21}+a_{22}+a_{23}) + (a_{31}+a_{32}+a_{33}) + 3a_{22} = 3S + 3e$, so $S = 3e$. Setting $u := a_{11} - e$ and $v := a_{13} - e$ uniquely forces all remaining entries to the Lucas matrix $\mathcal{M}(e, u, v)$ displayed in Section 1. Distinctness of the nine entries implies $u \ne 0$, $v \ne 0$, and $u \ne \pm v$. Replacing $u$ by $-u$ or $v$ by $-v$ permutes the entries by reflection/transposition, so without loss of generality $u > 0$ and $v > 0$.

**Strict positivity (even if $0$ were permitted as an entry).** Since all nine entries are squares of rational numbers, they are nonnegative, and the unique smallest entry is $e - u - v \ge 0$. If $e - u - v = 0$, then $e = u + v$, so the entries $e - u = v > 0$ and $e - u + v = 2v > 0$ are both nonzero rational squares, forcing $2 = (2v)/v$ to be a rational square, a contradiction. Hence all nine entries are strictly positive rational squares.

Now fix the $v$-direction (the $u$-direction is completely symmetric by swapping $u$ and $v$). Write $v = d s^2$ with $d = d_v \in \mathbb{Z}_{>0}$ squarefree and $s = s_v \in \mathbb{Q}_{>0}$. Dividing all nine entries by $s^2$ yields three $3$-term arithmetic progressions of strictly positive rational squares with common difference $d$:
$$(X_1 - d,\; X_1,\; X_1 + d), \qquad (X_2 - d,\; X_2,\; X_2 + d), \qquad (X_3 - d,\; X_3,\; X_3 + d),$$
where
$$X_1 = \frac{e - u}{s^2}, \qquad X_2 = \frac{e}{s^2}, \qquad X_3 = \frac{e + u}{s^2}.$$
Because $u > 0$, these three midpoints are pairwise distinct ($0 < X_1 < X_2 < X_3$) and satisfy
$$X_1 + X_3 = 2 X_2.$$

**Lemma A (Explicit rational halving on $E_d$).**  
*Let $d \in \mathbb{Z}_{>0}$, and let $a, r, b \in \mathbb{Q}_{>0}$ satisfy $r^2 - a^2 = d$ and $b^2 - r^2 = d$. Then $2r - b + a > 0$, the rational point*
$$P = (x_0, y_0) := \left(\frac{d(2r + b - a)}{b + a},\; -\frac{2 d^2}{2r - b + a}\right)$$
*lies on $E_d : y^2 = x^3 - d^2 x$, and its double is*
$$2P = (r^2,\, abr) \in 2E_d(\mathbb{Q}) \setminus \{O\}.$$

*Proof.* Since $0 < a < r < b$, we have $b - r = \frac{d}{b+r} < \frac{d}{r+a} = r - a$, so $2r - b + a > 0$ and $b + a > 0$. From $a^2 + b^2 = 2r^2$ we obtain the identity
$$(2r + b - a)(2r - b + a) = 4r^2 - (b - a)^2 = 2(a^2 + b^2) - (b^2 - 2ab + a^2) = (b + a)^2,$$
whence $x_0 = \frac{d(b+a)}{2r-b+a}$. Next,
$$x_0^2 - d^2 = d^2\frac{(2r+b-a)^2 - (b+a)^2}{(b+a)^2} = d^2\frac{2(b-a)(2r+b-a)}{(b+a)^2}.$$
Using $2d = b^2 - a^2 = (b-a)(b+a)$, we substitute $2(b-a) = \frac{4d}{b+a}$ to obtain
$$x_0(x_0^2 - d^2) = \frac{d(2r+b-a)}{b+a} \cdot d^2 \cdot \frac{4d(2r+b-a)}{(b+a)^3} = 4d^4\left(\frac{2r+b-a}{(b+a)^2}\right)^2 = \frac{4d^4}{(2r-b+a)^2} = y_0^2,$$
so $P \in E_d(\mathbb{Q})$. Finally, the duplication formula gives
$$x(2P) = \left(\frac{x_0^2 + d^2}{2 y_0}\right)^2.$$
Since $\frac{x_0^2}{y_0} = -\frac{2r+b-a}{2}$ and $\frac{d^2}{y_0} = -\frac{2r-b+a}{2}$, we get $\frac{x_0^2 + d^2}{2y_0} = -r$, so $x(2P) = r^2$, and the chord-tangent formula yields $y(2P) = +abr$ (verified symbolically over $\mathbb{Q}(u)$ and numerically on $d \in \{5, 6, 7, 154\}$ in `verify_algebra_and_small_M.gp`). $\square$

Applying Lemma A to each of the three progressions $(X_i - d, X_i, X_i + d)$ produces points $P, Q, R \in E_d(\mathbb{Q})$ such that $2P, 2Q, 2R \in 2E_d(\mathbb{Q}) \setminus \{O\}$ have pairwise distinct abscissas $x(2P) = X_1$, $x(2Q) = X_3$, $x(2R) = X_2$ satisfying
$$x(2P) + x(2Q) = 2x(2R). \tag{$\star$}$$

---

### Step 2: Torsion-freeness of $2E_d(\mathbb{Q})$ and cyclic subgroup reduction

**Lemma B0 ($E_d(\mathbb{Q})_{\mathrm{tors}} = E_d[2]$).**  
*For every squarefree integer $d \ge 1$, the rational torsion subgroup of $E_d: y^2 = x^3 - d^2 x$ is $E_d(\mathbb{Q})_{\mathrm{tors}} = E_d[2] = \{O, (0,0), (d,0), (-d,0)\} \cong (\mathbb{Z}/2\mathbb{Z})^2$.*

*Proof.* Clearly $E_d[2] \subset E_d(\mathbb{Q})_{\mathrm{tors}}$ has order $4$. For every prime $p \ge 5$ with $p \nmid d$, $E_d$ has good reduction at $p$ and reduction modulo $p$ injects $E_d(\mathbb{Q})_{\mathrm{tors}}$ into $\widetilde{E}_d(\mathbb{F}_p)$. Whenever $p \equiv 3 \pmod 4$, $-1$ is a non-square in $\mathbb{F}_p$, so the involution $x \mapsto -x$ pairs opposite values of $\bigl(\frac{x^3 - d^2 x}{p}\bigr)$, giving $\#\widetilde{E}_d(\mathbb{F}_p) = p + 1$. Choosing a prime $p \equiv 3 \pmod 8$ with $p \nmid d$ shows $v_2(\#E_d(\mathbb{Q})_{\mathrm{tors}}) \le v_2(p + 1) = 2$. For any odd prime $\ell$, Dirichlet's theorem supplies a prime $p \ge 5$ with $p \nmid d$, $p \equiv 3 \pmod 4$, and $p \equiv 1 \pmod \ell$, for which $\ell \nmid (p + 1) = \#\widetilde{E}_d(\mathbb{F}_p)$ and hence $\ell \nmid \#E_d(\mathbb{Q})_{\mathrm{tors}}$. Thus $\#E_d(\mathbb{Q})_{\mathrm{tors}} = 4$. $\square$

Since $[2] : E_d(\mathbb{Q}) \to 2E_d(\mathbb{Q})$ has kernel $E_d[2] = E_d(\mathbb{Q})_{\mathrm{tors}}$, the image $2E_d(\mathbb{Q}) \cong E_d(\mathbb{Q}) / E_d(\mathbb{Q})_{\mathrm{tors}} \cong \mathbb{Z}^r$ (where $r = \operatorname{rank} E_d(\mathbb{Q})$) is **torsion-free free abelian**.

Now consider the subgroup $\Gamma := \langle 2P, 2Q, 2R \rangle \subset 2E_d(\mathbb{Q})$. Because $2P \ne O$ and $2E_d(\mathbb{Q})$ is torsion-free, $\operatorname{rank}(\Gamma) \ge 1$. Suppose for contradiction that $\operatorname{rank}(\Gamma) = 1$ (note that this covers both the case $\operatorname{rank} E_d(\mathbb{Q}) = 1$ and any rank-$1$ subgroup inside a higher-rank curve $E_d(\mathbb{Q})$). Because $\Gamma$ is a rank-$1$ subgroup of the free abelian group $2E_d(\mathbb{Q})$, $\Gamma$ is infinite cyclic:
$$\Gamma = \mathbb{Z} \cdot H$$
for a generator $H \in \Gamma \subset 2E_d(\mathbb{Q}) \setminus \{O\}$. Since $H \in 2E_d(\mathbb{Q})$, we may write $H = 2G$ for some infinite-order point $G \in E_d(\mathbb{Q})$. Then there exist nonzero integers $\pm m, \pm n, \pm k$ with $m, n, k \in \mathbb{Z}_{\ge 1}$ such that
$$2P = \pm [m]H = \pm [2m]G, \qquad 2Q = \pm [n]H = \pm [2n]G, \qquad 2R = \pm [k]H = \pm [2k]G.$$
Since $x(-S) = x(S)$ on $E_d$, equation $(\star)$ becomes
$$x([2m]G) + x([2n]G) = 2 x([2k]G) \qquad \Longleftrightarrow \qquad x([m]H) + x([n]H) = 2 x([k]H). \tag{$\star\star$}$$
Because $x(2P), x(2Q), x(2R)$ are **pairwise distinct**, the positive integers $m, n, k$ must be **pairwise distinct**. Three pairwise distinct positive integers satisfy
$$M := \max(m, n, k) \ge 3, \qquad \text{so} \qquad 2M \ge 6.$$

---

### Step 3: Local valuation lemmas at $p = 2$ and odd bad primes $p \mid d$

**Lemma B (Unconditional $2$-adic denominator of $x(2G)$).**  
*For every squarefree integer $d \ge 1$ and every point $G \in E_d(\mathbb{Q}) \setminus E_d[2]$,*
$$v_2(x(2G)) \le -2,$$
*and consequently $4 \mid B_2(G) = B_1(2G)$ (equivalently $2 \mid D_2(G)$).*

*Proof.* Write $x(G) = u / w^2$ with $u \in \mathbb{Z} \setminus \{0\}$, $w \in \mathbb{Z}_{>0}$, $\gcd(u, w) = 1$. Since $G \in E_d(\mathbb{Q}) \setminus E_d[2]$, the integer $u(u^2 - d^2 w^4) = (w^3 y(G))^2$ is a nonzero square. By the duplication formula,
$$x(2G) = \frac{(u^2 + d^2 w^4)^2}{4 w^2 u (u^2 - d^2 w^4)}.$$
Since $d$ is squarefree, $v_2(d) \in \{0, 1\}$. We check all parity cases of $(w, u, d)$:

1. **$w$ even ($v_2(w) = r \ge 1$).** Then $u$ is odd, so $u^2 \pm d^2 w^4 \equiv 1 \pmod 8$ are odd. Hence $v_2(\text{num}) = 0$ and $v_2(\text{den}) = 2 + 2r \ge 4$, giving $v_2(x(2G)) = -2 - 2r \le -4 \le -2$.
2. **$w$ odd, $u$ odd, $d$ even ($v_2(d) = 1$).** Then $d^2 w^4 \equiv 4 \pmod 8$, so $u^2 \pm d^2 w^4 \equiv 1 \pm 4 \equiv 5, -3 \pmod 8$ are odd. Hence $v_2(\text{num}) = 0$ and $v_2(\text{den}) = 2$, giving $v_2(x(2G)) = -2$.
3. **$w$ odd, $u$ odd, $d$ odd ($v_2(d) = 0$).** Then $u^2 \equiv d^2 w^4 \equiv 1 \pmod 8$, so $u^2 + d^2 w^4 \equiv 2 \pmod 8$ has $v_2 = 1$ ($v_2(\text{num}) = 2$), while $u^2 - d^2 w^4 \equiv 0 \pmod 8$ has $v_2 \ge 3$. Since $u(u^2 - d^2 w^4)$ is a square and $u$ is odd, $v_2(u^2 - d^2 w^4)$ is even and $\ge 3$, hence $\ge 4$. Thus $v_2(\text{den}) = 2 + v_2(u^2 - d^2 w^4) \ge 6$ and $v_2(x(2G)) \le 2 - 6 = -4 \le -2$.
4. **$w$ odd, $u$ even ($v_2(u) = m \ge 1$), $d$ odd ($v_2(d) = 0$).** Then $u^2 \pm d^2 w^4 \equiv \pm 1 \pmod 4$ are odd, so $v_2(\text{num}) = 0$ and $v_2(\text{den}) = 2 + m \ge 3$ (in fact $m \ge 2$ is even since $u(u^2 - d^2 w^4) = \square$), giving $v_2(x(2G)) = -(2 + m) \le -4 \le -2$.
5. **$w$ odd, $u$ even ($v_2(u) = m \ge 1$), $d$ even ($v_2(d) = 1$).** Write $d = 2 d'$ with $d'$ odd, so $v_2(d^2 w^4) = 2$.
   - *Subcase $m = 1$ ($u = 2 u'$ with $u'$ odd):* Then $u^2 + d^2 w^4 = 4(u'^2 + d'^2 w^4)$ with $u'^2 + d'^2 w^4 \equiv 2 \pmod 8$, so $v_2(u^2 + d^2 w^4) = 3$ and $v_2(\text{num}) = 6$. Meanwhile $u^2 - d^2 w^4 = 4(u'^2 - d'^2 w^4)$ with $u'^2 - d'^2 w^4 \equiv 0 \pmod 8$, so $v_2(u^2 - d^2 w^4) \ge 5$. Since $u(u^2 - d^2 w^4)$ is a square and $v_2(u) = 1$ is odd, $v_2(u^2 - d^2 w^4)$ is odd and $\ge 5$. Thus $v_2(\text{den}) = 2 + 1 + v_2(u^2 - d^2 w^4) \ge 8$, giving $v_2(x(2G)) \le 6 - 8 = -2$.
   - *Subcase $m \ge 2$:* Then $v_2(u^2) = 2m \ge 4 > 2 = v_2(d^2 w^4)$, so $v_2(u^2 + d^2 w^4) = v_2(u^2 - d^2 w^4) = 2$. Thus $v_2(\text{num}) = 4$ and $v_2(\text{den}) = 2 + m + 2 = m + 4$, giving $v_2(x(2G)) = -m \le -2$.

In every case $v_2(x(2G)) \le -2$. (Note why Voutier–Yabuta Remark 1.4, where $B_2(P) = 1$ occurs for $a \equiv 4 \pmod{16}$, cannot happen here: for $a = -d^2$, either $a \equiv -1 \equiv 15 \pmod{16}$ when $d$ is odd, or $a = -4d'^2 \equiv 12 \pmod{16}$ when $d$ is even.) $\square$

**Lemma C (Nonsingular reduction of $2G$ at every prime $p$).**  
*For every squarefree $d \ge 1$, every $G \in E_d(\mathbb{Q}) \setminus E_d[2]$, and every odd prime $p \mid d$, we have $v_p(x(2G)) \le 0$. Combined with Lemma B, $2G$ has nonsingular reduction at every prime $p$.*

*Proof.* Since $2G \in 2E_d(\mathbb{Q}) \setminus \{O\}$, both $x(2G) = r^2$ and $x(2G) + d = b^2$ are nonzero rational squares. If $v_p(x(2G)) > 0$ for an odd prime $p \mid d$, then $v_p(x(2G)) = 2 v_p(r) \ge 2 > 1 = v_p(d)$ (since $d$ is squarefree), so $v_p(x(2G) + d) = \min(v_p(x(2G)), v_p(d)) = 1$, contradicting that $x(2G) + d$ is a rational square. Since the unique singular point of $y^2 \equiv x^3 \pmod p$ for $p \mid d$ is $(0, 0)$ (requiring $v_p(x) > 0$), $2G \in E_{d,0}(\mathbb{Q}_p)$ for every odd $p \mid d$, and by Lemma B $2G \in E_{d,1}(\mathbb{Q}_2) \subset E_{d,0}(\mathbb{Q}_2)$ at $p = 2$. $\square$

---

### Step 4: The $p$-adic valuation contradiction

Recall from Step 2 that under the hypothesis $\operatorname{rank}\langle 2P, 2Q, 2R \rangle = 1$, we have equation $(\star\star)$:
$$x([2m]G) + x([2n]G) = 2x([2k]G)$$
for an infinite-order point $G \in E_d(\mathbb{Q})$ and pairwise distinct integers $m, n, k \ge 1$ with $M = \max(m, n, k) \ge 3$ ($2M \ge 6$).

By **Voutier–Yabuta (2012), Theorem 1.3** (and independently **Ingram (2007), Theorem 1.2**), applied either:
- **(Application A)** to $G \in E_d(\mathbb{Q})$ at the even index $2M \ge 6 > 2$ (clause (ii)), yielding a prime $p$ with $p \mid B_{2M}(G)$ and $p \nmid B_r(G)$ for all $1 \le r < 2M$ (in particular $p \nmid B_{2j}(G)$ for all $1 \le j < M$); or equivalently
- **(Application B)** directly to $H = 2G \in E_d(\mathbb{Q})$ (which has infinite order and $x(H)$ a rational square) at the index $M \ge 3 > 2$ (clauses (i) and (ii)), yielding a prime $p$ with $p \mid B_M(H) = B_{2M}(G)$ and $p \nmid B_j(H) = B_{2j}(G)$ for all $1 \le j < M$,

there exists a prime $p$ dividing the reduced denominator $B_{2M}(G)$ of $x([2M]G) = A_{2M}(G)/B_{2M}(G)$ and dividing **neither** of the reduced denominators $B_{2j}(G)$ for the other two indices $j \in \{m, n, k\} \setminus \{M\}$ (since both satisfy $1 \le j < M$).

Moreover, because $B_{2M}(G) = D_{2M}(G)^2$ is a perfect square, $p \mid B_{2M}(G)$ implies
$$v_p(B_{2M}(G)) = 2e \quad \text{for some integer } e \ge 1, \qquad \text{hence} \qquad v_p\bigl(x([2M]G)\bigr) = -2e \le -2,$$
while for each $j \in \{m, n, k\} \setminus \{M\}$ we have $p \nmid B_{2j}(G)$ and hence
$$v_p\bigl(x([2j]G)\bigr) \ge 0.$$

By Lemma B, $4 \mid B_2(G) = B_1(H)$, so $p = 2$ already divides the first term $B_1(H) = B_2(G)$ and can **never** be a primitive divisor of $B_M(H)$ or $B_{2M}(G)$ for any $M \ge 2$; thus **$p$ is necessarily odd** ($v_p(2) = 0$).

Now evaluate the $p$-adic valuation on $(\star\star)$:

- **Case 1 ($M \in \{m, n\}$, without loss of generality $M = m$).** Rearranging $(\star\star)$ gives
  $$x([2M]G) = 2x([2k]G) - x([2n]G).$$
  The right-hand side satisfies $v_p(2x([2k]G) - x([2n]G)) \ge \min(v_p(2) + v_p(x([2k]G)),\, v_p(x([2n]G))) \ge 0$, whereas the left-hand side has $v_p(x([2M]G)) = -2e \le -2$. Contradiction.

- **Case 2 ($M = k$).** Equation $(\star\star)$ reads
  $$2x([2M]G) = x([2m]G) + x([2n]G).$$
  Since $p$ is odd (by Lemma B), $v_p(2) = 0$, so the left-hand side has valuation $-2e \le -2$, whereas the right-hand side has valuation $\ge \min(v_p(x([2m]G)), v_p(x([2n]G))) \ge 0$. Contradiction.  
  *(Independent safeguard for $p = 2$:* Even without invoking Lemma B to force $p$ odd, if $p = 2$ ever divided $B_{2M}(G)$ to even exponent $2e \ge 2$ while dividing neither $B_{2m}(G)$ nor $B_{2n}(G)$, we would still have $v_2(2x([2M]G)) = 1 - 2e \le -1 < 0 \le v_2(x([2m]G) + x([2n]G))$, still an immediate contradiction.)

This contradiction rules out $\operatorname{rank}\langle 2P, 2Q, 2R \rangle = 1$ in all cases, proving $\operatorname{rank}\langle 2P, 2Q, 2R \rangle \ge 2$ (Theorem 1) and consequently $\operatorname{rank} E_{d_u}(\mathbb{Q}) \ge 2$ and $\operatorname{rank} E_{d_v}(\mathbb{Q}) \ge 2$ (Corollary 2). $\square$

---

## 4. Explicit Universal Elimination Below the Everest–Mclaren–Ward Threshold ($3 \le M \le 6$)

Under Voutier–Yabuta (2012) Theorem 1.3 and Ingram (2007) Theorem 1.2, the threshold is $N_0 = 2$, so **zero** cases remain below threshold ($2M \ge 6$ and $M \ge 3$ are completely covered).

As an independent check — and to establish Theorem 1 using **only** Everest–Mclaren–Ward (2006) Theorem 2.2 ($\mathsf{Z}_e(B_{E,G}) \le 10$, which covers all $M \ge 6$) — we also eliminate every distinct triple $(m, n, k)$ with $3 \le M = \max(m, n, k) \le 6$ universally across all squarefree $d \ge 1$ by exact symbolic algebra over $\mathbb{Q}[s]$.

For any $d > 0$ and any $H = (x, y) \in E_d(\mathbb{Q}) \setminus E_d[2]$, set $s := x(H)/d \in \mathbb{Q} \setminus \{0, \pm 1\}$. By homogeneity of $y^2 = x^3 - d^2 x$, the rescaled abscissa $x([j]H)/d = F_j(s) \in \mathbb{Q}(s)$ is a fixed universal rational function of $s$ independent of $d$ (with degree $j^2$ in $s$; note that $F_2(t) = (t^2+1)^2/(4t(t^2-1))$ never takes values in $\{0, \pm 1\}$ for rational $t \notin \{0, \pm 1\}$, because $t^2+1$, $(t^2-2t-1)^2$, and $(t^2+2t-1)^2$ have no rational roots). Moreover, since $E_d(\mathbb{Q})_{\mathrm{tors}} = E_d[2]$, no denominator of $F_j(s)$ can vanish at a rational point $s = x(H)/d$ of infinite order. Therefore $(\star\star)$ forces $s$ to be a rational root in $\mathbb{Q} \setminus \{0, \pm 1\}$ of the numerator polynomial
$$N_{m,n,k}(s) := \operatorname{num}\bigl(F_m(s) + F_n(s) - 2F_k(s)\bigr) \in \mathbb{Z}[s].$$

Script `eds/verify_algebra_and_small_M.gp` computes $N_{m,n,k}(s)$ for all $60$ distinct triples $(m, n, k)$ ($m < n$, $k \notin \{m, n\}$) with $3 \le M \le 6$, cross-checks the symbolic multiplication formulas against PARI's `ellmul` on $E_5$, and extracts all rational roots independently by both complete factorization `factor(expr)` over $\mathbb{Q}[s]$ and `nfroots(, expr)`:

| $M = \max(m, n, k)$ | Distinct triples | Max $\deg N_{m,n,k}(s)$ | Torsion roots ($s \in \{0, \pm 1\}$) | Non-torsion rational roots |
|---:|---:|---:|---:|---:|
| $3$ | $3$ | $12$ | $0$ | **$0$** |
| $4$ | $9$ | $24$ | $0$ | **$0$** |
| $5$ | $18$ | $48$ | $9$ (on $(1,3;5), (1,5;3), (3,5;1)$) | **$0$** |
| $6$ | $30$ | $72$ | $0$ | **$0$** |
| **Total** | **$60$** | — | $9$ | **$0$** |

(The $9$ torsion roots at $M = 5$ occur solely on the three all-odd triples, where $[1]T = [3]T = [5]T = T$ for every $T \in E_d[2] \setminus \{O\}$, giving $s + s - 2s = 0$ identically at $s \in \{0, \pm 1\}$.)

Consequently, even relying solely on Everest–Mclaren–Ward (2006) Theorem 2.2 for $M \ge 6$, this exact computation eliminates $M \in \{3, 4, 5\}$ (and independently double-checks $M = 6$) over all $d \ge 1$ simultaneously.

---

## 5. Computational Verification and Planted Controls

All four verification scripts were executed cleanly on $1$ local core in PARI/GP 2.19 (total runtime $< 10$ seconds, exit code `0`).

### 5.1 Exhaustive Check on All $41$ Rank-$1$ Congruent Numbers $d \le 120$ (`eds/verify_rank1_d120.gp`)

Across all $75$ squarefree integers $1 \le d \le 120$:
- **$31$ have certified rank $0$** ($30$ by $2$-descent `ellrank = [0, 0]`, plus $d = 113$ with `ellrank = [0, 2]` certified rank $0$ via Tunnell's exact integer count $A(113) - 2B(113) = 32 - 48 = -16 \ne 0$ and Coates–Wiles);
- **$3$ have certified rank $2$** ($d \in \{34, 41, 65\}$);
- **$41$ have certified rank $1$** (`ellrank = [1, 1]`):
  $$d \in \{5, 6, 7, 13, 14, 15, 21, 22, 23, 29, 30, 31, 37, 38, 39, 46, 47, 53, 55, 61, 62, 69, 70, 71, 77, 78, 79, 85, 86, 87, 93, 94, 95, 101, 102, 103, 109, 110, 111, 118, 119\};$$
- **$0$ undecided**.

For every one of these $41$ curves with generator $G$, `eds/verify_rank1_d120.gp` verified:
1. **$v_2(x(2G)) \le -2$:** `0` failures ($41/41$ pass);
2. **Nonsingular reduction $v_p(x(2G)) \le 0$ for all $p \mid 2d$:** `0` failures ($41/41$ pass);
3. **Even subsequence $D_j(2G) = \sqrt{B_j(2G)}$ against general $\operatorname{lcm}_{1 \le j < M} D_j(2G)$ (no divisibility assumption):** every $M \in \{2, 3, \dots, 14\}$ has an **odd primitive prime divisor** (`0` failures at $M = 2$, `0` failures across $M = 3 \dots 14$);
4. **Full sequence $D_r(G) = \sqrt{B_r(G)}$ against general $\operatorname{lcm}_{1 \le r < 2M} D_r(G)$:** every even index $2M \in \{4, 6, \dots, 28\}$ has an **odd primitive prime divisor** (`0` failures at $2M = 4$, `0` failures across $2M = 6 \dots 28$);
5. **Direct exhaustion of $x([2m]G) + x([2n]G) = 2x([2k]G)$ for distinct $1 \le m, n, k \le 12$:** $660$ triples per curve $\times 41$ curves $= 27{,}060$ triples tested, **`0` hits**.

### 5.2 Planted Controls and Boundary Tests (`eds/verify_controls.gp`)

1. **Control 1 — Bremner's $7$-square ($d_v = 154$ rank $2$, $d_u = 10374$ rank $1$):**  
   Bremner's $7$-square
   $$\begin{pmatrix} 373^2 & 289^2 & 565^2 \\ 360721 & 425^2 & 23^2 \\ 205^2 & 527^2 & 222121 \end{pmatrix}$$
   has magic sum $3 \cdot 425^2 = 541{,}875$, center $e = 425^2 = 180{,}625$, non-square cells $360{,}721$ and $222{,}121$, and exact Lucas spacings
   $$v = 138{,}600 = 154 \cdot 30^2 \quad (d_v = 154), \qquad u = -41{,}496 = -10{,}374 \cdot 2^2 \quad (d_u = 10{,}374).$$
   - In the **$v$-direction** ($d_v = 154$, certified $\operatorname{rank} E_{154}(\mathbb{Q}) = 2$), two progressions are complete: $(205^2, 425^2, 565^2)$ and $(23^2, 373^2, 527^2)$. Lemma A produces the rational halves $P_1 = (242, -2904)$ and $P_2 = (350, -5880)$ on $E_{154}(\mathbb{Q})$, whose doubles $2P_1, 2P_2$ satisfy $x(2P_1) = (425/30)^2 = 7225/36$ and $x(2P_2) = (373/30)^2 = 139129/900$. Their Néron–Tate canonical height pairing matrix (PARI normalization) has determinant
     $$\det H(2P_1, 2P_2) = 110.5656386848 > 0,$$
     certifying $\operatorname{rank}\langle 2P_1, 2P_2 \rangle = 2$. Thus Theorem 1 properly does not exclude $d_v = 154$.
   - In the **$u$-direction** ($d_u = 10{,}374$), PARI certifies $\operatorname{rank} E_{10374}(\mathbb{Q}) = 1$, and **only one** $u$-progression $(23^2, 205^2, 289^2)$ is complete (giving the single doubled point $x(2P_u) = 42025/4$). This directly illustrates why $7$-squares can have a rank-$1$ spacing class while $9$-squares (which force three complete progressions in both directions) cannot: Corollary 2 proves that no $9$-square at any height can share Bremner's $u$-spacing class $d_u = 10{,}374$.

2. **Control 2 — Planted infinite-order solution to $x(P) + x(Q) = 2x(R)$ on $E_{1254}$ (rank $3$):**  
   On $E_{1254} : y^2 = x^3 - 1254^2 x$ (certified $\operatorname{rank} E_{1254}(\mathbb{Q}) = 3$, the smallest rank-$3$ congruent number), the three integral points
   $$P = (-528,\, 26136), \qquad R = (-363,\, 22869), \qquad Q = (-198,\, 17424)$$
   all have infinite order, denominator $1$, and satisfy
   $$x(P) + x(Q) = (-528) + (-198) = -726 = 2 \cdot (-363) = 2x(R).$$
   None lies in $2E_{1254}(\mathbb{Q})$ (all have $x < 0$), and their canonical height pairing matrix has determinant $\det H(P, Q, R) = 22.6880644236 > 0$, certifying $\operatorname{rank}\langle P, Q, R \rangle = 3$. This confirms that the abscissa-AP equation genuinely admits infinite-order solutions on congruent number curves when the rank-$1$ and doubled-point hypotheses are relaxed, and that our argument produces no false exclusion.

3. **Control 3 — Planted $2$-torsion solution on $E_5$:**  
   $T_1 = (-5, 0)$, $T_2 = (5, 0)$, $T_0 = (0, 0) \in E_5[2]$ satisfy $x(T_1) + x(T_2) = 2x(T_0)$, confirming that finite-order points evade the infinite-order EDS hypothesis.

4. **Control 4 — Boundary controls on minimality and $a \not\equiv 4 \pmod{16}$:**  
   - **(4a) Non-minimal scaling (`VY` p. 3):** On $E_5$ with $G = (-4, 6)$, $B_6(G) = 31955667216432795403292069136 = 178761481355556^2$. Rescaling $E_5$ by $u = \sqrt{B_6(G)}$ produces a non-minimal isomorphic model $E'_5$ on which $B_6(G') = 1$ has no primitive divisor, confirming why fourth-power-free global minimality is required.
   - **(4b) Voutier–Yabuta Remark 1.4 boundary ($a \equiv 4 \pmod{16}$):** On $E_{-12} : y^2 = x^3 - 12x$ ($a = -12 \equiv 4 \pmod{16}$, not of the form $-d^2$), the point $P = (-2, 4)$ satisfies $2P = (4, -4)$, so $B_2(P) = 1$, confirming that Lemma B ($v_2(x(2G)) \le -2$) depends on $-d^2 \not\equiv 4 \pmod{16}$ and that $N_0 = 2$ in Theorem 1.3 is sharp in general.

---

## 6. Climb-Back: Exact Census and Density of Excluded Congruent Numbers

### 6.1 Exact Unconditional Census up to $d \le 1000$ (and $d \le 1254$ on Odd Parity)

Script `eds/verify_rank_statistics.gp` classifies all $608$ squarefree integers $1 \le d \le 1000$ unconditionally with **`0` undecided** cases (using PARI's $2$-descent `ellrank` for $592$ curves, and for the $16$ curves with `ellrank = [0, 2]` and $\operatorname{Sha}(E_d)[2] \cong (\mathbb{Z}/2)^2$, certifying $L(E_d, 1) \ne 0$ and hence $\operatorname{rank} E_d(\mathbb{Q}) = 0$ via Tunnell's 1983 exact integer criterion together with Coates–Wiles 1977):

| Residue class $d \bmod 8$ | Root number $w(E_d)$ | Squarefree $d \le 1000$ | Rank $0$ (non-congruent) | **Rank $1$ (excluded)** | Rank $\ge 2$ (untouched) | Undecided |
|---:|---:|---:|---:|---:|---:|---:|
| $1 \pmod 8$ | $+1$ | $98$ | $76$ | $0$ | $22$ | $0$ |
| $2 \pmod 8$ | $+1$ | $101$ | $82$ | $0$ | $19$ | $0$ |
| $3 \pmod 8$ | $+1$ | $101$ | $89$ | $0$ | $12$ | $0$ |
| $5 \pmod 8$ | $-1$ | $102$ | $0$ | **$102$** | $0$ | $0$ |
| $6 \pmod 8$ | $-1$ | $103$ | $0$ | **$103$** | $0$ | $0$ |
| $7 \pmod 8$ | $-1$ | $103$ | $0$ | **$103$** | $0$ | $0$ |
| **Total** | — | **$608$** | **$247$** | **$308$** | **$53$** | **$0$** |

Key concrete milestones from `eds/verify_rank_statistics.gp`:
- Among the **$361$** congruent numbers $d \le 1000$, **$308$ ($85.32\%$)** have exact rank $1$ and are unconditionally excluded at every height by Corollary 2; only **$53$ ($14.68\%$)** have rank $2$ (starting with $d = 34, 41, 65, 137, 138, 145, 154, 161, 194, 210, 219, 226, 257, 265, 291, 299, 313, 323, 330, 353$), and **$0$** have rank $\ge 3$.
- Extending the $d \equiv 5, 6, 7 \pmod 8$ scan up to $1254$: **all $386$ of $386$** squarefree integers $d \le 1253$ with $d \equiv 5, 6, 7 \pmod 8$ have certified rank $1$ and are excluded at every height. The very first squarefree $d \equiv 5, 6, 7 \pmod 8$ with rank $> 1$ is **$d = 1254 \equiv 6 \pmod 8$** ($\operatorname{rank} E_{1254}(\mathbb{Q}) = 3$).
- The $16$ rank-$0$ curves with $\operatorname{Sha}[2] \cong (\mathbb{Z}/2)^2$ certified by nonzero Tunnell difference $A(d)-2B(d)$ (odd $d$) or $C(d/2)-2D(d/2)$ (even $d$) are:
  $(113, -16)$, $(337, -16)$, $(409, 16)$, $(482, 16)$, $(521, 16)$, $(569, 16)$, $(577, -16)$, $(593, -16)$, $(706, -16)$, $(802, -16)$, $(809, -16)$, $(857, -16)$, $(881, -16)$, $(898, 16)$, $(939, 32)$, $(953, -16)$.

### 6.2 Asymptotic Density Among Squarefree Integers and Congruent Numbers

1. **Unconditional $2$-Selmer density excluded (Heath-Brown, *Invent. Math.* 118 (1994), 331–370):** For the congruent number family $E_d$, Heath-Brown determined the exact limiting distribution of the $2$-Selmer rank $s_2(E_d)$ over squarefree $d$: $P(s_2 = 0) \approx 0.2097$ ($41.94\%$ of $d \equiv 1, 2, 3 \pmod 8$) and $P(s_2 = 1) \approx 0.4194$ ($83.88\%$ of $d \equiv 5, 6, 7 \pmod 8$). Since $\operatorname{rank} E_d(\mathbb{Q}) \le s_2(E_d)$ holds unconditionally, Corollary 2 (together with trivial rank-$0$ exclusion) unconditionally excludes at least **$62.91\%$ of all positive squarefree integers $d$** — including at least **$83.88\%$ of all $d \equiv 5, 6, 7 \pmod 8$** — at every height.
2. **Unconditional positive density of genuine rank-$1$ congruent numbers excluded (Tian–Yuan–Zhang, *Asian J. Math.* 21 (2017), 721–773; A. Smith, `arXiv:1603.08479`):** Smith proved unconditionally (completing the Tian–Yuan–Zhang program) that at least **$55.9\%$** of positive squarefree integers $d \equiv 5, 6, 7 \pmod 8$ satisfy the regular BSD conjecture with analytic and algebraic rank $1$. Thus Corollary 2 excludes an unconditional positive natural density ($\ge 27.95\%$ of all squarefree integers) of genuinely congruent numbers (as opposed to rank-$0$ non-congruent numbers) at every height.
3. **Conjectural and $2^\infty$-Selmer density (Goldfeld 1979; A. Smith, *J. Amer. Math. Soc.*, `arXiv:2207.05674`, `arXiv:2207.05143`):** Goldfeld's conjecture predicts that $50\%$ of quadratic twists $E_d$ have rank $0$, $50\%$ have rank $1$, and $0\%$ have rank $\ge 2$; Smith's $2^\infty$-Selmer distribution theorems prove this $0\%$-density prediction for higher $2^\infty$-Selmer coranks in quadratic twist families. Under Goldfeld's distribution, **natural density $1$ ($100\%$) of all squarefree spacing classes — and $100\%$ of all congruent numbers — are excluded at every height**, restricting every hypothetical $9$-square to the density-$0$ sparse set of congruent numbers with $\operatorname{rank} E_d(\mathbb{Q}) \ge 2$ in both Lucas directions simultaneously.

---

## 7. Scope Boundaries

- **What is proved:** Unconditional all-height exclusion of $\operatorname{rank}\langle 2P_w, 2Q_w, 2R_w \rangle \le 1$ (and hence $\operatorname{rank} E_{d_w}(\mathbb{Q}) \le 1$) in both Lucas spacing directions $w \in \{u, v\}$ of any proper $9$-square of rational squares.
- **What is NOT excluded by Corollary 2:**
  1. Spacing classes $d$ with $\operatorname{rank} E_d(\mathbb{Q}) \ge 2$ — in particular, under parity, **all congruent numbers with $d \equiv 1, 2, 3 \pmod 8$** (since $w(E_d) = +1$ forces positive rank to be even $\ge 2$, starting with $d = 34, 41, 65, \dots, 154, \dots$), as well as rare rank-$\ge 3$ congruent numbers with $d \equiv 5, 6, 7 \pmod 8$ starting at $d = 1254$. (Theorem 1 still excludes any $9$-square on such a curve whose three doubled points lie in a single cyclic subgroup $\mathbb{Z}\cdot(2G)$.)
  2. **$7$-squares and $8$-squares:** Removing even a single cell from a $9$-square breaks one of the three parallel progressions in each direction, leaving at most two doubled points per direction and destroying the $3$-point relation $x(2P) + x(2Q) = 2x(2R)$. Bremner's $7$-square ($d_u = 10{,}374$ of rank $1$, $d_v = 154$ of rank $2$) directly exhibits this boundary.
  3. **Rank-$2$ sieves** (explicitly out of scope for Track EDS).
- **New squares found:** `0` (as expected; no search for new $7+$-squares was run).

---

## 8. Clean-Room Replay Instructions for Sol

From `minds-20261125/neon/`:

```bash
# 1. Verify frozen packet checksums
shasum -a 256 -c eds/EDS-RANK1.sha256

# 2. Replay all four verification scripts (~8 seconds total on 1 core, PARI/GP 2.19)
gp -q eds/verify_algebra_and_small_M.gp
gp -q eds/verify_rank1_d120.gp
gp -q eds/verify_controls.gp
gp -q eds/verify_rank_statistics.gp

# 3. Independently retrieve and hash-verify the two audited arXiv preprints
curl -fsSL https://arxiv.org/pdf/1009.0872.pdf -o /tmp/vy_1009.0872.pdf
curl -fsSL https://arxiv.org/pdf/math/0409540.pdf -o /tmp/emw_0409540.pdf
shasum -a 256 /tmp/vy_1009.0872.pdf /tmp/emw_0409540.pdf
# Expected:
# ad0a2ff1a4933c15923e0ce3efd6912422e755134e858f4cb88e29b6c3cf8667  /tmp/vy_1009.0872.pdf
# 97406123a53bd94140d38e04bd2b00f06512bae0b89543fd20097ae70b853d8f  /tmp/emw_0409540.pdf
```
