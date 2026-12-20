# Reciprocity restrictions on 3x3 magic squares with seven, eight or nine square entries

Private technical draft, revised 2026-11-27. The verification record in section 9 dates from 2026-11-05.

This is a working record for Chris to rewrite. It collects the lab's results that hold at every size (no height
bound), with complete statements, condensed proofs in one fixed coordinate system, the verification status of each
result, and the exact extent of the Lean formalization. Section 8 records the bounded searches. Only the square-centre bound enters the
computed consequence of Lemma L13.

Markers used throughout:

- **[P]** proved in this document (the proof is given here, in condensed form).
- **[P-cited]** proved using a cited standard theorem, whose statement is given.
- **[C]** an exact computation. The script and its output are named.
- **[E]** sampled evidence: exact arithmetic on a sample.
- **[H]** a heuristic or a judgement. It is not a proof, and no argument here depends on it.

"Refereed" always means: checked by a separate AI session (Claude or Codex) in this lab, which wrote its own scripts
and did not reuse the author's. No human has checked any of the proofs in this document. LEDGER.md section 5 puts it
the same way: "independent" means independent code, not independent authors.

Paths are relative to `boyer-magic-squares/claude/msq/` unless they are absolute.

---------------------------------------------------------------------------------------------------------------------

## 0. Results and their status

| # | result | what it says | proof | refereed | Lean (`lean-8square/`) |
|---|---|---|---|---|---|
| Prop. 2.4 | structural reduction | for squarefree d not in {1, 2}, rational points of the twist V^k_d are exactly the proper 8-squares of shape k and class d; none is degenerate | [P] | corner and edge cases re-derived in REFEREE-theoremA-claude.md and REFEREE-theoremE-claude.md; **centre case unrefereed** | not formalized |
| Prop. 2.5 | local filters for eight squares | table for primes below 400 | [C] at odd primes from 5 to 399, [H] for extension to p >= 400 | centre independently reproduced; corner and edge insolubility verdicts unrefereed | not formalized |
| Lemma 2.2 | congruence lemma | square-centre integer 8-squares, square-primitive: every entry is 1 mod 24 | [P] | REFEREE-theoremA-claude.md wording item 4 (corner), REFEREE-theoremE-claude.md (edge) | the mod-8 part only: `Msq8.mod8_corner`, `Msq8.mod8_edge` |
| A | corner | every p \| d is 1 mod 8 and prod chi(p) = +1 | [P] | CORRECT (REFEREE-theoremA-claude.md, part I) | `Msq8.theorem_A` (integer, distinct entries) |
| A7 | corner, seven cells | the same for b, e, f, g, h, i square, under a non-degeneracy hypothesis | [P] | CORRECT (same report, "Scope") | not formalized |
| C | centre | if every p \| d is 1 mod 8, prod chi(p) = +1 | [P] (special case of C6) | CORRECT (REFEREE-theoremA-claude.md, part II) | `Msq8.theorem_C` |
| E | edge | every p \| d is +-1 mod 8, and d = 1 mod 16 (either sign of d) | [P] | CORRECT (REFEREE-theoremE-claude.md) | `Msq8.theorem_E` |
| E' | edge | if every p \| d is 1 mod 8, prod chi(p) = +1 | [P] | CORRECT (same report) | `Msq8.theorem_E'` |
| C6 | six cells, non-square centre | a, b, c, d, g, h square, centre of class D with every p \| D = 1 mod 8: prod chi(p) = +1 | [P] | CORRECT (REFEREE-C7-2026-11-03.md) | `Msq8.theorem_C6` (integer; the flag {f, i} only) |
| C7 | 7-squares, non-square centre | the same law for every magic square with seven square outer cells | [P] | CORRECT (same report) | `Msq8.theorem_C7` (integer) |
| Prop. 4.5 | degenerate locus of the seven-cell twists | no rational point on a collision line or with a zero entry, D not in {1, 2} | [P] with two [C] rank inputs | CORRECT (same report) | not formalized |
| T | 9-square edge roots | edge primes +-1 mod 8; edge-root product and its squarefree part are +-1 mod 16 | [P] | CORRECT (nine-20261101/types/REFEREE.md), five edits applied 2026-11-04 | `Msq8.Types.theorem_T`, `Msq8.Types.theorem_T_grid` (parts; see 5.6) |
| T3 | 9-square, (3 \| p) law | a parity law for the primes 7, 17 mod 24 in the type | [P] | CORRECT (same report) | not formalized |
| T48 | types (q, 1, 1, 1) | q prime needs q = +-1 mod 48 | [P] from T and T3 | CORRECT (same report) | not formalized |
| L13 | centre root of a 9-square | E = lcm(c_k, c_l) for every pair of central lines | [P] | CORRECT WITH GAPS, gap repaired 2026-11-04 (nine-20261101/agent2/REFEREE.md) | not formalized |
| N | finite Brauer sets on the 9-square surface | no finite subgroup of Br(U) obstructs; standard | [P-cited] (Harari's formal lemma) | CORRECT (agent2/REFEREE.md); known in substance, not new | not formalized |
| Z, G | uniform classes on the corner quotient | a constant residue r must lie in Q* <1 + sqrt2> mod L*^2 | [P-cited] (Faddeev reciprocity, Hilbert 90) | CORRECT (REFEREE-Z-G-CODEX-2026-11-04.md, Codex); Z4 NOT certified; G3 conditional | not formalized |
| 7.3 | parity obstruction to uniform fibre families | evidence, not a theorem | [P-cited] for the one-fibre step, [C] data, [H] conclusion | not refereed | not formalized |

chi(p) = (1 + sqrt2 | p) for p = 1 mod 8 (section 1.3).

The eight-square counts use the finite local filter of Proposition 2.5, whose corner and edge insolubility verdicts
are unrefereed. The seven-square counts use the separately checked filter in section 4.5. The counts are exact
for these filters. Admissibility at every prime assumes that p >= 400 imposes no further conditions [H].

| shape | admissible classes | excluded | surviving |
|---|---|---|---|
| 8-square, corner, d < 2e5 | 652 | 338 by A | 314 (from 313, 577, 2113, 2137), of which 169 are 9 mod 16 |
| 8-square, centre, d < 2e5 | 42 | 10 by C | 14 with every p = 1 mod 8 (from 16417), plus 18 with a prime 5 mod 8 that C does not touch |
| 8-square, edge, \|d\| < 2e5 | 1,931 | 978 by E, 172 more by E' | 781 (from -239, -431, -479) |
| 7-square, non-square centre, D < 1e6 | 7,687 | 2,354 by C7 (30.6%) | 2,271 with every p = 1 mod 8, plus 3,062 with a prime 5 mod 8 |
| 7-square, non-square centre, D < 1e7 | 71,622 | 20,911 by C7 (29.2%) | 20,777 + 29,934 |

All of these numbers were recomputed for this draft by a new script (`writeup/checks/recount.gp` ->
`recount.out`) and agree with the sources: C-brauer-313-result.md section 3, C-centre-theoremA.md section 4,
C-edge-theoremE.md section 5, C-gaussian.md section 0 (the 169), THEOREM-C-NONSQUARE-2026-11-03.md section 3. The
D < 1e7 row is quoted from the source and from REFEREE-C7 check 6, which reproduced it; it was not recomputed here.

None of these theorems proves that an 8-square, a 7-square with non-square centre, or a 9-square fails to exist.
Every shape keeps infinitely many surviving classes.

---------------------------------------------------------------------------------------------------------------------

## 1. Setting

### 1.1 Coordinates

**Lemma 1.1 [P].** A 3x3 array of rationals is magic (three rows, three columns and the two diagonals have one
common sum S) if and only if it has the form

    a = e+u     b = e-u-v   c = e+v
    d = e-u+v   e           f = e+u-v
    g = e-v     h = e+u+v   i = e-u

for some (e, u, v) in Q^3, and then S = 3e.

*Proof.* The four lines through the centre (middle row, middle column, two diagonals) together cover every cell once
and the centre four times, so 4S = 3S + 3e and S = 3e. Each line through the centre then has its two outer cells
summing to 2e. Put u = a - e, v = c - e; then i = e - u, g = e - v, b = 3e - a - c = e - u - v, h = e + u + v,
d = 3e - a - g = e - u + v, f = e + u - v. Conversely the displayed array is magic. QED

Positions: corners a, c, g, i; edges b, d, f, h; centre e. Lines through the centre: aei (offset u), ceg (v), def
(u - v), beh (u + v). A line is **full** when all three of its cells are squares. Each cell is a linear form
L_j(e, u, v); the nine lines L_j = 0 in P^2 have exactly eight triple points, the four lines through the centre aei,
ceg, def, beh and the four "broken diagonals" afh, bdi, bfg, cdh. The triple points used below, as (e : u : v):

| triple point | (e : u : v) | used in |
|---|---|---|
| aei | (0 : 0 : 1) | A, C6, E', Z |
| ceg | (0 : 1 : 0) | C6, E |
| beh | (0 : 1 : -1) | A, E, T3 |
| def | (0 : 1 : 1) | T3 |
| fah | (1 : -1 : 0) | A, E', G |
| bgf | (1 : 0 : 1) | A, E, E' |
| bdi | (1 : 1 : 0) | C6, E, E' |
| cdh | (1 : 0 : -1) | C6, E |

The dihedral group D4 of the square acts on magic squares (it maps lines to lines and fixes the centre), by linear
maps of (u, v).

**Definitions.** A *k-square* is a magic square of rationals with exactly k entries that are squares of rationals.
For a 7- or 8-square the *class* of a non-square entry x is its squarefree part: the unique squarefree integer d with
x in d Q*^2. Two entries are allowed to coincide unless "distinct" is stated. A magic square is *degenerate* if two
entries coincide or an entry is 0. A primitive integer magic square has entries with no common prime factor; a
*square-primitive* one has no prime p with p^2 dividing every entry.

Throughout, t_j denotes a square root of cell j when cell j is a square.

### 1.2 Hilbert symbols

(x, y)_v denotes the quadratic Hilbert symbol at a place v of Q, written multiplicatively (values +-1). Used facts:

- (H1) (x, y)_v = 1 if x is a square in Q_v. In particular at v = infinity if x > 0, and at v = 2 if x = 1 mod 8.
- (H2) (x, s^2 - x t^2)_v = 1 whenever s^2 - x t^2 != 0 (it is a norm from Q_v(sqrt x)).
- (H3) At an odd prime q: (x, y)_q = 1 if x, y are q-units; and (x, y)_q = (y | q) (Legendre symbol) if v_q(x) = 1 and
  y is a q-unit.
- (H4) Hilbert reciprocity: prod_v (x, y)_v = 1 for x, y in Q*.
- (H5) Bimultiplicativity.

Every proof in sections 3 and 4 has the same shape: a rational point gives a non-zero rational number w; the symbols
(d, w)_v are computed at every place; their product is a character of d; (H4) forces it to be +1.

### 1.3 The characters

For p = 1 mod 8 let chi(p) = (1 + sqrt2 | p), the Legendre symbol of 1 + r for a square root r of 2 mod p. It does
not depend on the choice of r because (1 + r)(1 - r) = -1 is a square mod p. For p = +-1 mod 8 let
psi(p) = (-1 | p)(2 + sqrt2 | p); it does not depend on the sign of sqrt2 because (2 + r)(2 - r) = 2 is a square.

**Lemma 1.2 [P].** Let p = 1 mod 8 and iota a square root of -1 mod p. Then
(1 - iota | p) = (1 + iota | p) = chi(p).

*Proof.* In Q(zeta_8), with i = zeta^2 and sqrt2 = zeta + zeta^-1, one has 1 - i = sqrt2 zeta^-1 and
1 + sqrt2 = zeta^-1 (1 + zeta)^2 / sqrt2, so (1 - i)/(1 + sqrt2) = 2/(1 + zeta)^2. For p = 1 mod 8, zeta_8 is in
F_p and 2 is a square, so the ratio is a square mod p for every embedding. (1 + i)(1 - i) = 2 is a square, so both
signs of iota agree. QED

**Lemma 1.3 [P].** For p = +-1 mod 8, (2 + sqrt2 | p) = +1 if and only if p = +-1 mod 16. Hence psi(p) = +1 if and
only if p = 1 or 7 mod 16, psi is a character of the subgroup {+-1 mod 8} of (Z/16)*, and prod_{p | n} psi(p)^{v_p(n)}
= psi(n mod 16) for every n all of whose primes are +-1 mod 8.

*Proof.* Q(sqrt(2 + sqrt2)) is the real subfield of Q(zeta_16), cyclic of degree 4 over Q, with Galois group
(Z/16)*/{+-1}. Its subfield Q(sqrt2) is fixed by {+-1, +-7}. So for p = +-1 mod 8 the prime splits completely in
Q(sqrt(2 + sqrt2)) exactly when p = +-1 mod 16, and the symbol is independent of the prime above p because the
extension is abelian. QED

**Barrucand-Cohn (classical; not used in any proof).** For p = 1 mod 8, chi(p) = +1 if and only if
p = x^2 + 32 y^2. The statements below use chi(p) itself. The equivalence was checked for all 6,457 primes
p = 1 mod 8 below 3e5 [C] (C-brauer-313-result.md section 1; REFEREE-theoremA-claude.md `bc.gp`; again here in
`writeup/checks/recount.out`). Lemmas 1.2 and 1.3 were also checked numerically here: 556 primes p = 1 mod 8 below
2e4 and 4,783 primes p = +-1 mod 8 below 1e5, 0 mismatches (`writeup/checks/identities.out`).

---------------------------------------------------------------------------------------------------------------------

## 2. The structural reduction for exactly-8-squares

Source: newidea-20261028/C-impossibility.md section 4.3.

### 2.1 Integrality and congruences

**Lemma 2.1 (scaling) [P].** Every rational 7- or 8-square is a rational square multiple of a square-primitive
integer magic square with the same square cells and the same classes of its non-square cells.

*Proof.* Multiply by the square of a common denominator, then divide by p^2 while p^2 divides every entry; squares
stay squares (p^2 | x^2 implies p | x) and classes do not change. QED

**Lemma 2.2 (square centre) [P].** Let M be a square-primitive integer magic square with square centre e = E^2 and two
full lines through the centre whose offsets, as linear forms in (u, v), have determinant +-1 (for example ceg and beh,
offsets v and u + v; or aei and ceg, offsets u and v). Then 2 and 3 do not divide E, u = v = 0 mod 24, and every
entry of M is 1 mod 24.

*Proof.* A full line through the centre is x^2 + y^2 = 2E^2 with x^2 = e - s, y^2 = e + s, s its offset.
If p = 2 or 3 divides E: for p = 2, x^2 + y^2 = 0 mod 8 forces x, y even (squares are 0, 1, 4 mod 8); for p = 3,
x^2 + y^2 = 0 mod 3 forces 3 | x, y. In both cases p^2 divides x^2, y^2 and e, hence the offset s. Two offsets with
determinant +-1 then give p^2 | u, v, and p^2 divides every entry: a contradiction. So e = 1 mod 8 and e = 1 mod 3.
Now x^2 + y^2 = 2 mod 8 forces x^2 = y^2 = 1 mod 8, and x^2 + y^2 = 2 mod 3 forces x^2 = y^2 = 1 mod 3, so each full
offset is 0 mod 24, hence u = v = 0 mod 24, and every entry is e = 1 mod 24. QED

(This is the special case needed here of e3z/structural-lemmas/NOTES.md, "Every entry is 1 modulo 24", which also
treats the determinant +-2 pair of middle lines.)

**Corollary 2.3 [P].** For an integer 8-square whose non-square entry is a corner or an edge, after square-primitive
scaling the non-square entry is d m^2 = 1 mod 24 with gcd(m, 6) = 1, so its class d satisfies d = 1 mod 24 (for an
edge, d may be negative). In particular d is odd and d = 1 mod 8.

*Proof.* Corner a missing: the lines ceg and beh are full (offsets v, u + v). Edge b missing: aei and ceg are full
(offsets u, v). Lemma 2.2 applies. QED

For a non-square centre the corresponding statement (e = 1 mod 24 after reduction, every prime of e is 1 mod 4) is
nsc/DESIGN.md sections 3.1-3.2 [cited, not re-proved here]. Theorems C, C6 and C7 do not need it: their hypothesis
"every p | D is 1 mod 8" already gives D = 1 mod 8.

### 2.2 The twisted surfaces

For a position k and a squarefree integer d, let

    V^k_d :  t_j^2 = L_j (j != k),   d t_k^2 = L_k        in P^8,

a quadratic twist, at one coordinate, of the 9-square surface V = V^k_1 (6 quadrics in P^8, 256 nodes; Auel-Singer,
arXiv:2609.09351). A rational 8-square of shape k and class d is a rational point of V^k_d, and conversely every
rational point gives a magic square of rationals whose eight cells other than k are squares and whose k-cell is in
d Q^2.

**Proposition 2.4 (no degenerate points) [P, centre case unrefereed].** Let d be squarefree, d not in {1, 2}. Then every rational point of
V^k_d, k any position, has nine distinct non-zero entries, so it is a proper 8-square. Moreover d > 0 when k is a
corner or the centre.

*Proof.* Two entries coincide exactly on one of the eight collision lines u = 0, v = 0, u = +-v, u = +-2v, v = +-2u
(the pairwise differences of the offsets 0, +-u, +-v, +-(u + v), +-(u - v)). By D4 it is enough to treat u = 0,
u = v and u = 2v, for every position k of the missing cell.
- u = 0: a = e = i, c = d = h, b = f = g. Every cell shares its value with another cell, at least one of which is a
  square cell, so the missing cell is a square: d = 1.
- u = v: a = c, g = i, d = e = f, and b = e - 2u, h = e + 2u. A missing a, c, g, i, d, e or f equals a square cell.
  If h (or b) is missing, e - 2u, e - u, e, e + u are four squares in arithmetic progression, so u = 0 by Euler's
  theorem (four rational squares in arithmetic progression are equal), the previous case.
- u = 2v: c = f, d = g, and a, b, h, i = e + 2v, e - 3v, e + 3v, e - 2v. A missing c, f, d or g equals a square cell.
  A missing e leaves the squares e - 3v, e - v, e + v, e + 3v in arithmetic progression; a missing a or h leaves
  e - 3v, e - 2v, e - v, e; a missing b or i leaves e, e + v, e + 2v, e + 3v. In every case v = 0.

Zero entries. Opposite cells through the centre sum to 2e.
- If k is not the centre and some square cell j vanishes: if its opposite j' is a square cell, 2e and e are both
  squares, so e = 0; then the outer cells on the three lines through the centre that avoid k come in pairs (w, -w) of
  squares, so three offsets vanish and the point is 0. If j' = k, then L_k = 2e = 2E^2 and d = 2.
- If k is the centre and an outer cell vanishes, its opposite is 2e, a square in 2d Q^2, so d = 2.
- If the missing cell k is outer and vanishes, its opposite (a square cell) equals 2e, and e is a square, so e = 0
  and the point is 0 as above. If k is the centre and vanishes, every outer pair is (w, -w) with both squares, so the
  point is 0.
- If the centre is a square cell and vanishes, at least three lines through it are full with outer pairs (w, -w), so
  the point is 0.

Signs. Corner a: f + h = 2a (the triple fah), with f, h non-zero squares, so a > 0 and d > 0. Centre: e = (c + g)/2
> 0. (An edge can be negative: u = v = 3e/4 gives b < 0 and the other eight cells positive.) QED

The corner and edge cases of this proof were re-derived by the referees (REFEREE-theoremA-claude.md, "Non-degeneracy";
REFEREE-theoremE-claude.md, "Non-degeneracy"). The centre case was not re-derived in any referee report; it was
checked while writing this draft. Theorems C, C6 and C7 below do not use Proposition 2.4: Lemma 4.1 supplies their
non-degeneracy directly.

**Consequence (centre case unrefereed).** The no-go of Theorem N (section 7.1) needs a smooth rational point on the variety. For d not in
{1, 2}, V^k_d has no degenerate rational points, so the no-go does not apply to it, and a local, Brauer-Manin or
descent obstruction on V^k_d is a meaningful target. The theorems of section 3 are such obstructions. (That rational
8-squares are points of twisted 9-square surfaces is already in quadfield/NOTES.md section 3; the absence of
degenerate points is what is new in C-impossibility.md 4.3.)

### 2.3 Local solubility

**Proposition 2.5 (local conditions) [C for 5 <= p < 400; at 2, 3 and infinity: P from Proposition 2.4 and Corollary
2.3 for corner and edge, cited from nsc/DESIGN.md 3.1-3.2 for the centre].** For an integer 8-square of class d the
local conditions are:

| shape | p \| d possible iff | p not dividing d excluded iff | 2, 3, infinity |
|---|---|---|---|
| centre | p = 1 mod 4 | (d \| p) = -1 and p in {7, 11, 19, 23, 31, 79} | d = 1 mod 24, d > 0 |
| corner | p = 1 mod 8 | (d \| p) = -1 and p in {11, 19} | d = 1 mod 24, d > 0 |
| edge | p = +-1 mod 8 | (d \| p) = -1 and p in {5, 11} | d = 1 mod 24, either sign |

Source: C-impossibility.md Proposition 2, `C-work/localp.py` -> `localp.out`. Every "soluble" verdict for p < 400
(392 of them) is realised by an explicit point checked in exact p-adic arithmetic (`verify_local.out`); an
exhaustive search mod p^K agrees at p = 5 and 11. The corner insolubility verdicts at 11 and 19 and the edge
verdicts at 5 and 11 are **unrefereed** (single implementation). The C7 referee independently reproduced the
centre row with the eight-cell control (REFEREE-C7-2026-11-03.md, check 5).
Primes p >= 400 were not checked [H: a Weil bound gives smooth points for p above about 4e6; no new condition is
expected in between].

"Admissible" in the counts of section 0 means: squarefree, satisfying this table for p < 400, and d != 1. These
conditions leave infinitely many admissible d for every shape (Dirichlet), so local conditions alone decide no shape.

---------------------------------------------------------------------------------------------------------------------

## 3. Exactly-8-squares: Theorems A, E and E'

(Theorem C, the centre case, is the special case of Theorem C6 in which f and i are also squares; it is stated in
section 3.4 and proved in section 4.)

### 3.1 Theorem A (non-square corner)

Sources: newidea-20261028/C-brauer-313-result.md section 1; REFEREE-theoremA-claude.md part I.

**Theorem A.** Let d > 1 be an odd squarefree integer with V^corner_d(Q) non-empty: there is a magic square of
rationals whose eight cells other than the corner a are squares and with a in d Q*^2. Then
- (ii) every prime p | d is 1 mod 8, and
- (iii) prod_{p | d} chi(p) = +1.

**Corollary A (integer 8-squares).** Let M be a 3x3 magic square of integers (or rationals) with exactly eight
square entries, the non-square one at a corner, of class d. Then d > 1, every prime p | d is 1 mod 8, and an even
number of the primes p | d have chi(p) = -1. No distinctness, positivity or primitivity hypothesis is needed.

*Proof of the corollary from the theorem.* By D4 the corner is a. After Lemma 2.1, Corollary 2.3 gives d odd and
d = 1 mod 8; d != 1 since a is not a square; Proposition 2.4 gives d > 0. QED

**The class.** w = F(P) with

    F = (t_f - t_g)(t_b + t_f)(t_h - t_e)(t_b - t_h + 2t_e).

It uses the cells a (twisted), b, e, f, g, h, i only; c and d are never used.

*Proof of Theorem A.* Let P be a rational point. By Proposition 2.4, u, v, u +- v, 2u +- v, u +- 2v and all nine
cells are non-zero.

*Step 1 (norms).* For each square cell j, L_j - L_a = t_j^2 - d t_a^2 is a non-zero norm from Q(sqrt d), so
(d, L_j - L_a)_v = 1 at every place (H2). Taking j = e, i, g, f, h gives (d, -u) = (d, -2u) = (d, -(u + v)) =
(d, -v) = (d, v) = 1, hence

    (d, -1)_v = (d, 2)_v = (d, u)_v = (d, v)_v = (d, u + v)_v = 1   at every place v.

*Step 2 (ii).* At an odd p | d, v_p(d) = 1, so by (H3) (-1 | p) = (d, -1)_p = 1 and (2 | p) = (d, 2)_p = 1, so
p = 1 mod 8. (This is the referee's shorter proof; C-brauer-313-result.md Lemma 3 gives a second one by valuations.)
In particular d = 1 mod 8.

*Step 3 (partners).* The four factors X_k of F and partners X_k' satisfy

| X_k | X_k' | X_k X_k' |
|---|---|---|
| t_f - t_g | t_f + t_g | u |
| t_b + t_f | t_b - t_f | -2u |
| t_h - t_e | t_h + t_e | u + v |
| t_b - t_h + 2t_e | t_b - t_h - 2t_e | -(t_b + t_h)^2 (using b + h = 2e) |

All products are non-zero (u != 0, u + v != 0 i.e. b != h), so w != 0, and by Step 1, (d, X_k)_v = (d, X_k')_v at
every place: in each pair either member may be used. At an odd prime q, rescale (e, u, v, t) to make all t_j q-integral
and not all divisible by q; then e, u, v and t_a are q-integral. The sum or difference of the two members of a pair is
2t_f, 2t_b, 2t_h or 4t_e, so both members are divisible by q only if (t_f, t_g) or (t_b, t_f) vanish mod q, i.e. the
reduction is the point bgf = (1 : 0 : 1), or (t_h, t_e) vanish or t_e = 0 and t_b = t_h, i.e. the reduction is
beh = (0 : 1 : -1).

*Step 4 (places other than p | d).*
- infinity and 2: d > 0 and d = 1 mod 8, so (d, w) = 1 by (H1).
- odd q not dividing d: if (d | q) = 1, d is a square in Q_q. If (d | q) = -1: at bgf, L_a = L_e with L_e = t_e^2 a
  q-unit, and at beh, L_a = L_g a unit, so either reduction would make d a square mod q. Hence every pair has a unit
  member, and (d, unit)_q = 1 (H3). So (d, w)_q = 1.

*Step 5 (p | d).* Here v_p(L_a) is odd, so P reduces to a point of the line a = 0, where e = -u. bgf and beh do not lie
on it, so each pair has a unit member Y_k, and (d, w)_p = (Y_1 Y_2 Y_3 Y_4 | p) by (H3). On a = 0 the cells are
b = 2e - v, c = e + v, d = 2e + v, f = -v, g = e - v, h = v, i = 2e. Four cases (p = 1 mod 8, so -1, 2 and iota are
squares mod p, iota^2 = -1):

- *aei point* (0 : 0 : 1): with v = 1, t_e = t_i = 0, t_h = +-1, t_b, t_f, t_g = +-iota. Unit members: 2t_f, 2t_b,
  t_h, t_b - t_h. Since t_f t_b = +-1 the character is (t_h(t_b - t_h) | p) = (+-iota - 1 | p) = chi(p) by Lemma 1.2.
- *fah point* (1 : -1 : 0): t_f = t_h = 0, t_e, t_g = +-1, t_b = +-sqrt2. Unit members: -t_g, t_b, -t_e, t_b + 2t_e
  (the last pair has product -(t_b + t_h)^2 = -2). Product 2 t_g t_e (1 + t_b t_e), character (1 +- sqrt2 | p) =
  chi(p).
- *g-point* (1 : -1 : 1): t_g = 0, t_b, t_e, t_h = +-1, t_f = +-iota. Unit members: t_f, t_b + t_f, +-2t_h, and +-2t_e
  or +-4t_h. Character (t_f | p)(t_b + t_f | p) = (1 +- iota | p) = chi(p).
- *generic* (any other point of a = 0): X_1, X_2 vanish on a = 0 only at aei, X_3, X_4 only at the g-point
  (X_4 X_4' = -(t_b + t_h)^2 and u + v = 0 there), t_h only at fah. So all X_k are units. Scale t_h = 1 (so v = 1);
  then t_f = iota, t_g^2 = t_e^2 - 1, t_b^2 = 2t_e^2 - 1. Put m = t_e + t_g (a unit, since (t_e + t_g)(t_e - t_g) = 1),
  so t_e = (m^2 + 1)/(2m), t_g = (m^2 - 1)/(2m).

  **Lemma A (identity) [C].** Modulo t_b^2 - (2t_e^2 - 1) and iota^2 + 1,

      F = c (y + z t_b)^2,   c = (1 - iota)/16,
      y = (m^4 - 2m^3 + (iota + 3)m^2 - 2(iota + 1)m + iota)/m^2,   z = ((iota + 1)m^2 - 2 iota m + iota - 1)/m.

  Checked by the author (`C-work/resid_identity.sage`), by the referee in PARI (`REFEREE-theoremA-work/lemma4.gp`,
  remainder 0 for iota = +-I), and again for this draft from the transcription above (`writeup/checks/identities.gp`,
  residual 0). Lean: `linear_combination` certificate in `Msq8/CoreA.lean`.

  The denominators 2, 16 and m are units. Since F(P) is a unit, y + z t_b is a unit and
  (F(P) | p) = (c | p) = (1 - iota | p) = chi(p) (Lemma 1.2; 16 is a square). F has even degree, so the
  normalisation t_h = 1 changes F(P) by a square.

So prod_v (d, w)_v = prod_{p | d} chi(p), and (H4) gives (iii). QED

**Theorem A7 (seven cells) [P].** The proof never uses that c and d are squares. So: let (e, u, v) in Q^3 with u, v,
u +- v, 2u +- v, u +- 2v all non-zero, b, e, f, g, h, i squares, and a in d Q*^2 with d > 1 odd squarefree. Then
every p | d is 1 mod 8 and prod_{p | d} chi(p) = +1. Here the non-degeneracy is a hypothesis (Proposition 2.4 needs
the eight cells). Refereed CORRECT (REFEREE-theoremA-claude.md, "Scope"). Not in Lean.

*Sharpness of A7 for one class.* (e, u, v) = (235225, 148200, 77616) has b, e, f, g, h, i square and
a = 383425 = 313 * 35^2, and c, d non-square [C: `C-work/s7control.out`; rechecked in `writeup/checks/identities.out`].
So 313, a survivor of Theorem A, also has a point on the seven-cell configuration that A uses: no argument valid on
that configuration can exclude 313.

**Checks [C].** Exhaustive F_p check of the p | d step for the 101 primes p = 1 mod 8 in [17, 3000] (579,352
point-sign cases, 0 failures); every odd q <= 61 with (d | q) = -1 (9,744 cases); 3,999,296 p-adic symbols on
sampled points near every special point, 0 failures; 363 rational points of the seven-cell configuration with
E <= 2e5, all satisfying (ii) and (iii), 149 of them with two primes of character -1; 114,008 local symbols on them,
0 mismatches (all in REFEREE-theoremA-claude.md).

### 3.2 Theorem E (non-square edge)

Sources: newidea-20261028/C-edge-theoremE.md sections 1-2; REFEREE-theoremE-claude.md.

**Theorem E.** Let d != 1 be a squarefree integer with d = 1 mod 8 and V^edge_d(Q) non-empty. Then
- (i) every prime p | d is +-1 mod 8, and
- (ii) d = 1 mod 16 (for either sign of d).

**Corollary E (integer 8-squares).** A magic square of integers (or rationals) with exactly eight square entries, the
non-square one at an edge, of class d, has every p | d = +-1 mod 8 and d = 1 mod 16. No distinctness, positivity or
primitivity hypothesis is needed. This removes d = 9 mod 16, for example 889, 1081, -359, -791.

*Proof of the corollary.* By D4 the edge is b; Corollary 2.3 gives d = 1 mod 8, and d != 1. QED

**The class.** F = (t_c - t_e)(t_d + t_h - 2t_c). The second factor is the tangent at (1 : 1 : 1) to the dch conic
X^2 + Y^2 = 2Z^2 (d + h = 2c).

*Proof.* By Proposition 2.4 (d = 1 mod 8 excludes d = 2), all offsets above and all cells are non-zero. Let
X = t_c - t_e, X' = t_c + t_e, T = t_d + t_h - 2t_c, T' = t_d + t_h + 2t_c, w = XT.

*Norms.* L_j - L_b for j = g, i, e, d is u, v, u + v, 2v, so (d, u) = (d, v) = (d, u + v) = (d, 2) = 1 everywhere.
(d, -1) is not forced.

*(i).* At odd p | d, (2 | p) = (d, 2)_p = 1, so p = +-1 mod 8.

*Partners.* X X' = v, so (d, X) = (d, X'). T T' = -(t_d - t_h)^2, so (d, T) = (d, -1)(d, T'). X != 0 (else v = 0)
and T != 0 (T T' = 0 forces t_d = t_h, u = 0), so w != 0. X + X' = 2t_c, X' - X = 2t_e, T' - T = 4t_c,
T + T' = 2(t_d + t_h): with primitive scaling at odd q, both members of a pair vanish only at ceg = (0 : 1 : 0)
(t_c = t_e = 0) or cdh = (1 : 0 : -1) (t_c = 0, t_d = -t_h).

*Real place.* If d > 0 the symbol is 1. If d < 0: v = t_i^2 - d t_b^2 > 0, so X, X' have the sign of their sum 2t_c;
T T' < 0 with T' - T = 4t_c, so T has the sign of -t_c (this uses t_b, t_c != 0 and u != 0). Hence w < 0 and
(d, w)_infinity = -1.

*2.* d = 1 mod 8 is a square in Q_2.

*Odd q not dividing d.* If (d | q) = -1: at ceg L_b = L_i, at cdh L_b = L_g, both units, either would make d a square
mod q. So each pair has a unit member, all symbols including the swap cost (d, -1)_q are 1.

*p | d.* Reduction on b = 0, where e = u + v and L_c = L_e + L_i, L_d = 2L_i, L_h = 2L_e. ceg and cdh are off this
line, so each pair has a unit member, and (d, w)_p is the character of the chosen members' product, times (-1 | p)
if T' replaces T.
- *generic* (u, v units mod p): all four members are units. Write t_d = sigma t_i, t_h = tau t_e with
  sigma^2 = tau^2 = 2; (t_c : t_e : t_i) lies on t_c^2 = t_e^2 + t_i^2, and both factors of F are tangent lines to
  this conic.

  **Lemma E (identity) [C].** Modulo t_c^2 - t_e^2 - t_i^2,

      F = c M^2,   M = eps t_c - eps t_e + (1 - tau) t_i,   eps = sigma tau / 2,   c = (sigma - 2)/(eps + 1 - tau)^2.

  Here c = -(2 -+ sqrt2)/2 times a square, and eps + 1 - tau has norm +-2, a unit at odd p. Checked for all four
  sign choices by the author (`C-work/edge_identity.gp`), the referee (`edge_identities.gp`), and here
  (`writeup/checks/identities.out`). So (c | p) = (-1 | p)(2 | p)(2 + sqrt2 | p) = psi(p).
  (At the beh point u + v = 0, t_e = t_h = 0 and tau is undetermined; c depends only on sigma.)
- *bid point* (v = 0; e = u = 1): t_d = t_i = 0, t_c, t_e = +-1, t_h = +-sqrt2. Unit members 2t_c and
  T = t_h - 2t_c (T T' = -2). Product 2(t_c t_h - 2) with t_c t_h = +-sqrt2: character (2|p)(-1|p)(2 -+ sqrt2 | p) =
  psi(p).
- *bgf point* (u = 0; e = v = 1): t_c, t_d, t_h = +-sqrt2, t_e = +-1. X is a unit. If t_d = -t_h, T = -2t_c. If
  t_d = t_h, T or T' is +-4t_c, and using T' costs (-1 | p). In every case the character is
  (-1 | p)(2 -+ sqrt2 | p) = psi(p).

So prod_v (d, w)_v = [-1 if d < 0] * prod_{p | d} psi(p) = [-1 if d < 0] * psi(|d|) (Lemma 1.3), and (H4) gives:
for d > 0, psi(d) = 1, i.e. d = 1 or 7 mod 16, so d = 1 mod 16; for d < 0, psi(|d|) = -1, i.e. |d| = 9 or 15 mod 16,
and |d| = 7 mod 8, so |d| = 15 mod 16, i.e. d = 1 mod 16. QED

**Checks [C].** Referee: 591,404 exhaustive F_p cases at 210 primes = +-1 mod 8 in [7, 3000], 0 failures; inert
q <= 101, 18,660 cases; 1,351,456 p-adic symbols at 14 primes covering all classes mod 16, 0 failures; 133,664 real
points with b < 0, F < 0 in all; 171 rational points with c, d, e, g, h, i square and d != 1 (41 negative), all with
d = 1 mod 16; 24,674 local symbols, 0 mismatches (REFEREE-theoremE-claude.md).

### 3.3 Theorem E' (non-square edge, primes 1 mod 8)

**Theorem E'.** Let d > 1 be squarefree with every prime p | d = 1 mod 8, and V^edge_d(Q) non-empty. Then
prod_{p | d} chi(p) = +1. Consequently an integer 8-square with non-square edge of such a class has an even number of
p | d with chi(p) = -1.

**The class.** F2 = (t_a - t_h)(t_a + t_i - 2t_e); the second factor is the tangent at (1 : 1 : 1) of the aei conic
(a + i = 2e).

*Proof.* Partners: (t_a - t_h)(t_a + t_h) = a - h = -v, and T2 T2' = -(t_a - t_i)^2 with
T2' = t_a + t_i + 2t_e. Both swaps cost (d, -1), which is 1 at every place: (-1 | p) = 1 at p | d (p = 1 mod 8),
both units at inert q, d > 0 at infinity, d = 1 mod 8 at 2. Both members of a pair vanish mod q only at fah
(L_b = L_i = 2e there) or aei (L_b = L_g = -v), both excluded at inert q and both off b = 0.
- *generic*: t_h = tau t_e on b = 0 (h = 2e there), and

  **Lemma E' (identity) [C].** Modulo t_a^2 + t_i^2 - 2t_e^2, F2 = c2 M2^2 with M2 = t_a + (tau - 1) t_i - tau t_e,
  c2 = (1 + tau)/2. (Author `edge2_check.gp`, referee, and `writeup/checks/identities.out`: residual 0 for both
  signs of tau.)

  (c2 | p) = (2 | p)(1 + tau | p) = chi(p).
- *bid point* (v = 0): unit members 2t_a and t_a - 2t_e (t_a = +-sqrt2, t_e = +-1); product 4(1 - t_a t_e),
  character (1 -+ sqrt2 | p) = chi(p).
- *bgf point* (u = 0): unit members t_a - t_h = +-1 -+ sqrt2 and +-2t_e or +-4; character chi(p).
- infinity and 2 give 1. So prod_{p | d} chi(p) = 1. QED

At p = 7 mod 8 this class is not constant (the residue depends on the component), which is why E' needs every prime
1 mod 8 (referee: both values occur at all 12 primes 7 mod 8 below 200).

**Checks [C].** Referee: 290,484 exhaustive F_p cases, 36,904 inert cases, 725,744 p-adic symbols, 0 failures; 2,123
rational points with a, e, g, h, i square and all p | d = 1 mod 8, all satisfying the law, 482 with two primes of
character -1; 224,342 local symbols, 0 mismatches.

### 3.4 Theorem C (non-square centre)

Sources: newidea-20261028/C-centre-theoremA.md; REFEREE-theoremA-claude.md part II.

**Theorem C.** Let d > 1 be squarefree with every prime p | d = 1 mod 8, and V^centre_d(Q) non-empty. Then
prod_{p | d} chi(p) = +1. Consequently a magic square of integers (or rationals) with exactly eight square entries,
the non-square one at the centre, whose class d has every prime 1 mod 8, has an even number of p | d with
chi(p) = -1. (d > 0 is automatic: e = (c + g)/2 > 0. No distinctness is needed.)

*Proof.* A point of V^centre_d has a, b, c, d, g, h square and centre in d Q*^2; Theorem C6 (section 4) applies. QED

(The original proof in C-centre-theoremA.md is the same computation with non-degeneracy taken from Proposition 2.4;
C6 replaces that by Lemma 4.1, which needs only the six cells.)

The theorem says nothing about d with a prime 5 mod 8: for this class, the sign change t_b -> -t_b multiplies the
symbol at p | d by (d, 2)_p = (2 | p) = -1 (section 4.3), so the class is not constant there.

### 3.5 What the Lean development proves for A, C, E, E'

Files: `lean-8square/Msq8/Main.lean` and the modules it imports (README.md there). Toolchain
leanprover/lean4:v4.32.1, Mathlib 520045ab14e26149ee970e2e617ca04b09bde5d6 (reused from
`external:venn17/verify/lean/.lake/packages`; never `lake clean` or `lake update` there).

Statements, for `M : Fin 3 -> Fin 3 -> Z`. `IsEightSquare M k`: M is magic, its nine entries are pairwise distinct,
every entry at a position other than k is `IsSquare` (r * r for an integer r, so 0 is allowed), and the entry at k is
not. The class is given as `Squarefree d` and `M k = d * m^2`, any sign of d.

| theorem | Lean name | extra hypotheses | conclusion |
|---|---|---|---|
| A | `Msq8.theorem_A` | `IsCorner k` | `1 < d`, every prime p \| d has p % 8 = 1, even number of p \| d with `chi p = -1` |
| C | `Msq8.theorem_C` | k = (1,1); every p \| d has p % 8 = 1 | even number with `chi p = -1` |
| E | `Msq8.theorem_E` | `IsEdge k` | every p \| d has p % 8 = 1 or 7, and `d % 16 = 1` (Int.emod, so also for d < 0) |
| E' | `Msq8.theorem_E'` | `IsEdge k`; every p \| d has p % 8 = 1 | even number with `chi p = -1` |

`chi p` is defined as 1 if 2 has a square root s in Z/p with 1 + s a square, and -1 otherwise;
`qc_one_add_sqrt2` shows that for p = 1 mod 8 this is the Legendre symbol of 1 + s for either root.

What the Lean proofs contain: the local symbol is defined by an explicit formula (`LocalSymbol.lean`, `hs`); the norm
lemma (H2) and the reciprocity law for d = 1 mod 8 are proved from Mathlib's Jacobi reciprocity (`Reciprocity.lean`,
`RecipLaw.lean`); Hilbert reciprocity is not assumed. Lemma 1.2 is `qc_one_add_i` (Chars.lean); the psi character of
Lemma 1.3 is `psi_value` (Psi.lean), proved in F_{p^2} with a 16th root of unity; Corollary 2.3's "d = 1 mod 8" is
`mod8_corner`, `mod8_edge` (Reduction.lean); the four polynomial identities are `linear_combination` certificates.

**What the Lean proofs do not cover:**
1. The description chi(p) = 1 iff p = x^2 + 32y^2 (the statements use `chi`).
2. Rational 8-squares: the statements are for integer entries; the scaling step (Lemma 2.1) is not formalized.
3. Proposition 2.4. Lean takes pairwise distinct entries as a hypothesis and obtains the non-degeneracy
   (u, v, u + v != 0, non-zero cells) from it. The statement "every rational point of V^k_d, d not in {1, 2}, is a
   proper 8-square" needs Euler's four-squares theorem, which Mathlib does not have. So the paper corollaries, which
   need no distinctness hypothesis, are formalized only for distinct entries.
4. The surface form (rational points of V^k_d) and the seven-cell Theorem A7.
5. The mod-3 half of Lemma 2.2 (not needed for the theorems).
6. Proposition 2.5 (local tables) and all counts.

On the other hand Lean needs no positivity, and `IsSquare` admits 0, so in those two respects its statements are
stronger than the paper's.

**Lean checks run for this draft (2026-11-05).** `lake build --no-build` reported every module of the 2026-10-30 build
up to date (replayed) and `Msq8.TheoremC7`, `Msq8.TheoremT` out of date; then `nice -n 10 lake build` built
TheoremC7, TheoremT, TheoremTGrid and the root module, exit 0, "Build completed successfully (8677 jobs)". The
`#print axioms` lines in the log give `[propext, Classical.choice, Quot.sound]` for `Msq8.theorem_A`, `theorem_C`,
`theorem_E`, `theorem_E'`, `theorem_C6`, `theorem_C7`, `Types.theorem_T`, `Types.ofGrid`, `Types.ofGrid_corner`,
`Types.theorem_T_grid`. A grep of `Msq8/*.lean` and `Msq8.lean` for `sorry`, `admit`, `axiom`, `native_decide`,
`implemented_by` and `extern` finds only a comment. Logs: `writeup/checks/lake-nobuild-20261105.log`,
`writeup/checks/lake-build-20261105.log`. TheoremC7 and TheoremT compile with linter warnings (unused variables,
unreachable tactics); README's "0 warnings" refers to the 2026-10-30 modules.

---------------------------------------------------------------------------------------------------------------------

## 4. Seven-squares with non-square centre: Theorems C6 and C7

Sources: THEOREM-C-NONSQUARE-2026-11-03.md sections 2-5; REFEREE-C7-2026-11-03.md; `ns7c-20261103/`.

### 4.1 Statement

**Theorem C6.** Let D > 1 be squarefree with every prime factor = 1 mod 8. Let (e, u, v) in Q^3, not all zero, with
e = D s^2 for some s in Q, and with the six cells a, b, c, d, g, h squares of rationals. Then prod_{p | D} chi(p) = +1.
No distinctness or positivity is assumed.

**Corollary C7.** Let M be a 3x3 magic square of rationals whose centre is non-zero with class D, where D > 1, every
p | D is 1 mod 8, and an odd number of p | D have chi(p) = -1. Then for every corner x and edge y adjacent to it, the
six outer cells other than x and y are not all squares. In particular no magic square of rationals (or integers) with
centre of class D has seven square outer cells, and none has eight.

*Proof of C7 from C6.* D4 fixes the centre and acts simply transitively on the eight pairs (corner, adjacent edge);
some element maps {x, y} to {f, i}, and the image has the same centre. A magic square with seven square outer cells
has one free outer cell, which together with an adjacent cell of the other kind forms such a pair. QED

For integer 7-squares the hypothesis D = 1 mod 8 is automatic (nsc/DESIGN.md 3.2: e = 1 mod 24 after reduction), so
the only hypotheses with content are "every p | D is 1 mod 8" and the odd count.

### 4.2 Proof of Theorem C6

Cells used: a, b, c, d, g, h. Throughout X = t_b - t_d, X' = t_b + t_d, T = t_d + t_h - 2t_c, T' = t_d + t_h + 2t_c,
w = X T.

**Lemma 4.1 (non-degeneracy).** e > 0 (so D > 0 and s != 0), u != 0 and v != 0. (Also u + v != 0, not used.)
*Proof.* c + g = 2e, so e = (t_c^2 + t_g^2)/2 >= 0. If e = 0 then t_c = t_g = 0, v = 0, and b = -u, h = u are both
squares, so u = 0: excluded. If v = 0 then c = e = D s^2 is a square with s != 0, so D is a square: false. The same
with a = e if u = 0. QED

**Lemma 4.2 (norms).** v = t_c^2 - D s^2 and -v = t_g^2 - D s^2 are non-zero norms, so (D, v)_w = (D, -v)_w = 1 and
(D, -1)_w = 1 at every place w.

**Lemma 4.3 (partners).** X X' = b - d = -2v; T T' = -(t_d - t_h)^2, because d + h = 2c; X' - X = 2t_d,
X + X' = 2t_b, T' - T = 4t_c, T + T' = 2(t_d + t_h). X or X' = 0 gives b = d, so v = 0; T or T' = 0 gives
t_d = t_h, so u = 0. So all four are non-zero, w != 0, and (D, X) = (D, 2)(D, X'), (D, T) = (D, T') at every place.

**Lemma 4.4 (identity) [C].** For j^2 = -1 and M = -j t_d + t_h + (j - 1) t_c,

    T (t_d + j t_h) = ((j - 1)/2) M^2 + ((1 + j)/2)(t_d^2 + t_h^2 - 2t_c^2)

as polynomials; on the surface the last bracket is 0 (d + h = 2c). Checked in PARI three times (author
`ns7c-20261103/identities.gp`, referee `referee-c7-20261103/r_identities.gp`, and `writeup/checks/identities.out`)
and in Lean (`Msq8/CoreC.lean`).

*Proof of C6.* At a finite prime q rescale (e, u, v, t, s) by (lambda^2, lambda^2, lambda^2, lambda, lambda) so that
t_a, t_b, t_c, t_d, t_g, t_h, s are q-integral and not all divisible by q ("primitive at q"); this multiplies w by
lambda^2. Then e, u = a - e, v = c - e are q-integral.

- *Real place.* D > 0 (Lemma 4.1): symbol 1.
- *2.* D = 1 mod 8 (a product of primes 1 mod 8) is a square in Q_2: symbol 1.
- *Odd q not dividing D, (D | q) = -1.* If q divided X and X', it would divide t_b, t_d, b, d, hence v and e - u, so
  c = e + v = e mod q, t_c^2 = D s^2 mod q, so q | t_c, s; then q | e, u and all six cells: not primitive. If q
  divided T and T', it would divide c and t_d + t_h, so d = h mod q, u = 0 mod q, a = e mod q, and the same
  contradiction with t_a. (D, 2)_q = 1, so in each pair the unit member may be used, and (D, unit)_q = 1.
- *p | D* (p = 1 mod 8, so (D, 2)_p = (2 | p) = 1 and both swaps are free). v_p(e) = 1 + 2v_p(s) >= 1, so mod p the
  cells are a = u, b = -(u + v), c = v, d = v - u, g = -v, h = u + v. u, v are not both 0 mod p (else all six roots
  are 0 mod p, all six cells 0 mod p^2, and 2e = c + g gives p | s: not primitive). Fix iota with iota^2 = -1 in Z_p.
  - (G) u, v units. X X' = -2v and T T' = -(t_d - t_h)^2 with (t_d - t_h)(t_d + t_h) = -2u are units, so all four
    are. b = -h mod p gives t_b = j t_h for some j in {iota, -iota} (both work if p | t_h). Then
    X(t_d + j t_h) = -(t_d^2 + t_h^2) = -2t_c^2 and, by Lemma 4.4, T(t_d + j t_h) = ((j - 1)/2) M^2 mod p, and
    t_d + j t_h is a unit ((t_d + j t_h)(t_d - j t_h) = 2v). So w (t_d + j t_h)^2 = (1 - j) t_c^2 M^2 mod p, with
    t_c, M units, and (w | p) = (1 - j | p) = chi(p) (Lemma 1.2).
  - (U) u = 0, v a unit. c = d = h = v = r^2, b = -v: t_c, t_d, t_h = +-r, t_b = +-iota r. X is a unit with character
    (r | p)(1 -+ iota | p) = (r | p) chi(p). For the T pair: if t_d = t_h, the unit member is +-4r; if t_d = -t_h,
    T = -2t_c and T' = 2t_c; each has character (r | p). Total chi(p).
  - (V) v = 0, u a unit. c = 0, b = d = -u, h = u = r^2: t_h = +-r, t_b, t_d = +-iota r. One of X, X' is 0 and the
    other is +-2 iota r, of character (r | p) (iota = zeta_8^2 is a square). T = T' = t_d + t_h = r(+-iota +- 1), of
    character (r | p) chi(p). Total chi(p).

  (In case (V), and in (G) when u + v = 0 mod p, primitivity forces p | s; the argument only uses e = 0 mod p.)

Multiplying, 1 = prod_w (D, w)_w = prod_{p | D} chi(p). QED

### 4.3 Sharpness and the classes C7 does not reach (unrefereed)

- *Primes 5 mod 8 [P].* The automorphism tau: t_b -> -t_b of the six-cell surface W_D satisfies tau*F / F =
  -X'/X = 2v/X^2, so the class changes by (D, 2v) = (D, 2). tau is an involution of W_D defined over Q, so it maps
  W_D(Q_p) onto itself. At p | D with p = 5 mod 8, (2 | p) = -1, so the class takes both values on W_D(Q_p) once that
  set is non-empty. C6 needs every prime 1 mod 8 for this class.
- *Points [C].* W_D has rational points for D with a prime 5 mod 8, for example D = 1537 = 29 * 53 at
  (e, u, v) = (1537, -1176, -312), and for survivors with all primes 1 mod 8 and even count, for example D = 457 at
  (457, -336, 168) (chi(457) = +1). Both rechecked in `writeup/checks/identities.out`. So no statement about these
  six cells alone can exclude these D.
- *Residue scan [E].* A scan of a family of quaternion-algebra classes (43-64 linear and tangent forms, 63 places,
  20,000 exact p-adic points per place) on the seven-cell surfaces finds no class usable on X_D once p = 5 mod 8 is
  imposed; with those primes ignored it finds exactly C6's class. A per-D extension with forms in t_e for D = 505,
  793, 1345, 1537 finds no obstruction from the extended family. These sampled evaluations leave open the
  Brauer-Manin question (THEOREM-C-NONSQUARE sections 6 and 9).
- *Free-edge law [E, not proved].* The scan suggests the congruence d_f = +-1 mod 16 for the class of the free edge of a
  non-square-centre 7-square (the analogue of Theorem E). It excludes no D.

### 4.4 The degenerate locus of the seven-cell twists

**Proposition 4.5 [P, with two [C] rank inputs].** Let D be squarefree, D not in {1, 2}, and j an outer cell. Let
X_{D,j}: t_x^2 = L_x (x != e, j), D t_e^2 = e. Then no rational point of X_{D,j} other than 0 has a zero entry or
lies on a collision line.

*Proof sketch.* Zero entries: if e = 0, three fully constrained opposite pairs (w, -w) force three offsets to vanish.
If e != 0 and a cell vanishes whose opposite is constrained, that opposite is 2e = 2D s^2, a square: D = 2. The two
remaining cases up to D4 (j = f with d = 0; j = i with a = 0) force -2v, -v (resp. -v, v) to be squares, so v = 0 and
c = e, impossible. Collision lines: on each of the 8 lines every cell is e + k r for an integer k; of the 72 cases
(8 lines x 8 free cells, plus 8 for the six-cell surface W), 36 have a required cell equal to e (forcing e = 0 and
then r = 0 from the signs of the remaining cells), 25 contain a 4-term arithmetic progression of required squares
(Euler), and the remaining edge cases contain the progression set {-2, -1, 1, 2}, whose curve e + kr = square
(k in that set) maps to y^2 = 6x^4 - 17x^2 + 12, with Jacobian of conductor 48 (labelled 48a5 in the source; the
referee confirmed conductor 48, minimal model [0, 1, 0, -384, 2772], torsion Z/4, rank 0, but not the label), whose
only rational points are (+-1, +-1), giving r = 0. One W-only case uses the rank-0 curve of conductor 15. One W case
(K = {-2, -1, 1, 3} on u + 2v = 0) is not settled; it does not affect C6 or C7, whose proof covers every rational
point of W. QED

Ranks: PARI `ellrank` [0, 0] and analytic rank 0; Sage/eclib from the invariants I, J of the quartic
(`ns7c-20261103/degen_xcheck.out`). Refereed CORRECT (REFEREE-C7-2026-11-03.md, Prop. 4.0 and 4.1).

Consequence: Theorem N's no-go (section 7.1) does not apply to X_{D,j} for D not in {1, 2}.

### 4.5 Effect

[C] By class: 2,354 of the 7,687 admissible centre classes D < 1e6 (30.6%) and 20,911 of 71,622 below 1e7 (29.2%) are
excluded at every size (`ns7c-20261103/admissible7.out`; reproduced by REFEREE-C7 check 6; the 1e6 row also by
`writeup/checks/recount.out`). Admissible here: D squarefree, D = 1 mod 24, every p | D = 1 mod 4, (D | 7) = 1, and
(D | 11) = 1 (free corner) or (D | 19) = 1 (free edge), from the local table of THEOREM-C-NONSQUARE section 3 (p < 400,
reproduced by the referee's own solver). Admissibility at p >= 400 remains [H]. The smallest excluded classes are 697 = 17 * 41, 1033, 1297, 1873, 2017.

### 4.6 Verification and Lean

Refereed CORRECT: Lemmas 1-5, C6 (every place, cases G, U, V), C7 (the D4 step), Props. 4.0/4.1, the local table and
the counts (REFEREE-C7-2026-11-03.md). The referee's independent checks: 2,880,240 exhaustive F_p cases for p = 1 mod 8
below 600 from its own enumeration; 22,610,144 p-adic Hilbert symbols, 0 mismatches; an independent search of every
integer point of W with t_c <= 2e6 (1,370 primitive points; 236 with every p | D = 1 mod 8, all satisfying the law;
202,372 local symbols, 0 mismatches), agreeing in both directions with the author's search to e <= 1e10. One typo in
case (U) was fixed (T' = +2t_c).

Lean: `Msq8.theorem_C6` (`Msq8/TheoremC7.lean`) is stated for an integer magic grid with the six positions a, b, c,
d, g, h square and the centre not a square, `Squarefree d`, `M 1 1 = d * m^2`, every p | d = 1 mod 8; conclusion
prod chi = 1. It proves its own non-degeneracy, descent and odd-prime lemma; no distinctness. `Msq8.theorem_C7`: for
an integer magic grid with non-square centre and every cell other than the centre and one position k square (k
arbitrary, including the centre itself), the same conclusion; the eight symmetries are handled by explicit case
analysis. Standard three axioms only (`writeup/checks/lake-build-20261105.log`).

**Not covered by Lean:** rational entries (scaling); the x^2 + 32y^2 description; C6 for a flag other than {f, i} in
its six-cell form (Lean reaches the other flags only through `theorem_C7`, which assumes seven outer squares);
Proposition 4.5; the local tables and counts.

---------------------------------------------------------------------------------------------------------------------

## 5. Nine-squares: Theorems T, T3 and the centre-root lemma

Sources: nine-20261101/types/THEOREM.md and REFEREE.md; nine-20261101/agent2/PROOFS.md Lemma 1.3 and REFEREE.md.

The prime restrictions in Step 1 of Theorem T and the local facts used in T3 Step 3 are related to L. Rabern,
"Properties of magic squares of squares" (2003), as summarised in D. Weisenberg, "Some thoughts on the 3x3 magic
square of squares problem", RHUMJ 24(1) (2023), art. 7 (Rabern's paper itself was not inspected). The types referee
found no statement of T item 3, Corollary T', T3 or the mod-48 corollary in those sources; that does not rule out
folklore.

### 5.1 Theorem T

**Theorem T.** Let M be a 3x3 magic square of positive integers with no common prime factor. Suppose the middle row
d, e, f and the middle column b, e, h are squares, x_j = positive root of cell j, and at least one corner of M is a
square. Then:
1. x_b, x_d, x_e, x_f, x_h are odd; every prime p | x_b x_d x_f x_h is +-1 mod 8; if moreover p | x_e, then
   p = 1 mod 8;
2. x_b x_d x_f x_h = +-1 mod 16; more precisely x_b x_h = +-1 mod 16 iff x_d x_f = +-1 mod 16 iff x_e = +-1 mod 8.
   Item 2 holds without the corner hypothesis;
3. D := sqf(x_b x_d x_f x_h) = +-1 mod 16; equivalently prod_{p | D} (2 + sqrt2 | p) = +1.

*Proof.* Step 0 (parity). If x_e were even, d + f = 2e = 0 mod 8 would force x_d, x_f even, and likewise x_b, x_h;
then b, d, f, h, e = 0 mod 4, so u + v = e - b and u - v = e - d are 0 mod 4, u and v are even, and every entry is
even: a contradiction. So x_e is odd, and x_d^2 + x_f^2 = 2 mod 8 forces x_d, x_f odd; the same for x_b, x_h.

Step 1 (edge primes). The hypotheses are D4-invariant, so take an odd prime p | x_f. If p does not divide x_e:
x_d^2 = 2x_e^2 - x_f^2 = 2x_e^2 mod p with p not dividing x_d, so 2 is a square mod p and p = +-1 mod 8. If p | x_e:
then p | x_d, d = e = f = 0 mod p, u = v mod p, and mod p the entries are a = c = u, g = i = -u, b = -2u, h = 2u. u is
a unit (else every entry is 0 mod p), b = -h are non-zero squares, so -1 is a square; the square corner is +-u, so u
is a square and h = 2u makes 2 a square: p = 1 mod 8. This is the only use of the corner.

Step 2 (item 2). For odd x let l(x) in Z/4 with x = +-3^{l(x)} mod 16. Then x^2 = 9^{l(x)} = 1 + 8l(x) mod 32. A full
middle line x^2 + y^2 = 2x_e^2 gives l(x) + l(y) = 2l(x_e) mod 4. Adding the two middle lines gives
l(x_b) + l(x_d) + l(x_f) + l(x_h) = 0 mod 4, so the product is +-1 mod 16 (3 has order 4 mod 16, and +-3^l = +-1
mod 16 exactly when l = 0 mod 4). Likewise x_b x_h = +-1 mod 16 iff l(x_b) + l(x_h) = 2l(x_e) is 0 mod 4 iff l(x_e)
is even iff x_e = +-1 or +-9 mod 16, i.e. x_e = +-1 mod 8; the same for x_d x_f. (Remark 1 of the types referee; it
needs neither the corner nor Step 1.)

Step 3 (item 3). Write x_b x_d x_f x_h = D s^2. Every prime of s divides an edge root, so by Step 1 s = +-1 mod 8 and
s^2 = 1 mod 16; hence D = +-1 mod 16. Every p | D is +-1 mod 8, and by Lemma 1.3 the character p -> (2 + sqrt2 | p) is
the restriction to primes of the character of {+-1, +-7} in (Z/16)* with kernel {+-1}; the product over p | D is its
value at D. QED

The corner hypothesis is needed for item 3: among 11,381,049 primitive configurations with both middle lines square
and centre root at most 1e6, 5,388,392 without a square corner have D = +-7 mod 16 (each has an edge prime
+-3 mod 8), while all 639,925 with a square corner satisfy items 1 and 3 [C, types/referee/refplus_1e6.out].

**Corollary T' (types).** For a 9-square with positive roots, define for each rectangle R in R22 = {a, f, i, b},
R23 = {a, h, i, d}, R32 = {a, f, e, g}, R33 = {a, h, e, c} the component tau_R = sqf(prod_{j in R} x_j) (the type,
agent2/PROOFS.md Proposition 3.2). Then sqf(tau_22 tau_23) = sqf(x_b x_d x_f x_h) = +-1 mod 16. For example the type
(p, 1, 1, 1) is impossible for every prime p = 7 or 9 mod 16.
*Proof.* N_22 N_23 = x_a^2 x_i^2 x_b x_d x_f x_h; a 9-square divided by the largest square dividing all entries
satisfies the hypotheses of T. QED

**Theorem T excludes types that are locally soluble at every place we checked [C below 20000, H above].** The type
(14551, 1, 1, 1) (14551 = 7 mod 16) has local points on the twisted cover at infinity, 2, 14551 (an explicit point)
and every prime q < 20000 (types/THEOREM.md; referee `witness_ref.py`). Primes q > 20000 are not covered; the
referee estimates that a crude character-sum bound would only reach q of order 1e9-1e10. So "T is a reciprocity
obstruction, not a local one" is established only below 20000.

### 5.2 Theorem T3

Notation: for a 9-square (primitive, positive roots) and a prime p, let x(p) in F_2^4 be the vector
(v_p(N_22), v_p(N_23), v_p(N_32), v_p(N_33)) mod 2, N_R = prod_{j in R} x_j. A single cell contributes its incidence
vector: b = 1000, d = 0100, f = 1010, h = 0101, e = 0011, a = 1111, c = 0001, g = 0010, i = 1100; x(p) is
sum_j v_p(x_j) (vector of j). Let

    G = {0110, 0111, 1001, 1011, 1101, 1110},   G' = {1000, 0100, 1010, 0101, 1101, 1110}.

**Theorem T3.** For every primitive 9-square with positive roots,

    prod_{p >= 5, (3 | p) = -1} (-1)^{[x(p) in G]} = (3 | D),     D = sqf(x_b x_d x_f x_h),

with (3 | D) the Jacobi symbol. Equivalently (using the local-type facts below), the number of primes p = 7 or 17
mod 24 with x(p) in G' is even.

*Proof.* All roots are odd (T Step 0) and prime to 3 (on a full line x^2 + y^2 = 2z^2, 3 divides all three roots or
none, and the lines through the centre and the four triple-point lines connect every cell to e). Put
M = gcd(x_d, x_f) gcd(x_b, x_h).

Step 1 (one line). Let x, y, z > 0 be prime to 6 with x^2 + y^2 = 2z^2 and g = gcd(x, y). Then
(3 | g xy/g^2) = (3 | z). Indeed alpha = x/g, beta = y/g, gamma = z/g are coprime and odd with
alpha^2 + beta^2 = 2gamma^2; P = (alpha + beta)/2, Q = (alpha - beta)/2 satisfy P^2 + Q^2 = gamma^2 with
gcd(P, Q) = 1, so {|P|, |Q|} = {r^2 - s^2, 2rs}, gamma = r^2 + s^2 (r, s coprime, opposite parity), and
alpha beta = |n| with n = r^4 - 6r^2 s^2 + s^4 = gamma^2 - 8r^2 s^2 = 1 mod 8 (n = +-alpha beta according to which leg
is r^2 - s^2). Jacobi reciprocity gives (3 | |n|) = (n | 3) for either sign of n (if n < 0, |n| = 3 mod 4 and
(-1 | 3) = -1 cancels). n = r^4 + s^4 = gamma mod 3 (both are 1 if 3 | rs and 2 otherwise), and gamma = 1 mod 4, so
(3 | gamma) = (gamma | 3) = (n | 3) = (3 | alpha beta). Multiply by (3 | g).

Step 2. Applying Step 1 to the middle row and column, (3 | M)(3 | x_b x_d x_f x_h) = (3 | x_e)^2 = 1, so
(3 | M) = (3 | D).

Step 3 (local lemma). Let p >= 5 with (3 | p) = -1. Then v_p(M) = [x(p) in G] mod 2. The point (e : u : v) mod p lies
exactly on the lines L_j = 0 with p | x_j; for p >= 5 the nine lines stay distinct and their only multiple points are
the 8 triple points and 12 double points (all 3x3 minors of the coefficient vectors lie in {0, +-1, ..., +-4}).
- Double points are impossible: at each of the 12 one cell equals 3e (ab: c; ac: b; ad: g; ag: d; bc: a; cf: i;
  ci: f; dg: a; fi: c; gh: i; gi: h; hi: g), with e a unit, so 3 would be a square. (Each also has cells -e and 2e,
  so a double point needs p = 1 mod 24.)
- No cell, one cell, or one of the triples aei, afh, bdi, bfg, cdh, ceg: v_p(M) = 0, and every such set of cells has
  vector outside G (the odd subsets give only 1111, 1010, 0101, 1000, 0100, 1100, 0001, 0011, 0010, 0000).
- def: b = -2u, h = 2u mod p with u a unit, so p does not divide x_b, x_h. With k the least of v_p(x_d), v_p(x_e),
  v_p(x_f), at most one of the three exceeds k (divide x_d^2 + x_f^2 = 2x_e^2 by p^{2k}), so v_p(M) = k. For k even
  x(p) is in {0000, 0100, 0011, 1010}, outside G; for k odd in {1101, 1001, 1110, 0111}, inside G.
- beh: the same with {0000, 1000, 0011, 0101} for k even and {1110, 0110, 1101, 1011} for k odd.

Step 4. (3 | M) = prod_p (3 | p)^{v_p(M)} = prod_{(3|p) = -1} (-1)^{[x(p) in G]}, and Step 2 gives the theorem. QED

*The G' form.* (3 | D) = prod_{(3|p) = -1} (-1)^{v_p(D)} with v_p(D) = x22(p) + x23(p) mod 2, and
1_{G'} = 1_G + x22 + x23 mod 2 on all 16 vectors, so T3 says that prod over (3 | p) = -1, p >= 5, of
(-1)^{[x(p) in G']} is 1. Restricting to p = 7, 17 mod 24 uses that p = 5 mod 24 has x(p) in {0, 0011} and
p = 19 mod 24 has x(p) = 0 (local-type table of types/NOTES.md, refereed CORRECT, "mostly a repackaging of Rabern
2003 and Weisenberg 2023"); the G form above does not need it.

**Corollary T48.** A 9-square of type (q, 1, 1, 1) with q prime needs q = +-1 mod 48.
*Proof.* x(q) = 1000 and x(p) = 0 for p != q; 1000 is not in G, so T3 gives (3 | q) = 1, i.e. q = +-1 mod 12; T gives
q = +-1 mod 16; the combinations with q = 1 mod 12, q = 15 mod 16 and q = 11 mod 12, q = 1 mod 16 are incompatible
mod 4. QED

T3 alone excludes for example (247519, 1, 1, 1) (31 mod 48), which T allows; T alone excludes (1355831, 1, 1, 1)
(23 mod 48). Both types have local points at infinity, 2, q and every prime below 20000 [C, types/THEOREM.md;
referee witness_ref.py]; above 20000 [H].

### 5.3 The centre root of a 9-square

**Lemma L13.** Scale a 9-square to centre 1. For each central line k (parameters z_1 = u, z_2 = v, z_3 = u - v,
z_4 = u + v), z_k is non-zero and 1 +- z_k are squares, so z_k = +-4mn(n^2 - m^2)/c_k^2 with c_k = m^2 + n^2 for a
unique m/n with 0 < m < n, gcd(m, n) = 1, m + n odd (fibrex/PLAN.md section 2). Let E be the least positive integer
with E * sqrt(cell) integral for all nine cells (so E^2 times the square is a primitive integer 9-square with centre
E^2). Then
1. E = lcm(c_1, ..., c_4) = lcm(c_k, c_l) for every pair k != l;
2. the cofactors E/c_k are pairwise coprime;
3. c_k c_l >= E for k != l, and c_1 c_2 c_3 c_4 >= E^3.

*Proof.* sqrt(1 +- z) = (n^2 +- 2mn - m^2)/c up to sign, and both numerators are coprime to c: if a prime p divides c
and n^2 + 2mn - m^2, then p (odd, as c is odd) divides their sum 2n(n + m), so p | n or p | n + m, and either forces
p | m, n (if m = -n mod p then c = 2n^2 mod p); for n^2 - 2mn - m^2 use the sum 2n(n - m). So the
reduced denominator of the two outer roots of line k is c_k, and E = lcm(c_1, ..., c_4). Every parameter is a linear
combination of any two others with coefficients in {0, +-1/2, +-1, +-2}: z_3 = z_1 - z_2, z_4 = z_1 + z_2,
z_1 = (z_3 + z_4)/2, z_2 = (z_4 - z_3)/2, and for mixed pairs z_2 = z_1 - z_3, z_4 = 2z_1 - z_3, etc. Each z is 4A/c^2
with c odd, so halving introduces no 2 in the denominator, and den(z_m) | lcm(c_k^2, c_l^2). Since
den(z_m) = c_m^2 exactly (A = mn(n^2 - m^2) is prime to c_m), c_m | lcm(c_k, c_l). This is 1; 2 and 3 follow
(v_p(E) is attained by at least three of the four c_k). QED

Refereed: CORRECT WITH GAPS (agent2/REFEREE.md: one missing case in the list of linear relations, the mixed pairs;
conclusion unaffected); the missing coefficients were added 2026-11-04. Not in Lean.

**Computed consequence (conditional on a search).** The square-centre search S12/S13 (LEDGER section 1) found no
7-square other than Bremner's with centre below 1e28, so a 9-square has E >= 1e14, and L13 gives n_k n_l > 5e6 for
every pair of central lines and prod n_k > 2.5e20 (agent2/PROOFS.md Corollary 1.4). This depends on S12/S13 being
complete (it is a single search engine cross-checked on counts against a second; see LEDGER S12, S13).

### 5.4 A necessary condition on the diagonal fibration (statement only)

Used in section 7.3. For a 9-square with diagonal parameter r (canonical, as in L13), the diagonal fibre C_r (genus
49) maps to four elliptic curves, the "excluders" 1235, 1246, 3456 and E- (fibrex/PLAN.md section 5). Their torsion
points pull back into the degenerate locus for every r, so a non-degenerate 9-square forces rank >= 1 on all four, at
both diagonal parameters (LEDGER N-E1; modular/NOTES.md 4.1, 4.1b; the E- 3-torsion step is replicated in Sage and
PARI, Magma-free, in newidea-20261028/B-magma-free-E-minus.md). The proof is not reproduced here; status "ours", the
E- 3-torsion step replicated. Route (i) of the fibre method closes a fibre by certifying rank 0 on one excluder.

### 5.5 What T and T3 do not do

They exclude types, not squares: any type with sqf(tau_22 tau_23) = +-1 mod 16, including the trivial type, is
untouched, and so is every type all of whose primes are 1 mod 48. They say nothing about the corner character chi(p)
of Theorems A and C.

### 5.6 Verification and Lean

Refereed CORRECT (types/REFEREE.md, 2026-11-01): T items 1-3, T', T3, T48, with five requested edits applied
2026-11-04 (missing q in the witness list, the 2-adic sign-flip argument, item 2 without the corner, the attribution
to Rabern and Weisenberg, and keeping "[C] below 20000, [H] above"). Referee checks: the 11,381,049 primitive plus
configurations above; 13,706,600 local instances with (3 | p) = -1, 0 failures of Step 3; exhaustive F_p for
5 <= p <= 400 (double points only at p = 1 mod 24); 93,749 single lines for Step 1.

Lean (`Msq8/TheoremT.lean`, `Msq8/TheoremTGrid.lean`):
- `Msq8.Types.theorem_T`: for a `Plus` record (integers E, b, d, f, h, u, v with b^2 = E^2 - u - v, d^2 = E^2 - u + v,
  f^2 = E^2 + u - v, h^2 = E^2 + u + v, and no prime dividing E^2, u, v), a square corner, and positive b, d, E, f, h:
  all five roots odd; every prime dividing the edge product is 1 or 7 mod 8; the edge product is 1 or 15 mod 16; and
  for every factorisation of the edge product as D s^2, D is 1 or 15 mod 16.
- `Msq8.Types.pair_product`: the per-line iff (xy = +-1 mod 16 iff z = +-1 mod 8 when x^2 + y^2 = 2z^2, all odd).
  The two-line iff of item 2 is used inside `plus_product` but is not exported as a separate statement.
  `Msq8.Types.plus_product`: item 2 without a corner.
- `Msq8.Types.ofGrid`, `ofGrid_corner`, `theorem_T_grid`: the same item-3 conclusion from the original grid
  hypotheses (`IsMagic`, the five middle roots, no common prime of the nine entries, one square corner).

**Not covered by Lean:** the sharper "p | x_e and p | an edge root implies p = 1 mod 8" (Lean gives +-1 mod 8); the
(2 + sqrt2 | p) reading of item 3; Corollary T' (types); Theorem T3; Corollary T48; Lemma L13.

The Lean receipts of 2026-11-04 (`lean-8square/theoremT-build.log` 07:49, `theoremTGrid-build.log` 07:57,
`theorem-package-build.log` 07:57) predate the last edit of `Msq8/TheoremT.lean` (08:05:17 the same day) and were
produced by direct `lake env lean` calls, which leave no lake trace. The 2026-11-05 `lake build` (section 3.5) is the
first build of the current sources; it succeeds with the standard three axioms.

---------------------------------------------------------------------------------------------------------------------

## 6. The ingredients common to sections 3-5, in one place

| proof | twisted cell | class | cells used | where p must lie | the character at p \| d |
|---|---|---|---|---|---|
| A | corner a | (d, (t_f - t_g)(t_b + t_f)(t_h - t_e)(t_b - t_h + 2t_e)) | a, b, e, f, g, h, i | 1 mod 8 (forced) | chi(p) |
| C, C6 | centre e | (D, (t_b - t_d)(t_d + t_h - 2t_c)) | e, a, b, c, d, g, h | 1 mod 8 (hypothesis) | chi(p) |
| E | edge b | (d, (t_c - t_e)(t_d + t_h - 2t_c)) | b, c, d, e, g, h, i | +-1 mod 8 (forced) | psi(p), and -1 at infinity when d < 0 |
| E' | edge b | (d, (t_a - t_h)(t_a + t_i - 2t_e)) | b, a, e, g, h, i | 1 mod 8 (hypothesis) | chi(p) |

None of these proofs needs a Brauer group computation. The classes were found as quaternion algebras by a
d-independent residue scan along the special fibre (C-brauer-313-result.md section 2.1); whether each is unramified on
a smooth compactification is not used and was not proved.

---------------------------------------------------------------------------------------------------------------------

## 7. Limits of the method

### 7.1 Theorem N: finite sets of Brauer classes cannot obstruct when there is a smooth rational point

Source: nine-20261101/agent2/PROOFS.md section 2 (Theorem N, N1-N3); agent2/REFEREE.md. This is a standard
consequence of Harari's formal lemma, applied here; it is not a new theorem.

**Theorem N [P-cited].** Let X be a smooth projective geometrically integral variety over Q with a rational point P0,
D a proper closed subset, U = X \ D. For every finite subgroup B of Br(U), every finite set T of places and every
choice of neighbourhoods N_v of P0 in X(Q_v) (v in T), there is an adelic point (x_v) in U(A_Q)^B with x_v in N_v for
v in T. In particular B gives no Brauer-Manin obstruction on U.

*Proof sketch.* B_0 = B intersected with Br(X) is finite. Choose a finite set S of places containing T, infinity and 2,
outside which X has a smooth proper model on which every class of B_0 extends and U has integral points (Lang-Weil and
Hensel). For v not in S every class of B_0 evaluates to 0 on X(Q_v). For v in S evaluation is locally constant
(Poonen, Rational points on varieties, Prop. 8.2.9), so there is a neighbourhood of P0 on which every class of B_0
takes its value at P0; since X is smooth at P0 and D(Q_v) is nowhere dense, pick x_v there outside D. The sum of
invariants equals that of the global point P0, which is 0. Harari's formal lemma (Harari, Duke Math. J. 75 (1994),
Cor. 2.6.1; in the form of Colliot-Thelene, "Points rationnels sur les fibrations" (2003), Theoreme 1.4) then moves
(x_v) outside S to be orthogonal to all of B, keeping x_v for v in S. QED

**Corollary N1.** Take X = V~ (Auel-Singer's resolution of the 9-square surface), D = the degenerate locus with the
exceptional curves, P0 = the trivial square. No finite set of Brauer classes on U = V~ \ D excludes 9-squares. Since
Pic of V~ over Q-bar is free of finite rank (Auel-Singer, Thm 3), Br_1(V~)/Br_0 is finite, so the whole algebraic
Brauer group gives no obstruction off D. If Br(V~)/Br_0 is finite (this needs the Tate conjecture for divisors and
further input), the same holds for the whole Brauer group.

**Corollary N2.** For a diagonal fibre C_r (genus 49) and its degenerate points N_r, with P0 the point v = 0, no finite
subgroup of Br(C_r \ N_r) closes the fibre.

**Proposition N3.** If B is finite, n the exponent of B intersected with Br(V~), and T a finite set of primes not
dividing 6n with prescribed non-empty open sets Phi_p in U(Q_p), there is an orthogonal adelic point with x_p in Phi_p
(uses that V~ has good reduction at p >= 5 with simply connected geometric fibres, via SGA 1 X Cor. 2.3/2.4 and
Auel-Singer Thm 2).

What N does not cover: infinite subgroups of Br(U), covers of U (which must be ramified along D, V~ being simply
connected), and the twisted surfaces V^k_d and X_{D,j} for d, D not in {1, 2}, which have no degenerate rational
points (Proposition 2.4, Proposition 4.5). That is why sections 3-4 can work.

Refereed CORRECT (agent2/REFEREE.md, "matches the published formal lemma exactly; known in substance"); six edits
applied 2026-11-04. The referee found one sentence of commentary after N3 incorrect (ramified classes can have
non-constant evaluation at infinitely many primes; witness (3, x_a/x_e)); the commentary was corrected.

### 7.2 Theorems Z and G: what a class uniform in d can do on the corner twists

Sources: newidea-20261028/C-zeta8.md section 2, C-gaussian.md section 2; REFEREE-Z-G-CODEX-2026-11-04.md.

Setting. X is the eight-cell quotient (t_j^2 = L_j for j != a; it does not depend on d), pi_d: V^corner_d -> X the
double cover d t_a^2 = L_a, R = {L_a = 0} on X. R has four geometric components, each defined over L = Q(zeta_8) =
Q(i, sqrt2), meeting at the 32 aei points (t_e = t_i = 0, over Q(i)) and the 32 fah points (t_f = t_h = 0, over
Q(sqrt2)). X^ is X with these 64 points blown up and its 96 own nodes resolved, R^ the strict transform, E_P the
exceptional line over P.

**Theorem Z [P-cited].** Let beta in Br(X^ \ R^) have residue along R^ equal to a constant quadratic character r in
L*/L*^2. Then N_{L/Q(i)}(r) is a square in Q(i).

**Theorem G [P-cited].** Under the same hypothesis, also N_{L/Q(sqrt2)}(r) is a square in Q(sqrt2). Hence
r lies in Q* <1 + sqrt2> L*^2, and at p = 1 mod 8 the value (r | p) is (q | p) chi(p)^eps for a rational q and
eps in {0, 1}.

*Proof.* At an aei point P (over (e : u : v) = (0 : 0 : 1): c = d = h = 1, b = f = g = -1), the six roots other than
t_e, t_i are etale, so (t_e, t_i) are local parameters on X, and on X, a = 2e - i = 2t_e^2 - t_i^2. So
E_P = P^1 over Q(i) with coordinate x = t_i/t_e, and R^ meets it transversally at x^2 = 2, one closed point y of
degree 2 with residue field L. beta is unramified along E_P; its restriction to the generic point of E_P has residue
only at y, where (by purity on the regular local ring: beta = (local equation of R, unit lifting r) + unramified)
the residue is r or a Galois conjugate. Faddeev reciprocity on P^1 over Q(i) (the corestrictions of all residues sum
to 0; Colliot-Thelene-Skorobogatov, The Brauer-Grothendieck group, Thm 1.5.2) gives that the norm of r to Q(i) is a
square. At a fah point (over (1 : -1 : 0): c = e = g = 1, b = d = i = 2, f = h = 0), the parameters are t_f, t_h,
a = (t_f^2 + t_h^2)/2, E_P = P^1 over Q(sqrt2) meets R^ at y^2 = -1, again one point of degree 2 with field L, and the
same argument gives the norm to Q(sqrt2).

Norm computation (Lemma G2). If N_{L/Q(i)}(r) = alpha^2, Hilbert 90 gives r = x mod L*^2 with x in Q(i)*. Then
N_{L/Q(sqrt2)}(x) = x xbar = N_{Q(i)/Q}(x) must be a square in Q(sqrt2), so it is in Q*^2 or 2Q*^2. In the first case
Hilbert 90 for Q(i)/Q gives x in Q* Q(i)*^2; in the second x/((1 + i)n) has norm a square, so x is in
(1 + i) Q* Q(i)*^2. Finally (1 + i)/(1 + sqrt2) is a square in L. Conversely both norms of 1 + sqrt2 are squares
(-1 = i^2 and (1 + sqrt2)^2). QED

**Consequences, with their exact status.**
- (Z) No such class has residue zeta_8 or sqrt2: N_{L/Q(i)}(zeta_8) = -i and N_{L/Q(i)}(sqrt2) = -2 are not squares in
  Q(i). (In L*/L*^2, 2 + sqrt2 = zeta_8 and 1 + sqrt2 = 1 + i.)
- (G) No such class has a Gaussian residue x in Q(i) with N(x) not in Q*^2 u 2Q*^2 (this rules out 3 + 2i and 5 + 2i,
  which would remove 313, and 5 + 2i, 6 + i for 2137).
- (G1, families) A fixed beta in Br(Q(X)) with pi_d^* beta unramified on V^corner_d for infinitely many d lies in
  Br(X^ \ R^) (Lemma Z1); its evaluation at a generic point over p | d is (r(x) | p) (Lemma Z2); constant evaluation at
  infinitely many p forces r geometrically constant (Weil bound). The Codex referee certifies Z1, Z2 and this step
  "with qualifications": a fixed beta, infinitely many distinct primes outside a fixed bad set, no numerical Weil bound
  (the "about 10^4" in C-zeta8.md is not established). So such a class carries at p | d only (q | p) chi(p)^eps:
  nothing beyond Theorem A's character.
- (G3) CONDITIONAL on an unproved hypothesis (*) [H]: every 2-torsion Brauer class of X^ evaluates constantly at every
  prime v >= 5. Under (*), uniform classes give nothing beyond Theorem A on any admissible corner d.
- (Z4) The claimed extension to all of Br_1(V_d) is NOT certified: its part (i) needs a disjointness hypothesis
  (Q(sqrt d) not inside the splitting field of the Picard action), and parts (iii)-(iv) are sketches.

What Z and G do not cover: classes that depend on d other than through pi_d^* beta for one fixed beta; joint
obstructions by several non-constant classes; transcendental classes of V_d that are not iota-invariant. They remove
no d. Not in Lean.

The analogous Faddeev condition says nothing for the centre and edge shapes: there the two branch points on each
exceptional line are rational over the node field (C-zeta8.md section 2, table).

### 7.3 Evidence: a parity obstruction to uniform families of diagonal fibres

Source: newidea-20261028/C-impossibility.md section 0 item 2 and section 4.1 (`C-work/famscan.out`, `wscan.out`).
Not refereed. This is evidence and a heuristic about a method, not a theorem about 9-squares.

- [P-cited, one fibre] Write s₂(E) for the corank of the 2-primary Selmer group Sel_{2^∞}(E/Q).
  For a curve with a rational 2-isogeny, Dokchitser and Dokchitser prove that (−1)^s₂(E) equals its root
  number. Each excluder class in section 5.4 has a representative with full rational 2-torsion and hence a rational
  2-isogeny. Selmer corank is invariant under isogeny. If all four root numbers on a fibre are −1, all four
  Selmer coranks are odd. A rank upper bound obtained by 2-power descent on any of these curves is then at least
  one, so this form of route (i) cannot certify rank zero on that fibre. The parity statement concerns Selmer
  corank and uses no finiteness assumption on the Tate–Shafarevich group.
  [T. and V. Dokchitser, *Root numbers and parity of ranks of elliptic curves*, J. reine angew. Math. 658 (2011), 39–64, Theorem 1.8 (Corollary 5.8)](https://arxiv.org/pdf/0906.1815#page=4)
- [C, unrefereed] Over the 2,040 fibres of height <= 100 the sign vector (W_1235, W_1246, W_3456, W_E-) takes all 16 values, each
  on 107-152 fibres (5.2-7.5%); all four are -1 on 132 fibres (6.5%). Every clean parametric family tested (m = 1,
  m = 2, n = m + 1, n = m + 3, n = 2m + 1, n = 2^k) contains such fibres within its first members.
- [H] Each W is (-1) to a count of prime factors of values of the binary forms m, n, n +- m, m^2 + n^2 and two others
  (fibrex/uniform section 3). Forcing such a parity along an infinite family is the parity problem of sieve theory, and
  under Chowla-type hypotheses the four signs should be independent along every one-parameter family (their
  multiplicative-place vectors over F_2 are linearly independent: the source's hand check, not re-done here). So
  route (i) should not give an
  infinite excluded family. Dem'yanenko-Manin has no parity obstruction but decides fibres one at a time (it applies
  on about 95% of fibres to height 100 and gives a height bound per fibre, not a contradiction).

---------------------------------------------------------------------------------------------------------------------

## 8. Context: searches (bounded, for orientation only)

For integer grids with nine distinct entries and at least seven square entries, identify rotations, reflections
and common square scalings. The reduced representative has no common integer square divisor greater than one.
The completed searches found only Bremner's grid for square centres 1 <= e < 10^28 and none for non-square
centres 1 <= e < 10^19. Bremner's reduced centre is 425^2 = 180625. Both bounds are on the centre entry e.
[Coverage ledger, S12/S13 and N2–N6, N11, N12](../../../LEDGER.md)

| Centre and interval for e | Search and checks |
|---|---|
| Square, [1, 10^28) | S12 searched all 1,600 chunks and verified Bremner. S13 independently matched centre and primitive-pair counts in all 10,816 windows and six result fields per chunk. S13 ran in counts-only mode. |
| Non-square, [1, 10^11) | N2/N3, replicated. Two implementations agreed event by event on all 1,479 comparable events at 611 reduced admissible centres. |
| Non-square, [10^11, 10^15) | N4, one production engine across both intervals split at 10^14, with PARI checks on selected windows. A later independent method matched the aggregate of 68,387 six-square events in the upper decade. |
| Non-square, [10^15, 10^16) | N6, one production engine, 900 chunks. The host comparison reran the same code. Gamma inversion later matched the decade total of 204,236 six-square events. |
| Non-square, [10^16, 10^17) | N11, one production engine, 9,000 chunks. A different centre generator sharing downstream code agreed on 182 sampled sub-windows out of 90,000. Gamma inversion independently matched the decade total of 613,853 six-square events. |
| Non-square, [10^17, 10^19) | N12, one full-range Gamma-inversion engine for reduced proper grids. All 65,521 residue shards passed verification, with 7,475,608 six-square events and zero candidates. Independent integer code checked every emitted event. Completeness across this interval rests on one production enumeration. |

N5 records Boyer's earlier searches over selected prime-factor patterns. Those searches cover bounded families.
[Ledger N5, N11, N12 and §4c.2](../../../LEDGER.md) · [N12 shard receipt](../../../p3x3-cloud-20261124/result-20261125/verify.log)

Two further searches use different bounds. G11 found no nine-square on its 27,943,443 tested supports
(split primes below 200, exponents at most six, and at most 2,000 square ribs per support), with an independent
check on 48 of 4,811 blocks. On the full-line pencils for the corner class 313 and the edge class −239, the
refereed C3 calculations exclude eight-squares up to parameter height n = 50,000. For centre class 16417
the limits are n = 5,000 on the diagonal pencil and n = 25,000 on the middle-line pencil.
[Ledger G11 and §3, C3 survivor pencils](../../../LEDGER.md)

Only the computed consequence of Lemma L13 (section 5.3) uses the square-centre search bound.

Over Q(sqrt-2) there is an infinite family of proper 8-squares with non-square corner, and over
Q(sqrt3) Bremner's family with non-square centre (quadfield/NOTES.md 2.3b; Bremner 2001); so the theorems of section 3
use the arithmetic of Q, not just the geometry.

---------------------------------------------------------------------------------------------------------------------

## 9. Verification record for this draft (2026-11-05)

Run for this draft, Mac only, one process at a time, nice 10, no Magma, no cloud:

| check | command | result | file |
|---|---|---|---|
| Lean, what is stale | `lake build --no-build` in `lean-8square/` | Oct 30 modules up to date; TheoremC7, TheoremT out of date | `writeup/checks/lake-nobuild-20261105.log` |
| Lean build | `nice -n 10 lake build` | exit 0, 8677 jobs, standard three axioms for all ten final declarations | `writeup/checks/lake-build-20261105.log` |
| Lean rerun (cleanup pass) | `lake build` in `lean-8square/`, repo HEAD a874d98bf (Lean sources last committed in 11484ef45, working tree clean for `lean-8square/` apart from an untracked build.log) | exit 0, 8677 jobs, same ten `#print axioms` lines, each `[propext, Classical.choice, Quot.sound]`; no sorry | `writeup/checks/lake-build-rerun-20261105.log` |
| Lean source audit | grep for sorry, admit, axiom, native_decide, implemented_by, extern | one hit, in a comment (TheoremT.lean line 5) | -- |
| counts | `gp -q writeup/checks/recount.gp` | corner 652 / 338 / 314 (169 at 9 mod 16); centre 42 / 24 / 10 / 14 / 18; edge 1931 / 978 / 172 / 781; C7 below 1e6 7687 / 4625 / 2354; Barrucand-Cohn 6,457 primes, 0 mismatches | `writeup/checks/recount.out` |
| identities | `gp -q writeup/checks/identities.gp` | Lemmas A, C4 (= 4.4), E (four sign choices), E' (two) all residual 0; Lemma 1.2 at 556 primes and Lemma 1.3 at 4,783 primes, 0 mismatches; the 313, 1537 and 457 points have the stated square cells | `writeup/checks/identities.out` |

Not rerun: the referees' exhaustive F_p and p-adic checks, the rational-point searches, the local-solubility
solvers, the residue scans. Their numbers above are quoted from the reports named.

Inconsistencies between sources found while writing (none affects a proof):
1. THEOREM-C-NONSQUARE-2026-11-03.md is still headed "UNREFEREED", and LEDGER.md section 2 heads the N8/N9 table
   "UNREFEREED", while row N8 and REFEREE-C7-2026-11-03.md record CORRECT. The header is stale.
   (Status used in this draft: C7/C6 and Prop. 4.5 refereed CORRECT, REFEREE-C7-2026-11-03.md, and N8 also Lean-checked.)
2. C-gaussian.md is headed "NOT YET REFEREED" and its Corollary G1 "given three unrefereed lemmas"; the 2026-11-04
   note at its top and REFEREE-Z-G-CODEX supersede this (Z1, Z2 and the constancy step certified with
   qualifications).
3. The Lean receipts for T and T-grid predate the last edit of TheoremT.lean (section 5.6); the 2026-11-05 build covers
   the current sources.
4. lean-8square/README.md says "0 warnings"; the 2026-11-04 modules compile with linter warnings.
5. C-edge-theoremE.md (line 21) and C-centre-theoremA.md (line 146) count 4,782 primes p = +-1 mod 8 below 1e5 for
   Lemma 1.3; REFEREE-theoremE-claude.md (line 90) and this draft count 4,783 (from p = 7). Rechecked 2026-11-05:
   a sieve of all primes below 1e5 gives 4,783 with p mod 8 in {1, 7} (the same with p >= 7, since 2, 3, 5 are not
   +-1 mod 8), and `identities.gp` (forprime from 7 to 100000) prints 4,783 (`writeup/checks/identities.out`).
6. The source for Proposition 4.5 calls the conductor-48 curve 48a5; the referee confirmed the conductor and rank but
   could not confirm the label (no elldata installed).

---------------------------------------------------------------------------------------------------------------------

## 10. What is not known

1. **The surviving classes.** For each shape, whether any surviving class has a point:
   - corner: the 314 admissible d < 2e5 not removed by A, from 313, 577, 2113, 2137, 3217, 3961;
   - centre: the 14 covered survivors from 16417, and the 18 classes with a prime 5 mod 8 (from 22345 = 5 * 41 * 109),
     which no theorem here touches;
   - edge: the 781 survivors from -239, -431, -479;
   - 7-squares with non-square centre: below 1e6, the 2,271 classes with every prime 1 mod 8 and even count (from 457,
     1201, 2137) and the 3,062 classes with a prime 5 mod 8 (from 505, 793, 1345, 1537).

   Each surviving 8-square class is one twist V^k_d with no degenerate rational points; nothing here decides whether
   V^k_d(Q) is empty. The survivor sets are infinite (Chebotarev, Dirichlet), so a complete answer for any shape would
   need an obstruction uniform in d or a different method.

2. **The zeta_8 character at corner d = 9 mod 16.** 169 of the 314 corner survivors below 2e5 are 9 mod 16 (313, 2137,
   3961, ...). The question: is there a class in Br(V^corner_d), for such d, whose evaluation at every point of
   V^corner_d(Q_p), p | d, is the constant (zeta_8 | p) (equivalently (sqrt2 | p), given A), and which is constant at
   the other places? Such a class would prove "every corner 8-square has d = 1 mod 16", the analogue of Theorem E.
   Theorems Z and G show that no class of the form pi_d^* beta with beta fixed, and with a constant residue along R^, can
   do this. Classes that depend on d, joint obstructions, and transcendental classes are not excluded. The seven-cell
   configuration of Theorem A7 has rational points with d = 9 mod 16 (16 of the 23 points of `C-work/s7control.out`,
   including 313), so such a class would have to use the cells c and d.

3. **Is the algebraic Brauer-Manin obstruction exhausted by A, C, E, E'?** Precisely: let V~^k_d be a smooth
   projective model of V^k_d. For every locally soluble d (every place, not only p < 400) that A, C, E and E' do not
   exclude, is V~^k_d(A_Q)^{Br_1(V~^k_d)} non-empty? Br_1/Br_0 = H^1(Q, Pic of V~^k_d over Q-bar), and the Galois
   module of this twist is unknown. The same question for the
   seven-cell surfaces X_{D,j} and the classes D not removed by C7. Only partial evidence exists: the 56 vertical
   generators give no obstruction for 313 (C-brauer-313-result.md section 0); an explicit 796-class pool [unrefereed] has an
   orthogonal adelic point for 313, 2137 and 3961, and a 2,538-class pool for 313 (C-zeta8.md section 4) [C, unrefereed]; for the
   seven-cell surfaces a numerical curve lattice of rank 157 (edge, with one conic) / 164 (corner) gives
   H^1 = (Z/2)^6 (and (Z/2)^7 for the edge lattice with the conic), but its saturation, the octic-piece classes, the
   seventh edge class, torsion-freeness of Pic and one function-field square root are not settled, and the six-class
   non-obstruction claims for D = 505, 1537, 793, 1345 are conditional (LEDGER N10;
   theorem-package-20261104/SECTION10-REVIEW.md). Theorem Z4 (all of Br_1 for the corner family) is not certified.
   On the smooth proper twist, the follow-up of 5–6 November is **unrefereed and paused**. On its rank-422
   curve lattice N, the cyclic subgroup of H^1(Gamma, N) has dimension 10 for the edge and 15 for the corner
   over F_2. The note reports adelic points orthogonal to all these cyclic classes for −239 (edge) and 313 and
   2137 (corner). Two non-cyclic classes for each shape remain. Joint orthogonality to these classes is open
   on all three twists. The rank of the full Picard lattice and the 2-saturation of N also remain open.
   [BRAUER-COMPLETENESS, §§7.6–7.7, milestones 8–11](../../../newidea-20261028/BRAUER-COMPLETENESS.md)

4. **9-squares in general.** Whether a 3x3 magic square of nine distinct non-zero rational squares exists. Theorems T,
   T3 and T48 restrict the possible types and are reciprocity conditions (not implied by local conditions below 20000);
   they exclude no square outright and leave the trivial type and every type with all primes 1 mod 48. Theorem N rules
   out finite sets of Brauer classes on the 9-square surface. The ledger records every diagonal fibre of height <= 112 as closed at every size.
   This floor inherits G1's unendorsed quadratic Chabauty computations and unrefereed Dem’yanenko–Manin step.
   G9 and G10 are independently certified. Section 7.3 describes the parity difficulty for a uniform route (i). No method here addresses 9-squares as a whole.

---------------------------------------------------------------------------------------------------------------------

## Appendix: source files

| topic | note | referee | Lean |
|---|---|---|---|
| Prop. 2.4, 2.5 | newidea-20261028/C-impossibility.md 4.3 | Prop. 2.4 corner and edge in the A and E reports, centre unrefereed. Prop. 2.5 centre in REFEREE-C7 check 5, corner and edge insolubility verdicts unrefereed | -- |
| Lemma 2.2 | e3z/structural-lemmas/NOTES.md | REFEREE-theoremA-claude.md item 4 | `Msq8/Reduction.lean` (mod 8) |
| A, A7 | newidea-20261028/C-brauer-313-result.md | newidea-20261028/REFEREE-theoremA-claude.md part I | `Msq8/CoreA.lean`, `TheoremA.lean`, `Main.lean` |
| C | newidea-20261028/C-centre-theoremA.md | REFEREE-theoremA-claude.md part II | `Msq8/CoreC.lean`, `TheoremC.lean`, `Main.lean` |
| E, E' | newidea-20261028/C-edge-theoremE.md | newidea-20261028/REFEREE-theoremE-claude.md | `Msq8/CoreE.lean`, `CoreEp.lean`, `TheoremE.lean`, `TheoremEp.lean`, `Main.lean` |
| C6, C7, Prop. 4.5 | THEOREM-C-NONSQUARE-2026-11-03.md, ns7c-20261103/ | REFEREE-C7-2026-11-03.md, referee-c7-20261103/ | `Msq8/TheoremC7.lean` |
| T, T', T3, T48 | nine-20261101/types/THEOREM.md | nine-20261101/types/REFEREE.md, types/referee/ | `Msq8/TheoremT.lean`, `TheoremTGrid.lean` (T only) |
| L13, N, N1-N3 | nine-20261101/agent2/PROOFS.md | nine-20261101/agent2/REFEREE.md | -- |
| Z, G | newidea-20261028/C-zeta8.md, C-gaussian.md | newidea-20261028/REFEREE-Z-G-CODEX-2026-11-04.md | -- |
| parity evidence | newidea-20261028/C-impossibility.md 0, 4.1 | -- | -- |
| literature | newidea-20261028/LITERATURE-ACEE.md | -- | -- |
| ledger rows | LEDGER.md sections 2 (N8, N9, N10), 3, 4a (N-T, N-T3, N-T48, N-E1, N-L13), 4b (NG-N, NG-Z, NG-G) | | |
