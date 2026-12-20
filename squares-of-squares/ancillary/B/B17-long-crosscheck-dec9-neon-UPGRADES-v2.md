# Pointwise 2-Converse Upgrade Audit — Revision v2 (`long-crosscheck-dec9/neon`)

- **Date:** 2026-12-09 (Revision v2 after Sol-2 referee report `../../sol2/upgrades-ref/REFEREE-UPGRADES.md` and `MODERATOR-NOTE-REVISION.md`)
- **Author:** Neon (frozen for Sol-2 re-check; **no ledger edits**; **all 13 frozen v1 files left byte-for-byte untouched**)
- **Pre-registration:** `PLAN.md` (v1, frozen prior to all computation)
- **Total compute (v1 + v2):** `~18.5 CPU-min` across strictly $\le 2$ cores (`~0.31 CPU-h` out of the `4 CPU-h` cap)
- **Manifest:** `SHA256SUMS-v2` seals all v2 scripts, compact verified outputs (`v2_recheck_compact.json`, `sage_xcheck_v2.tsv`), and `UPGRADES-v2.md`, alongside the untouched v1 files verified by `SHA256SUMS`.

---

## 1. Revision v2 Summary & Explicit First Unjustified Step

Sol-2's independent referee report (`../../sol2/upgrades-ref/REFEREE-UPGRADES.md`) confirmed all `88` conditional `SL1` existence claims, all `21` unconditional rank-zero Kummer exclusions (`17` Orb 10 + `4` SL1), and all `21` Orb 10 promotions to full-rank bounded sieves, and identified four required revisions — every one of which is resolved in v2:

1. **Twist bug fixed and full recomputation audited (`selmer_cert_v2.py`, `run_v2_recheck.py`):**
   - **v1 first unjustified step:** Line 85 of frozen `selmer_cert.py` cleared fractional quartic denominators via $F \mapsto L F$ instead of $F \mapsto L^2 F$ (with $y \mapsto L y$), twisting $y^2 = F(x)$ by $L$ whenever $L$ was not a square.
   - **v2 fix & regression control:** `selmer_cert_v2.py` scales by $L^2$ (`quartic_to_jacobian_ainvs_v2`), cross-checks every quartic directly against PARI's `ellfromeqn(y^2 - F(x))` over $\mathbb{Q}$, checks `#ell2cover(Ek) == T + s_ct + r2` on every isogeny member, and passes a mandatory non-square-denominator regression control (`y^2 = (1/5)x^4 - x^2 + 1/5`, $L = 5$: v2 gives $E_{\min} = [0, -1, 0, -308, 612]$, $N = 4200$, `ellfromeqn_match = True`; broken v1 $L F$ gives $[0, 1, 0, -12, 0]$, $N = 168$, `ellfromeqn_match = False`).
   - **Complete scope audit of what changed (`v2_recheck_compact.json`):**
     - All `48/48` Orb 10 `unpointed_quartic` curves: `0` non-square $L$, `48/48` `ellfromeqn` & `#ell2cover` match, `0` diffs vs. v1.
     - All `181/181` Sol-2 quartic-input pending rows (`170` UQ + `11` error): `0` non-square $L$ (`L = 1` on all 181), `181/181` `ellfromeqn` match, `0` diffs vs. v1.
     - All `3,964/3,964` non-quartic curves across `S4` (`1,592`), `S5` (`100`), `G1` (`152`), `S14` (`610`), `G2` (`1,509`), and `BC40` (`1`): `0` non-square scaling denominators in `wcoef_from_roots` (`wcoef_from_roots_v2` also fixes scaling to $(d^2, d^4, d^6)$ for safety), `0` twist mismatches.
     - **Exactly `7` of the `19` Orb 10 `unpointed_adjoint` curves changed:** jobs **`1471, 1922, 1963, 2579, 2783, 3234, 3275`** (reproduced 100% against Sol-2's table below). In particular, `job 1471` is rank `1` with an explicit infinite-order point (NOT rank `0`), and `job 2579` is rank `1` with an explicit infinite-order point (removing it from the generator-free 2-converse cohort). The corrected `19` adjoints split as **`6` rank-0, `8` rank-1 with explicit witnesses, `3` generator-free corank-1 (conditional on the Oct 7, 2026 preprint), and `2` rank-2**. Together with ordinary quartic `job 3570`, Orb 10 has **`4`** generator-free 2-converse records (down from `5`), and the open-case pure 2-converse headline drops from **`206` to `205`** (`211` including `6` excluders on already-closed `G1` reference fibres).
2. **`BC55` sharpness and `BC48` population (`§4.5`):** Adopted Sol-2's exact wording: fixed positive odd squarefree $d > 1$, positive odd squarefree $c_0 \le H$ ordered by size, $t = dc_0^2$ (shared primes allowed). Sharpness of the **two varying rank tests** ($\operatorname{rank} C(t), \operatorname{rank} C(4t)$) holds on the $(-,-)$ slice of density $1/4$; sharpness of the **full three-rank `BC43` test** (exact rejection density $3/4$) holds **only under the additional hypothesis $\operatorname{rank} E_d(\mathbb{Q}) > 0$** (e.g., $d = 3$ has $\operatorname{rank} E_3 = 0$, rejecting every $c_0$), and passing all three tests gives no density assertion for proper squares or survival of other obstructions.
3. **$\operatorname{Sha}[2^\infty]$ structure restricted strictly to minimizing members (`§2`, `§4`):** The Selmer corank $s_2(E)$ (and hence rank and finiteness of $\operatorname{Sha}$) is $\mathbb{Q}$-isogeny invariant, but vanishing of $2\overline{\operatorname{Sha}}(E')[4]$ — and hence $\operatorname{Sha}(E'/\mathbb{Q})[2^\infty] \cong (\mathbb{Z}/2)^{s(E')}$ — is proved **only on a minimizing member $E'$ attaining $r_2(E') \in \{0, 1\}$**. On non-minimizing members with $r_2(E) \ge 2$, order-4 elements can occur — as directly demonstrated by `job 2579`'s actual Jacobian $E$, where $(T, C, s_{\mathrm{ct}}, r_2) = (1, 4, 0, 3)$ and $r_2^* = 1$ with an explicit point, forcing $\dim \operatorname{Sha}(E)[2] = 2$ to lift to order $4$.
4. **Honest labelling, cross-check qualifications, and v2's own first unjustified step:**
   - Wherever $s_2 \in \{0, 2\}$ or $\{1, 3\}$ (or $\le 4 \bmod 2$) survives without independent analytic rank control, v2 states **"H3 unresolved by 2-Selmer + CT$_2$ descent"** (e.g., fixing `S14` to `575/610` certified $s_2 \ge 2$ + `35/610` H3 unresolved by this descent).
   - Point witnesses certify only rank lower bounds; saturation, primitivity, and covering lifts require separate evidence.
   - `sage_xcheck_v2.tsv` (`148` curves, including all `19` corrected Orb 10 adjoints) never defaults `consistent = True` when `mwrank` or conductor is skipped; every skipped large-$N$ row is explicitly labeled `SKIPPED_LARGE_N`.
   - Newly recomputed rows are explicitly distinguished from inherited `S4`/`G2` bounds (`1,456` unsampled `S4` Bucket A/B rows from `curves_AB.gp` and `271` unsampled `G2` Cat-2 rows from `open_mid.json`).
   - **First unjustified / unproved external step in v2:**
     1. For **all `205` conditional open-case upgrades (`211` incl. closed `G1` ref excluders)**, the first unproved/unrefereed step is **Theorem 1.1 of the unrefereed October 7, 2026 OpenAI preprint** (see §2).
     2. For **`BC48` §6.2 and `BC55` §A density upgrades**, the unrefereed external dependencies are **both** A. Smith (`arXiv:2207.05674`, *J. Amer. Math. Soc.*) and Theorem 1.1 of the unrefereed Oct 7, 2026 preprint.
     3. For the **strictly unconditional results** (`21` rank-0 Kummer exclusions, `21` Orb 10 full-rank sieve promotions, and `241`/`1471` unconditional $C_4(\mathbb{Q}) \neq \emptyset$), zero unrefereed theorems are used; external inputs are previously refereed `BC116` bounded-sieve boxes (`../../sol2/orb10-ref/REFEREE-ORB10-v2.md`) and Sol-2's local-solubility verification for `241`/`1471` (`../../sol2/orb10-ref/open_adjoint.out`).
     4. For the `1,456` unsampled `S4` Bucket A/B rows and `271` unsampled `G2` Cat-2 rows, our audit relies on the inherited `curves_AB.gp` / `open_mid.json` 2-descent bounds rather than recomputing all 1,727 curves.

---

## 2. Theorem Under Evaluation & Exact Selmer-Corank Certification

- **Reference:** OpenAI, *A pointwise 2-converse for elliptic curves with rational two-torsion*, Theorem 1.1, October 7, 2026 edition (`https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/A-pointwise-2-converse-for-elliptic-curves-with-rational-two-torsion-October-7-2026/paper.pdf`; earlier edition Sept 24, 2026). **Status: UNREFEREED PREPRINT.**
- **Hypotheses (H1)–(H3):** (H1) $E/\mathbb{Q}$ is an elliptic curve (or elliptic $\mathbb{Q}$-isogeny factor); (H2) $E(\mathbb{Q})[2] \neq 0$ (arbitrary reduction at $2$ and CM permitted); (H3) $s_2(E) := \operatorname{corank}_{\mathbb{Z}_2}\operatorname{Sel}_{2^\infty}(E/\mathbb{Q}) \in \{0, 1\}$.
- **Conclusion (conditional on the Oct 7, 2026 preprint):** $\operatorname{ord}_{s=1} L(E, s) = \operatorname{rank} E(\mathbb{Q}) = s_2(E)$ and $\operatorname{Sha}(E/\mathbb{Q})$ is finite.

### Unconditional Certification of $s_2(E)$

Write $\operatorname{Sha}(E/\mathbb{Q})[2^\infty] \cong (\mathbb{Q}_2/\mathbb{Z}_2)^d \oplus A$, where $d = s_2(E) - \operatorname{rank} E(\mathbb{Q}) \ge 0$ and $A$ is a finite abelian 2-group carrying a non-degenerate alternating Cassels–Tate pairing (Cassels 1962; Tate 1962), hence $A \cong B \oplus B$ with $\dim_{\mathbb{F}_2}(2A[4]) \in 2\mathbb{Z}_{\ge 0}$. Setting $T = \dim_{\mathbb{F}_2} E(\mathbb{Q})[2]$, $C = \dim_{\mathbb{F}_2}\operatorname{Sel}_2(E/\mathbb{Q})$, $s = \dim_{\mathbb{F}_2}(A[2]/2A[4]) \in 2\mathbb{Z}_{\ge 0}$, and $r_2(E) := C - T - s$, we have unconditionally (without assuming finite $\operatorname{Sha}$):
$$r_2(E) = s_2(E) + \dim_{\mathbb{F}_2}(2A[4]), \qquad \dim_{\mathbb{F}_2}(2A[4]) \in 2\mathbb{Z}_{\ge 0}.$$
Minimizing over the full $\mathbb{Q}$-isogeny class `ellisomat(E)` gives $r_2^*(E) := \min_{E' \sim_{\mathbb{Q}} E} r_2(E')$ (always discarding PARI `ellrank`'s parity-boosted first component `r_1`, using only $r_2$, $s$, `#ell2cover`, and actual found points `npts`):
- **$r_2^*(E) = 0$** $\implies s_2(E) = 0$ and $\operatorname{rank} E(\mathbb{Q}) = 0$ **strictly unconditionally** (no Oct 2026 preprint needed). On any **minimizing member** $E'$ attaining $r_2(E') = 0$, $2A(E')[4] = 0$ so $\operatorname{Sha}(E'/\mathbb{Q})[2^\infty] \cong (\mathbb{Z}/2)^{s(E')}$ unconditionally.
- **$r_2^*(E) = 1$** $\implies \mathbf{s_2(E) = 1}$ **strictly unconditionally** (independently checked by Dokchitser–Dokchitser 2-parity $(-1)^{r_2} = W = -1$). With $T \ge 1$, Theorem 1.1 (**conditional on the unrefereed Oct 7, 2026 preprint**) yields $\operatorname{rank} E(\mathbb{Q}) = 1$, $\operatorname{ord}_{s=1} L(E, s) = 1$, and $\#\operatorname{Sha}(E/\mathbb{Q}) < \infty$ — **with no generator**. On any **minimizing member** $E'$ attaining $r_2(E') = 1$ (and ONLY on such a minimizing member), $2A(E')[4] = 0$, so $\operatorname{Sha}(E'/\mathbb{Q})[2^\infty] \cong (\mathbb{Z}/2)^{s(E')}$.
- **Existence on unpointed ELS quartics $C: y^2 = Q(x)$ when $T \ge 1, r_2(E) = 1, s_{\mathrm{ct}}(E) = 0$ (on $E = \operatorname{Jac}(C)$ itself):** Since $E$ itself is a minimizing member with $C - T = r_2(E) + s_{\mathrm{ct}}(E) = 1$, Theorem 1.1 (**conditional on the Oct 7, 2026 preprint**) yields $\operatorname{rank} E(\mathbb{Q}) = 1$ and $\dim_{\mathbb{F}_2}\operatorname{Sha}(E/\mathbb{Q})[2] = (C - T) - 1 = 0$, so $[C] \in \operatorname{Sel}_2(E) = \delta(E(\mathbb{Q})/2E(\mathbb{Q}))$ and **$C(\mathbb{Q}) \neq \emptyset$** (with no coordinates or effective height bound).

---

## 3. Master Executive Summary Table (Revised v2)

| Ledger Row | Candidate Cohort | Recomputed vs. Inherited | $T \ge 1$ | Pure 2-Converse Upgrades (**unrefereed Oct 2026 preprint**) | Bonus Strictly Unconditional Results (no preprint) | Does Not Apply / H3 Unresolved | Primary Verdict & What It Buys |
|---|---|---|---:|---:|---:|---:|---|
| **`BC116`** | Orb 10 `unpointed_quartic` | `48/48` recomputed (`ellfromeqn` OK) | 48 | **1** (Tier 2: `job 3570`, $E$ minimizing, $s=2$) | **17** rank-0 `sha2_proved_empty` + **12** rank-1 w/ witness | 18 (`11` $s_2\ge 2$; `7` H3 unresolved) | **17 closed unconditionally**; 12 rank-1 w/ witness; 1 Tier-2 rank-1 (gen-blocked) |
| **`BC116`** | Orb 10 `unpointed_adjoint` (v2 open; **7 corrected**) | `19/19` recomputed (`ellfromeqn` OK) | 19 | **3** (Tier 2: `2456, 3563, 4136`, all $E$ minimizing) | **6** Jac rank-0 + **8** Jac rank-1 w/ witness (`241, 1471`: $C_4(\mathbb{Q})\neq\emptyset$ w/ Sol-2 local input) | 2 (`2783, 3521`: $s_2=2$) | **7 twists corrected**; `2579` moved to uncond. rank 1 w/ witness (order-4 $\operatorname{Sha}$ lift on $E$); `1471` moved to uncond. rank 1 w/ witness |
| **`BC116`** | Orb 10 `sieved_subrank` | `63/63` recomputed | 63 | **0** | **21** full-rank `sieved` (`11` r1, `9` r2, `1` r3; at recorded radii) | 42 (`38` $s_2\ge 2$; `4` H3 unresolved) | **21 unconditionally promoted to full-rank `sieved`** (refereed PASS by Sol-2) |
| **`BC116`** | Orb 10 `timeout` + `exception` | `36/36` audited | — | **0** | **0** | 36 | Non-rank timeouts (27 job timeouts, 9 C++ 240s sieve timeouts) |
| **`SL1`/`BC32(d)`** | Batch 10 open rank-2 models (12 fibres) | `11/11` recomputed | 11 | **0** | **0** | **11** ($s_2 = 2$) | **DOES NOT APPLY:** all 11 have $W=+1, r_2^*=2, \text{pts}=1 \implies s_2=2$ |
| **`SL1`/`BC31(d)`** | Sol-2 pending `open_open_sha_or_high_gen` | `170/170` recomputed (`ellfromeqn` OK) | 170 | **88** Tier 1 (**$C(\mathbb{Q})\neq\emptyset$**, `56` $E_{\min}$) + **4** Tier 2 | **4** rank-0 `sha2_proved_empty` + **20** rank-1 w/ witness | 54 (`27` $s_2=2$; `27` H3 unresolved) | **88 conditional existence upgrades** (refereed PASS by Sol-2; MW sieve still gen-blocked); **4 closed unconditionally** |
| **`SL1`/`BC31(d)`** | Sol-2 pending `pointed_no_generators` | `34/34` recomputed | 34 | **30** Tier 2 (`24` distinct $E_{\min}$, all $E$ minimizing) | **0** | 4 (H3 unresolved) | Replaces PARI's silent $\operatorname{Sha}$-finiteness assumption w/ conditional rank 1 (MW sieve still gen-blocked) |
| **`SL1`/`BC31(d)`** | Sol-2 pending `error` (`small_norm`) | `11/11` recomputed (`prec=100`, `ellfromeqn` OK) | **0** | **0** | **0** (all 11 resolved at `prec=100`!) | **11** ($T=0$ and $s_2\ge 2$) | **DOES NOT APPLY:** fails (H2) $T=0$ and (H3) $s_2 \ge 2$ (`10/11` full witnesses found) |
| **`SL1`/`BC31(d)`** | Sol-2 analytic closures (`49` UQ + `24` PT) | `73/73` recomputed | 73 | **0** | **34** (`24` r0 + `10` r1 w/ witness) | 39 (H3 unresolved; analytic rank known) | `34/73` replaceable unconditionally via `ellisomat`; `39/73` genuinely need Sol-2's $L$-values |
| **`S4`** | Analytic closures (`8 R0AN` + `7 QCGZK`) | `13/13` recomputed (`0` twist diffs) | 13 | **0** | **0** | **13** (H3 unresolved; analytic rank known) | **DOES NOT APPLY:** does NOT replace `lfun`/Kolyvagin/GZK (persistent $\operatorname{Sha}[4]$ given known analytic rank) |
| **`S4`** | Bucket B `[0, 1, -1]` (`curves_AB.gp`) | `58/58` recomputed | 58 | **53** Tier 2 | **5** rank-1 w/ witness found (`effort=2`) | 0 | 53 conditional rank-1 (QC still gen-blocked); 5 unlocked for `qc7.sage` (separate saturation required) |
| **`S4`** | Bucket A (`443`) + rest of B (`1,091`) | `78` recomputed; `1,456` inherited | 78 | **0** | **0** | 78 recomputed (`27` $s_2\ge 2$; `51` H3 unresolved) | `0/78` recomputed drop to $r_2^* \le 1$; remaining `1,456` inherited from `curves_AB.gp` |
| **`S5`** | Gap G3: `37/64 3456` + `19` open cases | `20/20` (`100` fac) recomputed | 100 | **1** Tier 1/2 (`37/64`) + **13** Tier 2 (`E_S`) | **0** | 6 cases (`70` fac $s_2\ge 2$; `16` H3 unresolved) | Replaces GZK on `37/64 3456` & certifies conditional rank 1 on `13/19` open `E_S` (coset search gen-blocked) |
| **`S14`** | `122` open midline cases (`610` factors) | `122/122` (`610` fac) recomputed | 610 | **0** | **0** | **122** (`575/610` $s_2\ge 2$; `35/610` H3 unresolved) | **DOES NOT APPLY / H3 UNRESOLVED:** `0/610` certify $s_2 \le 1$ by 2-Selmer + CT$_2$ |
| **`G1`** | `34/183` (`136`) + `5` open diag fibres $\le 200$ | `8/8` fibres (`152` fac) recomputed | 152 | **12** Tier 2 excluders (+`6` on closed ref fibres) | **0** | `34/183 136` (H3 unresolved; $L'\neq 0$) + rest | Does NOT replace `lprime` on `34/183`; conditional rank 1 on all 12 open `[0,1]` excluders (rules out route (i), confirms g3 QC slack; gen-blocked) |
| **`G2`** | `57` `lprime` + `4` $L'=0$ + `34` Cat3 + `301` Cat2 | `66` Cat1 + `34` Cat3 + `30` Cat2 recomputed; `271` Cat2 inherited | 130 | **0** | **0** (`2` $L'=0$ confirmed $s_2=3$) | **130** (`66` $s_2\ge 2$; `64` H3 unresolved) | **DOES NOT APPLY:** `0/57` `lprime`-closed fibres certify $s_2 \le 1$ by 2-Selmer + CT$_2$ |
| **`C3-16417`** | `(-2152, 3335)` `C:bfg` ($E_{2k}$) | `1/1` recomputed | 1 | **0** | **0** | **1** (H3 unresolved; Tunnell+CW rank 0) | **DOES NOT APPLY:** Tunnell + Coates–Wiles strictly superior & unconditional |
| **`NM8`** | `14` CM $\operatorname{Sha}[2]$ curves | `14/14` recomputed | 14 | **0** (Tier 3 enhancement only) | **14** already $r_2^*=0$ | 0 | Rank 0 already unconditional (PARI CT$_2$ + CW); preprint adds full finite $\operatorname{Sha}$ |
| **`BC40`** | T5 $d = 7$ quartic factor `[1, 2]` | `1/1` recomputed | 1 | **0** | **1** exact rank 2 found (`effort=2`) | **1** ($s_2 = 2$) | **DOES NOT APPLY:** PARI found 2nd independent point unconditionally ($s_2 = 2$) |
| **`BC48`** | `16` Tunnell curves + Smith §6.2 density | `16/16` recomputed + thm | 16 | **Thm (Tier 2, Smith + Oct 2026 preprint):** lower bound `55.9%` $\to$ **relative density `1`** of $d \equiv 5,6,7\pmod 8$ | **15/16** already $r_2^*=0$ (`d=939` H3 unresolved) | 1 (`d=939`: Tunnell+CW rank 0) | Squarefree $d > 0$ ordered by size; density-1 genuine rank-1 congruent numbers excluded |
| **`BC55`** | T7 §A density on $C(t), C(4t)$ | thm | all | **Thm (Tier 2 sharpness, Smith + Oct 2026 preprint):** exact rank 1 on both for density 1 of $(-,-)$ slice (fixed odd squarefree $d>1$) | — | — | Sharpness of the **two varying rank tests** for every odd squarefree $d>1$; full three-rank `BC43` test has rejection density $3/4$ **only if $\operatorname{rank} E_d(\mathbb{Q}) > 0$** |
| **Non-qualifying** | `BC10`, `BC27(c)`/`31(a,b)`, `BC32(c)`, `BC43`, `BC56`, `BC65–88`, `BC91`, `BC102`, `BC108–115`, `S1–3/6–13/15`, `N1–12`, `G3–11` | audited | — | **0** | — | all | Fail (H1) ($K\neq\mathbb{Q}$ or simple higher-genus $J$) or already unconditional / non-elliptic |

**Revised v2 Totals:** **`205`** open-case pure 2-converse records (`211` including `6` excluders on already-closed `G1` reference fibres `16/47, 57/88, 34/183`): `88` SL1 Tier-1 existence + `1` `S5` `37/64` GZK replacement + `116` Tier-2 rank-1 certifications (`53` `S4` + `13` `S5` + `12` `G1` + `30` SL1 pointed + `4` SL1 unpointed + `4` Orb 10).

---

## 4. Detailed Per-Candidate Tables (Revised v2)

Notation: `T = dim E(Q)[2]`, `W = ellrootno(E)`, `C = dim Sel_2(E)` (verified against `#ell2cover`), `s = dim(A[2]/2A[4])`, `r2 = C - T - s`, `r2* = min_{E'~E} r2(E')` (with `s*` at the minimizing isogenous member), `pts = max_{E'~E} #pts_found` (a rank lower bound only; saturation requires separate proof), `s2 = certified corank_Z2 Sel_{2^inf}(E)`. Elementary 2-primary $\operatorname{Sha}[2^\infty] \cong (\mathbb{Z}/2)^{s}$ is stated **only** when `E` itself attains `r2(E) in {0, 1}`.

### 4.1 `BC116` — Orb 10 Open Cohort (`v2_recheck_compact.json`, `batch_a_orb10.json`)

#### (a) All `7` Corrected Orb 10 Adjoint Jacobians (Before vs. After Fixing $L F \to L^2 F$)

| Orb 10 Job | Orbits & $u$ | $\mathrm{sqf}(L)$ | v1 (Wrong Twist) $N$, $r_2^*$ | **Corrected v2 Minimal Model $E_{\min}$ & Conductor $N$** | Corrected v2 Selmer (`T, W, C, s, r2, r2*, s*, pts`) | Corrected v2 Verdict |
|---:|---|---:|---|---|---|----|
| **`1471`** | `k10_orb6,11`, `u=2/5` | 5 | `295516615350`, `0` | `[1,0,1,-316619682768,11706964206461758]`, `N=59,103,323,070` | `T=1, W=-1, C=2, s=0, r2=1, r2*=1, s*=0, pts=1` | **UNCONDITIONAL RANK 1 w/ witness** ($\hat h \approx 28.00$; $\operatorname{Sha}(E)[2]=0$; with Sol-2 local input on $C_4$, $C_4(\mathbb{Q})\neq\emptyset$ unconditionally — NOT torsion-only!) |
| **`1922`** | `k10_orb6,11`, `u=-5/6` | 3 | `224701979760`, `1` | `[1,0,1,-16269928744,-407273971630354]`, `N=9,362,582,490` | `T=1, W=+1, C=5, s=2, r2=2, r2*=0, s*=2, pts=0` | **UNCONDITIONAL JACOBIAN RANK 0** ($E$ non-minimizing; elementary $\operatorname{Sha}[2^\infty]\cong(\mathbb{Z}/2)^2$ on minimizing $E'$) |
| **`1963`** | `k10_orb6,11`, `u=5/6` | 3 | `2068574531760`, `2` | `[1,0,1,-143843637664,6944391588761036]`, `N=86,190,605,490` | `T=1, W=-1, C=2, s=0, r2=1, r2*=1, s*=0, pts=1` | **UNCONDITIONAL RANK 1 w/ witness** ($E$ minimizing; $\operatorname{Sha}(E)[2^\infty]=0$ unconditionally) |
| **`2579`** | `k10_orb8`, `u=-2/7` | 2 | `24289663231680`, `1` | `[1,0,0,-10403693063425,-5798603998728757375]`, `N=759,051,975,990` | `T=1, W=-1, C=4, s=0, r2=3, r2*=1, s*=2, pts=1` | **UNCONDITIONAL RANK 1 w/ witness** ($\hat h \approx 7.74$; **removed from 2-converse list**; on $E$ itself $\dim\operatorname{Sha}(E)[2]=2$ with $s=0$ lifts to **order 4**, NOT elementary $(\mathbb{Z}/2)^2$!) |
| **`2783`** | `k10_orb6,11`, `u=4/7` | 7 | `74543803462128`, `1` | `[1,0,1,-5771473979356,1273438812974741000]`, `N=1,331,139,347,538` | `T=1, W=+1, C=3, s=0, r2=2, r2*=2, s*=0, pts=2` | **DOES NOT APPLY (Tier 4):** unconditional rank 2 ($s_2 = 2$) |
| **`3234`** | `k10_orb6,11`, `u=-8/7` | 7 | `59011221705744`, `2` | `[1,0,1,-571160286896,-117825073302707224]`, `N=1,053,771,816,174` | `T=1, W=+1, C=3, s=0, r2=2, r2*=0, s*=2, pts=0` | **UNCONDITIONAL JACOBIAN RANK 0** ($E$ non-minimizing) |
| **`3275`** | `k10_orb6,11`, `u=8/7` | 7 | `34153675192560`, `2` | `[1,0,1,-11294325673984,6186343951543277096]`, `N=609,887,057,010` | `T=1, W=-1, C=4, s=2, r2=1, r2*=1, s*=2, pts=1` | **UNCONDITIONAL RANK 1 w/ witness** ($E$ minimizing; $\operatorname{Sha}(E)[2^\infty]\cong(\mathbb{Z}/2)^2$ unconditionally) |

#### (b) Complete Corrected Census of All `19` Retained Orb 10 Adjoints & `4` Remaining Pure 2-Converse Orb 10 Records

| Cohort | Orb 10 Jobs (`ellfromeqn` & `#ell2cover` 100% matched) | Selmer Summary | Verdict |
|---|---|---|---|
| **Pure 2-Converse (`4` total: `1` UQ + `3` UA)** | UQ `3570` (`k6_orb3 u=7/8`, $s=2$); UA `2456` (`k10_orb8 u=7/6`, $s=4$), `3563` (`k10_orb8 u=-7/8`, $s=2$), `4136` (`k10_orb6,11 u=-1/9`, $s=4$) | All 4: `T=1, W=-1, r2=r2*=1, pts=0, s2=1` (**all 4 $E$ minimizing**; Sage `mw_ub = 1`; `bnfcertify = 1`) | **UPGRADE (Tier 2, unrefereed Oct 7, 2026 preprint):** Certifies $\operatorname{rank} E = 1, \operatorname{ord}_{s=1}L=1$, finite $\operatorname{Sha}$, and $\operatorname{Sha}(E)[2^\infty]\cong(\mathbb{Z}/2)^s$ on $E$. Still generator-blocked. |
| **UA Rank-0 Unconditional (`6`)** | `1922*, 1964, 3234*, 3319, 3562, 3565` (`*` corrected in v2) | All 6: `T=1, W=+1, r2=2, r2*=0, s*=2, pts=0, s2=0` (none is minimizing on $E$) | **UNCONDITIONAL JACOBIAN RANK 0** (does not by itself discharge $C_4$ without a 4-covering obstruction) |
| **UA Rank-1 w/ Witness Unconditional (`8`)** | `241, 1471*, 1963*, 2415, 2458, 2579*, 3029, 3275*` (`*` corrected in v2) | All 8: `T=1, W=-1, r2*=1, pts=1, s2=1`. (`241, 1471, 1963`: `C-T=1`, so $\operatorname{Sha}(E)[2^\infty]=0$ unconditionally; `2415, 2458, 2579`: $E$ non-minimizing with order-4 $\operatorname{Sha}$ lift on $E$) | **UNCONDITIONAL JACOBIAN RANK 1 w/ witness** (`241, 1471` additionally have $C_4(\mathbb{Q})\neq\emptyset$ unconditionally using Sol-2's local-solubility proof in `../../sol2/orb10-ref/open_adjoint.out`) |
| **UA Rank-2 Unconditional (`2`)** | `2783*, 3521` (`*` corrected in v2) | Both: `T=1, W=+1, C=3, s=0, r2=r2*=2, pts=2, s2=2` | **DOES NOT APPLY (Tier 4):** $s_2 = 2$ |

#### (c) Strictly Unconditional `BC116` Closures & Promotions (All `17 + 21` Verified PASS by Sol-2)

- **`17 / 48` Orb 10 `unpointed_quartic` closed unconditionally (`sha2_proved_empty`):** jobs `495, 577, 618, 825, 1481, 1848, 1850, 1889, 1930, 3326, 4062, 4103, 4308, 4392, 4841, 4925, 5007` (all $T = 1, W = +1, r_2 = 2, r_2^* = 0, s_2 = 0$; torsion order `6`; zero rational lifts confirmed independently by Neon's étale Kummer test and Sol-2's full torsion pullback). Another **`12 / 48`** (`536, 564, 1835, 2299, 2409, 3553, 3639, 4144, 4431, 4951, 4964, 4988`) have unconditional rank 1 with an explicit witness (`job 2299` has $r_2(E)=1, s(E)=0 \implies C(\mathbb{Q})\neq\emptyset$ unconditionally; the others await rank-1 Kummer tests or lifts); **`18 / 48`** have $s_2 \ge 2$ (`11`) or H3 unresolved (`7`).
- **`21 / 63` Orb 10 `sieved_subrank` promoted unconditionally to full-rank `sieved` at recorded radii** (covering `127,350,232,242` labels and `478` exact checks; previously refereed `BC116` boxes with `sat_ok = True`):
  - **11 rank 1 ($B = 10{,}000$):** `793, 1197, 1935, 2187, 2762, 3083, 3499, 4067, 4249, 5028, 5140` (preprint additionally certifies $L'(E,1)\neq 0$ and finite full $\operatorname{Sha}$);
  - **9 rank 2 ($B = 10{,}000$):** `2000, 2131, 2164, 3450, 3491, 4077, 4583, 4999, 5139` ($s_2 = 2$, 2-converse N/A);
  - **1 rank 3 ($B = 1{,}000$):** `920` ($s_2 = 3$, 2-converse N/A).
  - Remaining `42`: `38` have $s_2 \ge 2$, and `4` `[1, 3]` (`650, 3329, 3999, 4987`) leave **H3 unresolved by 2-Selmer + CT$_2$ descent**.
- **Projected `BC116` inventory impact if only these `17` unconditional exclusions and `21` full-rank promotions are adopted (no ledger edit made here):** Closed (incl. completed bounded sieves) `5,082 -> 5,120`, Subrank-sieved `63 -> 42`, Open `103 -> 86` (`31` UQ + `19` UA + `36` timeouts/exceptions; total `5,248`).

---

### 4.2 `SL1` / `BC31(d)` / `BC32(d)` — Batch 10 & Sol-2 Batch 9A Residual (100% Confirmed in v2)

All `181/181` quartic-input rows have `L = 1`, `ellfromeqn_match = True`, and `0` diffs vs. v1:
- **Batch 10 `11` open rank-2 models (`12` fibres: `#1, #7, #8, #9, #10, #12 (2), #13, #14, #15, #19, #22`):** All `11/11` have $T \in \{1, 2\}, W = +1, C - T = 2, s = 0, r_2 = r_2^* = 2, \text{pts} = 1 \implies \mathbf{s_2 = 2 \notin \{0, 1\}}$ (`11/11` Sage `EQ_R2MIN`). **DOES NOT APPLY (Tier 4).**
- **Sol-2 `open_open_sha_or_high_gen` (`170` rows):**
  - **`88` Tier-1 conditional existence upgrades (`56` distinct $E_{\min}$; `62` with $(T, C) = (1, 2)$, `26` with $(2, 3)$; all $E$ minimizing with $s_{\mathrm{ct}}(E) = 0, r_2(E) = 1, W = -1$):** Confirmed everywhere locally soluble (Sol-2 independently verified `462` row–bad-prime pairs); **conditional on the unrefereed Oct 7, 2026 preprint**, $\operatorname{rank} E = 1$ and $\operatorname{Sha}(E)[2] = 0$, proving **$C(\mathbb{Q}) \neq \emptyset$** on all `88` rows (no coordinates or height bound; MW sieve still generator-blocked). Complete 56-model list identical to v1 `UPGRADES.md` §4.2(b).
  - **`4` Tier-2 conditional rank-1 upgrades:** `3` `[1, 1]` rows with $s_{\mathrm{ct}}(E) = 2$ (handoff indices `39, 180, 203`: `orb12 k4_0_Orb0 u=-9/8`, `orb14 k8_0_Orb69,73 u=1/8`; all $E$ minimizing, so $\operatorname{Sha}(E)[2^\infty] \cong (\mathbb{Z}/2)^2$ under the preprint) plus `1` `[1, 3]` row dropping to $r_2^* = 1$ (`orb12 k8_0_Orb3 u=-5/7`, $r_2(E) = 3 \to r_2^* = 1, s^* = 2$: $E$ is **non-minimizing**, so elementary $\operatorname{Sha}[2^\infty]$ is proved only on the minimizing curve $E'$, NOT on $E$).
  - **`4` unconditionally closed (`sha2_proved_empty`):** handoff indices `10, 110, 120, 124` (`abcdfg k8_0_Orb17 u=5/9`, `orb12 k8_0_Orb3 u=10/9, 7/8, 9/7`; all $r_2^* = 0$, zero rational lifts verified by both Neon and Sol-2).
  - **`20` unconditional rank-1 promotions with witnesses:** handoff indices `3, 4, 8, 9, 31, 54, 56, 57, 59, 60, 108, 127, 128, 132, 139, 142, 143, 144, 147, 152` (all $r_2^* = 1$ with an explicit infinite-order point; sieving still requires a quartic lift or saturated rank-1 Kummer exclusion).
  - **`54` remaining:** `27` have certified $s_2 = 2$; `27` (`13` `[0,2]`, `13` `[1,3]`, `1` `[2,4]`) leave **H3 unresolved by 2-Selmer + CT$_2$ descent**.
- **Sol-2 `pointed_no_generators` (`34` rows):** **`30`** `[1, 1]` rows (`24` distinct $E_{\min}$, all $T = 2, W = -1, r_2 = r_2^* = 1$, all $E$ minimizing: `28` $s = 0$, `2` $s = 2$) are **Tier-2 conditional rank-1 upgrades** (unrefereed Oct 7, 2026 preprint; removes PARI's silent $\operatorname{Sha}$-finiteness assumption; MW sieve still generator-blocked). Remaining `4` leave **H3 unresolved by this descent**.
- **Sol-2 `error` (`11` rows, `abcdgi k8_0_Orb0`):** All `11/11` resolved at `prec = 100`; ALL `11/11` have **$T = 0$** (fail H2) and $s_2 \ge 2$ (`2` r2, `3` r3, `6` r4; `10/11` found full witnesses). **DOES NOT APPLY (Tier 4).**
- **Sol-2 analytic closures (`49` UQ + `24` PT):** `34/73` (`15` UQ r0 + `10` UQ r1 w/ witness + `9` PT r0) drop unconditionally to $r_2^* \in \{0, 1\}$ over `ellisomat(E)`; the other `39/73` have **H3 unresolved by 2-Selmer + CT$_2$ descent** (so Sol-2's rigorous $L$-value enclosures remain essential).

---

### 4.3 `S4`, `S5` (Gap G3), `S14` — 7-Square Floors (`0` Twist Mismatches Across All Curves)

- **`S4` (`13` analytic curves = `15` cases):** All `8 R0AN` (`r2* = 2`, $W = +1$) and `5 QCGZK` (`r2* = 3`, $W = -1$) leave **H3 unresolved by 2-Selmer + CT$_2$ descent** (and given their known analytic ranks 0/1, have persistent $\operatorname{Sha}[4]$ across the full isogeny class). Theorem 1.1 does **not** replace `lfun`/Kolyvagin/GZK.
- **`S4` Bucket B `[0, 1, -1]` (`58` recomputed):** **`53`** have $T = 2, W = -1, r_2^* = 1, \text{pts} = 0 \implies s_2 = 1$: **Tier-2 conditional rank-1 upgrades** (unrefereed Oct 7, 2026 preprint; elementary $\operatorname{Sha}[2^\infty]$ only on minimizing members; bielliptic QC `qc7.sage` still generator-blocked). The other **`5`** (`61/74 1246`, `72/85 1236`, `51/86 1356`, `59/96 1246`, `73/96 1236`) found an explicit infinite-order point at PARI `effort = 2` (unconditional rank 1; saturation required before running `qc7.sage`).
- **`S4` Bucket A (`443`) + rest of B (`1,091`):** `78` recomputed (`18` edge + `60` sampled): `0/78` drop to $r_2^* \le 1$ (`27` $s_2 \ge 2$, `51` H3 unresolved); remaining `1,456` inherited from `curves_AB.gp`.
- **`S5` Gap G3 (`37/64 3456` + `19` open cases = `100` recomputed factors):**
  - **`37/64 3456`** (`E_{3456}`: $T = 2, W = -1, r_2 = r_2^* = 1, s = 0, \text{pts} = 0$, $E$ minimizing; Sage `EQ_R2MIN`): **Tier-1/2 upgrade (unrefereed Oct 7, 2026 preprint)** replacing GZK/`lfun` with pure $s_2 = 1$ (coset search still generator-blocked).
  - **`13 / 19` open G3 cases** (`25/64 1246`, `58/67 1235`, `35/74 1246`, `27/80 1246`, `74/81 1235`, `58/83 3456`, `19/86 3456`, `50/87 3456`, `61/88 1235`, `64/91 1246`, `64/93 1235`, `53/98 1246`, `81/100 1246`): quartic factor $E_S$ has $T = 2, W = -1, r_2^* = 1, \text{pts} = 0 \implies s_2 = 1$ (**Tier-2 conditional rank-1 upgrades** under the unrefereed Oct 7, 2026 preprint; note `74/81 1235` and `64/93 1235` have $r_2(E_S) = 3 \to r_2^* = 1$, so $E_S$ is non-minimizing and elementary $\operatorname{Sha}[2^\infty]$ applies only on the minimizing isogenous member). All `4` cubics on each case have $r_2^* \ge 2$; coset search still generator-blocked.
  - Remaining **`6 / 19`** cases (`89/90, 81/94, 26/99` `1246`; `64/93` `1456, 3456`; `13/94 1456`): all 5 factors have $s_2 \ge 2$ or **H3 unresolved by this descent**.
- **`S14` (`122` open midline cases = `610` recomputed factors):** **`0 / 610`** factors certify $s_2 \le 1$ by 2-Selmer + CT$_2$: **`575 / 610`** have certified $s_2 \ge 2$ via explicit points (`88` $s_2=2$, `410` $s_2=3$, `75` $r_2^*=4$ w/ $\ge 2$ pts, `2` $r_2^*=5$ w/ 5 pts), and **`35 / 610`** (`31` `1_or_3`, `4` `<=4_mod2`) leave **H3 unresolved by 2-Selmer + CT$_2$ descent**.

---

### 4.4 `G1` & `G2` — 9-Square Floors (`0` Twist Mismatches Across All Curves)

- **`G1` (`8` fibres = `152` recomputed factors):**
  - `34/183` class `{136, 245}` ($N = 6.48 \times 10^{17}$, `lprime` + GZK + DM2): $T = 2, W = -1, r_2 = r_2^* = 3, \text{pts} = 1$. **H3 unresolved by 2-Selmer + CT$_2$ descent** (persistent $\operatorname{Sha}[4]$ given $L'(E,1)\neq 0$); Theorem 1.1 does **not** replace `lprime`.
  - **`12` singleton `[0, 1]` excluders across all `5` open diagonal fibres $\le 200$:** `42/113` (`1246, 3456, E-`), `79/120` (`1235, E-`), `56/135` (`1235, 3456`), `120/143` (`1235, 3456`), `64/193` (`1235, 1246, 3456`). All `12` have $T = 2, W = -1, r_2^* = 1, \text{pts} = 0 \implies s_2 = 1$ (**Tier-2 conditional rank-1 upgrades** under the unrefereed Oct 7, 2026 preprint: rules out route (i) rank 0 without assuming parity/$\operatorname{Sha}$ and confirms genus-3 QC slack; genus-3 QC still generator-blocked; note `79/120 1235`, `56/135 1235/3456`, `120/143 3456`, `64/193 1246` are non-minimizing with $r_2(E) = 3 \to r_2^* = 1$, so elementary $\operatorname{Sha}[2^\infty]$ applies only on the minimizing isogenous member). Plus `6` analogous excluders on already-closed reference fibres `16/47`, `57/88`, `34/183`.
- **`G2` (`66` Cat-1 + `34` Cat-3 + `30` Cat-2 recomputed; `271` Cat-2 inherited from `open_mid.json`):**
  - **Cat-1 (`66` `[-1, 1, 3]` curves across `57` `lprime`-closed + `4` $L'=0$ fibres):** `64` stay $r_2^* = 3, \text{pts} = 1$ (**H3 unresolved by 2-Selmer + CT$_2$ descent**; `0/57` `lprime`-closed fibres drop to $r_2^* = 1$), and `2` of the $L'=0$ curves (`44/49 156`, `72/95 156`) found a 2nd independent point ($s_2 = 3$).
  - **Cat-3 (`34` recomputed):** All `34/34` have $s_2 \ge 2$ (`33` $s_2 = 3$, `1` $r_2^* = 4$ w/ 2 pts).
  - **Cat-2 (`30` recomputed + `271` inherited):** All `30/30` recomputed have $W = +1, r_2^* = 2, \text{pts} \ge 1 \implies s_2 = 2$. **DOES NOT APPLY (Tier 4).**

---

### 4.5 `C3-16417`, `NM8`, `BC40`, `BC48`, `BC55` (Adopting Sol-2's Exact Density Hypotheses)

- **`C3-16417` `(-2152, 3335)` `C:bfg` ($E_{2k}$, $k = 2{,}537{,}929{,}691{,}121$):** $T = 2, W = +1, r_2 = r_2^* = 2, s^* = 0, \text{pts} = 0$. **H3 unresolved by 2-Selmer + CT$_2$ descent**; Tunnell + Coates–Wiles remains strictly superior and unconditional.
- **`NM8` (`14` CM curves $E_N$):** All `14/14` have $T = 1, W = +1, C = 3, s = 2, r_2 = r_2^* = 0$ ($E$ minimizing). Rank 0 is already strictly unconditional (PARI CT$_2$ and Coates–Wiles); Theorem 1.1 (**unrefereed Oct 7, 2026 preprint**) adds only finiteness of full $\operatorname{Sha}$ (Tier 3 enhancement).
- **`BC40` T5 ($d = 7$ quartic diagonal factor):** $T = 2, W = +1, C = 6, s = 2, r_2 = r_2^* = 2, \text{pts} = 2 \implies s_2 = 2$ (Sage `EQ_R2MIN`). PARI `effort = 2` unconditionally found a second independent point, resolving the `[1, 2]` gap to exact rank 2 without Theorem 1.1 (**Tier 4: does not apply**).
- **`BC48` (`16` Tunnell curves $d \le 1000$ + §6.2 asymptotic density):**
  - `15/16` (`113, 337, ..., 898, 953`) have $r_2 = 2 \to r_2^* = 0, s^* = 2$ (already rank 0 unconditionally; Tier 3 enhancement); `d = 939` stays $r_2 = r_2^* = 2$ (**H3 unresolved by this descent**; Tunnell + Coates–Wiles strictly superior).
  - **§6.2 density upgrade (conditional on Smith `arXiv:2207.05674` + unrefereed Oct 7, 2026 preprint):** Let $d > 0$ run over squarefree integers in increasing order. The base curve $y^2 = x^3 - x$ has full rational 2-torsion and satisfies Smith's Assumption 1.1(3) (its root-difference products $-1, 2, 2$ are all non-squares, ruling out a rational cyclic 4-isogeny). Smith's Theorem 1.2 and Remark 1.3 give $o(H)$ twists of corank $\ge 2$ up to $H$; rational 2-parity and $W(E_d) = -1$ for $d \equiv 5, 6, 7 \pmod 8$ give $s_2(E_d) = 1$ outside $o(H)$. Conditional on the unrefereed Oct 7, 2026 preprint, **relative density $1$ of squarefree $d \equiv 5, 6, 7 \pmod 8$ ($50\%$ of all positive squarefrees)** has exact rank $1$, is genuinely congruent, and is excluded as a spacing class by `BC48` (upgrading the previous unconditional Tian–Yuan–Zhang / Smith 2016 **lower bound** of $55.9\%$).
- **`BC55` (T7 §A sharpness — adopting Sol-2's exact hypothesis):**
  - Fix a positive **odd squarefree $d > 1$**, order positive odd squarefree $c_0 \le H$ by size, and set $t = d c_0^2$ (primes shared by $d$ and $c_0$ are allowed). Both $C(d): y^2 = x^3 + dx$ and $C(4d): y^2 = x^3 + 4dx$ satisfy Smith's Assumption 1.1(2) (each has one rational 2-torsion point $(0, 0)$, 2-division field $\mathbb{Q}(\sqrt{-d})$, and 2-isogenous quotient with distinct nontrivial field $\mathbb{Q}(\sqrt{d})$). Outside $o(H)$ exceptions for this fixed $d$, T7 gives the $(-,-)$ sign slice relative density $1/4$, where 2-parity gives $s_2(C(t)) = s_2(C(4t)) = 1$.
  - **Conditional on Smith + unrefereed Oct 7, 2026 preprint:** On relative density $1$ of that $1/4$ slice, **both** $C(t)$ and $C(4t)$ have exact $\operatorname{rank} = 1$, while on the complementary $3/4$ slice at least one has rank $0$ outside $o(H)$. Thus the **two varying rank tests** of `BC43` are sharp at density $3/4$ for every fixed odd squarefree $d > 1$.
  - **Extra hypothesis required for the full `BC43` three-rank test:** Because `BC43` also requires $\operatorname{rank} E_d(\mathbb{Q}) > 0$ on the **fixed** curve $E_d: y^2 = x^3 - d^2 x$, the full three-rank `BC43` test has rejection density **exactly $3/4$ only under the additional hypothesis $\operatorname{rank} E_d(\mathbb{Q}) > 0$** (for example, $d = 3$ has $\operatorname{rank} E_3(\mathbb{Q}) = 0$, so `BC43` rejects *every* $c_0$). Even when $\operatorname{rank} E_d(\mathbb{Q}) > 0$, passing the three rank tests gives no density assertion for existence of proper magic squares or survival of other obstructions.

---

## 5. Independent v2 Verification, Positive Controls & GRH-Freedom

1. **Twist Regression Control (`selmer_cert_v2.py` -> `v2_recheck_compact.json`):** Synthetic fractional quartic $y^2 = \frac{1}{5} x^4 - x^2 + \frac{1}{5}$ ($L = 5$): `quartic_to_jacobian_ainvs_v2` ($L^2 F$) matches PARI `ellfromeqn(y^2 - F)` (`[0, -1, 0, -308, 612]`, $N = 4200$), while the broken v1 $L F$ routine gives `[0, 1, 0, -12, 0]` ($N = 168$) and fails `ellfromeqn`.
2. **Explicit Infinite-Order Witness Verification (`run_sage_xcheck_v2.py`):** Independently verified in Sage on actual minimal models:
   - `job 1471`: `E_min = [1, 0, 1, -316619682768, 11706964206461758]`, $N = 59{,}103{,}323{,}070$, point `(21936630965934214/40325057721, 170009726559935271067505/8097715166011731)` has infinite order ($\hat h \approx 28.0008$).
   - `job 2579`: `E_min = [1, 0, 0, -10403693063425, -5798603998728757375]`, $N = 759{,}051{,}975{,}990$, point `(-4437008680/2401, 313953966208175/117649)` has infinite order ($\hat h \approx 7.7405$).
3. **Honest, Non-Defaulted Independent Sage/eclib `mwrank` Cross-Check (`sage_xcheck_v2.tsv`, `148` curves including ALL `19` corrected Orb 10 adjoints):**
   - `E_min` model match: **`148 / 148`** (`0` mismatches).
   - 2-torsion rank `T_E` match: **`148 / 148`** (`0` mismatches).
   - Conductor `N` and root number `W`: **`143 / 143`** matched for $N < 10^{25}$ (`5` curves with $N \ge 10^{25}$ explicitly marked `SKIPPED_LARGE_N`, `0` mismatches).
   - Independent `eclib` `mwrank` 2-isogeny descent (`selmer_only=True`): **`137 / 137`** completed for $N < 10^{22}$ with **`0` contradictions and `0` timeouts** (**`83`** exact `EQ_R2MIN` + **`54`** `BOUND_CONSISTENT`), while **`11`** curves with $N \ge 10^{22}$ are explicitly marked `SKIPPED_LARGE_N` (never defaulted to `True`).
4. **Updated GRH-Freedom Certification (`bnfcertify` v2):** All **`69`** $T_E = 1$ pure 2-converse records (`47` distinct minimal models, `26` distinct quadratic splitting fields $\mathbb{Q}(\sqrt{D})$ after removing `job 2579`) passed PARI `bnfcertify == 1` (`100%` GRH-free); all $T_E = 2$ pure 2-converse records split over $\mathbb{Q}$.

---

## 6. Clean-Room Replay Instructions (v2)

```bash
cd minds-20261125/long-crosscheck-dec9/neon
shasum -a 256 -c SHA256SUMS          # confirms all 13 frozen v1 files untouched
shasum -a 256 -c SHA256SUMS-v2       # confirms all v2 scripts, outputs, and UPGRADES-v2.md
python3 selmer_cert_v2.py            # ~1s: synthetic L=5 twist regression control
python3 run_v2_recheck.py            # ~56s (1 core): 3,964-curve twist audit + 48 UQ + 19 UA + 181 SL1 quartics
DOT_SAGE=/tmp/.sage OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 \
  /opt/homebrew/Caskroom/miniforge/base/envs/sage/bin/python run_sage_xcheck_v2.py  # ~105s (1 core)
```
