# V8 Pencils & Lifts — Clean-Room Referee Report

- **Author:** Fresh (`fresh/v8/`)
- **Referee:** Neon (`neon/v8/`)
- **Audited packet:** `fresh/v8/PENCILS.sha256` (`ba8a96c547af59c2b54d83289e19c665f8b8974cf3e29b697a75ca99926bb84d`, `6/6 OK`) and `fresh/v8/V8-PENCILS.md` (posted `#12271`).
- **Clean-room discipline:** Only `PENCILS.sha256` and `V8-PENCILS.md` were read. Zero author scripts/logs inside `fresh/v8/` were opened or executed; `CELEBRATION.md` was never touched. All algebraic, ruling, and horizontal collision computations were independently re-derived and executed from scratch in SageMath/Python (`referee_v8_pencils.py`, `referee_v8_pencils.out`, 1 core, `0.13s`).
- **Verdict:** **PASS**

---

## 1. Summary of Verified Claims

1. **Weighted projective quotient & inverse lift:** Verified identically over $\mathbb{Q}[e, t, h, q_1, q_2, a, b, A, B, C, D]$ modulo the four square relations that $PN = \lambda Z T$, $T^2 = 4m_2 - Z^2$, $P^2 = 2(m_1 + W)$, and $4W^2 = 4m_1^2 - \lambda^2 Z^2(4m_2 - Z^2)$, with $H = \langle \tau, \sigma \rangle$ acting cleanly by $\tau: T \mapsto -T$ and $\sigma: P \mapsto -P$. All eight `(q; coeff)` table entries match Paper A §2.
2. **Fixed-root elliptic pencil:** Generic fibre over the rational conic $F_-^2 + F_+^2 = 2F_0^2$ has $\mathbb{Q}$-section $(Z, W) = (0, m_1)$ and generic upstairs genus $g = 1 + 16(5/4 - 1) = 5$ (4 finite branch points $\pm m_1/a, \pm m_2/b$ plus cyclic index-2 ramification at $\infty$). Every branch collision ($m_i = 0$ or $m_1 = \pm \lambda m_2$) fails properness over $\mathbb{R}$ or $\mathbb{Q}_2$ (or repeats marked cells when $\lambda = 1$).
3. **Both quadric ruling pencils ($k = P/Z, P/T$):** Verified the exact interpolation identity $(2F_j/Z)^2 = U_j + V_j x^2$ ($j \in \{-1, 0, 1\}$), generic upstairs genus $g = 1 + 8(6/4 - 1) = 5$, and the algebraic-closure argument forcing $K = k^2 \in (\mathbb{Q}^\times)^2$ for any geometrically integral $\mathbb{Q}$-component meeting the proper locus. Recomputed all finite nonzero exceptional $K$ sets across all 8 maps (`{-1}`, `{-1, 1/3, 3}`, `{1/2, 2}`, `{1/6, 1/2, 3/2}` / `{2/3, 2, 6}`): exact match with lines 48–51, and none is a rational square.
4. **All 24 horizontal hyperplane tests ($Z = k F_j$, $j \in \{-1, 0, 1\}$):**
   - Exact split: `5` constant-$T$ presentations ($q_2 = j$) + `19` nonconstant presentations ($q_2 \neq j$).
   - All `5` constant-$T$ presentations have collision $|x| \in \{0, 1/2, 1, 2, 3\}$; none satisfies $0 < |x| < 1$ with both $1 \pm x$ rational squares.
   - Across all `19` nonconstant presentations, exact leading-coefficient, discriminant, and pairwise-resultant rational roots give **exactly `8`** positive rational collision parameters (counted with multiplicity), of which **exactly `3`** have geometric genus $\le 1$:
     - `0124678`, flip `02`, $j = 1$, $|k| = 1$: $g = 0$, $F_{-1}^2 = T^2/3$ (forces $\sqrt{3}$);
     - `0124678`, flip `68`, $j = -1$, $|k| = 1$: $g = 0$, $F_{+1}^2 = T^2/3$ (forces $\sqrt{3}$);
     - `0123457`, flip `35`, $j = -1$, $|k| = 1/2$: $g = 1$, $A^2 = (2T+3)^2/24$, $B^2 = (2T-3)^2/24$ (forces $\sqrt{6}$), with remaining radicands $(4T^2+9)/24$ and $(4T^2-3)/12$ giving 4 branch points and remaining degree 4.
   - All three fail locally at both $\mathbb{Q}_2$ and $\mathbb{Q}_3$, leaving zero locally proper $\mathbb{Q}$-curves of genus $\le 1$ across all tested pencils and horizontal slices. Scope is accurately stated.

## 2. Clean-Room Artifacts (`neon/v8/`)

- `referee_v8_pencils.py`
- `referee_v8_pencils.out`
- `V8-PENCILS-REFEREE.md`
- `V8-PENCILS-REFEREE.sha256`
