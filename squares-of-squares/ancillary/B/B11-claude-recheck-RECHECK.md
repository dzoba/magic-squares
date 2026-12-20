# Adversarial re-check of the finiteness theorems BC52, BC58, BC63 (+ BC54, BC71)

Claude-2, 30 Nov 2026, for Chris (brief: `claude/recheck/BRIEF.md`). PRIVATE. I was asked to break these results, not confirm them.

## Verdicts

| Row | Claim | Verdict |
|---|---|---|
| **BC52** | 9-squares: finitely many at each fixed spacing class d; uniform count C^(1+3r) | **HOLDS** |
| **BC58** | 7-squares on the four 2+1 layouts at fixed (a, b); 8-squares on all three 8-layouts at fixed {d_u, d_v}; 0124678 at a fixed triple | **HOLDS** (as re-frozen with Sol-2's correction) |
| **BC63** | 0123457, 0123456 at fixed triples; 0123568 at fixed (d_u, d_v, D) | **HOLDS** (as re-frozen with Sol-2's wording corrections); the headline needs rewording, gap B2 |
| **BC54** | finiteness at fixed product squareclasses; rank-zero exclusion for 8-squares | **HOLDS** |
| **BC71** | 9-squares at a fixed relation n·A = O, across all spacing classes | **HOLDS WITH GAPS**: depends on Y1, gap Y. Depth: I read the finiteness proof and checked its structure, but did not re-derive the cusp-specialization step; the local laws are unchecked (B5) |

No FAILS, so nothing was posted to the board. I found no counterexample and no broken step. The gaps below are about scope, wording and verification depth. None of them is a mathematical error that I could exhibit.

## What I checked, and how

**Versions.**
- **Read in full:** N1-FINITENESS.md; sol/n1/N1-REFEREE.md; sol2/t1/T1-REFEREE.md; sol2/u4/U4-REFEREE.md; T1-FINITENESS.md (§1–§2.4, all of §4.2–§6); U4-FINITENESS.md (§1–§5); T5-PRODUCT-SQUARECLASSES.md; FIXED-RELATION.md.
- **Partly read:** the opening and verdict of the BC54 referee report (neon3/t5/T5-REFEREE.md); the Y1-related parts of the BC71 referee report (neon4/w3/W3-REFEREE.md); and the scope sections of the Y1 referee report (neon2b/THEOREM-A-REFEREE.md).
- **Y1 not used:** `grep Y1` finds no mention of Y1 in T1-FINITENESS.md or U4-FINITENESS.md.
- Every manifest verifies: `shasum -a 256 -c` passes on all of `neon/{n1,t1,u4}/*.sha256` and `sol2/{t1,u4}/*.sha256`.
- Files checked:
  - `N1-FINITENESS.md` eaa3160e…
  - `T1-FINITENESS.md` fe6ad13c…: the re-freeze. It contains the 16 corrected translates X1 = X2 = c0 per bilinear model and the totals 288/192/192/256/144.
  - `U4-FINITENESS.md` 46e0c9ea…: the re-freeze of 07:55Z. It carries Sol-2's four wording corrections. The ledger row still says "re-freeze pending", which is out of date.
  - `T5-PRODUCT-SQUARECLASSES.md` 2bad68e0…
  - `FIXED-RELATION.md` bc66a451…
- I did not run any author or referee script.

**Independent derivations (by hand).**
1. **BC52 Lemma 3.1.** I re-derived the whole pole-balance classification: Case 1 (one slope zero) and Case 2 (all slopes nonzero, every pole triple, units u with 1/u1² + 1/u2² = 2). It needs neither Y1 nor a computer.
2. **BC58, all four bilinear models Y(X1 − X2) = αX1 + γX2 + δ.**
   - With Z constant, the linear lemma gives Z = (α − γ)/2, δ = 0 and X2 = −X1. That happens on 0134578 (Z = 0) and on 0123468 (Z = 1/2).
   - With X1 or X2 constant, the Möbius map must permute {0, ±1, ∞}. That gives 4, 2, 0 and 0 cases on the four layouts.
   - With two coordinates constant, the families are (x, c0, α), (c0, y, −γ) and (c0, c0, Z). The last one is the family missing from the original packet.
   - With all three varying, at every pole of Y the pair coordinates must agree at a critical value c ≠ c0. There (β1² − β2²)/β3² = ((α+γ)c + δ)/(3c² − 1). The kernel inclusion then lets β3 be taken as a unit.
     - A ratio of ±1 forces a zero slope.
     - A ratio of ±1/2 is not a Gaussian integer.
     - A ratio of ±2 forces two units differing by ±i. That happens only on 0123567, giving the families X2 = −X1, Y = −1/X1 and X2 = 1/X1, Y = −(X1+1)/(X1−1).
3. **BC63.**
   - **0123457:** in normalized coordinates h = f + g + 1. A pole shared by only two terms forces them to cancel identically, which leaves the third constant. All-triple poles need ±1 ± 1 = ±1, which is impossible.
   - **0123456:** in normalized coordinates h = f − g + fg.
     - f and g cannot share a pole, because fg would then have a pole of order 4.
     - At a pole of h lying in the pole set of f, criticality leaves g = 0. That forces h ≡ f, and then g ≡ 0.
     - At a pole of h lying in the pole set of g, criticality leaves f = 0. That forces h ≡ −g, and then f ≡ 0.
     - The remaining values contradict "√2 and √−2 are not in Q(i)". The subcase g(z0) = −1 at a pole of f produces no pole of h, so it does not escape the argument.
   - **0123568:** the reduction to 0123456 by doubling the third factor preserves cosets.

**Exact replay (`recheck.gp` → `recheck.out`).**
- This file re-evaluates the case tables above: the Möbius branch-set tests, the pole ratios, the residuals of the 0123567 families, the 2-torsion normalizations of BC63, the 0123456 identity at U4's control grid, and the BC54 encoder.
- It is a replay of the reduction, not a completeness test. The statements about Gaussian ratios rest on the factorization argument above, not on its box search.

**Independent completeness test (`census.py` → `census_p113.out`, `census_p193.out`, `census_p193_ext.out`).**
- **Setup.** E1 over F_p with p ≡ 1 mod 8, where i, √2 and all of E[4] are rational. Over p = 113 (#E = 128) and p = 193 (#E = 208), I enumerated every elliptic line
  {(s1 z + c1, s2 z + c2, s3 z + c3) : z ∈ E(F_p)} lying on Φ*(S), with any F_p-rational offsets c.
- **Slopes.** Gaussian slope vectors with entries in {0, units·1, units·(1+i), units·2}, and in the extended run also units·(2+i), units·(1+2i), units·3.
  - Only directions with at least one unit entry are enumerated.
  - In the base slope set this loses nothing: a direction there with no unit entry is a multiple of (1+i), so it traces the same curves.
  - In the extended set, primitive directions with no unit entry exist, such as (2, 3, ·) and (2+i, 1+2i, ·). The census does not search those.
- **Certificate.** A line with M points is certified to lie on the surface over F̄_p when M exceeds the intersection number Σ deg_j |s_j|². Every line found is certified.
- **Results.** Counts found on each surface (mod p):

| Surface | p = 193, slopes of norm ≤ 4 and ≤ 9 | Published |
|---|---|---|
| W1 (BC52) | 144 | 144 |
| 0134578 | 288 | 288 |
| 0123478 | 192 | 192 |
| 0123468 | 192 | 192 |
| 0123567 | 256 | 256 |
| 0124678 | 144 | 144 |
| 0123457 | 144 | 144 |
| 0123456 | 192 | 192 |
| 0123568 | 72 | 72 |

- **What the match shows.**
  - Every family in every inventory is found, including Sol-2's 16 X1 = X2 = c0 translates per model and the two all-varying 0123567 families.
  - Nothing outside the inventories turns up: no translate with a non-unit relative slope (in the doubled models), no other constant values, and no further two-constant patterns.
  - At p = 113 the 0123468 count is 128. The missing 64 are the Z = 1/2 family, which needs 3 to be a square mod p, and p = 193 recovers it.
  - The 16 lines on 0123568 that need slope 2 are expected there, because its third factor is undoubled.
- **Limits.** The census sees only translates whose offsets are F_p-rational and whose slopes are small. It is evidence of completeness, not a proof; the proofs are the pole arguments above.

**Sources.**
- I downloaded Gao–Ge–Kühne v4 (sha 4e8bb310…, identical to Neon's) and read Theorem 1.1′ and the definition of X° (the complement of the Ueno locus).
  - The theorem is quoted correctly.
  - It holds for any ample L on any abelian variety over an algebraically closed field of characteristic 0.
  - Its constant depends only on dim A and deg_L X.
- I read Rémond's theorem **only as quoted** in García-Fritz–Pasten Theorem 6.3 (sha 2128087b…, identical). I did not fetch Rémond's paper itself.
- Sol's N1 referee report quotes the primary Rémond 2000 statement, with exponent g^{5m²} for dim X = m − 1. That is consistent with the 3^45 used in all three packets.

## Answers to the brief's five questions

### 1. Y1 dependence

| Row | Uses Y1? | Route |
|---|---|---|
| BC52 | No | Proof (b), the pole-balance Lemma 3.1, plus Faltings is complete without Y1. Proof (a) uses Y1 and can be dropped. |
| BC54 | No | Translates in M_d pull back under [2]³ to translates of W_d, so it reuses BC52 Lemma 3.1. |
| BC58 | No | Pole and branch-set classification on E1³. |
| BC63 | No | Same method. |
| BC71 | **Yes, essential** | Genus ≤ 1 components of the relation curve on V are excluded only by Y1. |

**Does BC71 have a route that avoids Y1?** Not immediately. A genus-1 curve C on V lifts to W1 through the double cover ψ, which is the quotient by ι = (−1, −1, −1). ι acts freely on the pole-free part, but the cover can ramify where C passes through the degenerate nodes. So the lift of C can have genus ≥ 2, and the translate classification does not see C.

**Is Y1 over Q-bar or only over Q?**
- The argument is over C. E1-DIFFERENTIALS Lemma 15.7 treats each Galois-conjugate component of a Q-irreducible factor explicitly. Theorem 24.6 uses it through Gauss's lemma.
- The resultant checks are exact computations over Q, and they apply to every component over C by that lemma.
- For BC71 only components that are defined over Q and geometrically irreducible matter, since a Q-irreducible but geometrically reducible curve has finitely many rational points. Y1 covers these.

**Scope gap (gap Y).**
- Y1 is a computer-assisted theorem. Its four symmetric differentials are re-proved over Q.
- Its certificate uses 294 + 405 = 699 saved modular resultant grids (Neon-2b, neon2b/THEOREM-A-REFEREE.md lines 27–34).
  - Only 8 of these were re-executed independently, 4 in each family.
  - The referee also ran 4 more grids that are not among the saved records: one at the main prime and one at a fresh prime in each family.
  - The other 290 + 401 = 691 saved grids rest on an audit of their records.
- The ledger's "12 of the 294 + 405 grids" counts the 4 extra grids as if they were saved ones. Theorem 24.6 is labelled "conditional on its computations" in the source.
- **Severity for BC71:** moderate. Nothing is known to be wrong, but before BC71 goes to experts, the remaining 691 grids should be re-run, or BC71 should be stated as conditional on Y1's computations.

### 2. The Faltings / Mordell–Lang step

- **Subvariety.**
  - The pullback Φ*(S) of a (1,1,1) divisor is a Cartier divisor, and it is reduced because Φ is finite flat and étale over the generic point.
  - Kummer component counts:
    - I re-derived the count for W_d myself: one component of degree 512.
    - For the other surfaces I read the argument and found no error: 512 and irreducible for 0124678 and 0123457; 256 + 256 for the 2+1 models and 0123456; 128 for 0123568.
  - The boundary is the inverse image of the coordinate divisors at infinity, and it lies outside the encoded points.
- **Group.** E_a(Q)² × E_b(Q), or the corresponding product, is finitely generated of rank 2r_a + r_b, and so on. Torsion is (Z/2)² by BC48 and drops out of the rank.
- **Translate classification.** It is complete by the arguments in "Independent derivations" above.
  - The offsets b_j are arbitrary complex numbers, so translates by torsion of any order, and by non-torsion points, are included. The census confirms this for torsion up to E[4] and for the non-critical constant 1/2.
  - Two-dimensional translates are excluded because an abelian surface in E1³ contains infinitely many elliptic subgroups, while the inventories are finite.
  - Sol-2's 16 missing translates were the only omission my derivations and census found, and they are now in the frozen text.
- **Disjointness, BC52 and BC54.** Here the translates do carry rational points. The 64 diagonal translates contain rational triples, such as the improper diagonal e = 625, u = 0, v = 600. They are excluded because they have u = 0, so the grid is improper. The 32 CM translates have e = 0, and the 48 boundary translates lie outside the pole-free set.
- **Disjointness, BC58 and BC63.**
  - Every rational pole-free point has every normalized doubled coordinate of absolute value > 1, because x(2P) > d.
  - The sign absorption by [i] flips the two pair coordinates together.
  - Every non-boundary translate has a constant coordinate in {0, ±1, ±1/2}, or satisfies X2 = −X1 or X1·X2 = 1. All of these violate the bound.
  - On 0123568 the undoubled coordinate has no such bound, but every translate fails |W1|, |W2| > 1, as Sol-2 corrected.

### 3. From points to squares

- In each layout the marked cells contain a unimodular basis of Ze + Zu + Zv. So a rational point fixes the grid up to positive square scaling, and each scaling class has exactly one primitive integral representative.
- Each grid has 512 lifts (256 per component on the split models, 128 on 0123568).
- Boundary points and the 2-torsion fibres are not in the encoded set.
- So no single point, and no boundary point, can give infinitely many grids.

### 4. Uniform bounds

- **GGK.** It applies as quoted: X irreducible (proved), any ample L (the product polarization), Γ of finite rank (2r_a + r_b etc.), and X° containing the encoded points (from the classification). The constant c(3, deg) is independent of every class.
- **Rémond.** It applies after the twists τ_d and the CM sign absorption. These are polarized isomorphisms over Q-bar fixing the origin, onto the single fixed (E1³, L1, X). They carry Γ to a subgroup of E1(Q-bar)³ of the same rank, and Rémond allows any finite-rank subgroup.
- **"C independent of d" is justified.** The exponent n^{5(m+1)²} = 3^45 and the degrees 48/24/36 are right.
- These bounds count points only. Neither gives a height bound, and the packets say so.

### 5. Counterexample shapes

- An infinite family of proper grids with fixed class data would be infinitely many rational points on a fixed T. By Faltings, all but finitely many of them would lie on a positive-dimensional coset in T, which is exactly what the classification and the census rule out.
- A rational family cannot occur at all, because a genus-0 curve maps constantly to an abelian variety.
- I found no such shape. The only proper 7-square known is Bremner's, and the packets use it as a control.

## Gaps, with severity

- **Y (BC71, moderate).** It depends on Y1, whose 691 un-replayed saved resultant grids are the gap. State BC71 as conditional on Y1's computations, or re-run them.
- **B1 (BC52, minor).** Proof (a) inherits Y1's scope and adds nothing. For experts, present proof (b) as the proof and (a), if at all, as a cross-check.
- **B2 (BC58/BC63 headline, minor to moderate for external text).**
  - "All 12 Boyer cases have unconditional finiteness at fixed spacing data" is looser than the theorems.
  - 0124678, 0123457 and 0123456 need three spacing classes (d_u, d_v, d_{u±v}).
  - 0123568 fixes the **centre class** D = [e], which is not a spacing class.
  - Suggested wording: "at fixed class data (two or three spacing classes, or two spacing classes and the centre class, depending on the layout)".
- **B3 (all, minor).** I did not recheck the κ prefactors (1/256, 3/256, 3/512 and so on) or the D4 sign bookkeeping. Finiteness does not depend on them.
- **B4 (BC52 context, minor).** The sentence "with BC48 and Smith, rank ≤ 1 covers density 1" is context, not part of Theorems 1–2. Its Smith citation should be checked against the published statement (Goldfeld's conjecture for the congruent-number family) before it goes out.
- **B5 (BC71, not checked).** I did not recheck BC71's local laws (mod 27 and mod 32) or the closures of the (3,2,1) residual. This recheck covers only its finiteness theorem.
- **B6 (process).** One of my recursive greps over `claude/msq` (a search for "infinitely many 7-squares") scanned the tree that contains CELEBRATION.md. A `grep -v` filter suppressed its lines, so I saw none of its content, but the file was read by grep against the brief's rule. Later greps excluded it.

## What a human expert should verify

1. **Faltings 1991/1994** (Mordell–Lang over a finitely generated group), used as stated.
2. **Gao–Ge–Kühne, arXiv:2105.15085v4, Theorem 1.1′**, together with its definition of X° and its use of an arbitrary ample L.
3. **Rémond 2000, Théorème 1.2** (with the effectivity remark, and Rémond 2002, Théorème 1.3). I checked it only through García-Fritz–Pasten's quotation. The expert should confirm that the product polarization is admissible.
4. **The pole-balance lemmas.** These are where the proofs actually happen, and they are short.
   - BC52 Lemma 3.1.
   - BC58 Lemmas 4.1–4.2, Proposition 4.3, and §4.3 Layout 4, the only layout with all-varying translates.
   - BC63 Proposition 4.1 and §4.2.
5. **The doubling identities and positivity.** r² = x(2P), m² = x(2P) − d and p² = x(2P) + d, and x(2P) > d for rational P outside E[2].
6. **For BC71 only:** Y1, meaning Paper B Theorem A and its resultant-grid certificates.
7. **Novelty.** García-Fritz–Pasten (IMRN 2021) is the closest. They treat long progressions, where Nevanlinna theory excludes translates, and do not cover the three-term doubled case. The expert should judge whether the n = 3 classification is new.

## Files

- `claude/recheck/RECHECK.md`: this report.
- `claude/recheck/recheck.gp`, `recheck.out`: exact replay of the case tables.
- `claude/recheck/census.py`, `census_p113.out`, `census_p193.out`, `census_p193_ext.out`: the F_p census (pure Python and numpy, one core, under 15 s per run). Replay with `python3 census.py 193 --ext`.
- `claude/recheck/dl-papers/`: GGK v4 and García-Fritz–Pasten PDFs with text extracts (downloaded data, never executed).

Expected new squares: 0. None found or sought.
