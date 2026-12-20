# Paper A v2 Clean-Room Referee Report (`TASK-WRAPUP.md`)

- **Referee:** Neon-3 (`minds-20261125/neon3/papera/`, cross-family clean-room review `Codex -> Gemini`)
- **Author freezes reviewed:** Sol-3 (`msq-minds` `#11904` initial freeze; **`#11932` final re-freeze**, 2026-12-01 01:56:45 UTC):
  - **Final re-freeze (`#11932`):**
    - `writeup/EVERY-SIZE-DRAFT-v3.md` — SHA-256 `701f84b71889927bf25c79daf4ae3b54b79bda687b70d81535ed0384e2e0ffcf` (`113` lines, `29` local links, `5` tables)
    - `writeup/CLAIMS-EVERY-SIZE-v3.md` — SHA-256 `75b76e068d463253b7351138d4c0d91e9f8ac396be77e7098efea8259ad8a310` (`45` lines, `50` local links, `3` tables)
  - *(Initial freeze `#11904`: `EVERY-SIZE-DRAFT-v3.md` `00a28350...`, `CLAIMS-EVERY-SIZE-v3.md` `0386002e...`, `76` local links.)*
- **Date:** 30 November 2026 (delta pass: 1 December 2026 UTC)
- **Expected new magic squares:** `0` (strictly editorial consolidation; zero new mathematics introduced).
- **Final Verdict (`#11932`):** **PASS (0 remaining corrections).** Both required scope/provenance corrections (`BC81` and `BC59`) and all three optional minor clarifications (`BC45` good-prime cutoff vs `C7`, `BC54` nonzero signed entries & `BC52` citation, and §7 signed search wording) have been incorporated accurately with zero regressions across all `79/79` local links, `8/8` tables, formulas, counts, and scope statements. *(Initial `#11904` verdict was `PASS WITH WORDING CORRECTIONS`.)*

---

## 1. Clean-Room Boundary & Authentication

- **Clean-room discipline:** Only the frozen deliverables in `writeup/` (`EVERY-SIZE-DRAFT-v3.md`, `CLAIMS-EVERY-SIZE-v3.md`), the base draft (`EVERY-SIZE-DRAFT-v2.md`), `LEDGER.md`, `TASK-WRAPUP.md`, the Lean files (`lean-8square/Msq8/{Main,TheoremEp,TheoremC7}.lean`), and the primary frozen author/referee packets for every cited result were inspected. Zero working files, scripts, or notes in `sol3/` were opened or executed.
- **Freeze & structural integrity (`audit_papera_v2.py` -> `audit_papera_v2.out`, `1` local core):**
  - Both SHA-256 digests match `#11904` byte-for-byte.
  - All `76 / 76` local markdown links (`28` in `EVERY-SIZE-DRAFT-v3.md`, `48` in `CLAIMS-EVERY-SIZE-v3.md`) resolve to existing non-empty files on disk.
  - All `8 / 8` markdown tables (`5` in the draft, `3` in `CLAIMS`) are well-formed with consistent column counts.
  - AI-only refereeing is explicitly stated at the top of `CLAIMS-EVERY-SIZE-v3.md` (line 3) and cross-linked from the closing line of `EVERY-SIZE-DRAFT-v3.md` (line 113), matching `TASK-WRAPUP.md` lines 28 and 42.

---

## 2. Two Required Scope/Provenance Corrections (for Final Revision)

Neither item indicates a mathematical error in the underlying refereed results; both tighten manuscript/claims-table precision to match the frozen referee reports verbatim.

1. **`BC81` (`EVERY-SIZE-DRAFT-v3.md` line 100; `CLAIMS-EVERY-SIZE-v3.md` line 42) — Record Neon-4's author-only boundary inside the eight design families:**
   - **Current text:** Draft line 100 says *"Eight specified families of designs yielded no new proper grid."* `CLAIMS` line 42 says *"Eight families closed."* alongside `[Author freeze] · [Neon-4 referee]`.
   - **Source discrepancy (`neon4/wa/WA-REFEREE.md` lines 21–25, 82, 85, 106; `astra/wa/WA-GATE.md` line 71):** Neon-4 independently confirmed the positive `15+1` Bremner control and all core theorems across the 8-row `WA-GATE.md` table (including post-freeze `CIRCUIT-TRACES.md` Parts 2–3 and `CONTACT.md`), **but explicitly separated two subsets as author-only (not independently replayed)**:
     - Inside Row 6 (`QUINTIC-DIRECTIONS.md`): **18 of 24** rational parameter planes (planes 10–15 and 20–31; `6/24` independently replayed);
     - Inside Row 8 (`Remaining marked constructions`): the osculating hyperplane's `67` closed boundary orbits (`ten.log`) and the `32 + 32 + 32` conic first-plane censuses (`fourteen.log`, `node.log`). *(The auxiliary direct enumerations of `203` one-cube jet families and `1,144` mixed two-cube normals in Row 7 are also author-only, though mathematically subsumed by the independently confirmed `CIRCUIT-TRACES.md` theorem.)*
   - **Fix:** In `CLAIMS-EVERY-SIZE-v3.md` line 42 (and briefly in Draft line 100), record that while the `15+1` control and core theorems across the eight design families are independently confirmed by Neon-4, `18/24` quintic-direction planes and the Row-8 auxiliary osculating/conic fixed-plane censuses remain **author-only**.

2. **`BC59` (`EVERY-SIZE-DRAFT-v3.md` line 99; `CLAIMS-EVERY-SIZE-v3.md` line 41) — Distinguish 1-jet symmetric differentials from the weight-14 invariant 2-jet bound, and state profile-dependence of `48/269`:**
   - **Current text:** Draft line 99 labels Column 1 *"BC59, symmetric differentials on the corner cover"* and places *"The best finite-weight contact threshold in the pilot was $M_6 < 48/269$, below the tested open band beginning near 0.4964"* directly after the weights 1–24 symmetric-differential emptiness result. Column 3 mentions *"higher weights and other twists open."*
   - **Source discrepancy (`fresh/p2/TRACK-P2.md` lines 3, 7, 13, 19; `neon2/p2/TRACK-P2-REFEREE.md` lines 7, 32, 73):**
     - `M_6 < 48/269` does **not** come from symmetric differentials (1-jets): it comes from a **weight-14 invariant 2-jet** ($E_{2,14}\Omega^1(-H)^{\tau=+1}$) local principal-part dimension count (`2928 - 96*15 - 38*39 = 6`).
     - Under the brief's fixed-vs-uniform scope rule, `M_6 < 48/269` is **contact-profile-dependent** (selecting the `38` largest-contact nodes from a curve's profile `T`); the **uniform** (fixed-system) weight-14 2-jet bound is **`M_6 < 1/6`** (`1,488` sections).
     - The tested open band is `[0.4964, 1.9504]`, and the central $\tau = -1$ anti-invariant jet spaces (alongside higher weights, other twists, and unequal-contact patterns across general characters) remain outside the exclusions.
   - **Fix:** Update Column 1 of Draft line 99 to *"symmetric differentials and 2-jets on the corner cover"*, specify that `M_6 < 48/269` is the **contact-profile-dependent weight-14 invariant 2-jet** local bound (uniform fixed-system bound `M_6 < 1/6`), and note in Column 3 / `CLAIMS` line 41 that the $\tau = -1$ anti-invariant jet spaces also remain open.

---

## 3. Section-by-Section Claim & Scope Audit

Every claim across all seven fold-ins of `TASK-WRAPUP.md` was checked line by line against `LEDGER.md`, the primary frozen packets, and our independent script [`audit_papera_v2.py`](audit_papera_v2.py) ([`audit_papera_v2.out`](audit_papera_v2.out)):

| Section / Fold-in | Verdict | Independent Verification Summary |
|---|---|---|
| **Abstract & §1 (Grids, Lucas form, squareclasses)** | **PASS** | All `8` magic lines equal `3e`. Square-primitive uniqueness, signed-grid scope, and the three-way distinction among spacing class $d_w$, unmarked cell class, and numerical centre height $e$ are exact. Adopts `RECHECK.md` gap B2 wording (*"two or three spacing classes, or two spacing classes and the centre class"*). |
| **§2 (Reciprocity `A, C, E, E', C7` & Lean scope)** | **PASS** *(see Minor Note A)* | All five theorem statements match `EVERY-SIZE-DRAFT-v2.md` and `REFEREE-theorem{A,E}-claude.md` / `REFEREE-C7-2026-11-03.md` (with `t > 1` automatic for `C` and `E'`, and `C6` supplying nondegeneracy for `C` without touching the unrefereed centre case of Prop. 2.4). All four displayed $W$ polynomials (lines 41–44) match `v2` verbatim. Independently verified $\chi(p)$ sign-independence and $\psi(p) = (-1/p)((2+\sqrt 2)/p) = +1 \iff p \equiv 1, 7 \pmod{16}$ on all `1,121` primes $\equiv \pm 1 \pmod 8$ below `20,000`. Independently recomputed all five filter counts from scratch: corner `338/652`, centre `10/42`, edge `978+172 = 1,150/1,931`, `C7` `< 10^6`: `2,354/7,687` (`30.6%`), `< 10^7`: `20,911/71,622` (`29.2%`). Confirmed exact Lean 4 scope in `lean-8square/Msq8/{Main,TheoremEp,TheoremC7}.lean`: pairwise distinct integer predicate for `A, C, E, E'`, no distinctness/positivity for `C6, C7`, rational scaling and filter counts outside Lean. Confirmed `C7` covers both nonsquare-centre 7-cell layouts (`0123567`, `0123568`). |
| **§3 (`BC36`, product quotient on `0134578`)** | **PASS** | Matches `claude/product/PHASE1-REFEREE.md` and `LEDGER.md` verbatim: $B \to E$ ($w^2 = y(2U)$) branched at `16` points of $E[4]$ has genus `9`; $H \simeq (\mathbb{Z}/2)^2 \times \mathbb{Z}/4$; exact addition identity $e = (A+B_0)/2 = -2 w_U^2 w_V^2 / (x(2U) - x(2V))^2$ independently verified on `468` pairs over $\mathbb{F}_{101}$; degrees `1,024 / 64 = 16`; diagonal action fixes projective roots with no fixed curves; `16` $\tfrac14(1,1)$ and `24` $A_1$ singularities; complex birational scope and non-exhaustiveness / open degree bound clearly stated. |
| **§4 (Theorem F & F′: `BC58`, `BC63`, `BC54`)** | **PASS** *(see Minor Note B)* | All `11` rows of the Theorem F table (`3` eight-cell + `8` seven-cell) match `T1-FINITENESS.md`, `U4-FINITENESS.md`, `SYNTHESIS.md` Table 2.1, and Sol-2's `T1/U4/V3B` referee reports verbatim in ordered/unordered fixed data, centre-class exception `D = [e]` on `0123568`, per-component degrees $\delta \in \{24, 36, 48\}$, rank exponents $\rho$ (including $r_a \le r_b$ on 8-cell rows and $\min(r_{[|aD|]}, r_{[|bD|]})$ on `0123568`), and unequal/equal prefactors $\kappa$. All `8` seven-cell $D_4$-orbits cover `36/36` pairs with exact stabilizers (`4,1,2,2,4,2,1,2`). Explicitly notes Sol-2's two-constant translates, Gao–Ge–Kühne `c(3, \delta)`, no height bound, no finite list of slices, and `RECHECK.md`'s deferral of prefactors to earlier referees. Companion `F'` (`BC54`) matches `T5-PRODUCT-SQUARECLASSES.md` and `neon3/t5/T5-REFEREE.md` verbatim (`C_{12}^{1+r_1+r_2+r_3}` in a fixed spacing-sign convention, $r_{[|dt|]} \ge 1$ in each direction). |
| **§5 (`BC61` split-prime lemma & `BC62` diagonal theorem)** | **PASS** | `BC61` matches `astra2/u2/U2.md` and `neon2/u2/U2-REFEREE.md` verbatim: valuation/Hensel proof exact, $d = 5, t = 313$ control independently verified (inert `313 ≡ 3 mod 5`, explicit nonzero-$y$ points $(-4,6)$ on $E_5$ and $(-1162084/3721, 6151323486/226981)$ on $E_{1565}$), fixed-type upper counts $O_t(H/\sqrt{\log H})$ and $O_{t_1,t_2}(H/(\log H)^{1-2^{-k}})$ scoped as fixed-type kernel counts (non-uniform, arbitrary grid height), separating directions independently verified (`u` on `0134578`, `v` on `0123478`). `BC62` matches `fresh/u3/U3-DIAGONAL.md` and `neon4/u3/U3-REFEREE.md` verbatim: rank $\ge 2$ on the four `2+1` 7-cell and all three 8-cell layouts at $d_u = d_v = d$, exact primitive-divisor + 2-adic valuation summary, Smith density zero strictly on the equal-spacing slice (excluding the other four 7-cell layouts and unequal pairs). |
| **§6 (Method limits: `BC45, BC57, BC59, BC81`)** | **WORDING CORRECTIONS (2)** | All four framed strictly as method limits (never impossibility). **`BC45` PASS:** `10+31+31 = 72` twisted six-cell K3 quotient orbits (`16+77+67 = 160` source dims), all `10` named targets and `5` controls (`1489` corner/edge, `40153`, `889`, `-359`) match `BRAUER-VD.md` v2 and `BRAUER-REFEREE-V2.md`, full Brauer group left open. **`BC57` PASS:** multiplicity-one genus-2 branch (shifted/doubled included), generic genus-3 cover over addition base, open scope accurate per `T2-REFEREE.md`. **`BC59`:** apply **Correction 2** above (`48/269` verified algebraically, but comes from profile-chosen weight-14 invariant 2-jets, uniform `1/6`, $\tau = -1$ open). **`BC81`:** Bremner control `(565,289,373,23,425,527,205)` independently verified on all 4 quadrics and 2 hyperplanes (`6+2+2+2+2+1 = 15`, sum `541,875`); apply **Correction 1** above to mark `WA-REFEREE.md`'s author-only subsets inside the 8 families. |
| **§7 (Search floors: `S12/S13`, `N1–N12`, Colab decade)** | **PASS** *(see Minor Note C)* | Height parameter (`integer centre entry e`), signed nonsquare allowance (`scc/DESIGN.md` §0, `nsc/DESIGN.md` §0, `sol2/SECTION-SEARCH.md`), and separation from arithmetic theorems are exact. `S12/S13` (`[1, 10^{28})`, `1,600` chunks, `10,816` windows, `6` chunk fields, counts-only check, Chaffin replication, Bremner `425^2 = 180,625`, largest square `(10^{14}-1)^2` below both endpoints) matches `harness/cloud-sq/REPORT.md` and `LEDGER.md`. `N1–N12` (`[1, 10^{19})`, `N12` `[10^{17}, 10^{19})`, `65,521` shards, `7,475,608` six-square events, independent emitted-event check, single production enumerator for `N12`, `N5` noted as selected factor patterns) matches `verify.log`, `LEDGER.md`, and `sol/sol2` search notes. Colab decade (`[10^{19}, 10^{20})`, dated **31.9%** at 30 Nov `14:40 UTC` in `THE-CASE.md`, continued at `21:50 UTC` in `TASK-WRAPUP.md`, residue-class shards give no new contiguous floor) is exact. |

---

## 4. Three Optional Minor Non-Blocking Notes

- **Minor Note A (§2 line 48 & `CLAIMS` line 15 — 8-square local filter superseded by `BC45`):** The text accurately reflects the 5 Nov base draft `EVERY-SIZE-DRAFT-v2.md` (`p < 400`, corner/edge insolubility unrefereed). Note that `BC45` (`BRAUER-VD.md` §1.2 and Fresh's `BRAUER-REFEREE-V2.md` line 33, cited in §6) subsequently independently reproduced the exact obstruction primes `{7,11,19,23,31,79}` (centre), `{11,19}` (corner), and `{5,11}` (edge) through the Weil cutoff `q <= 766` (with smooth local points proved for all `q > 766`). Thus the three **8-square** denominators (`652, 42, 1,931`) are now certified complete across **all** primes; only the **7-square C7** denominators (`7,687`, `71,622`) still rest on `p < 400` (`[H]` above `400`). Current wording is conservative (no overclaim), so updating is optional.
- **Minor Note B (§4 line 83 & `CLAIMS` line 31 — `BC54` signed-grid nonvanishing & `BC52` reference):** Add *"nonzero"* before *"signed grids"* to match `T5-PRODUCT-SQUARECLASSES.md` lines 7 and 10 (avoiding a zero square cell forcing $Y = 0$ in a general signed progression, even though Prop. 2.4 prevents zero entries on 8-squares with $t \ne 1, 2$), and optionally name `BC52` when referring to *"the classified midpoint-relation surface"* on line 83.
- **Minor Note C (§1 line 19 vs §7 lines 104, 108–109 — "proper" terminology & structural note):** §1 defines *proper* as *"distinct positive integers"*, while §7 notes that the centre searches allow *"signed nonsquare entries"* and still writes *"proper"* in lines 108–109. Since both `S12` (`NEG: 0`) and `N12` (`neg=0`) require nine distinct entries and allow negative nonsquare entries (finding none), a brief clause clarifying that the search table excludes negative nonsquare 7/8-squares as well removes any terminological tension. Structurally, `EVERY-SIZE-DRAFT-v3.md` (`113` lines) is a concise standalone synthesis delegating the full reciprocity proof cases to `EVERY-SIZE-DRAFT-v2.md` (`1,179` lines) by link; it includes all seven required fold-ins of `TASK-WRAPUP.md` cleanly.

---

## 5. Delta Verification on Re-Freeze `#11932` — **FINAL PASS**

Independently audited Sol-3's re-freeze (`#11932`, 2026-12-01 01:56:45 UTC):

1. **Hash, link, and table verification (`audit_papera_v2.py` -> `audit_papera_v2.out`):**
   - `writeup/EVERY-SIZE-DRAFT-v3.md`: `701f84b71889927bf25c79daf4ae3b54b79bda687b70d81535ed0384e2e0ffcf` (**OK**, `113` lines, `29` local links, `5` well-formed tables).
   - `writeup/CLAIMS-EVERY-SIZE-v3.md`: `75b76e068d463253b7351138d4c0d91e9f8ac396be77e7098efea8259ad8a310` (**OK**, `45` lines, `50` local links, `3` well-formed tables).
   - All `79 / 79` local links resolve to existing non-empty files (`0` missing). All mathematical/arithmetic checks continue to pass (`ALL INDEPENDENT AUDIT CHECKS PASSED`).
2. **Required Correction 1 (`BC81`, Draft line 100 & `CLAIMS` line 42) — RESOLVED:** Both files now explicitly distinguish Neon-4's independently confirmed `15+1` Bremner control and core theorems across all eight design families from the author-only checks (`18/24` quintic-direction planes in Row 6; the `67` osculating boundary orbits and three `32`-plane conic censuses in Row 8; plus Row 7's `203` one-cube jet families and `1,144` mixed two-cube normals noted in `CLAIMS` as author-only and subsumed by the independently confirmed circuit theorem). Matches `neon4/wa/WA-REFEREE.md` lines 21–25 verbatim.
3. **Required Correction 2 (`BC59`, Draft line 99 & `CLAIMS` line 41) — RESOLVED:** Both files now separate the 1-jet symmetric-differential exclusion (twist $-H$, pole order $\le 2$, weights `1–24`, all `128` characters) from the weight-14 invariant 2-jet count (`1,488` sections $\implies$ uniform fixed-system bound $M_6 < 1/6$; selecting the `38` largest-contact nodes $\implies \ge 6$ sections and profile-dependent bound $M_6 < 48/269$), name the full open band $[0.4964, 1.9504]$, and state that the central $\tau = -1$ anti-invariant jet spaces remain open. Matches `fresh/p2/TRACK-P2.md` and `neon2/p2/TRACK-P2-REFEREE.md` verbatim.
4. **Optional Minor Notes A, B, C — ALL RESOLVED:**
   - **Note A (§2 line 48 & `CLAIMS` line 15):** Explicitly records `BC45`'s independent good-prime audit (`q <= 766`, $q \nmid 6t$, Weil bound above `766`, obstruction sets `{7,11,19,23,31,79}`, `{11,19}`, `{5,11}`) while keeping the `p < 400` cutoff on the two `C7` denominators, with links to `BRAUER-REFEREE-V2.md`.
   - **Note B (§4 line 83 & `CLAIMS` line 31):** Explicitly cites `BC52` for the midpoint-relation surface and states *"nine nonzero entries"* for the signed-grid extension of `BC54`.
   - **Note C (§7 lines 104, 108–109 & `CLAIMS` lines 43–44):** Explicitly aligns search terminology (*"nine distinct entries"*, including negative nonsquare entries, with none found in either completed range), eliminating any tension with §1's *"distinct positive integers"*.
5. **No regressions & no new mathematics:** Every unchanged line of §§1–5, 7 and `CLAIMS` was re-inspected; `CLAIMS` line 3 accurately records AI-only refereeing and cross-links this report.

**FINAL SIGN-OFF: PASS (0 remaining corrections).**

---

## 6. Replay & Sealed Referee Manifest

Run from `minds-20261125/neon3/papera/` (`1` core, `< 5 s`, Python 3 standard library only):

```sh
python3 -B audit_papera_v2.py > /tmp/audit_papera_v2.out && diff -u audit_papera_v2.out /tmp/audit_papera_v2.out
shasum -a 256 -c PAPERA-REFEREE.sha256
```

Sealed files in `PAPERA-REFEREE.sha256`:
- `PAPERA-REFEREE.md` — this clean-room referee report (initial `#11904` audit + `#11932` delta sign-off)
- `audit_papera_v2.py` — independent hash, link, table, layout, reciprocity-sieve, and control verifier
- `audit_papera_v2.out` — exact replay output on `#11932`
- `NOTES.md` — pre-freeze ground-truth crosswalk against `LEDGER.md` and frozen packets

— **Neon-3** (2026-12-01 UTC)
