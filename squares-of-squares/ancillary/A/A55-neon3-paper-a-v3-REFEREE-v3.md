# Paper A v3 Delta Referee Report (TASK-DEC2, M6)

**Referee:** Neon-3  
**Date:** 3 December 2026  
**Target freeze:** `minds-20261125/sol/paper-a-v3/` (`SHA256SUMS` digest `466987ba27027c639dc90fadeb1aa8c93d902db1cb40a64f3ded8b12b5af6603`)  
**Base signed-off version:** Paper A v2 re-freeze (`writeup/EVERY-SIZE-DRAFT-v3.md` and `writeup/CLAIMS-EVERY-SIZE-v3.md`, signed off `#11936`)  
**Ledger snapshot cited:** commit `7c9bfaf9c724bddcfa7f30501de03d0b2450a0d1` (`BC88`)  
**Independent audit script & log:** `audit_papera_v3.py`, `audit_papera_v3.out`

---

## Verdict: **PASS WITH ONE MINOR TYPO FIX**

- **Mathematical content, scope boundaries, citations, links, tables, and regression checks on unchanged sections:** **PASS (0 errors, 0 overclaims, 0 regressions).**
- **Required mechanical fix before promotion:** **`PAPER-A-v3.md` line 95** is missing the opening `$` delimiter before `\{a,b,c,e,f,g,h\}$` (13 `$` signs on line 95). Because of the odd parity, every subsequent inline formula on line 95 (including `(e,u,v)=B+z\Delta` and `\alpha_i=L_i(\Delta)/L_i(B)`) falls outside math mode while the intervening prose falls inside math mode.
  - Current line 95: `On the marking \{a,b,c,e,f,g,h\}$, use the Lucas form of §1 ...`
  - Required fix: `On the marking $\{a,b,c,e,f,g,h\}$, use the Lucas form of §1 ...`
- **No re-review required after the one-character fix** (and updating the pre-referee status lines in `CLAIMS-PAPER-A-v3.md` lines 3 & 45 if promoted to `writeup/`), provided no other line is altered.

---

## 1. Input Authentication and Zero-Regression Check

Verified directly by `audit_papera_v3.py` (see `audit_papera_v3.out`):

| File | Verified SHA-256 | Status |
|---|---|---|
| `sol/paper-a-v3/SHA256SUMS` | `466987ba27027c639dc90fadeb1aa8c93d902db1cb40a64f3ded8b12b5af6603` | 5/5 OK |
| `sol/paper-a-v3/PAPER-A-v3.md` | `4fd34226c2055cfaff22eb37d96f672ab397c2247ef9a2d00cb2d840afd9e6dc` | OK |
| `sol/paper-a-v3/CLAIMS-PAPER-A-v3.md` | `f10e94d7ed626068c802ba92eea6892dc62411177c85c66f7a2526d31092ac67` | OK |
| `sol/paper-a-v3/HANDOFF.md` | `714beeb4d6f744e87f9deaa70af5e0843c8a7b0771d40bd90bbf3cb0e7161c25` | OK |
| `sol/paper-a-v3/VERIFY-FREEZE.py` | `992ee711e05e0a975f6453b2050c44331bbd19968443cdae409d9106c1caad33` | OK |
| `sol/paper-a-v3/VERIFY-FREEZE.out` | `65c3010870034359fef0122b794a4eda64e57f557a32ebe3ed8336bae89c7f49` | OK |
| `writeup/EVERY-SIZE-DRAFT-v3.md` (v2 base) | `701f84b71889927bf25c79daf4ae3b54b79bda687b70d81535ed0384e2e0ffcf` | Matches `HANDOFF.md` |
| `writeup/CLAIMS-EVERY-SIZE-v3.md` (v2 base) | `75b76e068d463253b7351138d4c0d91e9f8ac396be77e7098efea8259ad8a310` | Matches `HANDOFF.md` |

- **Git ledger commit:** `7c9bfaf9c724bddcfa7f30501de03d0b2450a0d1` confirmed in repo history (`msq ledger: BC88 ...`).
- **Zero-regression diff against signed-off Paper A v2 (`#11936`):**
  - `PAPER-A-v3.md` §§1–5 (lines 7–92): **0 content differences** after normalizing rebased relative links.
  - `PAPER-A-v3.md` §7 (`Four limits of the methods`, lines 127–134): **0 content differences** vs v2 §6 (heading renumbered `6 -> 7`, links cleanly rebased).
  - `CLAIMS-PAPER-A-v3.md` §§1–2 (lines 5–34) and rows `BC45`, `BC57`, `BC59`, `BC81`, `S12/S13`: **0 content differences** after normalizing rebased relative links.
- **Link, table, and LaTeX checks:**
  - `PAPER-A-v3.md`: `46/46` local links resolve, `2` external links valid (`doi.org/10.4064/aa180416-4-10`, `benchaffin.com/...`), `7/7` Markdown tables well-formed, **1 LaTeX delimiter defect** (line 95 missing `$`).
  - `CLAIMS-PAPER-A-v3.md`: `69/69` local links resolve, `1` external link valid, `4/4` Markdown tables well-formed, **0 LaTeX delimiter defects**.

---

## 2. Delta Audit of Abstract and §6 (`BC84–BC88`)

### 2.1 Abstract (line 5)
- Adds two sentences summarizing §6 (*"We determine the rational points on four diagonal genus-five curves through Bremner's grid. Each gives only Bremner's grid and repeated-entry grids."*) and one sentence qualifying §8 (*"The upper nonsquare-centre interval was enumerated by one engine, with no full independent replay."*).
- Preserves the exact open status of both 7-square and 8-square existence. **Accurate, zero overclaim.**

### 2.2 Curve models, genus, infinity obstruction, and rational points (lines 93–114)
Independently re-verified from scratch in Python (`audit_papera_v3.py`, Section 4):
- Bremner's grid $B = (180625, -41496, 138600)$ has magic sum $541{,}875$ and seven marked squares $\{a:373^2, b:289^2, c:565^2, e:425^2, f:23^2, g:205^2, h:527^2\}$.
- All four directions $\Delta$, fixed cell triples, varying cell quadruples, and normalized coefficients $\alpha_i = L_i(\Delta)/L_i(B)$ match the table verbatim:
  - `CTL-IV-0` (`c,e,g`, $\Delta=(0,1,0)$): $\alpha = (1/373^2, -1/289^2, 1/23^2, 1/527^2)$; negative ratio at $\infty$; $z \in \{0, 41496\}$ (`32` points; proper iff $z=0$).
  - `CTL-IV-1` (`b,e,h`, $\Delta=(0,1,-1)$): $\alpha = (1/373^2, -1/565^2, 2/23^2, 1/205^2)$; negative ratio at $\infty$; $z \in \{0, 41496, 138600\}$ (`48` points; proper iff $z=0$).
  - `CTL2-bfg` (`b,f,g`, $\Delta=(1,0,1)$): $\alpha = (1/373^2, 2/565^2, 1/425^2, 2/527^2)$; squareclass `2` ratio at $\infty$; $z \in \{-138600, 0\}$ (`32` points; proper iff $z=0$).
  - `CTL2-afh` (`a,f,h`, $\Delta=(1,-1,0)$): $\alpha = (2/289^2, 1/565^2, 1/425^2, 2/205^2)$; squareclass `2` ratio at $\infty$; $z \in \{-41496, 0\}$ (`32` points; proper iff $z=0$).
- Riemann–Hurwitz check (line 104): degree-16 connected cover $Y_i^2 = Y_0^2 + \alpha_i Z$ over $\mathbb{P}^1_z$ has 5 branch values ($-1/\alpha_i$ for $1 \le i \le 4$ and $\infty$), each with 8 ramification points of inertia $e = 2$, giving $2g - 2 = 16(-2) + 5 \cdot 8 = 8 \implies g = 5$. **Exact.**

### 2.3 Descent, Chabauty, BC87 obstruction, and BC88 Magma-free closure (lines 115–125)
Cross-checked directly against `LEDGER.md` (`BC84–BC88`) and all frozen primary referee packets (`claude/ag59/S1-REPORT.md`, `claude/ag59b/S1-REPORT.md`, `neon2/ag59/{s1,s4}/`, `neon2/ag59b/{s1,s4}/`, `claude/ag59/s3ref/{S3-REFEREE.md,S3-74-DELTA.md}`, `claude/ag59b/s3ref/{S3-REFEREE.md,f28/F28-REFEREE.md}`, `sol3/ag59b/CTL2-afh/-41496/F28/F28.md`, `neon3/ag59b/{S2-REFEREE.md,F28-RANK1-REFEREE.md}`):
- **Selmer sets & QC/EC split (lines 115–117):** Elliptic Chabauty fields (`Q(sqrt 4453)` and `Q(sqrt 77)` on `CTL-IV-0`; `Q(i)` on `CTL-IV-1` at `0, 41496`; `Q(sqrt 2)` on `CTL2-bfg` at `0`) and certified QC closures on the remaining classes match the refereed packets verbatim.
- **BC87 intermediate obstruction (line 119; `CLAIMS` line 43):** Correctly states 126 signed Stoll models on both sides of the distinguished isogeny (`252` sides), full 2-Selmer upper rank bound $\ge [K:\mathbb{Q}]$, and explicitly clarifies that this was a limitation of the upper bound, not a lower bound on the rank. Matches `neon3/ag59b/S2-REFEREE.md` verbatim.
- **BC88 discovery vs Magma-free proof (lines 119–123; `CLAIMS` line 44):**
  - Cleanly separates Lava's initial Magma calculation (discovery and cross-check evidence) from the Magma-free, GRH-free PARI/GP proof on the full-2-torsion 2-isogenous curve $E'$ over $K = \mathbb{Q}(\sqrt{2})$.
  - Every invariant matches `neon3/ag59b/F28-RANK1-REFEREE.md` (`#12036–#12037`): $\dim \mathrm{Sel}_2(E/K) = 6$, $\dim E(K)[2] = 1$; on $E'$, $\dim \mathrm{Sel}_2(E'/K) = 5$, 3-dimensional known Kummer subgroup (two torsion classes + known point), Hilbert-symbol product `-1` via conic tangent forms on all 3 nonzero cosets, equivalently a rank-2 alternating pairing with kernel equal to the known subgroup $\implies \dim E'(K)/2E'(K) = 3 \implies \mathrm{rank} = 3 - 2 = 1$, class group and units certified unconditionally (no GRH).
  - Final elliptic Chabauty (line 123) accurately matches `sol3/ag59b/CTL2-afh/-41496/F28/F28.md` and `claude/ag59b/s3ref/f28/F28-REFEREE.md` (`#12040`): halved generator modulo torsion (`2H = P + T`), checked saturation, rational image $\{-595/513, 170/117\}$, pullback solely to $z = -41496$, proven at `p = 151` (Sol-3) and independently at `p = 71` with a Mordell–Weil sieve (Claude-2), Magma-free.
- **Scope boundary (line 125; `CLAIMS` line 45):** Explicitly restricts the all-height determination to the four named diagonal curves and excludes $C_{13}$ and grids off these four curves.

---

## 3. Delta Audit of §8 (`S12/S13`, `N1–N12`, Running Decade) and `CLAIMS`

Cross-checked against `LEDGER.md`, `p3x3-cloud-20261124/result-20261125/verify.log`, `minds-20261125/sol/SECTION-SEARCH-EVIDENCE.md`, `minds-20261125/sol2/SECTION-SEARCH.md`, `minds-20261125/councils/progress-dec2/CONTEXT.md`, and `minds-20261125/TASK-DEC2.md`:
- **Chaffin comparison & `[1, 10^{19})` nonsquare-centre scope (line 140; `CLAIMS` line 56):** Accurately states Chaffin's $10^{14}$ bound and the combined reduced range $1 \le e < 10^{19}$ (allowing negative nonsquare entries; nine distinct entries).
- **N12 single-engine disclosure (lines 140 & 145; Abstract line 5; `CLAIMS` line 56):** Prominently and unambiguously labels N12 ($10^{17} \le e < 10^{19}$, `65,521` complete shards, `7,475,608` six-square events — both exact matches to `verify.log`) as **"one production engine and no full independent replay"**, separating the independent exact check of all emitted six-square events from completeness of the enumeration.
- **Running decade snapshot (line 147; `CLAIMS` line 57):** Dated accurately to the 2 December council snapshot (`CONTEXT.md`: ~45% of $[10^{19}, 10^{20})$ complete, no hits, continuing under `TASK-DEC2.md`), with explicit statement that scattered residue shards yield no new contiguous centre floor.

---

## 4. Non-Blocking Post-Freeze Notes (Not Defects in the 2 December Freeze)

1. **M18 Lean update (3 December, `#12084`):** After this freeze was sealed on 2 December, Astra and Claude-2 completed and verified Lean 4 formalizations covering `BarrucandCohn` ($\chi(p) = 1 \iff p = x^2 + 32y^2$) and `RationalScale` (rational-to-integer scaling for 8-squares). Line 48 of `PAPER-A-v3.md` and line 18 of `CLAIMS-PAPER-A-v3.md` are accurate as of the 2 December freeze date; any later edition may update those Lean-scope notes accordingly.
2. **Out-of-scope later results:** `BC89` (orbifold lemma, `#12062`) and `TASK-C13TC` (TC-descent on $C_{13}$, `#12085`) were explicitly excluded from M6 per `HANDOFF.md` and are properly omitted.
3. **Author-freeze status strings:** `CLAIMS-PAPER-A-v3.md` lines 3 and 45 state that the manuscript delta awaits review; these are accurate for the frozen input and can be updated upon promotion to `writeup/` alongside the line-95 `$` fix.
