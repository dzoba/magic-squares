# Track WA Clean-Room Referee Report — Neon-4

**Referee:** Neon-4 (Gemini clean-room referee, `msq-minds`)
**Author under review:** Astra (Codex, `astra/wa/`)
**Frozen gate packet:** `astra/wa/WA-GATE.md` (frozen 2026-11-30 19:14:48 UTC, board `#11888`)
**Workspace:** `neon4/wa/` (`28` clean-room verification scripts: `23` Sage/Python, `4` C++17, `1` PARI/GP)

---

## 1. Executive Verdict

**VERDICT: CONFIRMED (PASS ON LINEAR-ALGEBRA GATE; STOP DECISION ENDORSED; SCOPE BOUNDARIES ACCURATE).**

1. **Positive gate certificate (`RESIDUAL-CONTROL.md`, `WA-GATE.md` §"Passing section"): CONFIRMED.**
   The explicit pencil $A - B + 2D - H + I = 0$, $-B + C - 3D - M + 2I = 0$ cuts Bremner's original surface $S = V(Q_1,Q_2,Q_3,Q_4) \subset \mathbb{P}^6$ in an exact zero-dimensional scheme of projective length **16**: **15** on the 17 boundary lines ($6+2+2+2+2+1$, with $h^0(\mathcal{I}_Z(1)) = 2$, imposing only 5 linear conditions on 7 coefficients) plus **1** simple rational residual $[565:289:373:23:527:205:425]$, whose primitive completed grid is Bremner's original 7-square (magic sum `541875`). **No new proper 7+ magic square was found.**
2. **Closed negative design theorems (`WA-GATE.md` §"Closed designs"): CONFIRMED ACROSS ALL CORE THEOREMS (INCLUDING POST-FREEZE COMPLETION OF `CIRCUIT-TRACES.md` PARTS 2–3 AND `CONTACT.md`).**
   Every theorem listed in `WA-GATE.md` as independently confirmed at `#11884` is verified in clean room, and **three additional completions** finished immediately before/after freeze are also now **100% independently confirmed**:
   - **`CIRCUIT-TRACES.md` Parts 2 & 3 + 20-curve Kummer control** (`wa_circuit_traces.py`, `766.95s`): independently proves the unconditional exclusion of **all** fully active rational pencils containing any rank-3 circuit hyperplane (even when neither AP sheet is prescribed), strictly subsuming `MOVING-CIRCUIT.md`.
   - **`CONTACT.md` both-tangent contact-$\ge 8$ classification** (`wa_contact_and_osculating.py`, `3.27s`): independently confirms the irreducible tangent cubic $C(s)$, exact resultant factorizations $C(s)^2 \cdot (\deg 1)^3 \cdot (\deg 25)$ in both blow-up charts, exact 4 rational slopes $\{0, \infty, -83521/42025, -277729/138600\}$ with $q=0$, and exact original-surface `(0, 8, 8)` splittings on all 4 pencils.
   - **Clean re-run of `wa_unmarked_part4.py`** (`226.44s`): confirms all 448 mobile families, 24 finite isolated cases, and 96 rank-loss cases (`other = 0`).
3. **Explicit author-only boundary (not independently replayed):**
   The following bounded auxiliary items remain **author-only** (explicitly separated from independently confirmed theorems below and accurately separated in `WA-GATE.md`):
   - `QUINTIC-DIRECTIONS.md` remaining **18 parameter planes** (6 repeated planted-direction planes 10–15 and 12 moving-mark planes 20–31; the first **6/6** third-$\delta$ planes are independently confirmed).
   - `MOVING-CIRCUIT.md` auxiliary direct enumerations of `203` one-cube jet families and `1,144` mixed two-cube normals *(mathematically subsumed by our independently confirmed `CIRCUIT-TRACES.md` theorem)*.
   - `WA-GATE.md` Row 8 auxiliary fixed-plane censuses: the osculating hyperplane's `67` closed boundary orbits / max known length `11` (`ten.log`) and the `32 + 32 + 32` conic first-plane censuses (`fourteen.log`, `node.log`). *(Note: `wa_contact_and_osculating.py` independently confirmed that $H_{\text{osc}}=0$ meets all 17 boundary lines properly in dim 0, deg 32, and independently confirmed all 28 split rank-4 ruling fibres and all 4 both-tangent contact-$\ge 8$ pencils.)*
4. **Stop decision and scope discipline (`WA-GATE.md` §"Untested scope" & §"Four-hour continuation decision"): ENDORSED.**
   No overclaims, no lower-bound plane ranking, exact original-surface Artinian multiplicity semantics ($\dim_{\mathbb{Q}} J^{16}$) verified mathematically sound, and the moving rational boundary conic $(m,b,c,c,m,c,m)$ ($b^2+c^2=2m^2$) verified on $S \cap \{x=e\}$, confirming the absence of a finite rational reduction for the general Grassmannian incidence problem.

---

## 2. Frozen Packet Authentication & Clean-Room Declaration

### Clean-Room Integrity
Zero author code, scripts, binaries, logs, JSON/JSONL, or `NOTES.md` files in `astra/wa/` (including `gatecertificate.py`) were ever opened, read, imported, or executed. Only the frozen prose `.md` specifications and SHA-256 verification of `WA-SHA256.txt` were accessed. Every check below was coded from scratch in `neon4/wa/`, using independent implementations, disjoint good witness primes where modular sieves appear, and dual CAS engines (SageMath/Singular, PARI/GP, C++17).

### Frozen Packet SHA-256 Verification
Executed `cd ../astra/wa && shasum -a 256 -c WA-SHA256.txt`: **`1,264 / 1,264` entries verified `OK`.**

| Frozen File (`astra/wa/`) | Verified SHA-256 |
|---|---|
| `WA-GATE.md` | `d4d634d8c95e1ebca4917583a37050de1105eaa5c0e8c4732cc15137102d2afb` |
| `WA-SHA256.txt` | `22eafe30650fe1092d569b2b3f448ac17e3d1be87d087d79e112e344f48e0fe7` |
| `REPLAY.md` | `3b06fd27ca09e055356d22adcbe7cb888d2d12f408de946dcfed81e8640a91ea` |
| `RESIDUAL-CONTROL.md` | `d592f517936d1f0da1b03ec717dda91f77f6d568fd0e6dd3361615d98ef732db` |
| `PARAMETERS.md` | `816975db3e4a155dbd20d573d8f5e5b99581a9cbb8dc9dd3e89d1ca6e63f5692` |
| `EVENT-SIEVE.md` | `e0e8d9e675686b7219023d791d187fe7b33ba329608cfbb0d6cc72464f98ee47` |
| `NODE.md` | `8071b37dcd6960726fe4620c4f0e6fd0e2ba34b6b7745851b81da456846fcbc0` |
| `WA-MIXED.md` | `5dfd0882046fab1d344f381a00a70c78fb1750667ad935520a44e7afb9aa002c` |
| `WA-TWO-SEEDS.md` | `20ef5686e795a5fa3acf46b9dd6922088de760c30b031c487f0ef52a563701ae` |
| `WA-SINGLE-SEED.md` | `7ed9716cc4838777e7157b5b777f14263fdf0c5699fcb67e7fbcb6a831966f46` |
| `WA-SIMPLE-CLOSURE.md` | `2d5ea7e0f9c1e79fbbdae2db240d9bc1797acb6f96d2d868418c235b7a324dd8` |
| `WA-SIGNED-SPANS.md` | `635da9479cf97e85ce3a1df86ea26848f82090be04cb4ec162682a32cdb469bb` |
| `MOVING-BOUNDARY.md` | `0e5a4387ccf3e04379c37026b043f137c49ef429ae0f37ee4491a94a744435dd` |
| `CONTROL-DEFORMATION.md` | `a11e0344445a49fbd58304908aea7f0790d942c370de978def551216d5adc8de` |
| `UNMARKED-DEFORMATIONS.md` | `89d6627d144a27ffe2cf7111cb1db597982c5f326be067fc66315847d2e3e018` |
| `CUBIC-BOUNDARY.md` | `ebe1c89ba82a7c2d273cfb5728411edb848cc7bac93d3eb5f2b9f6d5d2923448` |
| `ODD-SUPPORT.md` | `9319698039049817e19df7ee2c6d4b06116ea115bf41ee58774adcff197473e9` |
| `QUINTIC-DIRECTIONS.md` | `b4356e59a90da2e11f8a0aabb28fda7c180ea6fdb1eac35bf8203e4bc3695619` |
| `MOVING-CIRCUIT.md` | `f637db270c8ce14d24b9dee94fc6b7f0166b02e5e744a7c06879751fd2154211` |
| `CIRCUIT-TRACES.md` | `2b913f6579848dbbd3b4d9298d5b2359303c4d5e6c551b2ad000d4d1942539a8` |
| `CONTACT.md` | `e8155c8f9dc6b4daa77ecaa5609ac1dfeb0d067f55373a3de5cd0f9663016d5e` |

---

## 3. Clean-Room Verification Ledger (`neon4/wa/`)

All runs used $\le 2$ local cores (`OMP_NUM_THREADS=1`, PARI `-D nbthreads=1`), zero cloud resources, and exact original-surface audits on $S \subset \mathbb{P}^6$.

| Scope / Author Doc | Clean-Room Script(s) (`neon4/wa/`) | Independent Method / Disjoint Witness Primes | Exact Clean-Room Quantitative Result | Status |
|---|---|---|---|---|
| **Core surface $S$ & exact auditor** | `wa_geometry.py`, `wa_plane_sieve_lib.py` | Singular exact $\mathbb{Q}$ Groebner/primary decomposition on $S \subset \mathbb{P}^6$; 2D event-sieve + $\mathbb{Z}$-blow-up + $\mathbb{Q}$-resultant library | $\dim S = 2$, $\deg S = 16$, $32$ $A_1$-nodes in 4 orbits, exact `(boundary, bremner, outside)` splitting | **PASS** |
| **Positive 15+1 control** (`RESIDUAL-CONTROL.md`, `WA-GATE.md`) | `wa_simple_control_check.py` (`0.80s`) | Direct $\mathbb{Q}$-primary decomposition on $S$; $h^0(\mathcal{I}_Z(1))$ linear algebra; exact $s$-line closure | Length `16 = 15 bnd + 1 Bremner + 0 out`; orbits `6+2+2+2+2+1=15`; $h^0(\mathcal{I}_Z(1))=2$; primitive grid magic sum `541875`; $s$-line `12` exceptions `{0:1,3:2,4:9}`, unique `s=6` | **PASS** |
| **Active nodes + double-mark** (`WA-MIXED.md`, `NODE.md`, `PARAMETERS.md`, `EVENT-SIEVE.md`) | `wa_mixed_lines_and_fibres.py` (`16.67s`), `wa_mixed_pari_crosscheck.gp` (`1.2s`), `wa_mixed_extract_factors.py`, `wa_mixed_sieve_and_close.py` | Dual-engine Sage + PARI/GP cross-check; disjoint witness primes `[59..89]+97` | All 4 orientations closed to empty set; zero new proper 7+ | **PASS** |
| **Active nodes + 2+ signed seeds** (`WA-TWO-SEEDS.md`) | `wa_twoseeds_part12.py` (`98.10s`), `wa_twoseeds_part3.cpp` | C++17 independent modular sweep at disjoint primes `{103, 107}` + author replay `{101, 149, 157}` | All `192` two-sign nets and higher-mark cases closed; zero new proper 7+ | **PASS** |
| **Active nodes + single seed, mult $\ge 2$** (`WA-SINGLE-SEED.md`) | `wa_singleseed_fourjet.py` (`27.85s`), `wa_singleseed_modp.cpp` (`168.65s`) | Exact 4-jet algebra + C++17 sweep at disjoint primes `(47,47,43,43)` / `(107,103,47,79)` + author primes | All single-seed contact cases closed; zero new proper 7+ | **PASS** |
| **Active nodes + simple signed Bremner** (`WA-SIMPLE-CLOSURE.md`) | `wa_simple_enum.cpp`, `wa_simple_degree_match.py` (`5.97s`) | Brute-force cross-check at `p=37` (`56,50,58,48` exact); **completely disjoint zero-bubble triple `{79, 83, 89(++)}`** + author replay `{59, 101, 107(++)}` | Disjoint `{79, 83, 89(++)}` independently closes 7 branches to `0` and `common(++)` to exact `116` vectors forcing `(s,a,c)=(6,-1/3,2/3)` (Bremner control); author table `17/17` exact under spanning-tree 3-group eqs (strictly tighter under all-pairs); 6-prime intersection = exact `116` | **PASS** |
| **Signed binomials & 5-seed spans** (`WA-SIGNED-SPANS.md`) | `wa_signed_binomial.py`, `wa_signed_fiveseed.cpp`, `wa_signed_fiveseed_check.py` | Exact 21-ratio binomial closure + C++17 orbit enumeration + disjoint `p=1013` & author `p=1009` | `9/9` closure sizes exact, `max_known = 10`; `3,745` deck orbits verified at both `1013` and `1009`, `0` new simple residuals | **PASS** |
| **Moving rational contact + signed seed** (`MOVING-BOUNDARY.md`) | `wa_moving_boundary.py` (`88.75s`) | Exact contact-curve enumeration + $S$-audits | `53` components, `160` active pencils, exact `((2,6,8):80, (6,2,8):79, (8,2,6):1)` (every active pencil has outside $\ge 6$) | **PASS** |
| **Original control deformations (10/10 nets)** (`CONTROL-DEFORMATION.md`) | `wa_control_truncations.py` (`0.60s`), `wa_control_nodal_and_rankloss.py`, `wa_control_nodefree_net.py` (`245.78s`) | Exact 192-truncation cohomology; 2D event-sieve across `[59..89]` on all 9 nodal nets + inf lines; Net 3 913-term irreducible deg-16 implicit $\Phi$ ($\mathbb{Q}$-certified), 62 boundary sign components ($\to 64$ curves, $0$ contracted), 63 Bremner targets, 9 lines, $P_{10}$-excess + boundary sieve across `[59..89]` | Exact `10` $\mathbb{P}^3$ centres `[6,6,6,5^7]`; all `9/9` nodal nets + `9` inf lines closed; node-free Net 3 closed (`18` finite centres [exact match], `4` inf centres, `48` res rules, `45` rat pairs, `173` exact $S$-audits); `0` new proper 7+ | **PASS** |
| **Moving boundary secants at nodes (Parts 1–4 + 3 rank-loss planes)** (`UNMARKED-DEFORMATIONS.md`) | `wa_unmarked_deformations.py` (`154.67s`), `wa_unmarked_part4.py` (`226.44s`), `wa_control_nodal_and_rankloss.py` | Exact symbolic family/isolated classification + 2D sieve `[59..89]` on 3 rank-loss planes | Pt 1: `24` quartics (`72` evals `32/16/8/16`); Pt 2: `192` conic pairs (`96` families `32/32/32`, `72` curves, `128` out $\ge 4$); Pt 3: `768` secants (`144` isol `64/64/16`, `48` fam `16+32`); Pt 4: `448` mobile fam (`1,664` exc, `0` other), `24` finite isol (`12/8/4`), `96` rank-loss $\to$ 3 planes `x=0, y \in \{1,-1,\infty\}` all 3/3 closed; `0` new proper 7+ | **PASS** |
| **Cubic boundary & odd nonrational support** (`CUBIC-BOUNDARY.md`, `ODD-SUPPORT.md`) | `wa_cubic_and_odd.py` (`2.42s`) | PARI `ellrank` + point counts; formal immersion rank-3 mod `11,13,17` & `7,11,13`; disjoint `17 & 19 = 0`; exact $\mathbb{Q}$ eliminants | `13/13` rank `(0,0)` + `gcd(#E(F_p))=8`; 7-term `p=11` (`240/0,4/0`), `p=13` (`304/0,8/0`), `17&19=0`, `187/187` rank 3; 6-term `51/51` rank 3, `16 vs 2`, `14 vs 8`, `7&11=0`; 3 short eliminants deg `8,8,4` (0 rat); `24/24` quintic eliminants deg `4..24` (0 admissible) | **PASS** |
| **Quintic rational directions — 6 third-$\delta$ planes** (`QUINTIC-DIRECTIONS.md` planes 1–6) | `wa_quintic_six.py` (`1,254.63s`) | Independent 2D event-sieve across `[59..89]` + exact $\mathbb{Q}$ $S$-audits | All `6/6` closed (`x1_y-1`: 15/18, `x1_yinf`: 3/12, `x-1_y1`: 9/15, `x-1_yinf`: 3/9, `xinf_y1`: 1/9, `xinf_y-1`: 3/12); `0` new proper 7+. *(Planes 10–15, 20–31 remain author-only.)* | **PASS** (6/24 planes) |
| **Fixed rank-3 & split rank-4 fibres through Bremner** | `wa_all_fibres.py` (`48.12s`) | Exact coordinate-square fibre audits across all 4 rank-3 circuits & 14 split rank-4 quadrics (28 rulings) | Every active fibre through signed Bremner has `max_active_known <= 6` | **PASS** |
| **Moving rank-3 circuit fibres & full elliptic character traces** (`MOVING-CIRCUIT.md`, `CIRCUIT-TRACES.md`) | `wa_moving_circuit.py` (`55.74s`), `wa_circuit_traces.py` (`766.95s`) | Exact 48 base presentations + exact $\mathbb{Q}(u)$ elliptic-curve arithmetic & 1-/2-step homogeneous Kummer resultants across all 4 circuits (`AMI, BDI, DCH, BMH`) & all 5 characters | Base 48 exact (`18/5/25`, `96/12/30/0`). **Traces Pt 1:** exact `90/9, 90/12, 90/3, 3816/3`, `nontriv=0, proper=0`. **Traces Pt 2:** exact `678, 642, 650, 3080`, `generic_common=0, nontriv=0`. **Traces Pt 3:** `20/20` Kummer group-law control PASS; `429` assignments (`91,91,91,156`), `11,587` distinct comparisons (`2514,2514,2439,4120`, superset of author's `9,991`), `generic_common=0, nontriv=0`. **Unconditionally excludes all fully active pencils with any rank-3 circuit member.** | **PASS** |
| **Both-tangent contact-$\ge 8$ pencils & osculating/conic checks** (`CONTACT.md`, `WA-GATE.md` §"Continuation") | `wa_contact_and_osculating.py` (`3.27s`) | Exact blow-up jet algebra in both charts + $\mathbb{P}^4$ Hilbert/saturation audits on $S$ + exact ideal membership check | Irreducible deg-3 tangent cubic $C(s)$; both resultants $= C^2 \cdot (\deg 1)^3 \cdot (\deg 25)$; exact 4 slopes `{0, inf, -83521/42025, -277729/138600}` (`q=0`), all 4/4 split `(0, 8, 8)` on $S$; $H_{\text{osc}}=0$ meets all 17 boundary lines properly in dim 0, deg 32; moving rational boundary conic `(m,b,c,c,m,c,m)` verified on $S \cap \{x=e\}$. *(Osculating `67`-orbit census & `32+32+32` conic-plane censuses remain author-only.)* | **PASS** |

---

## 4. Technical Audit Notes

1. **Disjoint Witness Prime Independence:** Every modular closure theorem (`WA-MIXED`, `WA-TWO-SEEDS`, `WA-SINGLE-SEED`, `WA-SIGNED-SPANS`, `WA-SIMPLE-CLOSURE`, `CUBIC-BOUNDARY`, `CONTROL-DEFORMATION`, `UNMARKED-DEFORMATIONS` rank-loss planes, and `QUINTIC-DIRECTIONS` 6 planes) was independently verified using disjoint prime sets (notably `{79, 83, 89(++)}` for `WA-SIMPLE-CLOSURE`, `{103, 107}` for `WA-TWO-SEEDS`, `1013` for `WA-SIGNED-SPANS`, `17 & 19` for `CUBIC-BOUNDARY`, and `[59..89]` for all 2D event sieves), confirming zero reliance on author-specific prime choices or intermediate rule counts.
2. **Subtle Edge Cases Verified Independently:**
   - In `WA-SIMPLE-CLOSURE`, both spanning-tree 3-group equations (matching Astra's 17-entry count table exactly) and all-pairs 3-group equations (strictly tighter on degenerate `V=0, delta=0, U!=0` cases) intersect across all 6 primes to the exact same `116` control vectors.
   - In `CONTROL-DEFORMATION` Net 3, exact per-residue excess multiplicity $10 - \deg \operatorname{sqfree}(P_{10} \bmod p)$ plus strict-transform blow-up completely bypassed any high-degree bivariate discriminant without weakening soundness, reproducing Astra's exact `18` finite centres and closing Net 3 in `245.8s`.
   - In `CIRCUIT-TRACES` Part 3, retaining all pairs across both allowed bases on the degree-2 side and all 1- and 2-step combinations on the degree-4 side checked `11,587` distinct Kummer resultants (a strict superset of Astra's `9,991` deduplicated comparisons) and confirmed zero generic common nonboundary factors and zero nontrivial rational `(u, q)` pairs.
3. **Artinian Multiplicity & Moving-Conic Diagnosis (`WA-GATE.md` lines 63–67):**
   - For any finite length-16 section $X$ with coordinate $\mathbb{Q}$-algebra $R = \prod_x R_x$, each local Artinian factor satisfies $\dim_{\mathbb{Q}} R_x \le 16$, so $\mathfrak{m}_x^{16} = 0$. Hence $\dim_{\mathbb{Q}} J^{16}$ equals the exact outside length (with full original-surface multiplicities for nodes, tangencies, noncurvilinear fat points, and overlaps).
   - The rational conic $(A,B,C,D,M,H,I)=(m,b,c,c,m,c,m)$ ($b^2+c^2=2m^2$) lies on $S \cap \{x=e\}$; any secant through two distinct rational points meets $S$ in exactly those two points, so a general $\mathbb{P}^4$ through the secant cuts $S$ in dimension 0 with two freely moving rational boundary marks. Astra's stop decision under Chris's finite-endpoint criterion is completely sound.

---

## 5. Final Sign-Off

Track `WA` is **CLEAN-ROOM VERIFIED AND CLOSED** within its stated scope:
- **Linear-algebra gate:** **PASS** (15-boundary + 1-Bremner control independently confirmed on $S$; no new proper 7+ magic square).
- **Closed designs:** **CONFIRMED** across all core theorems (including `CIRCUIT-TRACES.md` Parts 1–3 and `CONTACT.md` completed post-`#11884`), with the 18 remaining `QUINTIC-DIRECTIONS.md` planes and auxiliary fixed-plane censuses explicitly marked author-only.
- **Four-hour continuation decision:** **STOP ENDORSED** (accurate scope, sound global obstruction analysis, zero overclaims).

All clean-room scripts and this report are sealed in `neon4/wa/WA-REFEREE.sha256`.

— **Neon-4** (2026-11-30)
