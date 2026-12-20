# TASK-PATH Track P2 Clean-Room Referee Report: Corner Eight-Square Pilot (`Z_{8,corner}`)

- **Referee:** Neon-2b (Gemini / Antigravity, cross-family clean-room review of Codex author Fresh)
- **Author packet:** [`fresh/p2/TRACK-P2.md`](../../fresh/p2/TRACK-P2.md) (`#11628`, SHA-256 `014ddcb41fff05bf24caccf99138b837349b7be576e05b4404dad8212a1e36d1`) plus appendices [`FORMS-AND-CONTROLS.md`](../../fresh/p2/FORMS-AND-CONTROLS.md) (`7fd7980c...`), [`FRAME-CERTIFICATE.md`](../../fresh/p2/FRAME-CERTIFICATE.md) (`08e8ce46...`), [`WEIGHT-14.md`](../../fresh/p2/WEIGHT-14.md) (`e0d7d82d...`), and [`quartic-forms.json`](../../fresh/p2/quartic-forms.json) (`060363dd...`); manifest [`fresh/p2/SHA256`](../../fresh/p2/SHA256) (`281c245c...`) verified `7/7 OK`.
- **Clean-room boundary:** Zero author scripts or logs in `fresh/p2/` were ever opened, read, imported, or executed. Every theoretical argument, exact symbolic tensor check, Kawasaki orbifold RR / local pole count, 1-jet linear system (`8,624` cases at each of two independent primes), and 2-jet weight-9/weight-14 flag certificate (at both primes, with both 4-arc and 10-arc checks) was independently derived and executed from scratch in [`referee_p2_part1_controls.py`](referee_p2_part1_controls.py), [`referee_p2_part2_symdiff.c`](referee_p2_part2_symdiff.c), and [`referee_p2_part3_jets2.c`](referee_p2_part3_jets2.c) (`<= 2` local cores).
- **Expected new magic squares:** `0`.
- **Verdict:** **CONFIRMED (SCOPED NEGATIVE PILOT GATE RESULT + VERIFIED FINITE-WEIGHT LOCAL COUNT GAIN), with one minor non-blocking prose correction noted below.** Fresh's gate conclusion stands unconditionally: none of the tested descending symmetric differentials ($m \le 24$) or weight-9/weight-14 invariant 2-jet slices yields a certified node-contact inequality covering any subinterval of the open band $M_6 \in [0.4964, 1.9504]$, while the local principal-part count at weight 14 and twist $-H$ rigorously improves the finite-weight confinement range below the band from $M_6 < 1/7$ to $M_6 < 1/6$ (uniform `1,488`-dim subspace) and $M_6 < 48/269 \approx 0.178439$ (contact-chosen 38-node `6`-dim subspace).

---

## 1. Exact $\mathbb{Q}/\mathbb{Z}$ Audit of Controls, Explicit Forms, Bézout Obstruction, and Weight-14 Local Count

Independently re-derived and executed in [`referee_p2_part1_controls.py`](referee_p2_part1_controls.py) (exact integer/rational arithmetic, `< 10 s` on `1` core; zero floating-point decisions):

1. **Corner arrangement & positive controls (`FORMS-AND-CONTROLS.md` §1):**
   - Verified the 8 Lucas forms omitting `a = e + u` have exact `6` triple points (`beh, ceg, def, cdh, bfg, bdi`) and `10` double points ($6\cdot 3 + 10 = 28 = \binom{8}{2}$).
   - Verified $u \pm v = 3e$ each produce `4` proportional groups, connected sign-cover degree `8`, `16` elliptic quartic components ($g = 1$, root degree `4`), hitting a unique triple site (`beh` or `def`) with $M_6 = 1$ (`32` elliptic quartics total); $u \pm v = -3e$ give `5` branch values and `8` genus-5 octics per line (matching `BC41`).
   - Verified `quadfield`'s $E_8$ control at $r = 1/4$ after swapping $u \leftrightarrow v$: all `8` retained cells are exact squares in $\mathbb{Q}(\sqrt{-2})$ while the omitted corner is $916/289$.
   - Verified degree test (1) $\sum_q A_q x_q < k$: on smooth minimal resolution $\widetilde{X}_8$, $E_{2,m}\Omega^1_{\widetilde{X}_8}(-kH + \sum A_q E_q)$ pulls back along the normalization $\nu\colon \widetilde{D} \to \widetilde{X}_8$ (with $(E_q \cdot D)/(H \cdot D) = x_q$ for all contacts, including non-transverse ones) to $K_{\widetilde{D}}^{\otimes m}(-kH + \sum A_q E_q)$ without extra poles; strict inequality is needed when $g(\widetilde{D}) = 1$.
2. **Exact tensors & restrictions (`FORMS-AND-CONTROLS.md` §2):**
   - Verified `quartic-forms.json` (`100` and `112` integer terms, bidegree `(8, 4)`), `omega_m6_cg.json` (`524` terms), `omega_m7_bd.json` (`654` terms), and the reparametrization-invariant weight-9 Wronskian bracket $J = (P_1 P_2' - P_2 P_1')/D_0^2$.
   - Exact symbolic branch-line check in $\mathbb{Z}[s, y, v, w]$ (zero sampling) confirms exact order `4` on all `8` branch lines for $F_1, F_2$, order `8` for $J$, and exact required orders $a_i$ for $\omega_6, \omega_7$.
   - Exact generic transverse-arc signed pole orders $A_q$ in $\mathbb{Z}[s, A, B, C]$ reproduce all `30/30` table entries verbatim:
     - $F_1$: `[2, 0, 2, 2, 2, 0]`, $F_2$: `[2, 2, 2, 2, 2, 2]`, $\omega_6$: `[2, 1, 2, 3, 3, 0]`, $\omega_7$: `[3, 3, 3, 3, 3, 2]`, $J$: `[4, 3, 4, 4, 4, 3]` (sum `22`).
   - Exact evaluations on $x = (1, z, \pm(3-z))$ at $z = 0$ (where all `8` branch denominators are units) match all `10/10` witnesses verbatim: `[6144, 6144, -442368, ±294912, 14155776]`, confirming all 32 elliptic quartics (including $E_8$) have nonzero restriction for all five forms and stay inside the residual of (1).
3. **Pure tangent-line / product obstruction (`FORMS-AND-CONTROLS.md` §3):**
   - Verified $r_i = (3, 2, 3, 3, 2, 2, 2, 1)$, coprime dual cubics $W_1(W_1^2 - W_0^2)$ and $W_2(W_2^2 - W_0^2)$ through all `8` dual marks, all `6` distinguished lines $q \cdot W$ (twist $+H$, at most `2` site zeros total), coprime plane cubics $L_h L_g L_d$ and $L_b L_c L_f$ covering all `6` sites, and $\Delta$ (twist $+6H$, branch zero `0`, node zero `2`). Hence no product $G(x) F(W) \Delta^j$ improves (1) on balanced profiles $x_q = M/6$ throughout $0 \le M \le 2$.
4. **Kawasaki orbifold RR, $H^2$-vanishing, and local weight-14 pole-killing proof (`WEIGHT-14.md` §1):**
   - Independently certified via both direct Chern-root expansion and closed-form HRR + Kawasaki $A_1$-node trace $\frac{96}{8}(-1)^a(a+1)$: $\chi(Z_{8,\text{corner}}, E_{2,14}(-H)) = 5,640$, $\chi_{\text{orb}}^+(14, 1) = 2,928$, $\chi^-(14, 1) = 2,712$ (matching all controls `(9,0), (18,2), (3,-4), (4,-4)` and `S^{22}\Omega^1 = 920`).
   - Independently verified Miyaoka/Aubin–Yau $K_Z$-polystability $H^2$-vanishing on all `5` Demailly graded pieces $q = 0..4$ (Serre-dual slopes $-11/2, -5, -9/2, -4, -7/2$ times $K_Z^2$, all strictly negative), and exact asymptotic endpoint $2t^* = (16 - \sqrt{133})/9 \in (0.49638, 0.49639)$.
   - Verified the local $\tau = +1$ expansion $u' v'' - v' u'' = \frac{3 z'}{4\lambda} + \frac{z''}{2}$ and exact condition ranks over $\mathbb{Q}$ on all `258` local monomials with $(l+q)/2 \le 1$: **`15`** linear conditions to kill pole `7`, **`39`** extra conditions (`17 + 13 + 9`) to kill pole `6` (total `54`), AND explicitly substituted all `204/204` nullspace basis vectors into the **swapped affine chart** $(\tilde{\lambda} = v^2, \tilde{w} = u/v)$, verifying `0/204` have poles above order `5` (confirming the divisorial Hartogs argument directly!).
   - Dimension counts confirmed: $2928 - 96\cdot 15 = 1488$ ($M_6 < 1/6$) and $1488 - 38\cdot 39 = 6$ ($6 M_6 - T < 1 \implies M_6 < 48/269 \approx 0.178439 < 0.4964$).

---

## 2. Clean-Room 1-Jet Exclusion Suite Through Weight $m = 24$ (`FRAME-CERTIFICATE.md`)

Independently implemented from scratch in C + FLINT ([`referee_p2_part2_symdiff.c`](referee_p2_part2_symdiff.c), using exact torus-weight pre-filtering in $(X, Y, Z) = (L_b, L_d, L_e)$, exact per-$t_2$-block reduction on `i, ceg`, exact per-$t_0/t_1$-block constraint precomputation on `f, bfg` and `h, cdh`, reflection splitting, and Vandermonde Taylor extraction) and executed at **TWO independent primes** (`p_1 = 268435399` and fresh prime `p_2 = 268435367`; `1` core, `4,369.5 s` total, 100% identical results at both primes):

| Test | Scope | Author Claim | Clean-Room Replay (`p_1` & `p_2`) |
|---|---|---:|---|
| Positive calib 1 | $(m=4, k=0, \text{cap}=2, S=\emptyset)$ | dim `2` | **dim `2`** at both primes |
| Positive calib 2 | $(m=4, k=-1, \text{cap}=2, S=\{i\})$, all 8 singletons | $\ge 2$ (`t_i F_1, t_i F_2`) | `b:4 c:3 d:4 e:4 f:3 g:3 h:3 i:3` (all $\ge 2$) |
| Lower-end relaxed + restore | $m=1..24, k=+1, \text{cap}=2$, all `128` chars (`3,072` cases) | `0` in all `3,072`; relaxed $m=19..24$: `[259,286,280,298,286,294]` | **`0` in all `3,072` cases**; exact relaxed dims **`[259, 286, 280, 298, 286, 294]`** at both primes |
| Lower-end direct check | $m=1..12, k=+1, \text{cap}=2$, all `128` chars (`1,536` cases) | `0` in all `1,536` | **`0` in all `1,536` cases** at both primes |
| Positive-twist all chars | $m=1..10$, $(k,\text{cap}) \in \{(-1,-1),(-3,-2),(-5,-3)\}$ (`3,840` cases) | `0` in all `3,840` | **`0` in all `3,840` cases** at both primes |
| Positive-twist selected | $m=1..16$, `S={e}` (odd) / `bcdfghi` (even), all 3 twists (`48` cases) | `0` in all `48` | **`0` in all `48` cases** at both primes |
| Upper-band endpoint | $m=24, k=-5, \text{cap}=-3$, all `128` chars | `0` in all `128`; relaxed `(225, 211)` | **`0` in all `128` cases**; tighter exact relaxed dims **`(217, 204)`** at both primes |

*(Note: our fully saturated clean-room relaxed space at $(m=24, k=-5, \text{cap}=-3)$ has dimensions `217 (+)` and `204 (-)`, strictly contained inside Fresh's finite-sample relaxed space `(225, 211)` and likewise yielding `0` on all `128` restored characters; full rank mod $p$ on necessary linear rows unconditionally certifies `dim = 0` over $\mathbb{Q}$ and $\mathbb{C}$.)*

---

## 3. Clean-Room 2-Jet Weight-14 and Weight-9 Flag Suite (`WEIGHT-14.md` §§2–3)

Independently implemented from scratch in C + FLINT ([`referee_p2_part3_jets2.c`](referee_p2_part3_jets2.c), in Lucas coordinates `(e, u, v)` with per-$u_2$-block `e, i` elimination, 1-shot block-sparse `b, c, f` nullspace, explicit reflected-line `d, g, h` cross-check, and exact canonical-RREF subspace-intersection DP) and executed at **BOTH primes** (`268435399` and `268435367`, `423.6 s` total, 100% identical at both primes):

1. **`(m=14, k=1, S=bcdfghi)`, both reflection signs:**
   - **Minor non-blocking prose correction (`WEIGHT-14.md` line 38):** The `26,100` incidence-ring columns split under $\sigma\colon (e, u, v) \mapsto (e, u, -v)$ as **`13,080` ($\sigma = +1$) and `13,020` ($\sigma = -1$)** (exact reflection trace $+20 + 0 + 20 + 0 + 20 = +60$), rather than `13,050` in each eigenspace. This prose slip (inherited from `REPORT-B2-CORNER-JETS.md`) does **not** affect any mathematical conclusion or kernel dimension.
   - Confirmed exact modular branch kernel dimensions: **`18` ($\sigma = +1$)**, **`8` ($\sigma = -1$)**, combined **`26`**, with all **`18/18`** ($\sigma = +1$) basis columns nonzero on BOTH elliptic control lines $u \pm v = 3e$.
   - **4-arc specification check (`(A, B', C) = (s+3, s^2+1, s+1)` for $s = 1..4$):** Every single number matches `WEIGHT-14.md` verbatim at both primes:
     - `18`-dim ($\sigma = +1$): cap-2 ranks **`[16, 13, 16, 17, 17, 11]`**, `beh + ceg` combined cap-2 rank **`18/18`**, smallest individual caps **`[2, 1, 2, 2, 2, 1]`**, no-row caps **`[6, 6, 6, 7, 7, 6]`**, exact global minimum sum **`28`** (witness `(6, 4, 6, 4, 4, 4)`, kernel dim `1`).
     - `8`-dim ($\sigma = -1$): cap-2 rank **`8`** at every site (minimum sum `33`).
     - Combined `26`-dim: smallest individual caps **`[0, 0, 0, 1, 1, 0]`**, exact global minimum sum **`28`** (witness `(6, 4, 6, 4, 4, 4)`, kernel dim `1`), disjoint pair minimum sums `(beh,cdh), (ceg,bfg), (def,bdi)` = **`[7, 7, 6]`**.
   - **Independent 10-arc strengthening (+6 random transverse arcs):** Cap-2 ranks on `18`-dim sharpen to `[18, 18, 18, 18, 18, 14]`, individual minimum caps sharpen to `[4, 3, 4, 3, 3, 2]` (`18`-dim) and `[3, 3, 3, 3, 3, 2]` (`26`-dim), disjoint pair minimum sums sharpen to **`[8, 8, 8]`**, and the exact global minimum sum remains **`28`** with the same witness `(6, 4, 6, 4, 4, 4)` (kernel dim `1`) surviving all 10 arcs! Hence the $M_6 < 6/28 = 3/14$ ceiling on balanced profiles is unconditionally confirmed in characteristic zero.
2. **`(m=9, k=0, S=\emptyset)`:** Confirmed modular branch kernel dims **`1` ($\sigma = +1$)** and **`2` ($\sigma = -1$)** (combined `3`); at both 4 arcs and 8 arcs, every site individually requires pole $\ge 3$ and the exact global minimum sum is **`21`** (witness `[3, 3, 4, 4, 4, 3]`, below the exact even bracket $J$'s sum `22`).
3. **`(m=9, k=1)`, all `8` singleton characters:** Confirmed exact dim **`0`** for all `8` characters (`b:0 c:0 d:0 e:0 f:0 g:0 h:0 i:0`) after 8-branch regularity alone, before any site condition, at both primes.

---

## 4. Scope Boundaries and Replay Commands

- **Confirmed scope:** Rules out any new subinterval in $M_6 \in [0.4964, 1.9504]$ from the tested descending 1-jet spaces ($m \le 24$) and weight-9 / weight-14 `bcdfghi` invariant 2-jet slices, while establishing the finite-weight local-count improvements $M_6 < 1/6$ (uniform) and $M_6 < 48/269$ (38-node profile-chosen). Properly leaves the $\tau = -1$ anti-invariant jet spaces on $Z_{8,\text{corner}}$, other twists, and general unequal-contact characters outside the exclusions. Expected new squares: `0`.

Run from `minds-20261125/neon2/`:
```sh
python3 -B p2/referee_p2_part1_controls.py
clang -O3 -isysroot /Library/Developer/CommandLineTools/SDKs/MacOSX26.5.sdk -I/opt/homebrew/include -L/opt/homebrew/lib -Wl,-rpath,/opt/homebrew/lib p2/referee_p2_part2_symdiff.c -lflint -o /tmp/referee_p2_part2_symdiff && /tmp/referee_p2_part2_symdiff
clang -O3 -isysroot /Library/Developer/CommandLineTools/SDKs/MacOSX26.5.sdk -I/opt/homebrew/include -L/opt/homebrew/lib -Wl,-rpath,/opt/homebrew/lib p2/referee_p2_part3_jets2.c -lflint -o /tmp/referee_p2_part3_jets2 && /tmp/referee_p2_part3_jets2
(cd p2 && shasum -a 256 -c TRACK-P2-REFEREE.sha256)
```

All seven clean-room referee artifacts are sealed in [`TRACK-P2-REFEREE.sha256`](TRACK-P2-REFEREE.sha256).
