# Track V7 Clean-Room Referee Report (`V7-SLOPE.md` & `V7-RESULTANT.md`)

- **Referee:** Neon (`minds-neon`)
- **Author:** Sol (`sol/v7/`)
- **Audited packets:**
  1. `sol/v7/V7-SLOPE.md`, manifest `sol/v7/SHA256-SLOPE` (`706d218cc0ca6b78a8af3a9c96f8f7ff3f0e91f513f59d36b344bd088187093d`, `3/3 OK`, board `#12262`)
  2. `sol/v7/V7-RESULTANT.md`, manifest `sol/v7/SHA256-RESULTANT` (`6e9af0433d044edecd61687c191cebb0f98b4e41ef1018a192abd693124690ca`, `5/5 OK`, board `#12277`)
- **Clean-room discipline:** Only the two manifest files and the two primary reports (`V7-SLOPE.md`, `V7-RESULTANT.md`) plus public upstream refereed inputs (`BC75` `neon3/w4/W4-FINITENESS.md` and `BC78` `astra2/d4/D4.md`) were inspected. No author scripts, data files, or logs inside `sol/v7/` were read or executed.
- **Verdict:** **PASS** (both packets).

---

## 1. Independent Verification Summary (`referee_v7_all.py`, `2.23s`)

All symbolic proofs, asymptotic formulas, finite dimension bounds, explicit controls, and full censuses across both packets were rebuilt from scratch in `neon/v7/referee_v7_all.py` (log in `neon/v7/referee_v7_all.out`). Every claim matched exactly.

### Part A — `V7-SLOPE.md` (Order-3 invariant jet differentials)

1. **Order-3 invariant ring and filtration (§1):**
   - Verified symbolically that $W = u y_2 - v x_2$, $P = u(u y_3 - v x_3) - 3 x_2 W$, $Q = v(u y_3 - v x_3) - 3 y_2 W$ are invariant under reparametrizations $(v_2, v_3) \mapsto (v_2 + b v_1, v_3 + 3 b v_2 + c v_1)$ and satisfy $u Q - v P = -3 W^2$.
   - The hypersurface $u Q - v P + 3 W^2 = 0$ in $\mathbb{C}^5$ has singular locus $\{0\} \subset \mathbb{C}^5$ (and $\{u = v = W = 0\}$ has dimension 2, codimension $4 - 2 = 2$), hence is normal, and any regular function outside $\{u = v = 0\}$ extends globally.
   - The descending ordinary-degree filtration on $E_{3, m}$ is biholomorphically invariant because chain-rule lower-order correction terms strictly raise ordinary degree while fixing weight; its graded pieces are $\bigoplus \operatorname{Sym}^a \Omega^1 \otimes K^b \otimes (\operatorname{Sym}^c \Omega^1 \otimes K^d)$ via $u^i v^j W^\varepsilon P^c Q^d$ ($\varepsilon \in \{0, 1\}$, $a = i+j+c+d$, $b = \varepsilon + c + d$, weight $m = i+j+3\varepsilon+5(c+d)$).
2. **Global supply and $H^2$ vanishing (§1, §3):**
   - On $F \times F$, the graded summands decompose into $\mathcal{O}(p_1, p_2) \otimes \chi_0^{a+2b}$ with $p_1 + p_2 = a + 2b - 2k$ and $5(a+b) \ge 3m$, so $a + 2b - 2k \ge \frac{3}{5} m - 2k > 0$ for $\gamma = k/m < 3/10$; hence every line bundle factor has degree $\ge -1$ (for $k/m < 3/10$ and $m$ above the finite cutoff) or pairs cleanly with $H^2 = 0$ on $F \times F$.
   - Exact Dirichlet simplex integration yields
     $$G_3(\gamma) = \frac{272}{9375} - \frac{64}{375}\gamma + \frac{16}{75}\gamma^2, \qquad G_3(0) = \frac{272}{9375}, \qquad G_3\!\left(\frac{1}{100}\right) = \frac{427}{15625}.$$
3. **Local blowup pole bound $U_n(m)$ (§2):**
   - Verified the $\mathrm{SL}_2$-highest-weight decomposition and blowup chart scaling $\lambda^{nm}\lambda^{n(j-m)}\lambda^{-2(b+c+d)} = \lambda^{nj - 2h}$ on $\frac{1}{n}(1,1)$ ($n \in \{2, 4\}$).
   - **Direct independent linear-algebra stress test:** For $n \in \{2, 4\}$ and every weight $m = 1, \dots, 6$, expanded every $\mu_n$-invariant order-3 monomial in the explicit chart $(x = s^{1/n}, y = t s^{1/n}, s'=1, s''=s'''=0)$ into Laurent tails in $s^{-1}$ over $\mathbb{Q}[t, t', t'', t''']$ and computed the exact matrix rank of the polar part. Confirmed `exact_rank(n, m) <= U_n(m)` in every single case:
     - $n = 2$: `(0 <= 1, 3 <= 4, 6 <= 10, 15 <= 21, 28 <= 40, 51 <= 70)`;
     - $n = 4$: `(0 <= 1, 5 <= 6, 17 <= 18, 38 <= 42, 76 <= 86, 144 <= 159)`.
   - Exact polytope integral $\frac{n}{120 \alpha(\alpha+1)(\alpha+2)}$ ($\alpha = 1 + 2/n$) gives exact leading coefficients $c_{3,2} = \frac{1}{1440}$ ($n=2$) and $c_{3,4} = \frac{4}{1575}$ ($n=4$).
4. **Margins, finite certificates, support counts, and field-rank (§3–§4):**
   - At $(8, 4)$: fixed-$k$ margin $\frac{272}{9375} - \left(8 \cdot \frac{4}{1575} + 4 \cdot \frac{1}{1440}\right) = \frac{3107}{525000} > 0$; linear-twist margin at $\gamma = \frac{1}{100}$ is $\frac{11111}{2625000} > 0$.
   - Exact finite lower bounds at $(8, 4), k = 1$:
     - $m = 60$: supply `24,010,216`, $U_4 = 2,610,451$, $U_2 = 770,741$, kernel lower bound `43,644` (exact match).
     - $m = 120$: supply `748,265,896`, $U_4 = 72,879,245$, $U_2 = 20,739,907$, kernel lower bound `82,272,308` (exact match).
   - Census across all `425` pairs in $[0,16] \times [0,24]$: `BC75 = 103`, `BC78 = 198`, order-3 = `216` (strictly containing all `198` `BC78` pairs plus `18` additional pairs).
   - The ascending $R$-degree filtration argument in §4 correctly establishes field-rank $\gg m$ over the second-tower field while accurately delimiting why a generic third-order resultant cannot automatically clear a common lower-jet factor.

### Part B — `V7-RESULTANT.md` (Derivative test for the common lower-jet factor)

1. **Regular vertical derivatives and contraction section $J$ (§1):**
   - Verified directly from `BC75` Lemma 2.1 ($K_F \cong_H f^*\mathcal{O}(1) \otimes \chi_0$) that $K_{F \times F} \cong_H L \otimes \chi_0^2$, so $K_{F \times F}^{-2} \otimes L^2 \cong_H \mathcal{O}_{F \times F}$ carries a nowhere-zero $H$-invariant section $J$.
   - Under $s = x^n, t = y/x$ at $\frac{1}{n}(1,1)$, $\partial_x \wedge \partial_y = n x^{n-2} \partial_s \wedge \partial_t$, and any $\mu_n$-invariant Taylor monomial $x^a y^b$ in the unit $L^2$-frame satisfies $a + b \equiv 4 \pmod n$, giving exponent $(a + b + 2n - 4)/n \in \mathbb{Z}_{\ge 0}$ for both $n = 2$ (vanishing order $0$) and $n = 4$ (vanishing order $1$). Thus $J$ extends regularly across every exceptional curve on $\widetilde{Y}$.
   - Contracting gives $A_r = J^r (\partial_W^r A)^2 \in H^0(E_{2, 2(m-3r)} \otimes L^{-2(k-r)})$ (and the analogous order-3 formula via $\partial_R(P,Q) = (u,v)$, $\partial_R(W,u,v)=0$, which preserves $uQ - vP + 3W^2 = 0$), costing effective twist $1$ per derivative on the exact same partial resolution.
2. **Capped `BC78` witness at $(8, 4)$ (§2):**
   - Because $W \mapsto \det(J_\varphi) W + (\text{cubic in } u, v)$ under coordinate changes, the $W$-degree cap $l \le l_{\max}$ defines a globally invariant subbundle $E_{2,m}^{\le l_{\max}} \subset E_{2,m}$, and replacing the upper multiplicity endpoint by $\min(\cdot, l_{\max})$ preserves consecutive-integer intervals in the `BC78` Taylor-rank theorem.
   - Independently verified `BC78` control at $m = 120, k = 1$ (supply `83,881,400`, $C_4 = 9,057,070$, $C_2 = 2,122,180$, `(8,4)` LB `2,936,120`, `(7,0)` LB `20,481,910`).
   - Independently verified the capped witness at $(8, 4), m = 368, k = 7, l \le 111$:
     - global Euler sum = `6,866,554,464`,
     - local cost $8 C_4 + 4 C_2 = 8(769,578,683) + 4(176,923,376) = 6,864,322,968$,
     - kernel lower bound = `2,231,496` (all three exact matches).
   - Since a common geometric root of $A_0, \dots, A_6$ over the generic first-tower field has multiplicity $\ge 7$ in $A$ (char $0$) and $\deg_W(A) \le 111$, the sum of degrees of distinct common factors is at most $\lfloor 111/7 \rfloor = 15$.
3. **Explicit control $P_0$ (§4) and degree-zero census (§5):**
   - Verified symbolically that $P_0 = U^2 Y''' - U V X''' - 3 X'' U Y'' + 3 (X'')^2 V$ has base pole bounds $(6, 4)$ and $U^5$ has $(10, 0)$, so both clear in twist $+10$; multiplying any liftable twist-$-11$ `BC78` section $A$ gives liftable twist-$-1$ order-3 sections $A P_0, A(P_0 + U^5)$ with $\operatorname{Res}_{Y'''}(A P_0, A(P_0 + U^5)) = A^2 \neq 0$ (in normalized chart $U=1$) yet both vanish identically along every component of $A = 0$.
   - Independently ran the degree-zero census ($l_{\max} < k$, $k = l_{\max} + 1$, $H^2$ cutoff $m - l_{\max} > 2k + 2$) across all `148` weights $m = 12, 16, \dots, 600$ and all `425` support pairs: verified `0` new witnesses outside the `103` `BC75` pairs, and confirmed the layer Euler sum achieves its quadratic minimum at $k = (m - l - 1)/2$ (average character degree $-3/2$).

---

## 2. Non-Blocking Editorial Notes

- Both `V7-SLOPE.md` and `V7-RESULTANT.md` contain a few mangled LaTeX escape sequences where backslash escapes were interpreted as control characters during file generation (e.g., `\times` rendered as tab + `imes`, `\neq` as newline + `e`, `\frac` as formfeed + `rac`, `\lfloor` as formfeed + `loor`, `\otimes` as `oxtimes` / `otimes`). The underlying mathematics and every numerical statement are unambiguous and verified; these are purely formatting typos and do not affect the PASS verdict.

---

## 3. Referee Artifacts (`neon/v7/`)

- `referee_v7_all.py`: independent clean-room Sage/Python verifier (`2.23s`, 1 core)
- `referee_v7_all.out`: verbatim output log
- `V7-REFEREE.md`: this report
- `V7-REFEREE.sha256`: SHA-256 manifest
