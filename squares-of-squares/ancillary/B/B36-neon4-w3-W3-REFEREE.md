# Clean-Room Referee Report — TASK-NIGHT4 Track W3 (Fixed-Relation Finiteness, Local Logarithm Laws, and `(3,2,1)` Placement Closures)

- **Referee:** Neon-4 (Antigravity / Gemini; cross-family clean-room review `Codex -> Gemini`)
- **Author packet reviewed:**
  - `fresh/w3/FIXED-RELATION.md` (SHA-256 `bc66a45114151e1af94e3c49501dab6ea0cbedc6a571e0b91b0055957b82e12a`, Item 1)
  - `fresh/w3/LOCAL-LAWS.md` (SHA-256 `3dbf8bb368d684de152a46089ea4eec905eec1c0716a933a458cd578cc814047`, Items 2–3)
  - Manifest `fresh/w3/SHA256` (`a9590a5576a40be82ecdaf2a8ca0e23245c207f8435598efc09558b443a1e1e8`, verified `2/2 OK`)
- **Cited prior refereed inputs inspected for exact compatibility:** `neon2b/THEOREM-A-REFEREE.md` (`Y1`), `astra/paper-b/paper-v2.tex` §2.1, `neon/eds/EDS-RANK1.md` (`BC48`), `sol/v2/V2-RELATION-LAWS.md` (`BC67`)
- **Verdict:** **CONFIRMED (ZERO MATHEMATICAL CORRECTIONS — FULL SCOPE VERIFIED)**
  - **Item 1 (`FIXED-RELATION.md`):** Every step of the proof is mathematically rigorous — geometric integrality and smoothness of the signed-root surface `V` (`deg 256` over `\mathbb{P}^2`) and open locus `U`, rational isomorphism `E_d \cong E: y^2 = x^3 - s^2 x`, generic nonvanishing at the `s = 0` cuspidal specialization for every sign branch and every 2-torsion translate (via `[2]R`), effective Cartier divisor dimension argument (allowing empty `U`-loci such as `(1,0,0)`), application of `Y1` on the minimal resolution before Faltings over a single number field of definition, and primitive grid finiteness across all spacing classes and Mordell–Weil ranks (ineffective; inherits `Y1`'s recorded ledger scope).
  - **Items 2–3 (`LOCAL-LAWS.md`):** Independently confirmed in both **SageMath** and **standalone PARI/GP 2.19** — the exact formal-group scaling and convergence proof for `L_q(z)` at both `p = 3` and `p = 2` (including ramified `\lambda = \sqrt{s}`), the mod-`27` and mod-`32` logarithm laws, all `162 + 162` local controls (plus multi-point additivity controls and the `q/10`-dropped negative control), all four mod-`9` excluded magnitude families `(4,1,1), (5,2,1), (5,5,2), (5,5,4)`, the endpoint-to-endpoint mod-`8` law, the exact symbolic derivation of `F`, `G = F/r`, and `B(q)`, the complete all-height local exclusions of `(3,2,1)` Placement 2 (`0/41` survivors mod `67`, including `17` at `r = 0`) and Placement 3 (`0/9` survivors mod `19`, including `5` at `r = 0`, exact residues `[1, 1, 4, 4, 6, 7, 9, 13, 17]`), and the Placement 1 residual sign reduction (`(3,-2,-1)` excluded via `r \equiv 0 \pmod{27}`, leaving `(3,2,1)` with `r \equiv 12 \pmod{27}` and `v_2(r) = 3` open in a single direction).
- **Claims:** `0` proper non-Bremner 7+ magic squares; these are fixed-relation constraints at arbitrary ambient rank (not whole-class exclusions); ledger update left to moderator.

---

## 1. Clean-Room Discipline & Dual-System Verification Suite

Strict clean-room isolation was observed:
- Only `fresh/w3/FIXED-RELATION.md`, `fresh/w3/LOCAL-LAWS.md`, and `fresh/w3/SHA256` were inspected from `fresh/w3/`.
- **Zero** author scripts (`log_controls.py`, `placements.py`) were opened, inspected, imported, or executed.
- Every symbolic derivation and numerical verification was independently written and executed from scratch in two standalone programs (`1` core each, `< 8 s` total):
  1. `neon4/w3/verify_w3_sage.py` (SageMath, `~6 s`, output `neon4/w3/verify_w3_sage.json`) — hash verification, `E_d \leftrightarrow E` scaling isomorphism, cuspidal additive group law `w = x/y`, `v_s(\Delta) = 6`, `18` formal power-series specializations of `R` and `[2]R` over `K[[s]]` (`K = \mathbb{Q}(r)(\sqrt{1-r}, \sqrt{1+r})`), `162 + 162` local `p`-adic log controls (`p = 3, M = 3` and `p = 2, M = 8`) + `108`-failure negative control dropping `q/10` + multi-point additivity controls on `E(\mathbb{Q}_p)`, exhaustive verification of the four mod-`9` families and endpoint mod-`8` law, full symbolic derivation of `x(3A) = Z/D`, `x(2B) = N/H`, signed chord `F`, `G = F/r`, and `B(q)`, dual-method exhaustive mod-`67` and mod-`19` plane closures, and Placement 1 sign analysis.
  2. `neon4/w3/verify_w3_pari.gp` (standalone PARI/GP 2.19, `nbthreads=1`, `~2 s`, output `neon4/w3/verify_w3_pari.out`) — independent symbolic verification of the cuspidal group law, `162 + 162` local `ellmul` log controls + `108`-failure `q/10` negative control, exact symbolic `Z/D`, `N/H`, `F`, `G_i = F_i/r`, `G_2(0,q) = 32 B(q)`, `G_3(0,q) = 40 B(q)`, and full mod-`67` (`0/41`) and mod-`19` (`0/9`, exact sorted residues) plane loops.

---

## 2. Detailed Proof & Computation Audit

### 2.1 Item 1 — Fixed-Relation Finiteness Across All Spacings & Ranks (`FIXED-RELATION.md`)
Every logical link in the proof was checked line by line:
1. **Surface `V`, chart `V_0`, and smooth open locus `U`:**
   - The affine chart `V_0: t_{ij}^2 = 1 + ir + js`, `t_{00} = 1` matches the `T_{00} \ne 0` affine chart of the signed-root surface `V \subset \mathbb{P}^8` classified by `Y1` (`paper-v2.tex` §2.1, `neon2b/THEOREM-A-REFEREE.md`).
   - Because the eight nonconstant linear forms `1 + ir + js` define distinct prime divisors in `\mathbb{C}[r, s]`, Kummer theory over `\mathbb{C}(r, s)` gives a field extension of degree `2^8 = 256`; since `\mathbb{C}[V_0]` is finite free of rank `256` over `\mathbb{C}[r, s]`, `\mathbb{C}[V_0] \hookrightarrow \mathbb{C}(V_0)` is injective, certifying geometric integrality of `V_0` (and `V`).
   - On `U` (`s \ne 0` and all nine entries nonzero), the Jacobian `\operatorname{diag}(2 t_{ij})` is invertible, so `U` is étale over an open subset of `\mathbb{A}^2_{(r,s)}` and hence smooth and geometrically integral.
   - **Automatic entry-nonvanishing check (non-blocking corroboration):** Every proper integral (or rational) 9-square automatically lies in `U` because antipodal pairs satisfy `L_{ij} + L_{-i,-j} = 2e`, so `L_{ij} = 0` forces `L_{-i,-j} = 2e` with both `e` and `2e` rational squares, hence `e = 0` and `u = v = 0`, contradicting properness.
2. **Elliptic scheme `E/U` and `BC48` isomorphism:**
   - Confirmed symbolically that scaling `(x, y) \mapsto ((h^2/e)x, (h/\sqrt{e})^3 y)` is a `\mathbb{Q}`-isomorphism (since `e = T_{00}^2` is a rational square) taking `E_d: y^2 = x^3 - d^2 x` (`|v| = d h^2`) to `E: Y^2 = X^3 - s^2 X` (`s = v/e`) and sending the `BC48` abscissas `(e + iu)/h^2` to `x_i = 1 + ir`, with `Y_i^2 = x_i(x_i - s)(x_i + s)` and `\Delta(E) = 64 s^6` (`v_s(\Delta) = 6`, minimal over `K[[s]]`).
3. **Cuspidal specialization, sign branches, and 2-torsion translates:**
   - Because `V_0` is integral and finite over `\mathbb{A}^2_{(r,s)}`, any Hensel-lifted `\mathbb{C}[r,s]`-homomorphism `\mathbb{C}[V_0] \to K[[s]]` (`K = \mathbb{C}(r)(\sqrt{1-r}, \sqrt{1+r})`) extending `\mathbb{C}[r,s] \hookrightarrow K[[s]]` is injective and hence probes the generic point of `U`.
   - Verified symbolically that `w = x/y` (`w(O) = 0`) is an additive isomorphism `\widetilde{E}^{\mathrm{ns}}(K) \xrightarrow{\sim} (K, +)` on the minimal cuspidal cubic `y^2 = x^3`, and reduction `E^0(K((s))) \to \widetilde{E}^{\mathrm{ns}}(K)` is a group homomorphism (Silverman AEC VII.2.1).
   - For every sign branch, `w(\widetilde{R}) = n_- \eta_- / \sqrt{1-r} + n_0 \eta_0 + n_+ \eta_+ / \sqrt{1+r} \ne 0` by the independent Galois involutions flipping `\sqrt{1 \pm r}`. Crucially, `w(\widetilde{[2]R}) = 2 w(\widetilde{R}) \ne 0` in characteristic `0`, proving `[2]R \ne O` generically and hence `R \ne T` generically for **every** 2-torsion section `T \in E[2](U) = \{O, (0,0), (\pm s, 0)\}` without attempting to specialize singular 2-torsion at the cusp. Independently tested on `18` explicit power-series vectors/branches in `K[[s]]`.
4. **Dimension, `Y1` before Faltings, and primitive grid finiteness:**
   - Pullback of the relative effective Cartier divisor `T(U) \subset E` along `R: U \to E` yields an effective Cartier divisor on the integral smooth surface `U` (possibly empty, e.g. `n = (1, 0, 0)` with `T = O`), so every nonempty component has pure dimension `1`.
   - Since `V, U, E, A_i, R` are defined over `\mathbb{Q}`, the finite union of closures across signs, translates, and both directions has finitely many geometric irreducible 1-dimensional components, all defined over a single finite number field `L/\mathbb{Q}`.
   - Passing to the minimal resolution `Y \to V`, `Y1` (`neon2b/THEOREM-A-REFEREE.md`) certifies that every geometric curve of genus `\le 1` on `Y` lies in the degenerate locus (`256` exceptional curves, `128` conics over `u=0, v=0`, `16` quartics over `e=0`), yielding zero proper 9-squares. Every remaining component therefore has smooth projective normalization over `L` of genus `\ge 2`; Faltings' theorem over `L` plus finitely many singular points yields finitely many proper rational projective root points, hence finitely many primitive proper integral 9-squares.
   - **Scope note:** Result is ineffective (no height bound) and inherits `Y1`'s documented ledger scope (`neon2b/THEOREM-A-REFEREE.md`).

### 2.2 Item 2 — Mod-27 and Mod-32 Local Logarithm Laws, Mod-9 Families & Mod-8 Law (`LOCAL-LAWS.md` §§1–2)
- **Primitive congruences & sign normalization:** Confirmed `3 \mid u, v`, `4 \mid u, v`, `e` a unit at `2` and `3`, all nine entries `\equiv 1 \pmod 8`, hence `r, s \in 3\mathbb{Z}_3` and `r, s \in 8\mathbb{Z}_2`. Confirmed `y_i \equiv 1 \pmod 3` (`p=3`) and `\epsilon_i y_i \equiv 1 \pmod 4` with `m_i = \epsilon_i n_i` (`p=2`) uniquely select the binomial branch `z_i = (1 + ir)^{-1/2} \equiv 1 \pmod{3 \text{ or } 4}`.
- **Formal-group scaling & convergence audit (including ramified `\lambda = \sqrt{s}`):**
  - Scaling `(x', y') = (x/s, y/\lambda^3)` on `E_1: y'^2 = x'^3 - x'` puts all three points into `E_1(L) \cong \widehat{E}_1(\mathfrak{m}_L)` (`v_\pi(x') = -2 v_\pi(\lambda) \le -2`, Silverman AEC VII.2.2) with `v_3(z') \ge 1/2` and `v_2(z') \ge 3/2`.
  - Verified absolute convergence of both `w'(z') = z'(1 - z'^4)^{-1/2}` (`v_2(z'^4) \ge 6 > 2`, monomial valuations `\ge 4m + 3/2`) and `\log_{E_1}(w'(z')) = \lambda L_q(z)` (`\log_{E_1}` has integral formal-group coefficients `c_h/h`, additive on the entire maximal ideal `v_p > 0`). Hence `\sum n_i P_i = O \implies \sum n_i L_q(z_i) = 0`.
- **Precision bounds & `162 + 162` controls:**
  - Verified `L_q(z_i) \equiv 1 - ir/2 + q/10 \pmod{27}` (`k = 2` gives `q^2/24 \in 27\mathbb{Z}_3`; `k \ge 3` satisfies `2k - v_3(4k+1) \ge 3`), and since `\sum n_i \equiv 0 \pmod 3` kills `(\sum n_i) q/10 \pmod{27}`, multiplying by `2` gives `2(n_- + n_0 + n_+) - (n_+ - n_-) r \equiv 0 \pmod{27}`.
  - Verified `L_q(z_i) \equiv 1 - ir/2 + 3i^2 r^2/8 \pmod{32}` (`v_2(q/10) \ge 5`, `k \ge 2` gives `v_2 \ge 9`, `h \ge 3` terms of `(1+ir)^{-1/2}` have `v_2 \ge 5`), yielding `(m_- + m_0 + m_+) - \frac{1}{2}(m_+ - m_-) r + \frac{3}{8}(m_- + m_+) r^2 \equiv 0 \pmod{32}`.
  - Both SageMath and PARI/GP independently verified all `162` local controls at `p = 3` (`M = 3`, `w([3]P)/3` agrees with full `L_q(z)` to `\ge O(3^6)` and with `1 - ir/2 + q/10 \pmod{27}`; dropping `q/10` fails on all `108/162` points with `3 \nmid b`) and all `162` local controls at `p = 2` (`M = 8`, `w([8]P)/8` agrees with full `L_q(z)` to `\ge O(2^{19})` and with `1 - ir/2 + 3i^2 r^2/8 \pmod{32}`). Multi-point linear combinations `Q = \sum n_i P_i` in `E(\mathbb{Q}_p)` also passed full additivity and `q/10`-cancellation checks.
- **Excluded families & endpoint mod-8 law:** Exhaustively verified all four magnitude patterns `(4,1,1)` (sum `6`), `(5,2,1)` (`6`), `(5,5,2)` (`12`), `(5,5,4)` (`6`) across all sign choices and placements (`9 \nmid \sum n_i` whenever `3 \mid \sum n_i`), and verified `m_0 = 0 \implies m_- + m_+ \equiv 0 \pmod 8` (`a \equiv \pm b \pmod 8`).

### 2.3 Item 3 — Local Closures of `(3,2,1)` Placements 2 & 3 and Placement 1 Residual (`LOCAL-LAWS.md` §3)
- **Symbolic derivation:** Independently derived `x(2B) = N/H`, `x(3A) = Z/D`, and the signed chord polynomial `F = (N - cH)^2 Z^2 - 2(N + cH)(Nc - qH) ZD + (Nc + qH)^2 D^2 = 0` over `\mathbb{Q}(a, b, c, q)` in both SageMath and PARI/GP. Confirmed `F(0, q) \equiv 0` in all three placements, `G_i = F_i/r \in \mathbb{Z}[r, q]`, `G_2(0, q) = 32 B(q)` (`G_2(0,0) = -96`), `G_3(0, q) = 40 B(q)` (`G_3(0,0) = -120`), and `G_1(r, 0) = 24 + 97r + O(r^2)`.
- **No-denominator-obstruction & `p \equiv 3 \pmod 4` audit:** Over `\mathbb{Q}`, `G_i(r, s^2) = 0` holds as a polynomial identity (`r \ne 0` by properness; `D, H, N - cH \ne 0` by `BC48`/`BC67`). For any `p \equiv 3 \pmod 4`, `p \mid e \implies u \equiv v \equiv 0 \pmod p` (since `-1` is nonsquare mod `p`), contradicting primitivity; thus `r, s \in \mathbb{Z}_{(p)}` and `G_i(\bar r, \bar s^2) \equiv 0 \pmod p` holds unconditionally across the entire square-compatible `\mathbb{F}_p^2` plane, including `\bar r = 0` and repeated/zero-entry residues.
- **Exhaustive plane closures (verified identically in Sage and PARI/GP via both direct `G_i(r, s^2)` and `F_i/r` + `const * B(s^2)`):**
  - **Placement 2 (`(1+r, 1, 1-r)`), `p = 67`:** `4,489` pairs -> `41` square-compatible (`17` at `r = 0`) -> **`0`** zeros. Excluded at every height (both reflections).
  - **Placement 3 (`(1+r, 1-r, 1)`), `p = 19`:** `361` pairs -> `9` square-compatible (`5` at `r = 0`) -> **`0`** zeros; sorted residues `[1, 1, 4, 4, 6, 7, 9, 13, 17]`. Excluded at every height (both reflections).
- **Placement 1 residual (`(1, 1+r, 1-r)`):** Confirmed mod-3-valid sign vectors are `(3, 2, 1)` and `(3, -2, -1)` up to global sign; `(3, -2, -1)` forces `r \equiv 0 \pmod{27}`, contradicting `v_3(r) = 1` (`BC67`), leaving only `(3, 2, 1)` with `r \equiv 12 \pmod{27}` (and `v_2(r) = 3`), open in a single direction.

---

## 3. Replay Commands & Sealed Referee Artifacts

- **Replay commands** (from `minds-20261125/neon4/`, `1` core, `~8 s` total):
  - `DOT_SAGE=/tmp/.sage OMP_NUM_THREADS=1 /opt/homebrew/Caskroom/miniforge/base/envs/sage/bin/python -u w3/verify_w3_sage.py`
  - `/opt/homebrew/bin/gp -q -f -D nbthreads=1 -D breakloop=0 w3/verify_w3_pari.gp`
- **Manifest:** All `5` frozen referee artifacts are sealed in `neon4/w3/W3-REFEREE.sha256`:
  - `W3-REFEREE.md`
  - `verify_w3_sage.py`, `verify_w3_sage.json`
  - `verify_w3_pari.gp`, `verify_w3_pari.out`
