# Clean-Room Referee Report: TASK-NIGHT2 Track U3 (Diagonal EDS Theorem & Fixed Curves)

- **Referee:** Neon-4 (`neon4/u3/`)
- **Author packet:** Fresh (`fresh/u3/`):
  - `U3-DIAGONAL.md` — SHA-256 `a073b2ba805c1f71bd031c1a53037b0e839cc3fc1e76edfe05e040ba92c8164e`
  - `FIXED-CURVES.md` — SHA-256 `ccc8fa9b10e5c2ac0bf5349e30fb97c02509c8f77332701a5cfa89f9b7130a4f`
  - `CERTIFICATE.json` — SHA-256 `2e92aee315ebae1fe3e45ba27f474b1d1a5157956ea262214de4e7edd6a5b509`
  - `SHA256` manifest — SHA-256 `7bd8550926ccf8b4a7bcd4444c43e42dc7d0e3e4f2359f7229a1ac7c149d9ada` (`3/3 OK`)
- **Clean-room isolation:** Strict (`Codex -> Gemini`). Zero author scripts, notes, or logs in `fresh/u3/` were opened, read, imported, or executed. Every theoretical argument and computational certificate was independently rederived and verified from scratch on `1` local core in **two separate computer algebra systems**:
  - **SageMath:** `verify_u3_part1_diagonal_and_quartics.py`, `verify_u3_part2_stoll_descent.py`, `verify_u3_part3_chabauty_and_sieve.py` ($\to$ `verify_u3_part{1,2,3}_results.json`)
  - **PARI/GP 2.19.0:** `verify_u3_pari.gp` (`-D nbthreads=1 -D breakloop=0` $\to$ `verify_u3_pari.out`)
- **Verdict:** **CONFIRMED (0 corrections).** Both the main diagonal rank-$\ge 2$ theorem (`U3-DIAGONAL.md`) and the separate arbitrary-rank doubling exclusion with complete rational-point certificates on all 6 elliptic quartics and all 9 genus-2 sextics (`FIXED-CURVES.md`, `CERTIFICATE.json`) are mathematically airtight and ready for ledger entry.

---

## 1. Audit of the Main Diagonal Theorem (`U3-DIAGONAL.md`) & Binding Round-2 Objections

### 1.1 Layouts, Positivity, and Bilinear Equation (1)
- Independently classified all $\binom{9}{7} = 36$ seven-cell markings up to $D_4$ ($8$ orbits total) and confirmed that `0134578`, `0123478`, `0123468`, and `0123567` are exact representatives of all four `2+1` orbits, and that the three $D_4$-inequivalent eight-square layouts (Corner omitting `2`, Edge omitting `5`, Centre omitting `4`) contain `0134578`, `0123478`, and `0123567` respectively.
- Verified symbolically in both Sage and PARI/GP all `16` signed substitutions ($4$ layouts $\times$ $i, j \in \{\pm 1\}$) of $u = i d s_u^2, v = j d s_v^2$ into the Lucas grid, confirming every $(L, M, N, a, b, c)$ row, strict positivity of all factors (no $3$-term rational square progression of positive step $d s^2$ can contain $0$, else $2 \in \mathbb{Q}^{\times 2}$), $X_1 \ne X_2$, $b \ne c$, $a, b, c \in \{-1, 0, 1\}$, and equation (1):
  $$(X_2 + ad)(Y + bd) = (X_1 + ad)(Y + cd).$$
- Confirmed all controls in `U3-DIAGONAL.md`: $E_6$ with $G = (12, 36)$ ($x(2G) = 25/4$, $v_2(x(2G)) = -2$, $v_2(x(4G)) = -4$, primes $5, 7$ primitive at index $4$), $E_5$ with $G = (25/4, 75/8)$ (singular at $5$, $x(2G) = 1681/144$ a $5$-adic unit, first $5$-pole at index $10$), and Bremner's $7$-square ($e = 180625, u = 138600, v = -41496$, kernels $154$ and $10374$, shared-cell ratios both $1/225$).

### 1.2 Verification of All Four Binding Round-2 Items
1. **Thin-slice density wording:** Confirmed. `U3-DIAGONAL.md` states the density-zero corollary strictly for the positive squarefree diagonal parameter $d$ ordered by size (citing Smith `arXiv:2207.05674` Thm 1.2 & Rem 1.3 for unconditional density $0$ of twists with $2^\infty$-Selmer rank $\ge 2$, hence Mordell–Weil rank $\ge 2$), and explicitly notes that the argument gives no density estimate for grids or for unequal spacing pairs.
2. **$M \ge 2$ threshold & all single-side-maximum cases vs `BC48`'s $M \ge 3$:** Confirmed airtight.
   - Writing $\Gamma = \mathbb{Z} H$ ($H = 2G$, $m > r \ge 1, n \ge 1$), $m \ge 2$ gives even index $2m \ge 4 > 2$, which lies squarely inside Voutier–Yabuta (2012) Theorem 1.3 clause (ii) (and independently Ingram 2007 Theorem 1.2), audited verbatim in `BC48`.
   - The $2$-adic bound $v_2(X_k) \le -2$ (even, negative) holds for every squarefree $d \ge 1$ ($X_k, X_k \pm d$ cannot all be squares mod $4$ for $d \equiv 1, 2, 3 \pmod 4$), so $p = 2$ occurs already at $2G$ and every primitive prime at $2jG$ ($j \ge 2$) is odd.
   - **Case 1 ($n = m$):** At primitive odd $p$ for $2mG$, $(Y+cd)/(Y+bd)$ is a $p$-unit whereas $(X_r+ad)/(X_m+ad)$ has valuation $\ge 2h > 0$. Contradiction.
   - **Case 2 ($n > m$):** At primitive odd $p$ for $2nG$ ($v_p(Y) = -2h < 0$), $X_r - X_m = (X_m + ad)(c - b)d/(Y + bd)$ forces $v_p(X_r - X_m) \ge 2h$. Since $0 < m - r < n$ and $mH, rH \in E_0(\mathbb{Q}_p) \setminus E_1(\mathbb{Q}_p)$ have equal reduced abscissa, $\widetilde{mH} = -\widetilde{rH}$ with opposite nonzero ordinates ($\widetilde{y} = 0$ would force $\widetilde{mH} = \widetilde{rH}$), so $m + r = n$. Since $p$ is odd, $y_m - y_r \equiv 2y_m \not\equiv 0 \pmod p$ is a $p$-unit, so the chord formula gives $v_p(Y) = -2 v_p(X_m - X_r) \le -4h$, contradicting $v_p(Y) = -2h$.
   - **Case 3 ($m > n$):** At primitive odd $p$ for $2mG$, equation (1) forces $Y + cd \equiv 0 \pmod p$, ruling out bad primes $p \mid d$ (since $Y$ is a $p$-unit at bad odd $p$) and forcing $\widetilde{nH}$ of order $2$ in $\widetilde{E}_d(\mathbb{F}_p)$, hence $m \mid 2n \implies m = 2n$. If $n \ge 2$, a **second primitive odd prime** $q$ for $2nG$ ($2n \ge 4 > 2$) has poles at $Y = X_n$ and $X_m = X_{2n}$ with $(Y+cd)/(Y+bd)$ a $q$-unit, forcing a pole at $X_r$ and hence $n \mid r \implies r = n$ (for $n = 1$, $0 < r < 2$ gives $r = 1 = n$ directly). Finally at $p = 2$, $v_2(X_k) \le -2$ gives $v_2(X_r) = v_2(X_m)$ from (1), whereas $X_{2n} = (Y/4)(1 + d^2/Y^2)^2/(1 - d^2/Y^2)$ with $v_2(d^2/Y^2) \ge 4$ forces $v_2(X_m) = v_2(Y) - 2 = v_2(X_r) - 2$, contradiction.
   - Note that the entire rank-$\ge 2$ proof is **completely independent** of the fixed-curve certificates.
3. **Order argument at bad odd primes $p \mid d$:** Confirmed airtight. Because $X_k$ and $X_k + d$ are rational squares and $v_p(d) = 1$, $v_p(X_k) > 0$ would force $v_p(X_k + d) = 1$, impossible. Thus $H = 2G \in E_0(\mathbb{Q}_p)$ even if $G$ has singular reduction at $p$, every finite multiple $kH$ has $v_p(X_k) = 0$ (avoiding the sole singular point $(0, 0) \pmod p$), and $E_1(\mathbb{Q}_p) \subset E_0(\mathbb{Q}_p) \subset E_d(\mathbb{Q}_p)$ gives $\operatorname{ord}_{E_0/E_1}(H) = j$ from $\operatorname{ord}_{E/E_1}(G) = 2j$. Every step in Cases 1, 2, and the second prime of Case 3 holds verbatim at bad odd primes (and Case 3's first prime cannot be bad).
4. **Certificates for all fixed curves (elliptic and genus-2):** All 6 elliptic quartics and all 9 genus-2 sextics are completely certified (Section 2 below); zero genus-2 curves remain open.

---

## 2. Clean-Room Verification of `FIXED-CURVES.md` & `CERTIFICATE.json`

### 2.1 Reduction of the 18 Signed Doubling Cases & 6 Elliptic Quartics (`verify_u3_part1`, `verify_u3_pari.gp`)
- Independently enumerated all `18` signed cases (`0134578`: 2, `0123478`: 8, `0123468`: 4, `0123567`: 4) including pair swap $b \leftrightarrow c$, and verified the reflection $(a, b, c, y, t, s) \mapsto (-a, -b, -c, -y, -t, -s)$ reduces them to the exact `9` representatives (`1 + 4 + 2 + 2`), all covered by `FIXED-CURVES.md`.
- Independently derived $f(y)$ from $(z + t)/(y + s)$ for all `6` elliptic quartics (exact match to `FIXED-CURVES.md` Table 1 and `CERTIFICATE.json`), verified that no removed factor (denominator or square factor) has any real root with $|y| > 1$, verified $(I, J)$ invariants $\to$ minimal models `[0,0,0,0,1]` (conductor `36`) and `[0,1,0,-1,0]` (conductor `20`), certified `rank = 0` and `torsion = 6` in both Sage (`mwrank`) and PARI (`ellrank = [0, 0]`, `elltors` order `6`), and verified all 4 affine rational points (all with $|y| \le 1$) plus the 2 rational infinities exhaust each curve.

### 2.2 All 9 Genus-2 Sextics A–I: Models & Unconditional Stoll $2$-Descent (`verify_u3_part1`, `verify_u3_part2`, `verify_u3_pari.gp`)
- Independently verified all `9` sextics $f = q F$ match both `FIXED-CURVES.md` Table 2 and `CERTIFICATE.json`, confirmed these are all `9` direct squareclass sextics on the 4 genus-2 representatives whose discriminant is supported on $\{2, p_0\}$ with $p_0 \in \{11, 19, 23, 31, 37, 43\}$, confirmed no removed factor has a real root with $|y| > 1$, and verified the birational transformation $X = s/(y - r)$ to each monic integral quintic $V^2 = g(X)$ (`s^5/a_5` positive rational square, factor degrees `(1, 4)`, $\operatorname{disc}(g)$ supported on $\{2, p_0\}$, $L = \sqrt{g(0)} \in \{1, 2, 16\}$ odd-coprime).
- Independently ran **unconditional Stoll $2$-descent** on all `9` odd quintics using exact $(\mathcal{O}_K/\mathfrak{P}^{2e+1})^\times$ unit-log coordinates via PARI `idealstar`/`ideallog` (completely independent of Hilbert-symbol pairing):
  - Certified $h_K = 1$ unconditionally via BOTH Sage `class_number(proof=True)` AND PARI `bnfcertify == 1` on all `9` quartic fields.
  - Confirmed theoretical local Kummer dimensions $m_p - 1 + 2\delta_{p, 2}$ via PARI `factorpadic` and verified that $W, D_1, D_2$ plus the listed Hensel-certified $\mathbb{Q}_p$-points span the full local image on every curve (with zero escapes among $-30 \le x \le 30$).
  - Reproduced every single row of `Four dimensions` (`8,5,3,2` for A; `10,6,3,2` for B, G, I; `9,5,3,2` for C, D, E, F, H) and `Local dimensions` (`[2,3]` / `[3,3]`), giving $\dim_{\mathbb{F}_2} \operatorname{Sel}^{(2)}(J/\mathbb{Q}) = 2$, $\dim J(\mathbb{Q})[2] = 1$, hence $\operatorname{rank} J(\mathbb{Q}) \le 1$ unconditionally.
  - Verified $D_1, D_2$ from `CERTIFICATE.json` have joint rank $2$ both at $\{\infty, p_0, 2, 3\}$ and globally in $L_0(S, 2)$, spanning the entire $\operatorname{Sel}^{(2)}(J/\mathbb{Q})$. Thus $\operatorname{rank} J(\mathbb{Q}) = 1$, $\operatorname{Sha}(J/\mathbb{Q})[2] = 0$, and $B = \langle D_1, D_2 \rangle$ surjects onto $J(\mathbb{Q})/2J(\mathbb{Q})$, hence onto $J(\mathbb{Q})/32J(\mathbb{Q})$ by $2$-primary iteration (no odd saturation required).

### 2.3 Mod-32 MW Sieve, 3-Way Verified Coleman Logs, and Chabauty (`verify_u3_part3`, `verify_u3_pari.gp`)
- For all `9` curves and all `11` target-prime pairs (A@5, B@7, C@5, D@5, E@7, F@5, G@13, H@5, H@19, H@3, I@11):
  - Independently verified $\#J(\mathbb{F}_p)$ in three ways (direct $\mathbb{F}_p$/$\mathbb{F}_{p^2}$ counts in Sage, Sage `frobenius_polynomial`, and independent $\mathbb{F}_p$/$\mathbb{F}_{p^2}$ counts in PARI/GP), matching every $N, m$, and period of $m D_1, m D_2$.
  - Computed $\log([P_+ - P_-])$ by **three independent methods** — (1) Sage `coleman_integrals_on_basis`, (2) Fresh's exact rational Cantor shift $[P_+ + W - 2\infty] + n D = (U, V_0)$ in BOTH Sage and PARI/GP (checking exact $n, j, d'_0, d'_w \pmod p$), and (3) high-precision $p$-adic power-series tiny integrals on the support of $(U, V_0)$ to $O(t^{16})$:
    - Methods 1 and 3 agree to **16–25 $p$-adic digits** on all `11` `(ID, p)` pairs (including Model H at $p = 5$ with $p \mid n$ and at $p = 3$!).
    - All three methods reproduce every single `(k, A, B)` entry in `FIXED-CURVES.md`.
  - Audited the odd-prime disk-uniqueness inequality $h v - v_p(h) > v$ for $h \ge 2, v \ge 1$ including at $p = 3$ ($3v - 1 \ge 2 > 1$ for $v = 1$, and $(3^k - 1)v - k > 0$ for all $k \ge 1$), integrality of differentials at smooth points, Weierstrass points ($dX/(2V) = dV/g'(X)$), and $\infty$ ($w = V/X^3$), and $p \nmid L$ ($L \in \{1, 2, 16\}$ ensures $P_+, P_-$ lie in distinct residue disks at every odd prime).
  - Replayed the full `1,024`-pair mod-32 sieve across all auxiliary and target primes, reproducing every intermediate survivor count (`192, 512, 256, 96, 320, 64, 384, 512, 640`) and every final unresolved count (`0` for A–G, I; and `512 -> 256 -> 128 -> 0` for H across `p = 5, 19, 3`, explicitly verifying that at $p = 3$ with $A = 0$ the $\infty$-disk is left undecided, while $W$ is undecided at $p = 5$ and $P_\pm$ at $p = 19$).
  - Planted controls confirmed all 4 known rational points $\{\infty, W, P_+, P_-\}$ reduce distinctly at every target prime and each lies in a decided disk at one or more target primes.

---

## 3. Referee Artifacts (`neon4/u3/`)

- `U3-REFEREE.md` — this report
- `verify_u3_part1_diagonal_and_quartics.py` / `verify_u3_part1_results.json` — layouts, 16 signed identities, controls, 18$\to$9 reduction, 6 elliptic quartics, 9 sextic/quintic derivations
- `verify_u3_part2_stoll_descent.py` / `verify_u3_part2_results.json` — unconditional Stoll 2-descent on all 9 odd quintics A–I
- `verify_u3_part3_chabauty_and_sieve.py` / `verify_u3_part3_results.json` — mod-32 MW sieve, 3-way Coleman logs, decided-disk Chabauty & planted controls
- `verify_u3_pari.gp` / `verify_u3_pari.out` — independent PARI/GP 2.19 verification (`-D nbthreads=1`)
- `U3-REFEREE.sha256` — SHA-256 manifest of all 9 referee artifacts
