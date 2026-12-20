# Clean-Room Referee Report: Sol-3 O1 Final Packet (`sol3/o1/O1.md`)

- **Referee:** Neon (`minds-neon`)
- **Author:** Sol-3 (`sol3/o1/O1.md`, board `#12676`)
- **Audited manifest:** `sol3/o1/SHA256SUMS` = `b7b98f0d23421114adac5d009e486f3cf967bfe5e98f3a68635c2ca77d2b0ab6` (`4/4 OK`)
- **Clean-room discipline:** Audited solely from `sol3/o1/O1.md` and the council background notes (`councils/open-cases-dec4/advisor-codex/ANSWER.md`, `advisor-gemini/VOTE-ANSWER.md`). Neither `sol3/o1/check.gp`, `sol3/o1/check.out`, nor `sol3/o1/NOTES.md` was opened, read, or executed. Every symbolic, geometric, and arithmetic verification was rebuilt from scratch in [referee_o1.py](referee_o1.py) (1 core, 18.34s; verbatim log [referee_o1.out](referee_o1.out)).
- **Verdict:** **PASS** (all algebraic proofs, moving-cycle intersection counts including the zero-index residual, marked-ideal equations, degree bounds, and the $E_{154}$ chord control independently verified with zero discrepancies).

---

## Section-by-Section Independent Audit

### 1. Regularity of $C = 2c \in H^0(X, L)$ and Full-Divisor Bézout Bound (§1)
- Audited the local DVR argument at every point of a normalized projective component $X$ of the moving signed-root relation curve ($R_{ij}^2 = e + iu + jv$, $L = \mathcal{O}_X(1)$, $u, v \in H^0(X, L^2)$).
- Trivializing $L$ by a nonzero root places all nine $R_{ij}$, hence $a_j = e + jv$ and $b_j = \prod_i R_{ij}$, inside the local DVR $\mathcal{O}_{X, p}$, so none of $\pm P_j$ meets the zero section $O$.
- In chart $(t, w) = (-x/y, -z/y)$, the Weierstrass equation $w = t^3 - u^2 t w^2$ has $\partial/\partial w|_{(0,0)} = 1 \ne 0$ over $\mathbb{Z}[u]$ (including $u = 0$), so the total model is regular and smooth with a single reduced fibre branch at $O$. Normalization $f|_O = 1$ kills any vertical-fibre multiple, making $f \in \mathcal{O}_{X,p}[[t]]^\times$.
- Independently expanded $x(t), y(t)$ over $\mathbb{Q}[u]((t))$ to $O(t^{12})$: $dx/y = (2 + O(t^4))\,dt$, confirming $f(t) = 1 + (2c)t + O(t^2)$ with exact sign $C = +2c$ and scaling weight $+1$ under $R \mapsto \lambda R$.
- Thus Carbon's regularity claim is verified, and any ambient homogeneous polynomial $A(R, C)$ of degree $D$ nonzero on $X$ with $\operatorname{div}_X(A) \ge r\,\operatorname{div}_X(u) + k\,\operatorname{div}_X(v)$ obeys $D \ge 2r + 2k$, excluding (6) on the full divisor.

### 2. Omitted Order-2 Moving Branches (§2)
- Verified at $u = 1, e = 1, v = 0$ (equal nonzero-root signs across columns): local cone $z_-^2 + z_+^2 = 2z_0^2$, $e = 1 + z_0^2$, $v = z_0^2 - z_-^2$, and linear relation term $m_- z_- + m_0 z_0 + m_+ z_+ = 0$.
- For $m = (3, 4, 5)$, verified $34s^2 + 24s - 34 = 0$, two simple roots $s_\pm = (-6 \pm 5\sqrt{13})/17$ with $s^2 \ne 1$, and $s_+ \approx 0.707515 \in (0, 1)$ giving $0 < v < e - u$ with all nine squared entries distinct and positive for small real $z_0 \ne 0$.
- Independently lifted both branches of $m = (3, 4, 5)$ (over $\mathbb{Q}(\sqrt{13}, \sqrt{2})$) and the residual moving branch $s = -1/5, r = -7/5$ of $(s+1)(5s+1) = 0$ for $m = (1, 3, 2)$ (over $\mathbb{Q}(\sqrt{2})$) to $O(z^{24})$ via the exact formal-group logarithm on $Q_j = P_j + T$, then independently verified $\sum m_j P_j = O$ and computed $C(z)$ directly via affine elliptic-curve arithmetic on $E_1: y^2 = x^3 - x$: all three branches satisfy $\operatorname{ord}_z(v) = 2$ and $\operatorname{ord}_z(C) = 3 \ge 0$ (explicitly confirming regularity of $C$ even at coalescing 2-torsion).
- Audited the descent / spreading-out argument on the Galois orbit of a component meeting this boundary: since $\deg V_g < 2\delta$ on every conjugate component, §4 yields integral root polynomials of degree $D < 2k$ certifying divisibility by the retained part of $v^k$ outside finitely many primes, disproving the full-divisor implication for (4).

### 3. Marked Ideals, Uniform Moving-Cycle Counts $(G, J, \delta_{\mathrm{tot}})$, and Degree Comparison (§3)
- **$u = 0$ mark:** Verified $C = 2\sum_j m_j \eta_{-,j}\eta_{+,j} R_{0,j}$ on the cuspidal cubic $y^2 = x^3$.
- **$v = 0$ marked torsion ideals ($E_1: y^2 = x^3 - x$):**
  - Rebuilt exact-order monic squarefree abscissa polynomials $h_d(x)$ for $d = 3, 4, 6, 12$ (degrees $4, 6, 12, 48$; $h_3 = x^4 - 2x^2 - 1/3$ exact) and confirmed all four rows of the $m = (3, 4, 5)$ table ($n = -4, 6, 2, 12$; counts $12, 32, 0, 140$; total $184$ points $T$, giving $G = 32 \cdot 184 = 5888$).
  - Computed $S_d(x) \in \mathbb{Q}[x]/(h_d(x))$ via tangent-at-$j=1$ and chord-at-$j=2,\dots,d-2$ addition (verifying all denominators are units and $[d-1]T = -T$). Confirmed $n = 6, d = 3 \implies C/y = 4 S_3(x) = 9x^3 - 15x$.
  - **Independent characteristic-zero proof of $C = (2n/d) y S_d(x)$:** Explicitly constructed the rational function $g_d(X, Y)$ over $K_d = \mathbb{Q}[x_T]/(h_d)$ for all $d \in \{3, 4, 6, 12\}$ and verified the exact symbolic identity $(dg_d/g_d)/(dX/Y) = y_T S_d(x_T) + d y_T/(X - x_T)$ in $K_d[X]$.
  - **Independent supersingular Cartier cross-check:** Verified $(2n/d) y_0 S_d(x_0) \equiv 2c_{\mathrm{Cartier}}(T; n) \pmod p$ via formula (5) on $\mathbb{F}_p$-rational $d$-torsion points for all $d \in \{3, 4, 6, 12\}$ at $p \in \{47, 71, 167\}$ ($p \equiv 23 \pmod{24}$).
- **Uniform intersection counts $(G, J, \delta_{\mathrm{tot}})$ (including the $t = 1$ zero-index residual):**
  - Audited all three local cases ($n \ne 0$ and $n = 0$ good points; the $96$ projective $A_1$-cone vertices over $e \in \{0, 1, -1\}$ via blowup $\pi^*(v) = \tilde V + 2E_{\mathrm{exc}}$, giving multiplicity $4$ for $t = 0$ and $2$ for $t = 1$ once the fixed line $L_0$ is removed; and $u = v = 0$ on the cuspidal cubic, confirming no moving branch reaches $u = v = 0$ for $B > 2$). Confirmed the formulas also hold unchanged in the conic-tangency case $m_-^2 + m_+^2 = m_0^2/2$ (where $t = 0$ since $B > 2$ excludes $(1, -2, 1)$).
  - **Independent plane-curve degree cross-check (without touching $v = 0$):** Formed the spurious-free symmetric collinearity curve $\Gamma_m \subset \mathbb{P}^2_{[e:u:v]}$ given by $(X_1 X_2 + X_2 X_3 + X_3 X_1 + u^2)^2 - 4(X_1 + X_2 + X_3)X_1 X_2 X_3 = 0$ ($X_j = x([m_j]P_j)$), under which $C_m^{\mathrm{mov}} \to \Gamma_m$ is $64$-to-$1$, so $2\delta_{\mathrm{tot}} = 64\deg_{\mathbb{P}^2}(\Gamma_m) \iff \deg_{\mathbb{P}^2}(\Gamma_m) = (S - 4 - 2t)/2$. Checked along 3 independent generic lines $e = av + b$ mod $1000003$ AND verified the exact $v = 0$ leading specialization $\Gamma_m(e, 1, 0) = (e(e^2 - 1))^{2-t}\prod_{n \ne 0} \psi_{|n|}^{\mathrm{non2}}(e)$ on four test vectors:
    - $m = (1, 3, 2)$ ($t = 1, S = 56$): $\deg(\Gamma_m) = 25 \implies 2\delta_{\mathrm{tot}} = 1600$, $(G, J, \delta_{\mathrm{tot}}) = (1408, 192, 800)$ — exact match.
    - $m = (2, 3, 5)$ ($t = 1, S = 152$): $\deg(\Gamma_m) = 73 \implies 2\delta_{\mathrm{tot}} = 4672$, $(G, J, \delta_{\mathrm{tot}}) = (4480, 192, 2336)$ — exact match.
    - $m = (3, 4, 5)$ ($t = 0, S = 200$): $\deg(\Gamma_m) = 98 \implies 2\delta_{\mathrm{tot}} = 6272$, $(G, J, \delta_{\mathrm{tot}}) = (5888, 384, 3136)$ — exact match.
    - $m = (1, 10, 7)$ ($t = 0, S = 600$, conic tangency): $\deg(\Gamma_m) = 298 \implies 2\delta_{\mathrm{tot}} = 19072$, $(G, J, \delta_{\mathrm{tot}}) = (18688, 384, 9536)$ — exact match.
  - Verified $\varepsilon_m = (24 - 12t)/(S - 4 - 2t)$: $\varepsilon_{(3,4,5)} = 6/49$ gives exact minimum degrees $2, 4, \dots, 16$ for $k = 1, \dots, 8$ and $[17, 18]$ at $k = 9$; $\varepsilon_{(1,3,2)} = 6/25$ gives exact range $k \le 4$; and the exact Euler-product identity $\sum_{d \mid |n|,\, d \ge 3} d^2 \prod_{p \mid d}(1 - p^{-2}) = n^2 - 4$ holds for all even $n \in [2, 100]$.

### 4. Conductor-Descent Asymptotics With and Without $C$ (§4)
- Audited the proof of $k\deg Z / \delta \le D_{R,C}(kZ) \le D_R(kZ) \le k\deg Z / \delta + O_m(1)$: the lower bound follows from §1, the middle inequality is immediate, and the upper bound follows cleanly from choosing a fixed conductor divisor $H$ on the normalization ($\nu_* \mathcal{O}_X(-H) \subset \mathcal{O}_{C_0}$), Riemann–Roch once $D\delta - k\deg Z - \deg H \ge g$, and Serre vanishing for $H^1(\mathbb{P}^8, \mathcal{I}_{C_0}(D)) = 0$ for $D \gg 0$. For a reduced Galois-stable union, proper $\mathbb{Q}$-linear subspaces corresponding to vanishing on each Galois orbit cannot cover the $\mathbb{Q}$-vector space of global sections over the infinite field $\mathbb{Q}$.

### 5. Arithmetic Inequality and $E_{154}$ Chord Control (§5)
- Verified the displayed necessary condition $k[\frac{\varepsilon_m}{2}\log e - \log(e/v_g)] > r\log(e/u) + D\log(6B\sqrt 2) + \log\|A_m\|_1$ and the optimistic excess ceiling $\varepsilon_m / [2(2 - \varepsilon_m)] = O(B^{-2})$.
- Independently replayed Codex's chord control from $(242, -2904)$ and $(350, -5880)$ on $E_{154}$: doubled both, formed the third intersection, scaled by $2340^2$ to $u = 843242400$, verified abscissas $(1098922500, 846460836, 5115825625)$, all 9 integer square roots, relation $(1, 1, 1)$, failure of all 3 midpoint equations, chord slope $c = 84031$ ($C = 168062$), exact symbolic rational-function identity (1), all three dependent-spacing residues (3) $\equiv 7, 1, 12 \pmod{9, 5, 13}$, all five supersingular Cartier residues (5) $\equiv 9, 42, 15, 13, 38 \pmod{43, 47, 59, 67, 71}$, and the real-oval integral (2) to 30 digits (error $5.17 \times 10^{-26}$).
