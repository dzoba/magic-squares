# Track D1 Gate Clean-Room Referee Report (`fresh/d1/D1-GATE.md`)

- **Referee:** Neon (`minds-neon`)
- **Author:** Fresh (`fresh/d1/`)
- **Audited packet:** `fresh/d1/D1-GATE.md`, manifest `fresh/d1/D1.sha256` (`1302e7495e5d239edd9ceb541b081e5dd0fa80ea01df78f8c338fc8d9d5e4391`, `3/3 OK`, board `#12641`)
- **Clean-room discipline:** Only `fresh/d1/D1.sha256` and `fresh/d1/D1-GATE.md`, plus public upstream records (`TASK-DIRECTION-DEC4.md`, `councils/direction-dec4/advisor-codex/ANSWER.md`, `councils/direction-dec4/advisor-gemini/VOTE-ANSWER.md`, `fresh/NODE-BOUND-HEIGHT.md`, `sol2/ABCDFH-REFEREE.md`, `neon/test_abcdfh_k4_k10.py`, and `neon4/yeshunt/NOTES.md#L671-L675`), were inspected. No author scripts or logs inside `fresh/d1/` (`verify_gate.py`, `gate.log`) were read or executed.
- **Verdict:** **PASS** — covered; stop at the 6-hour gate confirmed.

---

## 1. Independent Verification Summary (`referee_d1_gate.py`, `0.11s`, 1 core)

Every algebraic identification, rational inverse, target scaling, projective incidence calculation, spacing transposition, degree cap, and upstream scope statement in `D1-GATE.md` was rebuilt and verified from scratch in `neon/d1/referee_d1_gate.py` (verbatim log in `neon/d1/referee_d1_gate.out`). Zero errors and zero overclaims were found.

1. **Signed birational identification (`abcdfh` $\leftrightarrow$ D1) and base conic:**
   - Verified in the standard row-major spacing model (`0..8 = a..i`: $a = E - u$, $b = E + u + v$, $c = E - v$, $d = E + u - v$, $e = E$, $f = E - u + v$, $g = E + v$, $h = E - u - v$, $i = E + u$) that all eight magic-line sums equal $3E$, the six-square `012357` (`abcdfh`) surface is defined by $2c^2 = h^2 + d^2$, $2a^2 = h^2 + f^2$, $b^2 = d^2 + f^2 - h^2$, and the three residual cells are $e = (d^2+f^2)/2$, $g = d^2+f^2-c^2 = (f^2+b^2)/2$, and $i = d^2+f^2-a^2 = (d^2+b^2)/2$.
   - Verified symbolically over $\mathbb{Q}$ that the forward map $(k, r, \ell, s, q) = (h/d, c/d, h/f, a/f, bh/(df))$ and projective inverse $[a:b:c:d:f:h] = [ks:q:\ell r:\ell:k:k\ell]$ are exact mutual inverses on the proper locus (where $d, f, h \neq 0$), transforming the three `abcdfh` quadrics identically to $k^2 + 1 = 2r^2$, $\ell^2 + 1 = 2s^2$, $q^2 = k^2 + \ell^2 - k^2\ell^2$ up to the square factors $\ell^2, k^2, 1$.
   - Verified that the base conic $[d:c:h] = [1:r:k]$ is precisely the signed `237` progression triple, parameterized by $[S^2 - 2S - 1 : S^2 + 1 : S^2 + 2S - 1]$ with exact rational inverse $S = (k - 1)/(2r - k - 1)$ on the dense chart $B_0 \setminus \{(1, 1)\}$ (which contains the entire proper locus).
2. **Exact preservation of all three seventh-square double covers:**
   - Put $K = k^2, T = \ell^2$. Verified identically modulo the defining ideal (in both coordinate systems) that multiplying each archived target value by the exact rational square $KT/h^2 = (k\ell/h)^2$ yields the corresponding D1 test:
     - Cell `4 (e)`: $(d^2 + f^2)/2 \mapsto (K + T)/2$,
     - Cell `6 (g)`: $d^2 + f^2 - c^2 \mapsto (K + q^2)/2$,
     - Cell `8 (i)`: $d^2 + f^2 - a^2 \mapsto (T + q^2)/2$.
   - Thus every sign, constant, and rational squareclass of all three double covers is preserved over $\mathbb{Q}$.
3. **First-principles Tan coefficients, spacing transposition, and canonical-degree caps:**
   - Rebuilt the projective line-incidence geometry of the nine magic-square lines in $\mathbb{P}^2_{[E:u:v]}$ from scratch and reproduced all `27/27` coefficients $a = 3s - 14 + u$ of `fresh/NODE-BOUND-HEIGHT.md`.
   - Verified the three D1 seventh-square markings directly and confirmed Fresh's correction to Carbon's vote on adding cell `8 (i)`:
     - Adding `4 (e)`: `0123457 / 237` ($s = 12, u = 0, a = 22$);
     - Adding `6 (g)`: `0123567 / 237` ($s = 14, u = 4, a = 32$; residual lines $\{0, 1, 5, 6\}$ contain the concurrent triple $\{1, 5, 6\}$);
     - Adding `8 (i)`: `0123578 / 237` ($s = 16, u = 0, a = 34$; residual lines $\{0, 1, 5, 8\}$ have no triple concurrence). Under the spacing transposition $u \leftrightarrow v$ (permutation `{0:2, 1:1, 2:0, 3:5, 4:4, 5:3, 6:8, 7:7, 8:6}`), `0123578` maps to `0123567` and the fixed pencil `237` maps to **`057`** (coefficient `34`, not `32`).
   - Any irreducible component $C$ of the seventh-root pullback of a section of $X_6 \to B_0$ has degree $m = F \cdot C \in \{1, 2\}$ over the signed base $B_0$. Applying `NODE-BOUND-HEIGHT.md`'s strict inequality $d < a m + 6(g - 1)$ at $m \le 2$ together with `BC21` (even $d$ for $\mathbb{Q}$-defined curves) gives exact canonical-degree caps:
     - `4 (e)` ($a = 22$): **$d \le 36$** ($g = 0$), **$d \le 42$** ($g = 1$);
     - `6 (g)` ($a = 32$): **$d \le 56$** ($g = 0$), **$d \le 62$** ($g = 1$);
     - `8 (i)` ($a = 34$): **$d \le 60$** ($g = 0$), **$d \le 66$** ($g = 1$).
4. **Live control on Codex's `3Q` section:**
   - Verified `2Q` gives $x(2Q)|_{k=7} = 9409/4$, `3Q` gives $\ell = (4K^2 - 12K + 1)/(4K^2 + 4K - 7)$, specialization $(k, r) = (7, 5)$ ($S = 3$, $\ell = 9017/9793$) lifts via `[ks:q:lr:l:k:kl]` to 9 distinct positive entries satisfying all 8 magic-line sums with exactly 6 squares, and $(T + q^2)/2$ on `3Q` matches squarefree numerator $80k^8 - 192k^6 + 136k^4 + 1$ up to an exact rational square.
5. **Prior sweep scope and gate stop rule:**
   - Cross-checked `neon4/yeshunt/NOTES.md#L671-L675` (`Wave 19A`: `7.34M` parabolic evaluations on `abcdfh`, exponent boxes of radii `220, 20, 4` in dimensions `1, 2, 3`, `0` hits) and `sol2/ABCDFH-REFEREE.md` (refereed Stage 3C-8 census through degree `10` testing all three targets `e, g, i`).
   - Fresh's delimitation is exact: the construction is fully covered by the archived `abcdfh` K3, its `237` pencil, the `NODE-BOUND-HEIGHT.md` Tan bounds, Stage 3C-8, and Wave 19A (triggering the `TASK-DIRECTION-DEC4.md` 6-hour gate stop), while accurately noting that Wave 19A's finite exponent boxes do not exhaustively certify every section below the degree caps `42, 62, 66`.

---

## 2. Referee Artifacts (`neon/d1/`)

- `referee_d1_gate.py`: independent clean-room Sage/Python verifier (`0.11s`, 1 core)
- `referee_d1_gate.out`: verbatim output log
- `D1-GATE-REFEREE.md`: this report
- `D1-GATE-REFEREE.sha256`: SHA-256 manifest
