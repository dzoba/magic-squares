# Theorem C for non-square-centre 7-squares (Claude, 2026-11-02/03, PRIVATE, UNREFEREED)

PRIVATE magic-square lane. Nothing posted, pushed or sent; nobody contacted; no cloud; no Magma. Mac only, nice 10,
at most 4 processes. Approved by Chris 2026-11-02 21:45 EDT as item 1 of `NEXT-STEPS-2026-11-02.md`.
Working files, scripts and outputs: `ns7c-20261103/` (log and pre-registration in `ns7c-20261103/NOTES.md`).

Markers: [P] proved here (unrefereed), [P-ref] proved and refereed earlier, [C] exact computation, [E] sampled
evidence, [H] judgement or heuristic.

Cells (as everywhere in the lab):

    a = e+u     b = e-u-v   c = e+v
    d = e-u+v   e           f = e+u-v
    g = e-v     h = e+u+v   i = e-u

To avoid a clash with the cell d, the squarefree class of the centre is written **D** in this note (the other lab
notes call it d). A non-square-centre 7-square has e = D s^2 with D > 1 squarefree, and seven of the eight outer
cells square.

## 0. Summary

**Proved [P, unrefereed].**

> **Theorem C7.** Let D > 1 be squarefree, with every prime factor = 1 mod 8, and with an odd number of prime
> factors p for which (1 + sqrt2 | p) = -1 (equivalently, p is not of the form x^2 + 32y^2). Then no 3x3 magic
> square of integers has centre with squarefree part D and seven square outer cells. More generally, in a 3x3 magic
> square of rationals whose centre has squarefree part D, the six outer cells left after removing any corner and an
> edge adjacent to it are never all squares. No distinctness or positivity is assumed.

- Proof: section 2. It is Theorem C's proof (C-centre-theoremA.md, refereed CORRECT) re-checked line by line for the
  six cells it actually uses, with C's appeal to Prop. 1 (an 8-cell non-degeneracy statement) replaced by a
  six-cell lemma (Lemma 1), and with every local case written out.
- It applies to a non-square-centre 7-square whatever its free cell is: a corner and an edge are each part of an
  adjacent corner-edge pair, and D4 is transitive on those pairs.
- **Effect** [C, section 3]: of the 7,687 admissible centre classes D < 1e6, 2,354 (30.6%) are excluded at every
  size; below 1e7, 20,911 of 71,622 (29.2%). The smallest excluded classes are 697 = 17 x 41, 1033, 1297, 1873, 2017.
- Degenerate locus [P with [C] inputs, section 4]: for every squarefree D not in {1, 2} and every choice of the free
  outer cell, the twisted surface X_{D,j} has **no degenerate rational point**: none on the eight collision lines
  and none with a zero entry. The only lines not killed by Fermat-Euler reduce, for every D at once, to one rank-0
  elliptic curve (Cremona 48a5). (For Theorem C's six-cell surface W, one collision line, u + 2v = 0, is left
  open; it does not matter for C6/C7.)

**Computed.**
- [C] local solubility of X_{D,corner}, X_{D,edge} and Theorem C's six-cell surface W_D for all p < 400, and the
  admissible classes (section 3).
- [C] every integer point of W with centre e <= 1e10 (independent code), with the product rule and all local symbols
  checked (section 5).
- [E] the residue scan on the seven- and six-cell surfaces at 63 places (section 6).
- [E] a per-D scan with forms in t_e for D = 505, 793, 1345, 1537 finds no obstruction from the extended family; all
  controls pass (section 9).
- [C/E] Route 2 (section 10): Picard lattice of the curves on X_D, rank 157 (edge, with one hexagon conic) / 164
  (corner) of at most 159 / 165. H^1(Gal, N) = (Z/2)^6 for both shapes and every admissible D; (Z/2)^7 for the edge
  lattice with the conic, where the extra class is D-independent.
  - The six N-classes are written as explicit quaternion algebras. Two (edge) / one (corner) lie outside the
    linear-form family and need quadric forms, and one needs a square root of a product of forms.
  - None of the six obstructs for D = 505, 793, 1345, 1537, and the controls 697/1033 are flagged.
  - Not settled: the seventh edge class (unevaluated), the octic-piece classes (at most 2 / 1) and saturation of N.

**Failed: D with a prime 5 mod 8 (the kill criterion of NEXT-STEPS 1 is met for the scanned family).** Section 6.
- The degenerate-point condition is not the cause: there are no degenerate rational points (section 4).
- The residue scan (63 places, three surfaces, classes from 43-64 linear forms with first entries e, the free
  cells, -1, 2, 3 and the roots) finds, among classes usable on X_D, **nothing** once p = 5 mod 8 is imposed. With
  p = 5 mod 8 ignored it finds exactly one class, with Theorem C's character: it reproduces what C7 already uses.
- The reason for Theorem C's own class is proved: the sign flip t_b -> -t_b changes it by (D, 2), which is -1 at
  p = 5 mod 8.
- Not excluded: obstructions from classes outside the family (forms in t_e, which are not uniform in D;
  transcendental or non-abelian ones). The family is exhausted; the question is not.
- By-product [E]: a law on the free edge's class, d_f = +-1 mod 16 (the analogue of Theorem E), not proved.

**Next step.** Section 7.

## 1. What is new here, and how it relates to Theorem C

Theorem C (C-centre-theoremA.md, refereed CORRECT in REFEREE-theoremA-claude.md Part II, Lean-checked for 8-squares)
says: if V^centre_D has a rational point and every p | D is 1 mod 8, then prod_{p|D} (1 + sqrt2 | p) = +1. Its text
already notes "The proof uses only the cells e (twisted), a, b, c, d, g and h. Cells f and i are never used", and the
referee's exhaustive F_p check (`centre_local.gp`) enumerated exactly those six cells. Nobody drew the consequence:
the theorem is a statement about the six-cell surface W_D, and every non-square-centre 7-square gives a point of a
D4-image of W_D. So it excludes 7-squares, not only 8-squares, for the same classes D.

Two things had to be redone rather than cited, because the 8-cell proof leaned on 8-cell facts:
1. **Non-degeneracy.** Theorem C cites Prop. 1 of C-impossibility.md (all nine entries distinct and non-zero on
   V^k_D), which uses all nine cells. Lemma 1 below proves the three non-vanishings C7's proof actually uses
   (e > 0, u != 0, v != 0, plus u + v != 0) from the six cells and the twist alone.
2. **Admissibility.** The 8-square classes ("42 centre classes below 2e5") are much fewer than the 7-square classes;
   section 3 recomputes local solubility for the seven-cell surfaces.

The Lean development (`lean-8square/`) proves Theorem C for integer 8-squares with distinct entries. It does not
cover C7 as stated (it assumes eight square cells). Porting it should be a small edit, since the six-cell hypotheses
are a subset; not done here.

## 2. Theorem C6 and its proof [P]

**Theorem C6.** Let D > 1 be squarefree with every prime factor = 1 mod 8. Let (e, u, v) in Q^3, not all zero, with
e = D s^2 for some s in Q, and with the six cells a, b, c, d, g, h squares of rationals:
t_a^2 = e+u, t_b^2 = e-u-v, t_c^2 = e+v, t_d^2 = e-u+v, t_g^2 = e-v, t_h^2 = e+u+v. Then
prod_{p | D} (1 + sqrt2 | p) = +1.

(1 + sqrt2 | p), for p = 1 mod 8, is the Legendre symbol of 1 + r mod p for either square root r of 2 mod p; it does
not depend on the choice because (1 + r)(1 - r) = -1 is a square. It is +1 exactly when p = x^2 + 32y^2
(Barrucand-Cohn 1969). The theorem itself is stated with the Legendre symbol; the x^2 + 32y^2 description is not used.

**Lemma 1 (non-degeneracy).** Under the hypotheses, e > 0 (so D > 0 and s != 0), and u, v, u + v are all non-zero.
*Proof.* c + g = 2e and b + h = 2e (both are identities of the cell forms). So e = (t_c^2 + t_g^2)/2 >= 0. If e = 0,
then t_c = t_g = 0, so v = c - e = 0; then b = -u and h = u are both squares, so u = 0, and (e, u, v) = 0, excluded.
So e > 0, hence s != 0 and D > 0. If v = 0 then c = e, i.e. t_c^2 = D s^2 with s != 0, so D is a square: false.
If u = 0 then a = e: the same contradiction. If u + v = 0 then h = e: the same. QED
(Cells used: a, b, c, g, h.)

**Lemma 2 (norms).** -v = g - e = t_g^2 - D s^2 and v = c - e = t_c^2 - D s^2 are non-zero norms from Q(sqrt D), so
(D, -v)_w = (D, v)_w = 1 at every place w, and therefore (D, -1)_w = 1 at every place. (Cells c, g.)

**Lemma 3 (partners).** Put X = t_b - t_d, X' = t_b + t_d, T = t_d + t_h - 2t_c, T' = t_d + t_h + 2t_c and
w = X T. Then
- X X' = b - d = -2v;
- T T' = -(t_d - t_h)^2 + 2(t_d^2 + t_h^2 - 2t_c^2) = -(t_d - t_h)^2, because d + h = 2c;
- X' - X = 2t_d, X + X' = 2t_b, T' - T = 4t_c, T + T' = 2(t_d + t_h).
All four of X, X', T, T' are non-zero: X = 0 or X' = 0 gives b = d, so v = 0; T = 0 or T' = 0 gives
(t_d - t_h)^2 = 2(t_d^2 + t_h^2) - (t_d + t_h)^2 = 4t_c^2 - 4t_c^2 = 0, so d = h, so u = 0. Both contradict Lemma 1.
Hence w != 0, and at every place, (D, X) = (D, 2)(D, X') (using (D, -v) = 1) and (D, T) = (D, T') (using
(D, -1) = 1). [The identities are checked symbolically in `ns7c-20261103/identities.gp`.]

**Lemma 4 (the identity; Lemma C4 of Theorem C).** For j with j^2 = -1 and M = -j t_d + t_h + (j - 1) t_c,

    T (t_d + j t_h) = ((j - 1)/2) M^2 + ((1 + j)/2) (t_d^2 + t_h^2 - 2 t_c^2)

as polynomials. On W the last bracket is 0. [PARI: `identities.gp` item 1 prints [0, 0] for j = +-I; also
C-work/centre_identity.gp and the referee's REFEREE-theoremA-work/centre_identity.gp.]

**Lemma 5.** For p = 1 mod 8 and any square root iota of -1 mod p, (1 - iota | p) = (1 + iota | p) = (1 + sqrt2 | p).
*Proof.* In Q(zeta_8) with i = zeta^2 and sqrt2 = zeta + zeta^-1: 1 - i = sqrt2 zeta^-1 and
1 + sqrt2 = zeta^-1 (1 + zeta)^2 / sqrt2, so (1 - i)/(1 + sqrt2) = 2/(1 + zeta)^2. For p = 1 mod 8, zeta_8 lies in F_p
and 2 is a square there, so the ratio is a square mod p. (1 + i)(1 - i) = 2 is a square, so the two signs of iota
agree. [PARI: `identities.gp` items 6-7: the ratio identity in Q(zeta_8), and 2,224 prime/root choices below 20,000
with no failure.] QED

**Proof of Theorem C6.** By Lemma 3, w = F(P) := (t_b - t_d)(t_d + t_h - 2t_c) is a non-zero rational, so by Hilbert
reciprocity prod_w (D, w)_w = 1 over all places. We compute each factor. Throughout, at a finite prime q we may
rescale (e, u, v, t, s) -> (lambda^2 e, lambda^2 u, lambda^2 v, lambda t, lambda s) with lambda in Q_q^*; this
multiplies w by lambda^2 and changes no symbol. Choose lambda so that all seven of t_a, t_b, t_c, t_d, t_g, t_h, s
are q-integral and not all divisible by q ("primitive at q"). Then e, u = a - e, v = c - e are q-integral too.

- **Real place.** D > 0 (Lemma 1), so (D, w)_R = 1.
- **q = 2.** D = 1 mod 8 (a product of primes = 1 mod 8), so D is a square in Q_2 and (D, w)_2 = 1.
- **Odd q not dividing D.** If (D | q) = 1, D is a square in Q_q and the symbol is 1. Let (D | q) = -1.
  - *One of X, X' is a q-unit.* Otherwise q divides X and X', hence t_b and t_d (q odd), hence b and d, hence
    v = (d - b)/2 and e - u = (b + d)/2. Then c = e + v = e mod q, i.e. t_c^2 = D s^2 mod q. As D is not a square
    mod q, q | t_c and q | s. So q | e, then q | u, and every cell a, b, c, d, g, h is 0 mod q, so q divides all six
    roots and s: not primitive.
  - *One of T, T' is a q-unit.* Otherwise q | T' - T = 4t_c and q | T + T' = 2(t_d + t_h). So q | c, and
    d = h mod q (t_d = -t_h), so u = (h - d)/2 = 0 mod q and a = e + u = e mod q: t_a^2 = D s^2 mod q, so q | t_a, s.
    Then q | e, q | v = c - e, and again every cell is 0 mod q: not primitive.
  - (D, 2)_q = 1 (both units), so by Lemma 3 (D, X)_q = (D, X')_q and (D, T)_q = (D, T')_q. Each pair has a unit
    member Y, and (D, Y)_q = 1 for a unit Y at odd q not dividing D. So (D, w)_q = 1.
  (Cells used: a, b, c, d, h; and g through Lemma 2.)
- **p | D.** Here p = 1 mod 8, so (D, 2)_p = (2 | p) = 1 and, with Lemma 2, both partner swaps are free:
  (D, X)_p = (D, X')_p and (D, T)_p = (D, T')_p. For a p-unit Y, (D, Y)_p = (Y | p) since v_p(D) = 1. Take the
  scaling primitive at p. Then v_p(e) = 1 + 2 v_p(s) >= 1, so e = 0 mod p, and the six cells reduce to
  a = u, b = -(u + v), c = v, d = v - u, g = -v, h = u + v mod p.
  u and v are not both 0 mod p: otherwise all six cells are 0 mod p, all six roots are 0 mod p, all six cells are
  0 mod p^2, and 2e = c + g = 0 mod p^2 forces v_p(e) >= 2, so p | s: not primitive.
  Fix iota in Z_p with iota^2 = -1. Three cases.
  - *(G) u, v both units.* X X' = -2v and T T' = -(t_d - t_h)^2 with (t_d - t_h)(t_d + t_h) = d - h = -2u are units,
    so X, X', T, T' are all units. b = -h mod p, so t_b^2 = -t_h^2 mod p: if t_h is a unit, t_b = j t_h mod p with
    j in {iota, -iota}; if p | t_h then p | t_b and t_b = j t_h holds for both j. Fix such a j. Then
    X = j t_h - t_d mod p, and (t_d + j t_h)(t_d - j t_h) = t_d^2 + t_h^2 = 2c = 2v mod p is a unit, so t_d + j t_h
    is a unit. Mod p:
        X (t_d + j t_h) = (j t_h)^2 - t_d^2 = -(t_d^2 + t_h^2) = -2 t_c^2,
        T (t_d + j t_h) = ((j - 1)/2) M^2                                (Lemma 4),
    so w (t_d + j t_h)^2 = (1 - j) t_c^2 M^2 mod p. The left side is a unit, so t_c and M are units, and
    (w | p) = (1 - j | p) = (1 + sqrt2 | p) by Lemma 5.
  - *(U) u = 0 mod p, v a unit.* Then c = d = h = v and b = -v mod p, so v = t_c^2 is a non-zero square mod p; write
    v = r^2 mod p. So t_c, t_d, t_h = +-r and t_b = +-iota r. X X' = -2v is a unit, so X is a unit, and
    X = r (eps iota - eps') for signs eps, eps'; (X | p) = (r | p)(1 - eps eps' iota | p) = (r | p)(1 + sqrt2 | p)
    (Lemma 5; (-1 | p) = 1). For the T-pair: if t_d = t_h mod p, then {T, T'} = {2t_d - 2t_c, 2t_d + 2t_c} =
    {0, +-4r} mod p, and the unit member has character (r | p); if t_d = -t_h, then T = -2t_c and T' = +2t_c mod p,
    units with character (2 | p)(r | p) = (r | p) (typo fixed after referee, 2026-11-03). So (D, w)_p = (r | p)^2 (1 + sqrt2 | p) = (1 + sqrt2 | p).
  - *(V) v = 0 mod p, u a unit.* Then c = 0, so p | t_c; b = d = -u and h = u mod p, so u = t_h^2 = r^2, t_h = +-r,
    and t_b, t_d = +-iota r. Since t_b = +-t_d, one of X, X' is 0 mod p and the other is +-2 t_b = +-2 iota r, a
    unit with character (2 | p)(iota | p)(r | p) = (r | p): iota = zeta_8^2 is a square mod p when p = 1 mod 8.
    T = T' = t_d + t_h = r(+-iota +- 1) mod p, a unit with character (r | p)(1 + sqrt2 | p) (Lemma 5). So again
    (D, w)_p = (1 + sqrt2 | p).
  (Cells used at p: b, c, d, h; and c, g through Lemma 2.)

Multiplying: 1 = prod_w (D, w)_w = prod_{p | D} (1 + sqrt2 | p). QED

All six cells a, b, c, d, g, h are used (a only to rule out the bad T-reduction at inert q, and in Lemma 1); f and i
are not.

**Corollary C7 (the statement of section 0).** Let M be a 3x3 magic square of rationals whose centre e is non-zero
with squarefree part D (e = D s^2), D > 1 with every p | D = 1 mod 8 and prod (1 + sqrt2 | p) = -1. Let {x, y} be a
corner and an edge adjacent to it. Then the six outer cells other than x, y are not all squares.
*Proof.* The dihedral group D4 of the 3x3 grid maps magic squares to magic squares and fixes the centre. It acts on
the 8 pairs (corner, adjacent edge) simply transitively (they are the flags of the square), so some sigma in D4
maps {x, y} to {f, i}; sigma(M) has the same centre, and if its cells a, b, c, d, g, h were all squares, Theorem C6
would give prod (1 + sqrt2 | p) = +1. QED
A magic square with seven square outer cells has one free outer cell x, which is a corner or an edge; take y
adjacent to it. If the centre is not a square, its class D > 1, and C7 applies. For integer squares the
hypothesis "D = 1 mod 8" is automatic anyway (nsc/DESIGN 3.2 gives e = 1 mod 24 for reduced non-square-centre
7-squares), so the only real hypotheses are "every p | D is 1 mod 8" and the odd count.

**Sharpness.** C7 says nothing about D with a prime 5 mod 8, and for many such D the six-cell surface W_D does have
rational points (section 5: e.g. D = 1537 = 29 x 53 at (e, u, v) = (1537, -1176, -312)), so no six-cell statement can
exclude them; an obstruction there would have to use a seventh cell. Likewise survivors with all p = 1 mod 8 and even
count have W-points (D = 457, 7393, 12601, ...), so the parity condition cannot be strengthened on W.

## 3. Admissible classes and what C7 removes [C]

**Local solubility** (`ns7c-20261103/localp7.py 400` -> `localp7.out`; an adaptation of C-work/localp.py, which
decides V^k_D(Q_p) != empty exactly at odd p >= 5 by the reduction type of a primitive point; a free cell imposes
nothing, and at a triple point containing a free cell no conic condition arises). Control: the unchanged 8-cell
centre case reproduces Prop. 2 of C-impossibility.md exactly (insoluble iff (D|p) = -1 and p in {7, 11, 19, 23, 31,
79}; p | D needs p = 1 mod 4).

| surface | p \| D: soluble iff | p not dividing D: insoluble iff (p < 400) |
|---|---|---|
| X_{D,corner} (free corner) | p = 1 mod 4 | (D\|p) = -1 and p in {7, 11} |
| X_{D,edge} (free edge) | p = 1 mod 4 | (D\|p) = -1 and p in {7, 19} |
| W_D (six cells, Theorem C6) | p = 1 mod 4 | (D\|p) = -1 and p = 7 |
| V^centre_D (8-square, control) | p = 1 mod 4 | (D\|p) = -1 and p in {7, 11, 19, 23, 31, 79} |

At 2, 3 and the real place: D = 1 mod 24 and D > 0 for reduced integer 7-squares [P, nsc/DESIGN 3.1-3.2 and
Lemma 1]. The union over the two shapes is consistent with nsc's residue sets for e (only mod 7 constrains e among
the primes 11, 13, 19, ...). p >= 400 is not checked [H: Weil bounds; no new condition expected].

**Admissible D** (`admissible7.gp` -> `admissible7.out`): D > 1 squarefree, D = 1 mod 24, every p | D = 1 mod 4,
(D|7) = 1, and (D|11) = 1 for a free corner or (D|19) = 1 for a free edge. The first twenty:

| # | D | factors | shapes | C7 |
|---|---|---|---|---|
| 1 | 457 | 457 | edge | survives |
| 2 | 505 | 5 x 101 | edge | untouched (5 mod 8) |
| 3 | 697 | 17 x 41 | corner | **excluded** |
| 4 | 793 | 13 x 61 | corner | untouched |
| 5 | 1033 | 1033 | edge | **excluded** |
| 6 | 1201 | 1201 | edge | survives |
| 7 | 1297 | 1297 | edge | **excluded** |
| 8 | 1345 | 5 x 269 | corner | untouched |
| 9 | 1537 | 29 x 53 | edge | untouched |
| 10 | 1873 | 1873 | both | **excluded** |
| 11 | 2017 | 2017 | corner | **excluded** |
| 12 | 2137 | 2137 | both | survives |
| 13 | 2305 | 5 x 461 | edge | untouched |
| 14 | 2353 | 13 x 181 | edge | untouched |
| 15 | 2377 | 2377 | corner | survives |
| 16 | 2473 | 2473 | corner | **excluded** |
| 17 | 2545 | 5 x 509 | corner | untouched |
| 18 | 2689 | 2689 | corner | survives |
| 19 | 2857 | 2857 | edge | **excluded** |
| 20 | 3049 | 3049 | edge | **excluded** |

Counts (all D below X):

| X | admissible | all p = 1 mod 8 (covered) | excluded by C7 | share excluded |
|---|---|---|---|---|
| 1e4 | 81 | 51 | 29 | 35.8% |
| 1e5 | 811 | 513 | 272 | 33.5% |
| 1e6 | 7,687 | 4,625 | 2,354 | 30.6% |
| 1e7 | 71,622 | 41,688 | 20,911 | 29.2% |

The share falls slowly (the proportion of D all of whose primes are 1 mod 8 tends to 0 like a power of 1/log X), but
every excluded class is excluded at every size.

**By centre rather than by class** (`centre_share.gp` -> `centre_share.out`): among the candidate centres the msq7 /
nsc engines must process (e non-square, admissible mod 14280, all primes 1 mod 4, R(e) >= 3), C7 excludes
**9.2%** in [1e12, 1e12 + 2e7) and **8.6%** in [1e16, 1e16 + 2e7); weighted by R(e)^3 (a crude proxy for the pair-test
work and for the heuristic mass per centre) **3.5%** and **2.6%** [H for the weighting]. Centres with many prime
factors, which carry most of the work and the mass, usually have a prime 5 mod 8 in D. So, as NEXT-STEPS predicted,
the saving for the 1e16-1e17 decade is small: a skip test in the ns branch would cut its cost by about 3-9%, not
enough to bring the $158 pilot projection under the $125 cap on its own.

## 4. The degenerate locus of the seven-cell surfaces [P, with two [C] rank inputs]

**Proposition 4.0 (zero entries).** For squarefree D not in {1, 2} and every free outer cell j, no rational point of
X_{D,j} other than (0:0:0) has a zero entry.
*Proof.* Opposite outer cells x, x' satisfy x + x' = 2e. If e = 0, at least three opposite pairs are fully
constrained and each is (w, -w) with both entries squares, so w = 0 for three of u, v, u + v, v - u, hence
u = v = 0. So let e != 0, i.e. s != 0. If a cell x = 0 (constrained or free) has a constrained opposite x', then
x' = 2e = 2D s^2 is a square, so D = 2: excluded. The remaining case is a constrained cell whose opposite is the
free cell: up to D4 this is (j = f, x = d) or (j = i, x = a). For j = f, d = 0 gives u = e + v, so b = -2v and
i = -v are both squares, so v = 0, so c = e, so t_c^2 = D s^2 with s != 0: impossible. For j = i, a = 0 gives
u = -e, so f = -v and h = v are both squares, so v = 0 and c = e: the same contradiction. QED
(Admissible D are 1 mod 24, so D = 2 never arises for 7-squares.)

**Proposition 4.1.** For every squarefree D != 1 and every free outer cell j, the surface
X_{D,j} : {t_c^2 = L_c (c != e, j), D t_e^2 = e} has no rational point on any collision line (a line where two of
the nine cells coincide).

The collision lines are the eight lines alpha u + beta v = 0 with (alpha, beta) in {(0,1), (1,0), (1,+-1),
(1,+-2), (2,+-1)} (NEXT-STEPS speaks of 12 lines; there are 8 distinct ones; `degen_lines.out` lists the coinciding
pairs on each). On a line parametrised by s, every cell is e + k_c s with an integer k_c; let K be the set of k_c
over the required (square) cells. `degen_lines.py` treats all 8 lines x 8 free cells, plus W's 8 lines with the
free pair {f, i}, 72 cases:
- (R1+R2, 36 cases) some required cell has k = 0, i.e. equals e: then t^2 = D t_e^2 forces e = 0 (D is not a
  square), and K has values of both signs, so k s >= 0 for both signs forces s = 0. These are the lines u = 0,
  v = 0, u = +-v.
- (R3, 25 cases) K contains a 4-term arithmetic progression: Fermat-Euler (no four distinct rational squares in
  arithmetic progression) gives s = 0; then e is a square and D times a square, so e = 0.
- (11 cases) the lines u = +-2v, v = +-2u with the free cell an edge of value e +- 3s (8 cases, all for
  X_{D,edge}) and three cases for W. For X_{D,edge}, K = {-2, -1, 1, 2, 3} or its mirror (s -> -s). K contains
  S = {-2, -1, 1, 2}. The genus-1 curve C_S : e + k s = square (k in S) maps 2:1 onto the quartic
  D_S : y^2 = 6x^4 - 17x^2 + 12 (parametrise e - 2s = A^2, e - s = B^2 and take x = A/B; `degen_curves.gp`).
  Its Jacobian is **48a5, rank 0, torsion Z/4**: PARI ellrank gives [0, 0] and analytic rank 0; Sage/eclib gives
  rank 0 and torsion 4 for the Jacobian built from the classical invariants I, J of the quartic, independently of
  PARI's ellfromeqn (`degen_xcheck.sage` -> `degen_xcheck.out`). So |D_S(Q)| = 4, and the four points are
  (x, y) = (+-1, +-1) (they lie on it; the leading coefficient 6 is not a square, so there is no rational point at
  infinity). x = +-1 means A^2 = B^2, i.e. s = 0, and then e = 0 as before. (B = 0 would mean e = s, and then
  e - 2s = -s and e + s = 2s are both squares, so s = 0.)
  The second rank-0 quotient, S = {-2, -1, 2, 3} (Jacobian **15a7**, rank 0, torsion 4), settles one of W's three
  cases; another W case has K = {-2, -1, 1, 2, 3} and is settled as above. The third W case, K = {-2, -1, 1, 3} on
  the line u + 2v = 0, is a rank-1 genus-1 curve with the twist on top and is **not settled**. It concerns W only,
  not the seven-cell surfaces. It does not affect C6 or C7, whose proof covers every rational point of W.
  (The other quotients of the K = {-2, -1, 1, 2, 3} curve have rank 1, conductors 960, 240 and 192; one rank-0
  quotient suffices.)

**Consequence.** Theorem N's diagnosis (reciprocity fails exactly where there are smooth degenerate rational points)
does not apply to X_{D,j}: by 4.0 and 4.1 it has no degenerate rational points at all (no point on a collision line,
no zero entry), for any squarefree D not in {1, 2}. This removes the first kill
condition of NEXT-STEPS 1. It does not by itself produce an obstruction (section 6).

## 5. Computational cross-checks of C6/C7 [C]

1. **Identities** (`identities.gp` -> `identities.out`): Lemma 4 for j = +-I, the partner products, the cell
   relations, and Lemma 5 as an identity in Q(zeta_8) plus 2,224 prime/root checks. All 0.
2. **Exhaustive F_p check of the p | D step** (`fp_local.py 600` -> `fp_local.out`, own code): for every prime
   p = 1 mod 8 below 600 (24 primes), every reduction (0 : u : v) != 0 with the six cells squares or 0 mod p, and
   every choice of the four roots t_b, t_c, t_d, t_h (0 allowed): each pair (X, X'), (T, T') has a unit member, unit
   partners have equal characters, and the product of the unit members' characters is (1 + sqrt2 | p).
   **2,880,240 cases, 0 failures.** At the 27 primes p = 5 mod 8 below 600 the value splits exactly half and half and
   the partners disagree (as (2|p) = -1 predicts), which is why the theorem needs p = 1 mod 8. Since the symbol at
   p | D depends only on this reduction (sections 2, case p | D), this is a complete check of that step for these
   primes. The earlier referee's `centre_local.gp` (REFEREE-theoremA-claude.md C-2) did the same for 101 primes in
   [17, 3000] on the same six cells (290,484 cases).
3. **Every integer point of W with e <= 1e10** (`wsearch.c`, written from scratch: both full lines c-e-g and b-e-h
   are representations 2e = x^2 + y^2, so W-points with centre e are pairs (x_c, x_b) of such x with a = 3e - c - b
   and d = 2c + b - 2e squares; complete for e <= 1e10; 7.85e9 ordered representations, 1,495 s wall, 389 s CPU;
   `w_1e10.out`, `w_1e10.err`) and the checker `wcheck.gp` (recomputes the cells, deduplicates primitive points,
   tests the theorem and every local symbol) -> `wcheck_1e10.out`:
   - **306 distinct primitive points** with non-square centre (304 distinct D); none has f or i square as well (no
     non-square-centre 7-square, as expected from N2-N6);
   - **56 points (55 distinct D) have every p | D = 1 mod 8; all 56 satisfy prod (1 + sqrt2 | p) = +1**;
   - 34,872 local symbols (D, w)_v at v = infinity and every prime dividing 2Dw, for all 16 sign choices of the roots,
     agree with the proof's local values; 0 mismatches. At p | D with p = 5 mod 8: 4,256 values -1 and 4,256 values
     +1;
   - every D is positive with all primes 1 mod 4 (Lemma 3 of Theorem C).
   The earlier control (`C-work/centre_control_big.gp`, parameters <= 1600) had 23 points of which 4 tested the rule;
   all 23 reappear here.
   The 56 testing points make a chance agreement about 2^-56 under the naive model in which each point's product is
   a fair coin [H]; the proof does not depend on this.
   A first run that skipped centres with a single representation of 2e (`w_1e10_m3.*`; those can only give points
   on the line u = -2v) found the same 306 points.

## 6. Classes D with a prime 5 mod 8: the residue scan, and why it fails [E, with the mechanism [P] for C's class]

These are the D that C7 does not touch: 3,062 of the 7,687 admissible D < 1e6, and most candidate centres
(section 3). NEXT-STEPS 1 asked for the types residue scan on the twisted surfaces at p | D.

**What was scanned** (pre-registered in `ns7c-20261103/NOTES.md` before launch). `ns7lib.py`, `scan_ns7.py`,
`analyse_ns7.py`: a port of the 9-square wide-family scan (`nine-20261101/types/{padic_lib,lib2,scan3,analyse3}.py`)
to the universal surfaces U_J (the outer cells outside J square; e and the cells in J free), J = f (free edge),
J = i (free corner), J = fi (Theorem C's W). One scan serves every D: the local "type" of a point is the square
class of e (that is, of D) and of each free cell.
- Classes: sum_X (X, F_X), first entries X in {e, L_j (free cells), -1, 2, 3, t_c (the 6-7 constrained roots)},
  F_X even-degree products of the pool: all t_x +- t_y, the tangent forms t_x +- t_y +- 2t_z at the triple points
  (x, z, y) not through e or a free cell, the t_c, and -1, 2, 3 (43, 60 and 64 forms for fi, f, i; 516-768 columns).
- Places: infinity, 2, 3, every prime to 113, and 32 primes from 137 to 3217 covering p = 1, 5, 9, 13 mod 16 and
  both values of (1 + sqrt2 | p): 63 places, 20,000 exact p-adic points each (precision p^14 or more; 2-adic 2^64),
  for each of the three surfaces.
- Requirement: value a function of the type at every place, 0 at p >= 5 on unramified types; quotient by the
  classes constant on every fibre. Four variants: all constraints; `--drop5` (no constraint on types with v_p(e)
  odd at p = 5 mod 8: classes that need only work for D with all primes 1 mod 8, the positive control);
  `--freegood` (also 0 when only a free cell is ramified: classes usable on X_D whatever the free cell's class is,
  the variant that matters for excluding D); both.
- Scope of the sample [E]: points whose cell or form valuations exceed the working precision are dropped before
  evaluation (on average 22% of drawn points for X_edge and X_corner, 16% for W; at most 29%). These are the
  deepest points near the special lines, exactly where a class could fail to be constant, so the sample is biased
  away from them. The same limitation applies to the 9-square scan. A class found constant here is a candidate to
  be proved; a class found non-constant is genuinely non-constant (the sampled points are exact).
- A pool bug was found and fixed on the way: the TRIPLES list of the 9-square scan has ('c', 'h', 'd'), which is not
  a triple; the triple is ('d', 'c', 'h'). See section 7, item 5.

**Result** (`analyse_{f,i,fi}_{all,free,drop5,drop5free}.txt`):

| surface | all constraints + --freegood | --drop5 --freegood (positive control) | all constraints, free cells may ramify |
|---|---|---|---|
| X_edge (J = f) | **0** | 1: Theorem C's character | 1: a law on the free edge's class (below) |
| X_corner (J = i) | **0** | 1: Theorem C's character | 0 |
| W (J = fi) | **0** | 1: Theorem C's character | 2: laws on the free cells' classes |

- **The positive control passes.** With the p = 5 mod 8 ramified types ignored, each surface has exactly one class
  mod constants. Its value at p | D is 1 exactly at the sampled primes with (1 + sqrt2 | p) = -1 (17, 73, 89, 97,
  193, 233, 241, 281, 401, 433, 449, 1489, 1753), on every ramified type, and 0 elsewhere: Theorem C7's character.
  Representatives found: (e, (t_b - t_d)(t_d - t_h - 2t_c)) on W, longer products on X. So the seven-cell surfaces
  carry nothing in this family beyond Theorem C's class.
- **With every place imposed, the quotient of classes usable on X_D is 0** on all three surfaces. No class in the
  family is constant at p = 5 mod 8 on the ramified types.
- **Joint obstruction check** (`bmtest.py`). A group of classes can obstruct even when no single class is constant,
  if the local images are not affine. For the --drop5 --freegood class group (one class) I sampled the set of values
  at every place dividing 6D, for the smallest admissible D with a prime 5 mod 8, and tested whether 0 lies in the
  sumset (`bmtest_{fi,f,i}.out`; 1,500-3,000 exact points of the right type per place). The images are sampled,
  so they are lower bounds: "0 in the sumset" is the conclusive direction (no obstruction from this group), "0 not
  in it" only a candidate.
  - Edge surface, D = 505, 1537, 2305, 2353, 4033; corner surface, D = 793, 1345, 2545, 3865, 3985; W, D = 505, 793,
    1345, 1537, 2305, 2353, 2545: at every prime 5 mod 8 dividing D the image is {0, 1}, so 0 is in the sumset:
    **no obstruction** from the group, for every one of these D.
  - Controls: D = 1033 (edge) and D = 697 (corner), excluded by C7, have image {1} at their primes and sumset {1}:
    the test reports a candidate obstruction, as it must. The C7 survivors D = 457 (edge) and 2137 (corner) give
    sumset {0}.
  - The W run was stopped after 7 of its 18 D: with a one-class group the rest is a formality, since the tau
    argument below gives both values at every p = 5 mod 8.
- **Mechanism for Theorem C's class [P].** Let tau be the automorphism t_b -> -t_b of W_D (and of X_D when b is a
  constrained cell). tau^*F / F = (-t_b - t_d)/(t_b - t_d) = -X'/X = 2v/X^2, so tau^*A - A = (D, 2v) = (D, 2) by
  Lemma 2. At p | D with p = 5 mod 8, (D, 2)_p = (2 | p) = -1, and tau maps W_D(Q_p) onto itself, so A takes both
  values on W_D(Q_p) as soon as that set is non-empty. The F_p check shows the same: 50/50 at all 27 primes 5 mod 8
  below 600. The scan says no other class in the family repairs this [E].

**Relations involving the free cell [E; not exclusions of D].** Without --freegood, X_edge has one class,
(L_f, (t_a - t_c)(t_d - t_h - 2t_c)). Its value is 1 exactly at primes p | d_f (the free edge's squarefree class)
with p = 7 or 9 mod 16, i.e. (2 + sqrt2 | p) = -1, and 0 at infinity, 2 and 3. Reciprocity then reads
**prod_{p | d_f} (2 + sqrt2 | p) = +1, i.e. d_f = +-1 mod 16**, for the free edge of a non-square-centre 7-square
(edge primes are +-1 mod 8). It is the 7-square analogue of Theorem E (edge 8-squares have d = 1 mod 16) and
probably has the same elementary mod-32 proof. It constrains the free cell, not D, so it excludes no centre class.
Not proved here. The two W classes are of the same kind.

**Kill criterion (NEXT-STEPS 1) for D with a prime 5 mod 8: met for this family.**
- Smooth degenerate rational points: none (section 4), so that condition is *not* what fails.
- The scan's quotient, restricted to classes usable on X_D, is zero once p = 5 mod 8 is imposed. With p = 5 mod 8
  ignored it reproduces exactly Theorem C's character, which C7 already uses ("reproduces only what is known").
- What this does **not** show: that X_D has no Brauer-Manin obstruction for such D. Outside the family:
  - classes using t_e (forms t_x +- t_e, the tangent forms at the triple points through e). They exist on X_D but
    not uniformly in D (t_e = sqrt(e/D)), so a uniform scan cannot see them. A per-D scan for the smallest
    untouched D (505, 793, 1345, 1537) is the cheap next test;
  - symbols (l1, l2) with both entries non-constant forms other than the t_c, forms in three or more roots,
    transcendental classes, and non-abelian (etale) covers;
  - the free cells' classes enter only as first entries.
  Nothing here says the 5 mod 8 classes are unobstructed; what is measured is that this family is exhausted.

## 7. Recommended next steps

1. **Independent referee of C6/C7.** Everything above is unrefereed. Points to check: Lemma 1 replaces Prop. 1 and
   must supply every non-vanishing used (e > 0; u, v, u + v != 0); the q-primitive scaling with s included; the
   three cases at p | D, in particular (U) and (V), where one partner vanishes; the D4 step. The referee should use
   their own scripts, not `fp_local.py` or `wcheck.gp`.
2. **Lean.** The `lean-8square` proof of Theorem C should port with the hypotheses on cells f and i deleted: a short
   edit and a few core-hours of builds.
3. **For D with a prime 5 mod 8**, in order of cost:
   - a per-D scan on X_D for D = 505, 793, 1345, 1537 with forms in t_e (about 1 core-hour each). **Done, section 9:
     no obstruction from the extended family for any of the four;**
   - prove the free-edge law d_f = +-1 mod 16 (probably elementary). It excludes no D, but it shrinks the 7-square
     edge configurations the way Theorem E did for 8-squares;
   - the Gaussian reformulation. At p | D the component of a point is the choice of Gaussian prime above p dividing
     t_b + i t_h (and likewise on the other full lines), and Theorem C's class is a character of that choice. An
     obstruction at 5 mod 8 would need a second law tying the choices on different lines together. The scan found
     none in its family, and single-root sign flips realise every combination of choices locally, so such a law
     would have to come from a class outside the family.
4. **Engine skip.** Not worth doing on its own: 3-9% of the 1e16-1e17 decade (section 3).
5. **Fix the TRIPLES entry in `nine-20261101/types/padic_lib.py`** (('c', 'h', 'd') should be ('d', 'c', 'h')) and
   rerun that scan (about 3 CPU-hours). Its family lacked the dch tangent forms t_d +- t_h +- 2t_c, so its
   "8-dimensional quotient" may be too small. Theorems T and T3 are proved by hand and are not affected.

## 8. Files and compute

`ns7c-20261103/`:

| file | content |
|---|---|
| `NOTES.md` | log, pre-registration of the scan, the pool-bug note |
| `identities.gp` -> `.out` | the proof's identities (Lemmas 3-5) |
| `fp_local.py` -> `fp_local.out` | exhaustive F_p check of the p \| D step, p < 600 |
| `wsearch.c`, `run_wsearch.sh`, `wcheck.gp` -> `w_1e10.out`, `w_1e10.err`, `wcheck_1e10.out` | every W-point with e <= 1e10 and its checks (first run without m = 2 centres: `*_m3.*`) |
| `localp7.py` -> `localp7.out` | local solubility of X_corner, X_edge, W and the 8-cell control, p < 400 |
| `admissible7.gp` -> `admissible7.out` | admissible D, C7 status, counts to 1e7 |
| `centre_share.gp` -> `centre_share.out` | share of candidate centres excluded |
| `degen_lines.py` -> `.out`, `degen_curves.gp` -> `.out`, `degen_xcheck.sage` -> `.out` | section 4 |
| `ns7lib.py`, `scan_ns7.py`, `run_scan.sh`, `places.txt`, `scan_{f,i,fi}.log`, `analyse_ns7.py` -> `analyse_*.txt` | residue scan (pickles not committed) |
| `bmtest.py` -> `bmtest_*.out` | joint Brauer-Manin check per D |
| `old_buggy_pool/` | logs of the scans started with the wrong TRIPLES entry (discarded) |

Compute: about 8 CPU-hours in total at nice 10, at most 4 processes, on a machine at load 24-28. No cloud.

## 9. Per-D scan with forms in t_e (D = 505, 793, 1345, 1537) [E] (added 2026-11-03)

Item 3, first bullet, of section 7. Pre-registered in `ns7c-20261103/NOTES.md` (commit 5a408d291), before the
registered runs; only a pipeline smoke test came before it (see NOTES).
Nothing in this section is proved. It is exact local computation on sampled points, so as a statement about the
family it is [E].

**Family.** On X_{D,J} (e = D t_e^2; J = f for the edge shape, i for the corner shape) with D fixed, t_e is a
coordinate, so forms in t_e become available. Pool: the uniform pool of section 6, plus t_e, t_x +- t_e (x
constrained), t_x +- t_y +- 2t_e on the triples (x, e, y), the tangent lines x0 t_x + y0 t_y - 2D t_e of the conics
t_x^2 + t_y^2 = 2D t_e^2 (that is L_x + L_y = 2e) at all their integer points (x0 : y0 : 1) (16 for these D), and the
primes of D as constants. First entries also include t_e and the primes of D. 137 forms x 14 first entries = 1,918
columns (edge), 141 x 14 = 1,974 (corner). Code: `ns7dlib.py`, `scan_ns7d.py`, `analyse_ns7d.py`. `test_ns7d.py`
checks the sampler, and checks the fast evaluator against ns7lib and against direct Hilbert symbols (0 mismatches).

**Run.** The 63 places of section 6 plus the primes of D, with exact p-adic points of X_D: 15,000 per place, 30,000 at
the places BAD = {inf, 2, 3, 5, ..., 23} u {p | D} (controls: 5,000 / 10,000). Variant G (main): the kernel is the
classes vanishing at every sampled point of every place outside BAD, with nothing imposed at BAD; then the joint test
"is 0 in the sum over BAD of the sampled images". Variant U: the uniform scan's convention (0 at p >= 5 not dividing
D, a function of the free cell's type at inf, 2, 3, p | D). Outputs: `analyse_d_<J>_<D>_<G|U>.txt`, `cclass_ns7d.out`,
logs `scan_d/*.log`.
Scope of the sample [E], as in section 6: points whose forms exceed the working precision are dropped before
evaluation. That is 8.5% of accepted points over all runs, at most 21% at one place, and they are the points
nearest the special lines. This cannot create a false "no obstruction". Fewer points mean fewer constraints, so a
larger kernel, and smaller sampled images; both make 0 harder to reach in the sumset, not easier.

**Results.**

| D | shape | G: quotient mod constants | G: images that are not singletons | G result | U quotient | U result |
|---|---|---|---|---|---|---|
| 505 = 5 x 101 | edge | 6 | inf: 2, 2: 4, 5: 16, 101: 16 | no obstruction | 0 | no obstruction |
| 1537 = 29 x 53 | edge | 6 | inf: 2, 2: 4, 29: 16, 53: 16 | no obstruction | 0 | no obstruction |
| 793 = 13 x 61 | corner | 7 | inf: 2, 2: 4, 13: 32, 61: 32 | no obstruction | 0 | no obstruction |
| 1345 = 5 x 269 | corner | 7 | inf: 2, 2: 4, 5: 32, 269: 32 | no obstruction | 0 | no obstruction |

- Every sampled image is an affine subspace, and the sum of the base points lies in the span of the differences, so 0
  is in the sumset. Sampled images are subsets of the true images, so this is conclusive for the family: **no group
  of classes in this family obstructs X_{D,J} for these four D.** This rests on the assumption [H], as in section 6,
  that X_D has good reduction at the primes >= 29 not dividing D, so that genuine classes vanish there.
- Theorem C's class A_C = (D, (t_b - t_d)(t_d - t_h - 2t_c)) is in the kernel for all four D. It takes both values at
  both primes of D, as section 6's tau argument predicts, since all eight primes are 5 mod 8 (`cclass_ns7d.out`).
- Under U the quotient is 0. The t_e forms add no class whose value is a function of the type at the bad places,
  which is the uniform scan's answer.
- Under G they add 6-7 classes. Each is non-constant only at inf, 2 and p | D, and none of them, alone or jointly,
  separates the adelic points.

**Controls (all pass).**
- Positive: D = 697 (corner) and 1033 (edge), excluded by C7, are flagged under G and U.
  - A_C is in the kernel and constant at every place: value 1 at 17 (for 697) and at 1033 (for 1033), 0 elsewhere,
    total 1. The printed representative is A_C plus a class with value 1 at 2 and at that prime (total 0).
  - The pre-registered checks 6(a)-(b) pass on 697 (G): the class is 0 at 40 fresh primes 127-509, and its total is
    still 1 with a new seed (`verify_d_i_697_G.txt`).
  - This checks the machinery only. 697 and 1033 are excluded by C7, which is proved, and nothing new is claimed for
    them.
- Negative: D = 457 (edge) and 2137 (corner) give no obstruction under G or U, and A_C is 0 everywhere.
- Hard negative: W_457 and W_1537 (J = fi), which have rational points (457, -336, 168), (1537, -1176, -312) and
  (75068617, -39654216, -24871392).
  - Neither is flagged, under G or U.
  - Every kernel basis class was evaluated at all 128 sign choices of the roots at those points (41,576-96,512
    evaluations per point). There were 0 reciprocity failures and **0** non-zero values at places outside BAD.
  - So at full sampling the kernel on W has no detectable class ramified at an unsampled prime. In the pilot
    (1,000 points, 19 constrained places) there were 6 such dimensions.

**What this means.**
- Computed [E]: extending the family of section 6 by the t_e forms and the tangent lines of the twisted conics gives
  no Brauer-Manin obstruction for D = 505, 793, 1345, 1537. No class beyond Theorem C's is constant on the local
  points, and that class is not constant when D has a prime 5 mod 8.
- Not shown: that these X_D have no Brauer-Manin obstruction at all. Classes outside the family are untested: symbols
  with two non-constant non-linear entries, forms in three or more roots other than the tangent lines, transcendental
  classes. Nor is it shown that these X_D have rational points. This section excludes no class D and admits none.
- The per-D t_e forms were the cheapest unexplored part of the algebraic family. For the four smallest untouched D
  that route is now measured as exhausted.

**Compute.** Ten scans, at most 3 processes, nice 10, at machine load 19-24 on 16 cores. Summed wall time 5.3
process-hours. CPU time is lower but was not measured separately. Analysis and checks took about 10 minutes more. No
cloud.

**Next step.** The routes left in section 7.3 are not further scans of this family:
1. The Gaussian reformulation. An obstruction at 5 mod 8 needs a law tying together the Gaussian-prime choices on
   different full lines. Single-root sign flips realise every combination locally, so such a law must come from
   outside the linear-form family.
2. The algebraic Brauer group of X_D itself, from the Picard lattice of the seven-cell surface with its Galois action.
   It would show whether Br_1 has anything beyond the family, and so turn "the family is exhausted" into "Br_1 is
   exhausted".
3. A proof of the free-edge law d_f = +-1 mod 16 (it excludes no D).

## 10. Route 2: the algebraic Brauer group of X_D (added 2026-11-03)

**Source audit (Codex, 2026-11-04):** `theorem-package-20261104/SECTION10-REVIEW.md` checks the cocycle formulas but does not numerically replicate H^1. The claimed six-class adelic conclusion is conditional on the unproved square-root representative and on unsampled-place justification. Distinguish the numerical curve lattice from Pic, and [N_sat:N] from the separate rank gap; [Pic:N] is not known finite (for the original edge N it is already infinite). No saturation claim is certified.

Work in `ns7e-20261103/` (pre-registration and log in its NOTES.md, commit 0bcc8fd4d before any computation). No
Magma; Sage 10.9, PARI and own Python/C. Markers as above.

**The surface [P].** X_{D,J} (J = f edge, J = i corner) is the (Z/2)^7-cover of P^2 branched along the eight lines
e and the seven constrained cells, twisted by D on e: an intersection of 5 quadrics in P^7, degree 32, K = O(2), so of
general type. It has 16 A1 nodes over each triple point of the arrangement (5 triple points edge, 6 corner). Its
resolution Y has q = 0, p_g = 31, e = 256, b_2 = 254, h^{1,1} = 192 (both shapes). Over Qbar, X_D = X_1 (scale t_e),
and Galois acts on X_D as on X_1 followed by the sign change s_e when sqrt D moves. The sign group G is defined over Q,
so Pic(Ybar) (x) Q splits into pieces indexed by even subsets S of the eight lines: anti-invariant parts of the
double planes w^2 = prod_S L_x (rational for |S| <= 4, 28 K3 surfaces for |S| = 6, one surface with p_g = 3 for
|S| = 8), plus the 80/96 exceptional curves.

**Picard rank [C, with the upper bounds resting on Tate/van Luijk].**
- Upper bounds from Frobenius on each piece (own C point counts over F_{p^k} up to q = 11^5, checked against brute
  force), sharpened on K3 pieces by comparing the CM field Q(beta_p) at two primes: rho(Ybar) <= 159 (edge),
  <= 165 (corner).
- Lower bounds from explicit curves (components of preimages of the 57/43 lines through two arrangement points, and
  the exceptional curves): the curve lattice N has rank **156 (edge), 164 (corner)**. An independent second
  implementation (sign bookkeeping mod p) reproduces rank, elementary divisors and H^1 for the edge shape.
- The K3 piece S = abcghi (edge) had one class missing from the lines. Its Frobenius data (CM by Q(sqrt-3),
  supersingular exactly at 5, 11, 17) said rho = 20. The class is supplied by the hexagon conic
  e^2 - eu + ev + 2uv = 0, which splits over Q(sqrt3). Adding its components gives an enlarged lattice N' of rank
  **157** (edge). That model passes a pullback consistency check: pi^*gamma is numerically 2 deg(gamma) H for all 58
  base curves. Another hexagon conic, (2,-1,-1,1,-1,0), adds nothing: its components lie in N. Conics whose
  intersection numbers fail the pullback check are discarded (`conic_ranks.txt`).
- Remaining gaps: at most 2 classes in the octic piece (edge), at most 1 (corner). No split line or split conic
  through >= 5 arrangement points exists there, and the curves were not found.

**H^1 [C].** The splitting field of N is Q(i, sqrt2, sqrt3) for D = 1. For X_D with sqrt D not in it, Galois acts
through (Z/2)^4 (or (Z/2)^5 for two-prime D, with both primes acting as s_e on N), and

    H^1(Gal, N) = (Z/2)^6 for both shapes and every such D   (for D = 1: (Z/2)^2 edge, Z/2 corner).

The Galois module, and hence this group, is the same for every admissible D. Only the local evaluation depends on D.
For the edge lattice N' with the conic, **H^1(Gal, N') = (Z/2)^7**, and (Z/2)^3 for D = 1. The seventh class is
D-independent. It lies in the image of inflation from the s_e-invariants, H^1(Gal(K/Q), N'^{s_e}): that image grows
from (Z/2)^3 for N to (Z/2)^4 for N' (`inflation.sage`).

**Explicit algebras [C; one family of square roots [E]].** All six classes are written as sums of quaternion
algebras with constant first entries (-1, 2, 3, the primes of D) and second entries:
- products of norms of linear forms: 3 classes (edge) / 4 (corner), all already in the linear-form family of sections
  6 and 9, with Theorem C's class among them (it maps to a non-zero D-dependent class: positive control);
- quadric forms t_y1 t_y2 - c t_x1 t_x2 (two pairs of lines meeting on a listed line; the norm is a product of two
  listed lines), first entry 3: 2 classes (edge) / 1 (corner). **These are outside the linear-form family**;
- one class (both shapes) (p, sqrt(Pi/c)) summed over p | D, with Pi a product of form norms and c found from
  Legendre symbols at 37 primes (Pi/c is a square at every sampled F_q-point). For first entries p = 1 mod 4 the sign
  of the square root does not matter, and the local symbol needs only valuations and, at p | D, a quartic character.
  That this function exists is [E]. Two independent tests support it. The Legendre test above, and the evaluator's
  assertions: Pi/c has even valuation and square unit part at every one of the roughly 60,000 sampled local points of
  the eight runs, and these assertions never fired. The other five algebras are [C].
- "Outside the family" means outside the constant-first-entry, linear-form subfamily. Section 9's G-kernels (6 / 7
  dimensions, with non-constant first entries t_c, L_j, t_e and the t_e forms) were not mapped into H^1.

**Evaluation at local points (`evalreps.py`, exact p-adic points from ns7dlib; 4,000 points at each bad place,
2,000 at good primes 29-53) [E in the sense of section 9, conclusive in the "no obstruction" direction].**

Evaluation of the six N-classes:

| D | shape | non-constant images | Theorem C's class, total | joint test of the six N-classes |
|---|---|---|---|---|
| 1033 | edge | 2, 3 (2 classes); 1033 (6 values, ThmC = 1 on all) | 1 | flagged (positive control) |
| 697 | corner | 2, 3; 17, 41 (6 values each) | 1 | flagged (positive control) |
| 457 | edge | 2, 3, 457 | 0 | no obstruction (negative control) |
| 2137 | corner | 2, 3, 2137 | 0 | no obstruction (negative control) |
| **505** | edge | 2, 3 (2 classes); 5, 101 (4-dim each) | both values | **no obstruction** |
| **1537** | edge | 2, 3; 29, 53 (4-dim each) | both values | **no obstruction** |
| **793** | corner | 2, 3; 13, 61 (4-dim each) | both values | **no obstruction** |
| **1345** | corner | 2, 3; 5, 269 (4-dim each) | both values | **no obstruction** |

Every class vanishes at every sampled good prime (they are unramified, as constructed). At each prime of D the image of
the four D-dependent classes is all of (Z/2)^4, so 0 lies in the sumset however the other places fall.

**What this means.**
- [C] H^1 of the curve lattice is (Z/2)^6 for N (both shapes) and (Z/2)^7 for the edge lattice N' with the conic.
  The linear-form subfamily with constant first entries captures 3 (edge) / 4 (corner) of the six N-classes. The
  quadric-form and square-root classes are new. The **six explicit N-classes do not obstruct** for D = 505, 1537, 793,
  1345: no subgroup of them gives a Brauer-Manin obstruction, and the controls behave as they must. The obstruction
  question is settled for these six classes only.
- The seventh (edge, D-independent) class is not represented and not evaluated. A sketch says it cannot obstruct if
  it is pulled back from the D-free cover Z (branched along the 7 constrained lines only) [H]:
  1. For admissible D (D > 0, D = 1 mod 24), D is a square in R, Q_2 and Q_3, so X_D = X_1 there, compatibly with
     the map to Z.
  2. At the other primes, Z has good reduction and Q(i, sqrt2, sqrt3) is unramified. So an algebraic class of Z
     evaluates constantly; this is a cited standard fact, not written out here.
  3. The rational point (1:...:1) of X_1 then gives an adelic point of total 0.

  This matches what was measured: the two quadric classes with first entry 3 vary only at 2 and 3. Being inflated from
  the s_e-invariants is necessary for such a pullback, not sufficient. Whether the seventh class is a pullback was not
  checked.
- Not shown: that Br_1(Y)/Br_0 is exactly these classes. Two things would be needed:
  1. the curves filling the octic-piece gap (at most 2 edge, at most 1 corner);
  2. saturation, i.e. [Pic : N] = 1. N has discriminant 2^160 * 9 (edge), 2^151 * 9 (corner). The 2-rank test cannot
     decide, and no method here enumerates the Galois- and G-stable even overlattices of a rank-156 lattice with a
     discriminant group that size.
  These are limits of my methods, not proofs that the question cannot be settled. A Magma-class lattice toolkit (or
  a smarter use of the K3 pieces' lattices) and a search for higher-degree curves on the octic piece are what would
  close them. Classes from Pic/N or from the gap could still obstruct in principle. Transcendental and non-abelian
  obstructions are untouched.
- [H] The analysis assumes Pic(Ybar) is torsion-free, i.e. numerically trivial means principal. The Legendre test on
  15 generators of the relevant quotient is consistent with this, but it is evidence, not proof.
- Nothing here excludes a class D or admits one. For the four smallest untouched D, the six explicit N-classes are
  now measured as giving no obstruction. The seventh edge class, the octic gap and saturation remain open.

## Lean receipt, 2026-11-04

The C6 and C7 statements are now checked in `lean-8square/Msq8/TheoremC7.lean`. The six-cell proof drops square hypotheses on f and i and proves its own nondegeneracy and primitive reduction. The seven-cell corollary covers every free outer cell by symmetry. `#print axioms` for both final theorems reports only propext, Classical.choice, Quot.sound. See `lean-8square/theoremC7-build.log`; rational scaling and the x²+32y² interpretation of the character are separate from this integer formalization.

## Section10 independent numerical receipt, 2026-11-04

`theorem-package-20261104/check_h1.sage` reproduces all six H¹ values on the base-edge, corner and conic-edge numerical lattices using integral Gram images and torsion Smith factors. It also proves the order3 discriminant forms anisotropic in all three cases: no integral overlattice in the same rational span has index divisible by3. See `SECTION10-REVIEW.md` for the exact argument, matrices, input hashes and saved outputs. This settles the 3-primary saturation subproblem for these inputs, while the 2-primary part, rank completion, Picard torsion and the function-field square-root representative remain unresolved.
