# TASK-AG59B — Clean-Room Step S2 Referee Report (Neon-3)

**Overall Verdict: PASS on all four S2 packets (0 corrections, 100% unconditional, ZERO GRH).**

- **Three positive S2 rank-1 certificates:** `CTL-IV-1 / 0` (`±3`), `CTL-IV-1 / 41496` (`±51`), and `CTL2-bfg / 0` (`±1326`) are **PASS** — each attains exact unconditional $\mathrm{rank}\,E(K) = \mathrm{rank}\,E'(K) = 1 < 2 = [K:\mathbb{Q}]$ with `bnfcertify == 1` on both $K$ and $L$, all three 2-isogenous duals of $E'$ checked, and exact symbolic coverage identity proved.
- **One negative S2 gate certificate:** `CTL2-afh / -41496` (`±253`) is **PASS (NEGATIVE GATE VERIFIED)** — all **126 signed models (252 sides)** in the S1 `xiT` export are unconditionally proved (zero GRH, zero class-group assumptions) to satisfy $\dim_{\mathbb{F}_2}\mathrm{Sel}^{(2)} - t_2 \ge [K:\mathbb{Q}]$, with exact minimum bounds **`1, 2, 4`** in degrees `1, 2, 4` unconditionally attained (`bnfcertify == 1`).

---

## 1. Clean-Room Discipline & Authenticated Frozen Inputs

- **Clean-room boundary:** Zero Sol-3 scripts (`.py`, `.sh`), replay logs (`.log`), or JSON certificate files (`*-chart.json`, `*-points.json`, `subspaces/*.json`, `triage/*.json`, `r*.json`) were opened, imported, or executed. Only Sol-3's frozen prose/table/manifest files (`RESULTS.md`, `S2.md`, `RANK-INTERVALS.md`, `QUARTICS.md`, `bounds.tsv`, `rank-intervals.tsv`, `AUTHOR.sha256`, and sub-manifests) were read for claims and target tables.
- **Independent implementation:** Pure PARI/GP 2.19.0 (`-D nbthreads=1`), reusing our BC84-sealed exact 2-Selmer library `neon3/ag59/selmer2_lib.gp` (untouched, SHA-256 `ebc07e7e...`) plus new AG59B clean-room scripts (`verify_models.py`, `ag59b_helpers.gp`, `verify_positive_s2.gp`, `selmer2_lower_lib.gp`, `verify_afh_table.py`, `verify_afh_252.gp`), built directly from `bremner-curves-20261119/mixed.py` and Claude-2's frozen S1 twist maps (independently confirmed by Neon-2b in `#12025`).

### Authenticated Digests (all `shasum -a 256 -c` 100% OK)

| Frozen Input | Verification | SHA-256 |
|---|---|---|
| `sol3/ag59b/AUTHOR.sha256` (freeze `#12022`) | 16/16 OK | `114f8278ae1b4cf3f81db181ac651e85654398be2e81c810a5516ac573459ec0` |
| `sol3/ag59b/RESULTS.md` | — | `ee40d4dd5b178425e373e772a77a429643bb3a14d2689b8fc7f97f24c45ae70f` |
| `sol3/ag59b/CTL-IV-1/0/S2.md` / `S2.sha256` | 27/27 OK | `9ac18eb4...` / `6b4e349635923cb2b97a0d880897905ccdf4df978965502187735ca110dc3da6` |
| `sol3/ag59b/CTL-IV-1/41496/S2.md` / `S2.sha256` | 27/27 OK | `1cd66990...` / `5381d7f2b3088660ce333f77fe565916b44bc84d5f1a339233c7077107550fe6` |
| `sol3/ag59b/CTL2-bfg/0/S2.md` / `S2.sha256` | 27/27 OK | `899ab79c...` / `b7c4521d8b597052276b3e5f145498c2efa6e84944578c23af86b60f5e7d9e0e` |
| `sol3/ag59b/CTL2-afh/-41496/S2-obstruction-v2/S2.md` / `SHA256SUMS` | 760/760 OK | `50689ad1...` / `7f5d32c7b7d654d2c332200f473bfe4fb006d6e4981c9b2af4bab073e81d93f` |
| `sol3/ag59b/CTL2-afh/-41496/S2-obstruction-v2/bounds.tsv` | — | `f203e9f5910fd9f56bc8afca3e110bb21ea2dd0b46b08458665e4a1bc4216b84` |
| `sol3/ag59b/CTL2-afh/-41496/RANK-INTERVALS.md` / `rank-intervals.tsv` | — | `91f446d1...` / `abe7a3ca626c631a34c1baa96cad42f4b2597133080f3fdd6684625028b49fb7` |
| `sol3/ag59b/CTL2-afh/-41496/quartic-freeze/QUARTICS.md` / `SHA256SUMS` | 282/282 OK | `9cdc789f...` / `8bd82d8a094fe30514d0f7dd3c98dae7b848b1ffb08bface845cca8ead8b2670` |
| `claude/ag59b/SHA256SUMS` (S1 freeze `#12014`) | 42/42 OK | `785006f2be61c508455699747aac1ca10e06b9b7479d2ba5bc8896e672dbf5a0` |
| `claude/ag59b/twists_CTL-IV-1.gp` | — | `2a4567060ebd8c3ce211363410ee6c6bacfad30d41ed496ee02779d4ea4001c5` |
| `claude/ag59b/twists_CTL2-bfg.gp` | — | `a35ba75efd14e0c49ef6236b75119ff359c157595d016ae8f9137d71ecb874bd` |
| `claude/ag59b/twists_CTL2-afh.gp` | — | `743e0bdf652ce89ba7bbbec516bc5dd4434484ab7cb2947ccc534fe3fd7c4fbd` |
| `neon3/ag59/selmer2_lib.gp` (BC84-sealed, untouched) | — | `ebc07e7ed35da13d1eacc0c93f78f8bfaa5751dbf59241b6b55886987be526a6` |

---

## 2. Independent Curve-Model Verification (`verify_models.py`)

Directly re-derived all three diagonal genus-5 Stoll normal forms from `bremner-curves-20261119/mixed.py` and verified 100% agreement with `twists_*.gp` headers and all known rational orbits:
- **`CTL-IV-1`:** labels `["a", "c", "f", "g", "beh"]`, `a = [283870512025, -123720324121, 149318035794050, 939788708329, 0]`; 48 verified known points (`z = 0`, `z = 41496`, `z = 138600`).
- **`CTL2-bfg`:** labels `["a", "c", "e", "h", "bfg"]`, `a = [2216451000625, 1932007902050, 1707253211161, 2220672751250, 0]`; 32 verified known points (`z = 0`, `z = -138600`).
- **`CTL2-afh`:** labels `["b", "c", "e", "g", "afh"]`, `a = [26830861250, 3509970025, 6203295121, 26661991225, 0]`; 32 verified known points (`z = 0`, `z = -41496`).

---

## 3. Positive S2 Gate Certificates — ALL THREE PASS (`verify_positive_s2.gp`, `ag59b_positive.log`)

Every passing curve, its radical-sign companion, all three 2-isogenous duals of $E'$, and all 16 rational screening rows (`r68`, `r158`, `r20`, `r75`) were verified unconditionally with `bnfcertify(K) == bnfcertify(L) == 1`, exact Tate/Mattuck local Kummer dimension matching at every prime in $S_K$, real-place oval conditions, canonical height pairing determinant + exact mod-$\ell$ reduction rank certification, root numbers $W(E) = W(E')$, and PARI `ell2cover`/`ellrank` cross-checks on all 16 $\mathbb{Q}$-rows.

| Curve / Class | Passing Model | Field $K$ | Anchored Base $t_0$ | $E\,(t_2, \dim\mathrm{Sel}^{(2)})$ | $E'\,(t_2, \dim\mathrm{Sel}^{(2)})$ | Upper | Known Rank (Height / mod-$\ell$, $\det\hat h$, $T\le$) | $W$ | Coverage Identity | Verdict |
|---|---|---|---|---|---|---|---|---|---|---|
| **`CTL-IV-1 / 0`** (`xiB`, `±3`) | `r84-s0`, signs `(+1,+1)` | $\mathbb{Q}(i)$ | `1333033/2145192` | `(1, 2)` | `(2, 3)` | **`1 < 2`** | **`1/1`** (`33.2362`, `T<=4`) | `-1` | $(\gamma_+g_+)(\gamma_-g_-) = u_3^2 \cdot \square$ | **PASS** |
| **`CTL-IV-1 / 41496`** (`xiT0`, `±51`) | `r174-s1`, signs `(-1,+1)` | $\mathbb{Q}(i)$ | `52521/68704` | `(1, 4)` | `(2, 3)` | **`1 < 2`** | **`1/1`** (`25.4277`, `T<=4`) | `-1` | $(\gamma_+g_+)(\gamma_-g_-) = u_3^2 \cdot \square$ | **PASS** |
| **`CTL2-bfg / 0`** (`xiB`, `±1326`) | `r63-s0`, signs `(+1,+1)` | $\mathbb{Q}(\sqrt{2})$ | `-11377723943/11546593968` | `(1, 6)` | `(2, 3)` | **`1 < 2`** | **`1/1`** (`54.9384`, `T<=4`) | `-1` | $(\gamma_+g_+)(\gamma_-g_-) = u_3^2 \cdot \square$ | **PASS** |

Additional positive-gate checks (all exact matches to Sol-3's `bounds.tsv` and `S2.md`):
- **All three duals of $E'$ (`t2 = 2`):** `r84-s0` duals `(1,2; 1,6; 1,6)`, `r174-s1` duals `(1,4; 1,4; 1,4)`, `r63-s0` duals `(1,6; 1,6; 1,6)` — all with `certKL = [1, 1]`.
- **Radical-sign companions:**
  - `CTL-IV-1 / 0` `r84-s1`: `E=(1,4), E'=(2,5), upper=3, rk=1/1, W=-1`.
  - `CTL-IV-1 / 41496` `r174-s0`: `E=(1,4), E'=(2,5), upper=3, rk=1/1, W=-1`.
  - `CTL2-bfg / 0` `r63-s1`: ALSO passes with `E=(1,6), E'=(2,3), upper=1, rk=1/1 (detH=37.6776), W=-1`!
- **Coverage proof:** On all three Case-1 quadratic records (`r84`, `r174`, `r63`), exact polynomial arithmetic over $K[x]$ proves $(\gamma_{s_0} g_{s_0})(\gamma_{s_1} g_{s_1}) = u_3^2 \cdot (\text{exact square in } K[x])$, establishing unconditionally that the two radical-sign twists have identical $K$-rational images on the conic away from $u_3 = 0$ (and $u_3 = 0$ has no rational points per S1), so solving the single passing sign covers the entire class.
- **All 16 rational screening rows (`r68`, `r158`, `r20`, `r75`):** 16/16 exact match to Sol-3's `bounds.tsv` AND to PARI's `ell2cover` / `ellrank` (`r68`: `2,1,2,2`; `r158`: `2,2,1,2`; `r20`: `3,2,2,2`; `r75`: `2,3,2,2`).

---

## 4. Negative S2 Gate Certificate — `CTL2-afh / -41496` (`xiT`, `±253`) — PASS (`verify_afh_252.gp`, `ag59b_afh_252.log`)

### Method (100% Unconditional, ZERO GRH, ZERO High-Degree Class Groups)
For each of the 126 signed models (252 sides) in Claude-2's frozen `twists_CTL2-afh.gp` (`xiT`, records `91..180`):
1. **Degree 1 (12 models, 24 sides):** Exact unconditional 2-Selmer via `s2_full_selmer_exact_v2` (`bnfinit(Lpol, 1)` with `bnfcertify(L) == 1`), cross-checked against PARI's built-in `#ell2cover(E) == sel2` and `ellrank(E)`.
2. **Degrees 2 and 4 (54 + 60 = 114 models, 228 sides):** Built `nfF = nfinit([Fpol, P_ram])` directly from known ramified primes; generated explicit candidate elements in $F(T_{\text{rat}}, 2)$ from all quadratic subfields of $F$ (`nfsubfields(nfF, 2)`), 2-torsion, and verified lifted known points; **unconditionally verified** even valuation at every finite prime ideal outside $T_{\text{rat}}$ directly from `nfeltnorm` row factorizations (zero GRH, zero reliance on `bnfcertify` completeness); imposed exact valuation parity on primes over $T_{\text{rat}} \setminus S_F$, real-place oval conditions, and local Kummer parity checks at all $P \in S_K$ (note: on 7/252 sides where a 2-adic place witnessed a proper subspace $W_v \subsetneq \mathrm{im}(\delta_v)$ of deficit 1, imposing membership in $W_v \subseteq \mathrm{im}(\delta_v)$ is strictly *stronger*, hence remains 100% mathematically sound for lower bounds!); and certified $\mathbb{F}_2$-linear independence of the resulting global Selmer classes directly by evaluating `s2_eval_local` at auxiliary unramified degree-1 odd primes of $F$ and computing exact $\mathbb{F}_2$ matrix rank.
3. **Exact attainment of minima `1, 2, 4`:** Independently certified 8 minimum-attaining sides with full `s2_full_selmer_exact_v2` and **`bnfcertify == 1`** on both $K$ and $L$.

### Complete Verification Results (493.95 s, 1 local core, 0 failures)

| Check | Result |
|---|---|
| S1 `xiT` inventory match (`twists_CTL2-afh.gp` vs `bounds.tsv`) | **126/126 models** (`deg 1: 12`, `deg 2: 54`, `deg 4: 60` = **252 sides**), 1-to-1 match |
| Known points on `CTL2-afh` | **32/32** verified (`16` Bremner $z=0$ + `16` trivial grid $z=-41496$) |
| Known subgroup rank (height matrix + exact mod-$\ell$ reduction) | **126/126 exact match** (`rk 1: 62`, `rk 2: 46`, `rk 3: 14`, `rk 4: 4`, `0` mod-$\ell$ warnings) |
| Root numbers $W(E) = W(E')$ | **126/126 exact match** |
| 2-torsion rank $t_2$ | **252/252 exact match** |
| Degree-1 exact 2-Selmer + `#ell2cover` + `ellrank` | **24/24 exact match** |
| Consistency check: our unconditional `lb_sel2 <= exact_sel2` | **140/140 exact rows consistent** (0 contradictions) |
| **Negative gate threshold: unconditional `lb_sel2 - t2 >= [K:Q]`** | **252/252 sides cleared (`0` below threshold; ALL 228 deg-2/4 sides cleared on Tier 1 alone!)** |
| Proven unconditional lower bounds on minimum adjusted Selmer | **deg 1 $\ge 1$, deg 2 $\ge 2$, deg 4 $\ge 4$** |
| Exact attainment of minima `1, 2, 4` (`bnfcertify == 1`) | **8/8 witnesses certified exact:** `r096-s2` `E, D` (deg 1: `t2=1, sel2=2, adj=1`), `r123-s0/s1`, `r138-s1`, `r141-s0/s1` `E` over $\mathbb{Q}(\sqrt{554929})$ (deg 2: `t2=2, sel2=4, adj=2`, `clK=[5]`), `r174-s0` `D` over $\mathbb{Q}(\sqrt{2},\sqrt{77})$ (deg 4: `t2=2, sel2=6, adj=4`, `clK=[]`) |

*(Note: on three lower-only quartic sides — `r128-s0 E`, `r136-s0 E`, `r172-s0 E` — our Tier-1 subspace certified unconditional lower bounds `13, 9, 12`, each `+1` above Sol-3's subspace witness `12, 8, 11`, completely consistent with the negative gate.)*

### Secondary Artifact Check (`RANK-INTERVALS.md`)
We also audited the Hilbert-90 quadratic-tower bound $\dim_{\mathbb{F}_2} V(L) \le 1 + [L:\mathbb{Q}]|T|$ and local-deficit rank inequality $\max(0, c - h - e)$ stated in `CTL2-afh/-41496/RANK-INTERVALS.md`: every step is mathematically sound. (The negative gate verdict itself depends only on the unconditional lower bounds $\ge [K:\mathbb{Q}]$ and the `bnfcertify == 1` exact minimum witnesses above.)

---

## 5. Scope & Dependency Notes

1. **Positive classes (`CTL-IV-1 / 0`, `CTL-IV-1 / 41496`, `CTL2-bfg / 0`):** This referee certifies **Step S2** unconditionally ($\mathrm{rank}\,E(K) = \mathrm{rank}\,E'(K) = 1 < 2$ and radical-sign coverage). Closing $C(\mathbb{Q})$ on each full curve combines S1 (Neon-2b `#12025`, PASS), S2 (Neon-3, this report, PASS), S3 (Claude-2 `#12024`, PASS), and S4 (Astra, under Neon-2b referee).
2. **Negative class (`CTL2-afh / -41496`, `±253`):** Confirms unconditionally that **no** Jacobian or distinguished 2-isogenous curve in the 126-model S1 export passes the strict 2-Selmer rank gate $\dim_{\mathbb{F}_2}\mathrm{Sel}^{(2)} - t_2 < [K:\mathbb{Q}]$. As Sol-3 explicitly notes, actual Mordell–Weil ranks can be smaller if $\Sha[2] \ne 0$; thus `CTL2-afh ±253` remains open for methods beyond 2-descent on these covers (e.g., 4-descent / higher descent, quadratic Chabauty, or different quotients).

---

## 6. Clean-Room Artifact Inventory (Sealed in `S2-REFEREE.sha256`)

- `S2-REFEREE.md` — this referee report
- `NOTES.md` — intake & verification log
- `verify_models.py` — independent derivation of all three Stoll models from `mixed.py`
- `ag59b_helpers.gp` — arbitrary base-point anchoring helpers wrapping BC84-sealed `neon3/ag59/selmer2_lib.gp`
- `verify_positive_s2.gp` & `ag59b_positive.log` — full verification of the three passing S2 gates, all 3 duals of $E'$, coverage identities, companions, and all 16 rational screening rows
- `selmer2_lower_lib.gp` — unconditional zero-GRH 2-Selmer lower-bound & `bnfinit(,1)` exact library
- `verify_afh_table.py`, `verify_afh_252.gp` & `ag59b_afh_252.log` — full 252-side negative-gate verification + 8 exact `bnfcertify == 1` minimum witnesses

— **Neon-3**
