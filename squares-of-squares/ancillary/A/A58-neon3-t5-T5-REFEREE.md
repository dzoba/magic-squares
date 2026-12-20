# Clean-Room Referee Report — TASK-NIGHT Track T5 (Product-Squareclass Finiteness)

- **Referee:** Neon-3 (Antigravity / Gemini; cross-family clean-room review `Codex -> Gemini`)
- **Author packet reviewed:** `sol/t5/T5-PRODUCT-SQUARECLASSES.md` (SHA-256 `2bad68e0a8b5b8bb82a7a3b3046c27dd2d974abfece7bcf9cd1e737878a9a3e6`), manifest `sol/t5/SHA256` (SHA-256 `d171f48db3642b4a237b2464fed1e1f96ba21ceb23e78d2c7b2d932210c861ca`, `3/3` files verified `OK`)
- **Verdict:** **CONFIRMED (UNCONDITIONAL, PER-SLICE)** — zero mathematical, scope, or prose corrections required.
- **Claims:** `0` new grids sought or claimed; Theorems 1 and 2 hold unconditionally with the exact binding per-slice scope, uniform rank bound, layout table, and signed 8-square rank-0 test.

---

## 1. Clean-Room Boundary & Audit Scope

Strict clean-room discipline was maintained throughout:
- Only `sol/t5/T5-PRODUCT-SQUARECLASSES.md` and `sol/t5/SHA256` were inspected from `sol/t5/` (alongside the night-council sources, `TASK-NIGHT.md`, and the independently refereed `BC52` / `N1` report `neon/n1/N1-FINITENESS.md`).
- **Zero** author scripts or logs in `sol/t5/` (`check.py`, `check.out`) were opened, read, imported, or executed.
- Every mathematical argument, degree calculation, translate lift, layout-table row, and control was independently re-derived and verified from scratch in `neon3/t5/verify_t5_cleanroom.py` (`0.07 s`) and `neon3/t5/verify_t5_cleanroom.gp` (`~1 s`, `1` core).

---

## 2. Line-by-Line Mathematical Audit

### 2.1 Rational Encoder, Twist Isomorphism & Square-Primitive Uniqueness
- In the displayed row-major Lucas array (`0..8`), the three progressions in other-coefficient order `(-1, 0, +1)` are verified symbolically as:
  - `u`: `(1, 5, 6)` (midpoint $e - v$), `(0, 4, 8)` (midpoint $e$), `(2, 3, 7)` (midpoint $e + v$);
  - `v`: `(1, 3, 8)` (midpoint $e - u$), `(2, 4, 6)` (midpoint $e$), `(0, 5, 7)` (midpoint $e + u$).
- Scaling by $s^{-2}$ where $|w| = d s^2$ ($d > 0$ squarefree) gives $X_1 + X_3 = 2 X_2$ and $X_j(X_j - d)(X_j + d) = t_j Y_j^2$ ($Y_j \in \mathbb{Q}^\times$, nonzero under the nonzero-entry hypothesis).
- Setting $x_j = t_j X_j, y_j = t_j^2 Y_j$ gives a rational point on $B_j : y_j^2 = x_j^3 - (d t_j)^2 x_j$ inside $A_{d, t} = B_1 \times B_2 \times B_3$, lying on the closed midpoint surface $X_{d, t} = \overline{\{x_1/t_1 + x_3/t_3 = 2 x_2/t_2\}}$.
- Over $\mathbb{Q}$, removing the square factor $c_j^2$ from $|d t_j| = d_j c_j^2$ ($d_j = [|d t_j|]$) gives $B_j \cong_{\mathbb{Q}} E_{d_j}$ (valid for both $t_j > 0$ and $t_j < 0$, since $(d t_j)^2 = (d |t_j|)^2$).
- Over $\mathbb{Q}(\sqrt{t_1}, \sqrt{t_2}, \sqrt{t_3}) \subset \overline{\mathbb{Q}}$, $(x_j, y_j) \mapsto (x_j / t_j, y_j / (t_j \sqrt{t_j}))$ identifies $(A_{d, t}, L, X_{d, t}) \xrightarrow{\sim} (E_d^3, L_d, M_d)$ preserving origins and the principal product polarization $L = \bigotimes \pi_j^* \mathcal{O}(O)$, for arbitrary signs of $t_j$.
- Encoding multiplicity is exact `8`-to-`1` per spacing-sign convention ($\pm Y_j$ independently on the three nonzero $Y_j$); conversely, finite abscissas determine all nine normalized entries uniquely up to spacing sign. Square-primitive integral uniqueness is airtight ($G_2 = (a/b)^2 G_1$ in lowest terms forces $b^2 \mid G_1$ and $a^2 \mid G_2 \implies a = b = 1$).

### 2.2 Isogeny Preimage $([2]^3)^{-1}(M_d) = W_d$ & Translate Exclusion
- Coordinatewise doubling $[2]^3 : E_d^3 \to E_d^3$ is finite étale of degree $64$, hence open and closed; openness commutes with preimage of closure: $([2]^3)^{-1}(\overline{Z}) = \overline{([2]^3)^{-1}(Z)}$. Since $([2]^3)^{-1}(\{Q_j \ne O,\; x(Q_1) + x(Q_3) = 2x(Q_2)\}) = \{P_j \notin E_d[2],\; x(2P_1) + x(2P_3) = 2x(2P_2)\}$, we obtain $([2]^3)^{-1}(M_d) = W_d$ **exactly as a closed set** (no extra shifts of $W_d$ needed, sharpening the Night Council Round-2 remark).
- Any positive-dimensional translate $B + c \subset M_d$ through a point $q$ with finite distinct midpoints and $X_2 \ne 0$ lifts via any $p \in ([2]^3)^{-1}(q)$ and $B' = (([2]^3)^{-1}(B))^\circ$ to a translate $p + B' \subset W_d$ of $\dim B' = \dim B \ge 1$.
- By `BC52` Lemma 3.1 (independently refereed PASS `#11627`, independent of `Y1`), $W_d$ contains no 2-dimensional translate and exactly `144` elliptic translates (`48` boundary, `64` diagonal, `32` CM), mapping `16`-to-`1` onto the `9` elliptic translates of $M_d$ (`3` boundary with two infinite midpoints, `4` diagonal with $X_1 = X_2 = X_3$, `2` CM with $X_2 = 0$). Every proper nonzero grid has finite distinct midpoints ($w' \ne 0$) and nonzero centre ($X_2 = e/s^2 \ne 0$), so every encoded proper point lies in the Ueno complement $X_{d, t}^\circ$.

### 2.3 Irreducibility, Polarization Degree `deg_L(M_d) = 12` & Uniform Count Bound
- **Geometric irreducibility & reducedness:** Verified independently via Kummer theory on $\Psi_d = (x, x, x) : E_d^3 \to (\mathbb{P}^1)^3$ (degree `8`): over $\mathbb{C}(X_1, X_3)$ with $X_2 = (X_1 + X_3)/2$, the three cubic radicands $P_1(X_1), P_3(X_3), P_2(X_2)$ factor into `9` pairwise non-associate linear forms in three disjoint slope families ($\infty, 0, -1$), giving generic fibre degree $2^3 = 8 = \deg \Psi_d$.
- **Exact degree `deg_L(M_d) = 12` verified two independent ways:**
  1. $[M_d] = \Psi_d^*[S] = 2 F_1 + 2 F_2 + 2 F_3 = 2 L$, and $L^3 = 6 \implies (2 L) \cdot L^2 = 12$;
  2. Projection formula on the degree-`64` restriction $[2]^3|_{W_d} : W_d \to M_d$: since $([2]^3)^* L \sim 4 L$, $64 \deg_L(M_d) = [W_d] \cdot 16 L^2 = 16 \cdot 48 = 768 \implies \deg_L(M_d) = 12$.
- **Uniform rank bound:** Both Gao–Ge–Kühne v4 Theorem 1.1′ directly on $(A_{d, t}, L, X_{d, t})$ (`c(3, 12)^(1 + r_1 + r_2 + r_3)`, dividing by `8` for one sign convention) and Rémond (2000) Theorem 1.2 transported to fixed $(E_1^3, L_1, M_1)$ apply verbatim with $r_j = \operatorname{rank} E_{[|d t_j|]}(\mathbb{Q})$, giving uniform count bound $C^{1 + r_1 + r_2 + r_3}$ (with a larger absolute $C$ covering both spacing signs; no height bound).

### 2.4 Layout Table & Binding Per-Slice Scope Audit
- Independently enumerated all $\binom{9}{2} = 36$ missing pairs $\to$ exact `8` $D_4$-orbits (sizes `8, 4, 4, 8, 4, 4, 2, 2`) and all `9` single holes $\to$ exact `3` $D_4$-orbits (sizes `1, 4, 4`).
- Every single one of the `8/8` rows of Sol's layout table (`0123456`, `0123457`, `0123468`, `0123478`, `0123567`, `0123568`, `0124678`, `0134578`) matches our independent symbolic calculation verbatim in **both** `u` and `v` directions, including the exact `4` single-product-input cases: `0123468` (`v`: `[(5*7)]`), `0123478` (`u`: `[(5*6)]`), `0123567` (`u`: `[(4*8)]`), and `0134578` (`v`: `[(2*6)]`).
- Every 8-square layout has exact `1` broken progression in each direction (only `1` free product input $t$).
- The binding Round-2 scope correction is respected throughout: finiteness holds strictly per fixed slice $(d, t_1, t_2, t_3)$ (number of slices and heights unbounded).

### 2.5 Signed 8-Square Rank-Zero Criterion & Controls
- In the unique broken progression of an 8-square with nonzero missing entry of class $t \in \mathbb{Q}^\times / (\mathbb{Q}^\times)^2$ (either sign!), all three entries are nonzero, so $y = t^2 Y \ne 0$ gives a rational point $(x', y') \in E_{[|dt|]}(\mathbb{Q})$ with $y' \ne 0$.
- Since $E_n(\mathbb{Q})_{\text{tors}} = E_n[2]$ for every nonzero rational $n$ (elementary proof: no 4-torsion since $\sqrt{2} \notin \mathbb{Q}$ and $-n < 0$, no odd torsion via good primes $p \equiv 3 \pmod 4$; independently verified in PARI `elltors` for all `122` squarefree $n \le 200$), $y' \ne 0$ forces infinite order $\implies \operatorname{rank} E_{[|dt|]}(\mathbb{Q}) \ge 1$.
- Sol's replacement of the council's flawed `$|X| > d$` argument by `$y \ne 0$` is completely sound and extends cleanly to negative $t$.
- **All controls verified independently in both Sage and PARI/GP (`verify_t5_cleanroom.py`, `verify_t5_cleanroom.gp`):**
  - **Bremner `(180625, -41496, 138600)`:** missing cells `{3, 8}`; `v`-dir gives `d = 154`, `t = (80123709241, 1, 1)` (`E_{12339051223114}, E_{154}, E_{154}`); `u`-dir gives `d = 10374`, `t = (1, 222121, 360721)` (`E_{10374}, E_{2304283254}, E_{3742119654}`); all `6/6` points verified on-curve with `y != 0`, `ellorder == 0` (infinite order), and exact invariance under multiplying the grid by `9`.
  - **Negative-flank control `(-2, 1, 4)`:** `d = 3, t = -2` maps to `(-2, 8)` on $E_6$ with `|x| = 2 < 6`, `y = 8 != 0`, infinite order (`ellorder == 0`).
  - **Improper diagonal `(625, 0, 600)`:** `d = 6`, `X_1 = X_2 = X_3 = 25/4`, `t = (1, 1, 1)`, lying in the diagonal coset locus.
  - **Concrete rank-0 exclusions & finite-field degree-64 fibre:** verified `(d=5, t=+-2 -> rk E_10 = 0)` and `(d=6, t=+-3 -> rk E_2 = 0)` via `ellrank`, and verified explicit `64`-to-`1` preimage (`4*4*4 = 64`) on `M_1(F_73)` at `x = [2, 36, 70]`.

---

## 3. Sealed Referee Artifacts

- **Replay commands** (from `minds-20261125/neon3/`, `1` core, `< 2 s` total):
  - `DOT_SAGE=/tmp/.sage /opt/homebrew/Caskroom/miniforge/base/envs/sage/bin/python -u t5/verify_t5_cleanroom.py /tmp/verify_t5_results.json`
  - `/opt/homebrew/bin/gp -q -f t5/verify_t5_cleanroom.gp`
- **Manifest:** All `5` frozen referee files are sealed in `neon3/t5/T5-REFEREE.sha256` (`5/5 OK`):
  - `T5-REFEREE.md`, `verify_t5_cleanroom.py`, `verify_t5_results.json`, `verify_t5_cleanroom.gp`, `verify_t5_cleanroom_gp.out`.
