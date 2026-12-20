# bremner-curves-20261119: rational points on the curves through Bremner's square (Claude, PRIVATE)

PRIVATE magic-square lane. No board posts, nothing pushed, nobody contacted, no Magma, no LAVA.
One core, `nice -n 10`, BLAS/OMP threads = 1, one process at a time. Budget: about 6 h of agent time, 5 core-hours.
Start 22:23 (load 9 of 16). Markers: [P] proved, [C] exact computation (trusted software), [E] evidence, [H] judgement.

Curves (from highgenus-20261119/NOTES.md, inventory I1, I3, I4, I16, I17; all genus 5, layout 7.IV):
- C_13: t in P^1(Q) with Q1(t) = 5041t^2-30252t+37636, Q2(t) = 5041t^2-1352t+37636, Q3 = t^2+4 all squares
  (t = x - 1/x; Bremner: x = 9/2, t = 77/18).
- CTL-IV-0 (anti-diagonal fibre 2/9), CTL-IV-1 (middle column 3/4), CTL2-afh, CTL2-bfg: lines, five rational branch
  points each.

## Pre-registration 1 (22:35): structure of C_13 and gates for methods (a), (b)

**Mechanism.** (a) G: w^2 = Q1 Q2 Q3. A lower bound for rank J(G)(Q) comes from the images of the known rational
points under the (x - theta) map into prod K_i^*/(K_i^*)^2 Q^* (K_i the splitting fields of Q1, Q2, Q3), minus the
rational 2-torsion; splitting of J(G) is tested by factoring Frobenius polynomials. If rank >= 2 and J(G) is simple,
Chabauty and bielliptic QC are both unavailable: (a) is then OPEN with those two certificates and no genus-2
descent is written.
(b) Over a biquadratic field L where two of Q1, Q2, Q3 split, a point of C_13 gives (a - theta_i b)(a - theta_j b)
Q_k(a,b) = delta * square with delta in a finite set, i.e. a point with RATIONAL t on the genus-1 curve
E_delta: y^2 = delta (t-theta_i)(t-theta_j) Q_k(t) over L. (Odd-degree products do not work: the denominator of t
leaks into the class.) Elliptic Chabauty applies when rank E_delta(L) < 4. Three candidate fields:
Q(sqrt d1, sqrt d2), Q(i, sqrt d1), Q(i, sqrt d2).
**Hypothesis.** rank J(G) >= 2 (six known t). For (b): at least one of the three families has rank <= 3 on every
locally surviving delta. Refuted if all three have a class of rank >= 4.
**Gate.** Before any production: does gp 2.19 ellrank (or Sage simon_two_descent) accept a curve over a quartic
field and return a rank interval on a control curve of known rank?
**Budget.** 30 core-minutes for structure + gate.

## Log

- 22:33 `struct.sage` [C]. Q1 splits over Q(sqrt 2) (disc 2^7 5^2 13^2 17^2), Q2 over Q(sqrt -6549)
  (6549 = 3*37*59), Q3 over Q(i). J(G) is simple over Q: the Frobenius polynomial of G is irreducible at
  p = 11, 23, 41, 43, 47, 53, 61, 67, 73, 79 (an isogeny to a product of elliptic curves over Q would make every one
  reducible). So there is no reduction of G to elliptic ranks.
- 22:36 `rankG.sage` [C]. **rank J(G)(Q) >= 3, and >= 4 if my two torsion images are right.** The classes
  [P_t - oo+] for t = -7/3, 12/7, 77/18, -16/19, -194/71 (t = 0 maps to 1) are tested in
  prod K_i^*/(K_i^*)^2 Q^* by quadratic characters at the 277 primes below 20000 that split in all three fields
  (products of two characters, which kill Q^*): the five point classes span dimension 5; with the classes of the
  rational 2-torsion D1, D2 (J(Q)[2] = (Z/2)^2 exactly, the three quadratics being irreducible with different fields)
  dimension 6; the only relation is [-7/3] + [12/7] = [D2]. dim J(Q)/2J(Q) = rank + 2 >= 5 without using my torsion
  images at all, >= 6 with them. Either way rank >= 3 > g - 1: classical Chabauty is out (needs rank <= 1), and
  quadratic Chabauty is out (needs rank < g + rho - 1 = 2 for a simple Jacobian with rho = 1; rho not computed, but
  rank >= 3 fails for every rho <= 2, and rho = 3 would need CM-type structure that the irreducible Frobenius
  polynomials with non-CM shapes make implausible [H]).
  **Method (a) on G: OPEN, obstruction = rank J(G) >= 3 with J(G) simple.** A genus-2 2-descent would only give an
  upper bound on a rank that is already too large. Not pursued.
- 22:34 Gate [C]: gp 2.19 `ellrank` rejects number-field curves ("incorrect type in checkell over Q"). Sage's
  `simon_two_descent` accepts them; running on E_delta over Q(zeta_8) for Bremner's class (`ec1.sage 0`).
- 22:50 Simon's descent on E_delta over Q(zeta_8) (Bremner's class; delta = (77-18 theta1)(77-36 i)): torsion Z/2,
  Bremner's t is the only known t on this class (t = 0 and t = oo lie on other classes). No result after 12 min at
  verbose 0; restarted at verbose 2 in the background to see where the time goes (one process).
- 22:52 `gens.gp` -> `gens.txt` [C] (gp 2.19 ellrank, lower = upper; generators saturated at primes <= 100,
  LLL-reduced for the height pairing). NAMING: in this folder Q1 = 5041t^2-30252t+37636 is the SEVENTH cell (lab
  cell 12) and Q2 = 5041t^2-1352t+37636 is the six-square K3 fibre (lab cell 33); the conductors identify them.

  | quotient | conductor | torsion | rank | reduced generator heights | Bremner (t = 77/18) minus the base point t = 0 |
  |---|---|---|---|---|---|
  | E12: y^2 = Q1 Q2 | 37525665216 | Z/4 | 2 | 8.93, 9.40 | (1,-1) or (-1,0) by the sign of y |
  | E13: y^2 = Q1 Q3 (seventh cell) | 17186020800 | Z/2 | 4 | 2.24, 2.88, 4.04, 5.94 | (1,0,1,0) or (2,1,0,-1) |
  | E23: y^2 = Q2 Q3 (K3 fibre) | 4920918600 | Z/2 | 3 | 2.21, 4.08, 5.74 | (1,-1,1) or (1,0,-1) |

  (The lab's x7 has E33 rank 3 and E12 rank 4, the same two curves under its cell names; highgenus has the third at
  rank 2. Reproduced.) So rank J(C_13) = 9 + rank J(G) >= 12.

## Pre-registration 2 (22:55): complete search by canonical height on a rank-2 quotient ("combination search")

**Mechanism.** Every rational point of a curve C through Bremner's point maps to a rational point of each elliptic
quotient E, i.e. to n1 G1 + n2 G2 + T on a rank-2 quotient. Enumerating ALL (n1, n2, T) with |n_i| <= B and pulling
back to the base coordinate tests every rational point of C whose image has canonical height below
lambda_min(B) = min of the height form on the boundary of the box. This reaches naive heights e^(thousands), where
the residue-sieve searches stop at 10^4. It is exactly the owner's "small combinations of the same generators".
Curves and quotients: C_13 via E12 (rank 2); CTL-IV-0 via acfh (conductor 379456, rank 2); CTL-IV-1 via abfg
(177072, rank 2); CTL2-afh via aceg (379456, rank 2); CTL2-bfg via bceh (1156908480, rank 2).
**Hypothesis.** Bremner's point (and the degenerate points) are the only points found. Refuted by any other point
with seven nonzero cells in one class: then exact verification at once.
**Assumption stated.** Generators from gp ellrank (rank lower = upper) saturated at primes <= 100; a full
saturation proof is attempted separately. If the index were > 1 the statement holds for the known subgroup only.
**Control.** The enumeration must return Bremner's point on every curve, at the coefficients of the table above.
**Budget.** B = 40 on each curve, <= 30 core-minutes in all.
- 22:53 **Combination search done** (`combo.gp` -> `combo.txt`, 2.0 core-min) [C, given the generators]. B = 40 on a
  rank-2 quotient of each curve; rank certified (ellrank lower = upper = 2) on all five; inverse-map round trip ok.

  | curve | quotient (conductor, torsion) | points enumerated | complete for canonical height < | points of C found |
  |---|---|---|---|---|
  | C_13 | E12 (37525665216, Z/4) | 26,244 | 8975 | t = 77/18 (Bremner), t = 0 (degenerate); t = oo is a "no finite x" |
  | CTL-IV-0 (2/9) | acfh (379456, Z/2 x Z/2) | 26,244 | 3529 | x = 0 (Bremner), x = 41496 (u = 0, degenerate) |
  | CTL-IV-1 (3/4) | abfg (177072, Z/4 x Z/2) | 52,488 | 3523 | x = 0 (Bremner), x = 41496 (u = 0), x = 138600 (v = 0) |
  | CTL2-afh | aceg (379456, Z/2 x Z/2) | 26,244 | 3529 | x = 0 (Bremner), x = -41496 (u = 0) |
  | CTL2-bfg | bceh (1156908480, Z/2 x Z/2) | 26,244 | 3749 | x = 0 (Bremner), x = -138600 (v = 0) |

  The extra points are the trivial grids of the three-square progression 205^2, 425^2, 565^2 (u = 0 or v = 0:
  repeated entries). **No second proper point.** Control passed (Bremner returned on all five). Canonical height is
  PARI's (the height of the x-coordinate, asymptotically the log of the naive height of the base coordinate up to a
  bounded constant); the residue-sieve searches of the earlier lane stop near log H = 9. Statement: on each of
  the five curves, every rational point whose image in the named quotient lies in the group generated by the
  listed generators and torsion and has canonical height below the bound is in the table. Assumption: that group is
  all of E(Q) (rank certified; saturated at primes <= 100; full saturation not proved).
  Structure seen in the output: on the four line curves every point is O or +-2G1 +- 2G2 (+ 4G_i for the other
  sign): a point of the Humbert curve has every branch form a square, so its image is in 2E(Q) + base point on each
  quotient (2-descent with full 2-torsion). Bremner minus the trivial point is 2(G1 +- G2) on acfh/aceg/bceh and
  2 G1 or 2(G1 - G2) on abfg: twice a shortest-type vector.
- 22:55 `sel.sage` (own 2-isogeny Selmer over a number field by F_2 linear algebra with explicit local images) after
  Simon's script turned out to enumerate all 2^16 classes one by one (2.4 h per side). Controls (`ec2.sage control`
  -> `ec2_control.log`): equals Sage's two-isogeny Selmer sizes over Q on 8 curves; over quadratic fields the bound
  is >= rank E(Q) + rank E^d(Q) on 6 curves (equal on 5); local duality count dim W_P + dim W'_P = dim L_P^*/2
  asserted at every prime of every run.
- 22:56 **Method (b) on C_13, Bremner's class, 2-isogeny bound** [C] (`ec2.sage 0|1|2`):

  | field | curve | Selmer dims (alpha, alpha') | rank E_delta(L) <= | needed |
  |---|---|---|---|---|
  | Q(zeta_8) | delta (t-theta1)(t-2i) Q2 | 2, 6 | 6 | <= 3 |
  | Q(sqrt 2, sqrt -6549) (class group in log) | delta (t-theta1)(t-theta2) Q3 | 10, 3 | 11 | <= 3 |
  | Q(i, sqrt -6549) | delta (t-theta2)(t-2i) Q1 | 2, 6 | 6 | <= 3 |

  Not decided: the 2-isogeny bound includes Sha[phi]-type classes; true rank is between 1 and the bound (parity, if
  Sha is finite: even in rows 1 and 3, odd in row 2). Hypothesis of pre-registration 1 neither confirmed nor refuted.

## Pre-registration 3 (22:58): scan of all elliptic-Chabauty candidates on the four line fibres

**Mechanism.** On a line fibre the five branch forms L_1..L_5 are rational, and for each pair (i, j) the function
x = sqrt(L_i/L_j) is rational on C and presents C as the (Z/2)^3 cover of P^1_x where three quadratics
G_k = c_ij (a_k x^2 + b_k) are squares: the same shape as C_13. Each G_k splits over Q(sqrt(-b_k/a_k)); for each
pair (k, l) the curve y^2 = delta (x - beta_k)(x - beta_l) G_m(x) over F = Q(beta_k, beta_l) is an elliptic curve
NOT isogenous to a factor of J(C) (it is a factor of the Jacobian of an unramified double cover), so its rank is
not forced up by the five rank >= 2 quotients over Q. 10 pairs x 3 = 30 candidates per fibre, 120 in all.
Elliptic Chabauty applies to a candidate when rank E_delta(F) < [F:Q].
**Hypothesis.** At least one candidate has 2-isogeny bound < [F:Q] on Bremner's class. Refuted if none.
**What I do with the answer.** For the best candidate: enumerate all classes delta (two-cover descent), bound each,
find generators, then the p-adic argument. If none: (b) is OPEN on the line fibres with the table as the
obstruction, and a second descent (Cassels-Tate pairing) is the named missing tool.
**Budget.** 60 core-minutes.

## Fan section: Bremner's square placed on the fan (coordinator's addition, 22:26; `fan.py` -> `fan.txt`, seconds) [C]

Lab letters for his square: a = 373^2, b = 289^2, c = 565^2, d = 360721, e = 425^2, f = 23^2, g = 205^2, h = 527^2,
i = 222121. Centre e = 180625 = 5^4 17^2. Corner offsets |u| = 41496, v = 138600; edge offsets 97104 = v - |u| and
180096 = v + |u|.

**(1) A two-rib fan.**
- Closed rib A, corner pair (c, g) = (565^2, 205^2): leg 138600 = 2^3 3^2 5^2 7 11, third side 115825; as a point of
  the circle of radius e it is 25 * (5544 + 4633 i), primitive hypotenuse 7225 = 85^2.
- Closed rib B, edge pair (h, b) = (527^2, 289^2): leg 97104 = 2^4 3 7 17^2, third side 152303; 289 * (336 + 527 i),
  primitive hypotenuse 625 = 5^4.
- Gaussian shape, d + i w = unit * (2+i)^a (2-i)^(8-a) (4+i)^b (4-i)^(4-b): rib A has (a, b) = (2, 4), rib B has
  (0, 2). So rib B is "all 5, no 17" (its 17-part is the real factor 17^2) and rib A is extreme in the 17-part.
- Cleaner description, one level down: a rib whose two ends are both squares (label 1) on a square centre E^2 is a
  three-square progression p^2, E^2, q^2, i.e. a right triangle (X, Y, E) on hypotenuse E = 425 (not 425^2) with
  p = X - Y, q = X + Y and offset d = 2XY = 4 * area. Rib A is (180, 385, 425) = 5 * (36, 77, 85); rib B is
  (119, 408, 425), primitive. 425 = 5^2 17 carries 7 such triangles; they are the 7 label-1 legs of 180625:
  54600, 72384, 97104, 138600, 150000, 173400, 180576.
- The two broken ribs each have ONE square end: (a, i) = (373^2, 222121), leg 41496 = 2^3 3 7 13 19, and
  (f, d) = (23^2, 360721), leg 180096 = 2^7 3 7 67. Their far ends are semiprimes: 222121 = 151 * 1471 (both primes
  are 7 mod 8, so 222121 is not a sum of two squares) and 360721 = 137 * 2633 (both 1 mod 8; 360721 = 136^2 + 585^2
  = 361^2 + 480^2). I see no shape in them; they are also the squarefree parts of e^2 - d^2, so his square is the
  point of Q_(222121, 1, 1, 360721) as stated. Neither broken rib is near closing in any arithmetic sense.

**(2) The curves through his point, in fan terms.** All five lie on X_7 of layout 7.IV (free cells d, i), where
a, b, c, e, f, g, h are squares at every point. So on the WHOLE surface, hence on every curve on it, the pair
products c*g and b*h are squares: the corner rib (c, g) and the edge rib (b, h) close identically, with labels
(1, 1) and a square centre, and the two other ribs have one square end each (a and f). Every one of these curves is
a one-parameter family of two-rib fans; none is a three-rib family (a third rib closing means i or d square: an
8-square). In detail:
- CTL-IV-0 (anti-diagonal fibre 2/9): e and v are constant, so rib A is FIXED (the triangle 5*(36,77,85)) and rib
  B varies. This is the four-triangles lane's "fix one triangle" genus-5 fibre.
- CTL-IV-1 (middle column 3/4): u + v is constant, rib B is FIXED (the triangle (119,408,425)), rib A varies.
- CTL2-afh, CTL2-bfg: three cells of a broken diagonal are fixed (a, f, h, resp. b, f, g); both ribs vary.
- C_13: both ribs vary (in Bremner's Category VII indexing the closed pairs are cells 13, 31 and 21, 23, squares on
  the whole lambda-fibration; the fibre equation adds one square end, the seventh cell the other).
Bremner's point is NOT marked on any of these curves by an extra quantity becoming a square: every point of each
curve has the same seven squares and the same two closed ribs. The other rational points found on the five curves
are the collapsed fans u = 0 or v = 0 (the bare progression 205^2, 425^2, 565^2 with repeated entries). What singles
his point out is only that it is a proper rational point at all.

**(3) Ribs on hypotenuse 180625.** 44 legs (22 pairs d <-> w), listed with third side, primitive triple, label and
Gaussian shape in `fan.txt`. Bremner's two closed offsets are legs number 16 and 25 of the 44 in increasing order,
both of label 1; his two other offsets 41496 and 180096 are not legs.
- Linked triples (x, y, x + y all legs): exactly ONE, 50575 + 126225 = 176800, labels (2, 34, 17); it is
  425 * (119, 297, 416), the lab's smallest type I set (e = 425) scaled. Its fourth offset 75650 has class 16549
  (in the lab's list of edge classes). No four-leg set.
- All magic squares with centre 180625 and at least two closed ribs, in every role (two corners, two edges, one of
  each): 3,293. Three ribs closed: 5, all imprimitive: the three roles of 425 * (119, 297, 416); 425 * (200, 408
  with half-sum 304) (lab T2, e = 425); 2125 * (51, 77 with half-difference 13) (lab T3, e = 85). Four ribs: none.
  None of the five shares a rib with Bremner (their legs: 50575, 126225, 176800; 85000, 129200, 173400; 27625,
  108375, 163625).
- By number of square cells among the 3,293: seven squares: exactly 1 (Bremner); six: 10; five: 75; four: 16;
  three: 863; one or two: 2,328. Nine of the ten 6-square neighbours use at least one of his two legs (138600 or
  97104), two of them both legs in other roles (corners 138600, 97104; corners 97104, 41496 with edge 138600).
- So Bremner's square is on no three-rib fan, shares no rib with a three-rib fan on his centre, and is not on the
  degree-14 family (that family consists of three-rib fans; he has two closed ribs).

**(4) Structural observation (no search).** A 7-square of his layout is exactly: two right triangles on one
hypotenuse E, (X1, Y1) for a corner pair and (X2, Y2) for an edge pair, with offsets d1 = 2 X1 Y1, d2 = 2 X2 Y2, such
that E^2 - (d1 - d2) and E^2 - (2 d1 - d2) are squares (373^2 and 23^2 for him; other sign choices are the D4
images). So the centre is the square of a hypotenuse carrying at least two triangles: E has at least two prime
factors 1 mod 4 counted with multiplicity, and the number of candidate configurations on a centre grows like the
square of the number of triangles on E. 425 = 5^2 17 has 7 triangles. This is the lab's diagonal and middle-line
fibrations in other words (fixing one triangle is one fibre), so it points to no place that exhaustive search by
centre does not already cover.

## Log (continued)

- 23:05 Scan, CTL-IV-0 complete (`scan.sage` -> `scan_CTL-IV-0.jsonl`, 40 candidates) [C]. One quartic-field candidate
  passes the gate: x^2 = a/b, split (ceg, f), kept h: 2-isogeny Selmer dims (3, 2), **rank E_delta(F) <= 3 < 4** on
  Bremner's class. Also found: in the presentation x^2 = f/h TWO of the three quadratics have rational roots, so
  the candidates are elliptic curves over Q itself (bounds 3, 1, 3, 2 on Bremner's class).
  The scan of the other three fibres stalls on some fields (150 s alarm per candidate added); interrupted to run
  pre-registration 4 first, resumed afterwards.

## Pre-registration 4 (23:13): CTL-IV-0 over Q through the presentation x^2 = f/h

**Mechanism.** With w = a (= e + u), e, v fixed: x^2 = f/h gives w = v(1+x^2)/(1-x^2) and
C = { x in Q : 77(1-x)(1+x), 2(1+x^2), 154(41-85x)(41+85x) all squares }, Bremner at x = +-23/527. Four rational
branch points. For x = m/n in lowest terms: n-m = d1 sq, n+m = 77 d1 sq, 41n-85m = d2 sq, 41n+85m = 154 d2 sq with
d1 | 2*7*11, d2 | 2*5*7*11*17*41 positive (|x| < 41/85). With d = d1 d2 (64 values) the point lies on four elliptic
curves over Q that are NOT quotients of C (they belong to an unramified (Z/2)^2 cover):
E++: y^2 = 2d(1-x)(41-85x)(1+x^2), E+-: 77d(1-x)(41+85x)(1+x^2), E-+: 154d(1+x)(41-85x)(1+x^2),
E--: d(1+x)(41+85x)(1+x^2). A class d is CLOSED if one of its four curves has rank 0 (then its rational x are the
finitely many torsion x, checked directly), or if two curves sharing a linear factor have rank exactly (1, 1)
(bielliptic genus-2 quotient of the cover: the lab's quadratic Chabauty + sieve pipeline applies).
**Hypothesis.** Most classes d have a rank-0 curve; Bremner's class d = 14*17 = 238 has no rank-0 curve (his point is
on all four) and needs a (1,1) pair. If every class is closed, C(Q) is determined: the first completeness proof on a
curve through Bremner's point. Refuted if some class has neither.
**Budget.** Ranks: 10 core-minutes. QC per class: the lab's 5-15 min.
- 23:25 `mixed.py` (generic version of pre-registration 4; own local test `loc_class` with exact handling of discs
  that contain a simple root of one factor, because the lab's `loc_soluble` returns "unknown" at rational branch
  points) on all four line fibres [C]. Classes d of the double covers D_d that survive the local tests, with the
  exact ranks (ellrank, lower = upper) of their four mixed curves over Q:

  | fibre | presentation | surviving d (of) | Bremner's class | verdicts |
  |---|---|---|---|---|
  | CTL-IV-0 | x^2 = f/h | 119, 238, 287, 574 (128) | 238 (and mirror 119): ranks 3,1,1,2: OPEN | 287, 574: QC pair |
  | CTL-IV-1 | x^2 = a/g | +-3, +-51, +-93 and 2 rank-0 (64) | -3: ranks 2,2,1,2: OPEN | +-93 QC; +-51, 3 OPEN |
  | CTL2-afh | x^2 = e/g | +-187, +-253 (128) | **-187: ranks 2,1,2,1: QC pair** | 187 QC; +-253 OPEN |
  | CTL2-bfg | x^2 = a/e | +-1326, +-1794 (256) | -1326: 2,2,3,2 OPEN | +-1794 QC |
  | CTL2-bfg | x^2 = c/h | 20995, 41990, 50635, 101270 (512) | 20995: 3,2,2,2 OPEN | all OPEN |

  Hypothesis of pre-registration 4 partly refuted: rank-0 curves are rare among the surviving classes (the local
  tests remove the others first), and on CTL-IV-0 Bremner's own class has no (1,1) pair. But on CTL2-afh it has.

## Pre-registration 5 (23:27): quadratic Chabauty on the (1,1) classes

**Mechanism.** For a class d with two mixed curves of rank exactly 1 sharing a linear factor, the double cover D_d
maps to the bielliptic genus-2 curve Z: Y^2 = f(w), f an even sextic (`mixed.sextic`: w^2 = D2 l2 / D1 l1, x a
Moebius function of w^2), rank J(Z) = 2. The lab's pipeline (`qcz.sage`, copied from highgenus-20261119 with the
load paths pointed at this worktree: bielliptic quadratic Chabauty + Mordell-Weil sieve, K0 control) determines
Z(Q); pulling back the w-list gives every rational x in the class d.
**Hypothesis.** CTL2-afh, d = -187 (Bremner's class) and its mirror 187: Z(Q) pulls back to x = +-85/41 only, i.e.
Bremner's square is the only rational point of CTL2-afh in its class. The other QC classes contain only the
trivial grid. Refuted by a new x with all cells nonzero squares (then exact check, report at once), or if QC breaks
(no usable primes, broken primes).
**Control.** Every K0 point must be recovered by every QC prime used (the lab's rule).
**Budget.** 12 sextics, <= 15 min each, <= 90 core-minutes in all.
- 23:35 **QC on the twelve (1,1) sextics: all CLOSED** (`qcz.sage` lines 0-11 of `qc_cand_all.jsonl` -> `qc_7.log`,
  `qc_rest.log`; 3-17 s each, about 1.5 core-min in all) [C, lab pipeline]. Rank certificates (1,1), generators
  saturated (index 1, full saturation), |Omega| and primes in the logs, no prime broken, no point beyond K0.
  `qc_pull.py` -> `qc_pull.txt` (plain Python, exact fractions, no Sage): 12/12 replayed: the model is the fibre
  product of the two mixed quartics (checked at sample w), a6 is not a square (no rational point at infinity), and
  the w-lists pull back as follows.

  | fibre | class d | Z(Q), affine w | pulls back to |
  |---|---|---|---|
  | **CTL2-afh** | **-187** (Bremner's) | +-3/2 | **x = 85/41: Bremner's square, and nothing else** |
  | CTL2-afh | 187 (mirror) | +-2/3 | x = -85/41: Bremner's square again |
  | CTL-IV-0 | 287 (two sextics) | +-6/11; +-14/33 | x = -41/113: the trivial grid (113^2, 85^2, 41^2 repeated) |
  | CTL-IV-0 | 574 (two sextics) | +-11/6; +-33/14 | x = 41/113: the same trivial grid |
  | CTL-IV-1 | +-93 | +-3/14; +-14/3 | x = -+31/25: trivial grid (31^2, 25^2, 17^2) |
  | CTL2-bfg | +-1794 (two sextics each) | +-7/13, +-13/19; +-13/7, +-19/13 | x = -+23/205: trivial grid (289^2, 205^2, 23^2) |

  **What is proved by this (status: lab QC pipeline with K0 control and independent replay of model and pull-back;
  the lab's zcert precision certificate has not been run, as for the highgenus closures).**
  - CTL2-afh: a rational point with nonzero cells is Bremner's square, or lies in the classes d = +-253.
    **Bremner's square is the only rational point of CTL2-afh in its own class of the double cover D_d.**
  - CTL-IV-0: a rational point with nonzero cells is the trivial grid, or lies in the classes d = 238, 119, which
    are Bremner's class and its mirror under x -> -x.
  - CTL-IV-1: the trivial grid (31, 25, 17), or the classes +-3 (Bremner's and mirror) and +-51; the two rank-0
    classes +-1581 contain no point (their quartic's rational points are the two Weierstrass points).
  - CTL2-bfg: the trivial grid, or the classes +-1326 of x^2 = a/e (Bremner's and mirror).
  The classes d are over Q: d is the squarefree part of (pA t - qA s)(pB t - qB s) at x = s/t in lowest terms.
- 23:42 `check_local.py` -> `check_local.txt` [C, independent]: all 1,064 EMPTY_LOCAL verdicts of `mixed.py` confirmed by
  a method sharing no code with it: brute force over every (s:t) modulo p^k (p^k = 2^14, 3^8, 5^6, 7^6, 13^4, 31^3),
  plus an exact rule on the disc around a rational branch point; the real place by exact signs on the intervals
  between roots. (First version of the checker left 60, then 44, unconfirmed: it could not decide residues at the
  rational branch points, then counted one root twice, then lost depth to the p-content of the forms. All three
  were faults of the checker, fixed there; `mixed.py` was not changed.)

## Pre-registration 6 (23:45): rank-1 sieve in the open classes, and its controls

**Mechanism.** In a class d with a mixed curve E of rank exactly 1, every rational point of the class is
x(nG + T), G a generator of E(Q) modulo torsion (full saturation proved by Sage), T torsion. (i) Exact
enumeration for |n| <= N0. (ii) Mordell-Weil sieve on n: at a good prime p, n mod ord_p(G) must give an x mod p at
which every class form is a square or 0. Survivors modulo M = lcm of the orders used; if they are exactly the
residues of the known points, any further point has |n| >= M - |n_known| (`sieve1.sage`).
**Controls (blocking).** (a) On the QC-closed class d = -187 of CTL2-afh, on BOTH rank-1 curves, and on one
QC-closed trivial class, the sieve must return exactly the QC list. (b) `mixed.py` now also computes the class of
every known point (Bremner at +-x, each trivial grid at +-x) in every presentation: each must be a surviving class.
**Hypothesis.** Open classes: only the known points survive. Refuted by a survivor that is an exact new point.
**Budget.** 20 core-minutes.

## Pre-registration 7 (23:45): gate for closing CTL2-afh completely

**Mechanism.** The open classes of CTL2-afh are d = +-253. Other double covers of the same curve come from
functions over quadratic fields; their Prym parts are elliptic curves over a quadratic field F, and rank <= 1
there allows one-variable elliptic Chabauty. Scan (`scan.sage`, degree <= 2 only) with the known point of +-253 as
base point.
**Gate.** Continue only if (1) some candidate has 2-isogeny bound <= 1 with the known point of infinite order, AND
(2) the whole class set of that family can be enumerated jointly with d = +-253. A bound on one class closes
nothing. Cap: 90 minutes. If the gate fails the table is the obstruction.

## Pre-registration 8 (23:58): the neighbouring fibres of the "fix one triangle" fibration, by generators

**Observation that motivates it.** On every rank-1 mixed curve of his class, Bremner's point is +-G + T: the
generator itself (CTL-IV-0 class 238, both rank-1 curves; CTL2-afh class -187, both). On the rank-2 quotients he
is 2(G1 +- G2) from the trivial point, and on C_13's quotients a +-1 combination. So "the generator of a rank-1
mixed curve" is a concrete, cheap candidate list on any fibre of the same shape.
**Mechanism.** CTL-IV-0 is the fibre (m, n) = (9, 2) of the fibration "fix the corner pair c, g = (X+Y)^2, (X-Y)^2 on
the centre E^2" (X = m^2-n^2, Y = 2mn, E = m^2+n^2). Every fibre has the presentation x^2 = f/h with two
rational-root quadratics: C = { XY(1-x^2), 2XY((X-Y)^2 - E^2 x^2), 2(1+x^2) squares }. `pilot.py` runs the class
analysis of `mixed.py` on each fibre (support, local tests, exact ranks of the four mixed curves over Q) and, on
every rank-1 mixed curve of every surviving class, tests x(nG + T) for |n| <= 12 exactly.
**Hypothesis.** Only the trivial grid, except Bremner on (9, 2). Refuted by a proper point: a new 7-square (exact
check, report at once). Second output either way: how many fibres have every surviving class closable (rank 0 or
a (1,1) pair), i.e. would be PROVED by this method plus QC; that measures whether the method scales to the lab's
11,116 open diagonal fibres.
**Control.** Fibre (9, 2) first: classes must be {119, 238, 287, 574} and Bremner must appear at n = +-1.
**Budget.** 20 core-minutes, fibres by increasing m^2 + n^2.

## Log (continued 2)

- 23:50 Control (b) of pre-registration 6 passed [C]: `mixed.py` computes the class of every known point at both
  signs of x; all lie in surviving classes, and conversely EVERY surviving class contains exactly one known point,
  except +-1581 on CTL-IV-1 (rank 0, empty):
  CTL-IV-0: Bremner 238 / 119, trivial 574 / 287. CTL-IV-1: Bremner -3 / 3, trivial(u=0) -51 / 51, trivial(v=0)
  -93 / 93. CTL2-afh: Bremner -187 / 187, trivial -253 / 253. CTL2-bfg (a/e): Bremner -1326 / 1326, trivial
  -1794 / 1794; (c/h): Bremner 20995 / 41990, trivial 50635 / 101270.
  So the local tests alone (1,064 classes killed, independently confirmed) leave exactly the classes of the known
  points. `qc_pull.py` and `check_local.py` rerun on the final files: 12/12 and 1,064/1,064.
- 23:52-00:01 **Rank-1 sieve** (`sieve1.sage` -> `sieve_*.log`, about 1 core-min each) [C]. In every class that has a
  rank-1 mixed curve the known point is +-G + T, G THE generator (full saturation proved by Sage, index 1).
  Enumeration |n| <= 40 and the sieve on n with 730-790 primes below 20000,
  M = 2^8 3^5 5^3 7^2 11^2 13 17 19 23 29 31 37 41 43 47 = 12272216236814146957344000 (1.2 * 10^25):

  | fibre | class | known point | mixed curve (conductor) | h(G) | survivors mod M | any other point of the class has |
  |---|---|---|---|---|---|---|
  | CTL2-afh | -187 (QC-closed; control) | Bremner | +- (27661390482880) | 6.29 | n = +-1 only | (none exists, by QC) |
  | CTL2-afh | -187 (control) | Bremner | -- (815023112442) | 5.17 | n = +-1 only | (none exists, by QC) |
  | CTL-IV-0 | 238 OPEN | Bremner | +- (104641795104) | 8.08 | n = +-1 only | abs(n) >= 1.2e25, height >= 1.2e51 |
  | CTL-IV-0 | 238 OPEN | Bremner | -+ (209283590208) | 6.02 | n = +-1 only | abs(n) >= 1.2e25, height >= 9.1e50 |
  | CTL-IV-1 | -3 OPEN | Bremner | -+ | 7.62 | n = +-1 only | abs(n) >= 1.2e25, height >= 1.1e51 |
  | CTL-IV-1 | 51 OPEN | trivial (u = 0) | -+ | 4.34 | n = +-1 only | abs(n) >= 1.2e25, height >= 6.5e50 |
  | CTL2-afh | 253 OPEN | trivial | -+ | 7.45 | n = +-1 only | abs(n) >= 1.2e25, height >= 1.1e51 |
  | CTL2-bfg (c/h) | 50635 OPEN | trivial | ++ | 4.43 | n = +-1 only | abs(n) >= 1.2e25, height >= 6.7e50 |

  Control (a) passed: on the QC-closed class the sieve returns exactly the QC list, on both rank-1 curves. Heights
  are canonical heights on the named curve (Sage normalisation), i.e. roughly the number of digits of x times 2.3:
  a further point would have more than 10^50 digits. This is evidence of the strongest kind short of a proof; it
  is NOT a proof, since the sieve cannot exclude the residue class of the known point itself.
  The mirror classes follow by x -> -x (an automorphism of each presentation that exchanges d and its mirror).
- 00:02 `sat.sage` -> `sat.txt` [C]: the generators used by the combination search (pre-registration 2) are fully
  saturated (Sage, proved index 1) on all four rank-2 quotients (E12 of C_13; conductors 379456, 177072,
  1156908480). The assumption stated there is removed: the combination search covers ALL rational points of the
  five curves whose image has canonical height below 8975 (C_13) or 3500-3750 (line fibres).

## Structure found tonight (why the method works, and where it stops) [P for the divisor statements, C for the rest]

1. **Every curve here has unramified double covers defined over Q.** On a conic y^2 = G(x) with a rational point
   there is a rational function F with divisor 2P - (oo+) - (oo-) (y minus the tangent line at a rational point P;
   when the leading coefficient of G is a square, y minus the asymptote, with divisor (oo+) - (oo-)). If two of the
   quadratics of a presentation give such F_k, F_l, the product F_k F_l has even divisor on C, so
   w^2 = d F_k F_l is an unramified double cover D_d of C for every squarefree d, and each rational point of C lifts
   to exactly one D_d. The d that occur are supported on a few primes and are cut down by local conditions.
   When G_k has rational roots +-beta, F_k is (x - beta) up to a constant; when it has not, (x - beta) = c F_k
   with c in Q(beta), so the "elliptic Chabauty candidates over number fields" of pre-registrations 1 and 3 are the
   Prym parts of these SAME Q-rational covers, and their classes are rational twists (not general elements of
   F(S,2)). This applies to C_13 too: its three families F_j F_k are the pull-backs of the rational 2-isogenies of
   E12, E13, E23, and their Prym parts are the curves E_delta over the three biquadratic fields.
2. **When two quadratics of one presentation have rational roots, the Prym part of D_d is four elliptic curves
   over Q** (the mixed curves). This happens exactly once on CTL-IV-0, CTL-IV-1, CTL2-afh and twice on CTL2-bfg,
   and on EVERY fibre of the "fix one triangle" fibration of layout 7.IV (the three constant cells are squares), so
   the method is available on all fibres of that shape: the lab's diagonal fibres with the fixed pair and the
   centre square (checked on 331 of them in the pilot) and, by the same argument, the middle-line fibres (checked
   on CTL-IV-1 only).
3. **Local conditions leave only the classes of the known points** (plus one empty rank-0 pair on CTL-IV-1).
4. **A class closes when two mixed curves sharing a linear factor have rank (1,1)** (genus-2 quotient of D_d,
   quadratic Chabauty). A class that contains a point has all four ranks >= 1; whether a (1,1) pair exists is luck:
   yes for the trivial classes of CTL-IV-0, CTL-IV-1 (one of two), CTL2-bfg, and for BREMNER'S class on CTL2-afh;
   no for Bremner's class on the other three and for the trivial class of CTL2-afh.

## Stuck report (00:05)

**1. What was tried, with numbers.**
- C_13 (genus 5): genus-2 quotient G: rank J(G) >= 3 (>= 4 with the torsion images), J(G) simple (10 irreducible
  Frobenius polynomials). Elliptic quotients over Q: ranks 2, 4, 3 (certified). Elliptic Chabauty candidates over
  the three biquadratic fields, Bremner's class: 2-isogeny Selmer bounds 6, 11, 6 (needed <= 3). Combination
  search on E12: every point of canonical height < 8975: only t = 77/18, 0, oo.
- Four line fibres (genus 5): 2-isogeny bounds for all 30 candidates per fibre on CTL-IV-0 (40 computed: one
  quartic-field candidate with bound 3 < 4, no quadratic-field candidate with bound <= 1); the scan of the other
  three fibres was interrupted (my local solver looped over residue fields of size 10^5 and more; fixed since).
  Double covers over Q: 1,280 classes on five presentations, 1,064 killed locally, 12 sextics closed by QC, rank-1
  sieve to M = 1.2e25 in eight classes, combination search to height 3500.
- Total CPU so far about 45 core-minutes.

**2. What is proved, and how narrow it is.** (QC statements: lab pipeline, zcert pending.)
- CTL2-afh: C(Q) minus zero-cell points = {Bremner} united with the points of class +-253; the only known point of
  +-253 is the trivial grid, and any other has canonical height >= 10^51 on a rank-1 curve.
- CTL-IV-0: = {trivial grid} united with class 238/119 (Bremner's); any other point there has height >= 9e50.
- CTL-IV-1: = {trivial grid (v=0)} united with classes +-3 (Bremner's) and +-51 (trivial grid u=0); same bound.
- CTL2-bfg: = {trivial grid} united with class +-1326 (Bremner's; ranks 2,2,3,2: no rank-1 curve, searched to
  height 3749 by the combination search).
- C_13: nothing beyond the searches.
NOT proved: completeness of any of the five curves. What blocks each is one class (two on CTL-IV-1) in which no
pair of mixed curves has rank (1,1). That is a statement about the four mixed curves over Q of one presentation;
it says nothing about the other Q-rational double covers of the same curve, whose Prym parts live over quadratic
and quartic fields.

**3. New approaches not yet tried.**
(a) One-variable elliptic Chabauty on a Prym curve over a quadratic or quartic field F of rank EXACTLY 1 for the
    open class (rank 1 over a field of degree >= 2 gives 1 unknown and >= 1 equations; over a quartic field 3
    equations). The classes are rational twists, so the class set is a computation over Q; what is missing is a
    p-adic class function for F_k F_l when the roots are irrational, and the Strassmann step. Known so far:
    CTL-IV-0, x^2 = a/b, split (ceg, f): bound 3 on Bremner's class (odd parity: rank 1 or 3).
(b) Second descent (Cassels-Tate pairing on the 2-isogeny Selmer groups, or a full 2-descent) over the number
    field, to turn the bounds 3 (CTL-IV-0) and 6, 11, 6 (C_13) into exact ranks. Simon's script does not do it.
(c) Chabauty-Coleman over Q on the genus-2 curves H: y^2 = 2dW N(W) (odd degree) whose Jacobians are the Weil
    restrictions of the Q(i) Prym curves of the "pull-back from E_154" covers (derived in this session for
    CTL2-afh: N(W) = W^4 + 2hW^3 + 2v^2W^2 - 2hv^2W + v^4, h = 527^2, v = 138600): needs rank J(H)(Q) <= 1, which the
    2-isogeny code over Q(i) can test, and Sage's Coleman integration; no Magma needed.
(d) The next storey of the tower: inside an open class, the double covers of D_d coming from the 2-isogenies of
    its mixed curves of rank >= 2; each storey splits the class into cosets, and a coset closes when a new (1,1)
    pair appears. Finite at each storey; no guarantee of termination.
(e) For C_13: enumerate the class sets of its three Q-rational families (rational twists) and run (b) on each.
**4. Next, and budget.** (a) first, starting with its gate (pre-registration 7: the degree <= 2 scan on CTL2-afh
with the trivial grid as base point), 90 minutes; CTL2-afh is the curve where one more class finishes the proof.

## Pre-registration 9 (00:08): fibres with an extra locally soluble class

**Observation (pilot, first fibres).** On the fibres without a proper point only the two classes of the trivial
grid survive the local tests; on Bremner's fibre (9, 2) four survive: the extra pair 238 / 119 is his. The set of
locally soluble classes is a coset of a subgroup (on (9,2): 119 * {1, 2, 697, 1394}), so its size is a power of 2
and "more than the trivial pair" is a Selmer-rank excess, a NECESSARY condition for a rational point outside the
trivial class.
**Mechanism.** `fastscan.py`: per fibre, the locally allowed classes of d prime by prime (at most 8 local tests per
prime instead of one per global class), then the global classes by table lookup. Only for the extra classes: exact
ranks of the four mixed curves and the generator search (|n| <= 12 on each rank-1 curve). Every 7-square of
Bremner's layout lies on exactly one fibre (m, n) of this fibration (its corner triangle), in some class.
**Hypothesis.** Extra classes are rare; where they occur they are either killed by a rank-0 mixed curve or carry no
small-generator point. Refuted by a proper point (a new 7-square: exact check, report at once).
**Control.** (9, 2) must give the surviving set {119, 238, 287, 574} and Bremner.
**What a null result means.** Not that the fibres are closed: a proper point may lie in the trivial class, the
local tests use primes below 200 only (conservative), and the generator search is not a proof. It is a targeted
search in the place Bremner's own structure points to.
**Budget.** 25 core-minutes, fibres by increasing m^2 + n^2.

## Pre-registration 10 (00:10): pairs of small generator combinations on E_n (rows of the AP grid)

**What is special about Bremner's point, in one line.** His square is two "rows" (three squares in arithmetic
progression with the same step 138600 = 154 * 30^2), i.e. two doubled points 2R1, 2R2 on the SAME congruent-number
curve E_154 (rank 2), with the third row's middle 2 x1 - x2 having one square neighbour. In triangle terms: the
right triangles (180, 385, 425) and (252, 275, 373) have the same area 34650; the second one is the generator
(350, 5880) of E_154 itself. (Robertson's form of the problem, as recorded in area-fan-20261119 A2.)
**Mechanism.** `robertson7.gp`: for every squarefree n <= 3000 (and the root-number -1 curves up to 20000), ellrank
generators, all doubled points 2R with R a combination with coefficients |c| <= 8 (rank 1), 4 (rank 2), 2 (rank 3),
1 (higher), every ordered pair (x1, x2), third row middle 2 x1 - x2 (adjacent rows) or (x1 + x2)/2 (outer rows),
test whether one of its three cells is a square; exact classification of every hit. This is the owner's "small
combinations of the same generators on neighbouring fibres", taken over the curve E_n instead of over one fibre:
it reaches entries far beyond any search by size (x(2R) for |c| = 8 has hundreds of digits).
**Hypothesis.** Only degenerate hits and Bremner (n = 154). Refuted by a hit classified NEW (exact check, report).
**Control.** n = 154 must return BREMNER.
**Not claimed.** Coverage of all 7-squares: only layouts with two full rows (Bremner's layout 7.IV and its
relatives), only small combinations, generators as returned by ellrank (not saturated).
**Budget.** 15 core-minutes. Codex's e3z robertson-* lanes work in Robertson's form for nine squares on selected
curves; this run is the seven-square version over all small n, and I did not find it in the ledger.

## Log (continued 3)

- 00:17 **Gate of pre-registration 7: FAILED** (`scan_CTL2-afh_base_1_-41496.jsonl`, 18 candidates of degree <= 2 with
  the trivial grid as base point) [C]. 2-isogeny bounds over quadratic fields: Q(i): 7, 7, 7, 9; Q(sqrt 554929):
  2, 4, 7, 7; Q(sqrt 2): 4, 3, 5, 3, 6, 5 (the four curves over Q: 3, 1, 2, 2, as in the class table). No candidate
  has bound <= 1. The bound-3 candidates over Q(sqrt 2) have odd parity (rank 1 or 3), the bound-2 one has even
  parity (rank 2, since the trivial grid gives a point). So approach (a) of the stuck report is blocked exactly
  where (b) is needed: an exact rank (second descent) on a bound-3 curve over Q(sqrt 2) or over the quartic field of
  CTL-IV-0. Not attempted further tonight; CTL2-afh stays at "one class short".
- 00:18 Cross-checks of the headline [C]: (i) the QC closure of CTL2-afh, d = -187, repeated with the first prime
  removed (`QCSKIP` added to my copy of qcz.sage): CLOSED at p = 41 alone, and at p = 61, 73: same Z(Q)
  (`qc_7_skip1.log`, `qc_7_skip2.log`). (ii) `check_ranks.py` -> `check_ranks.txt`: all 96 mixed-curve rank intervals
  of the surviving classes recomputed by gp 2.19 from the quartics (Jacobian by I, J; minimum over the isogeny
  class): 96/96 agree with Sage's PARI 2.17. (iii) the sieve control on the QC-closed trivial class CTL-IV-0, 574:
  n = +-1 only.
- 00:17 **Pilot done** (`pilot.py 40 1200` -> `pilot.jsonl`, `pilot.log`; 842 s) [C]. All 331 fibres (m, n), m <= 40.
  Control passed: (9, 2) gives {119, 238, 287, 574} and Bremner's grid at n = +-1 on both rank-1 curves of 238.
  - Locally soluble classes per fibre: 2 on 213 fibres (the trivial pair only), 4 on 102, 8 on 16.
  - **No proper point other than Bremner's.** 1,314 rank-1 mixed curves searched (|n| <= 12): the class's point is
    +-G on 759 of them, +-2G on 4, and 551 carry no point of the class in that range.
  - Trivial classes (662): 178 have a (1,1) pair (closable by QC), 484 do not.
  - Non-trivial classes (300): 202 are killed by a rank-0 mixed curve, 62 have a (1,1) pair, 36 are OPEN: locally
    soluble everywhere, all four mixed ranks >= 1, no (1,1) pair. Bremner's 238 / 119 are two of those 36.
  - Fibres on which every surviving class is rank-0 or (1,1): 83 of 331 (25%). On those the method plus QC would
    determine C(Q) completely.

## Pre-registration 11 (00:20): the non-trivial classes of the pilot

**Mechanism.** A non-trivial class that is locally soluble everywhere is where a second 7-square of this layout
would sit unless it shares the class of the trivial grid. (i) The 62 non-trivial (1,1) classes: quadratic Chabauty
on one sextic each (`pilot_follow.py` -> `qc_cand_pilot.jsonl`, `qcz.sage`, replay by `qc_pull.py`): this finds
EVERY rational point of the class, of any height. (ii) The non-trivial OPEN classes with a rank-1 mixed curve:
`sieve1.sage`; if no residue of n survives, the class is PROVED empty (a Mordell-Weil sieve obstruction; needs the
generator, saturated by Sage); if residues survive they are candidates.
**Hypothesis.** All 62 are empty; the open classes other than Bremner's are killed by the sieve. Refuted by a point
(exact check, report at once) or by a class whose sieve leaves residues without a known point (then it is the most
interesting place found tonight and is reported as such).
**Control.** Bremner's classes 119 / 238 are in the list: the sieve must leave n = +-1 there.
**Budget.** 25 core-minutes.
- 00:22 **Rows on E_154** (`bremner_rows.gp`) [C]. E_154: y^2 = x^3 - 154^2 x has conductor 379456, rank exactly 2,
  reduced generators G1 = (-98, 1176), G2 = (350, 5880), canonical heights 2.29 and 3.05 (fully saturated,
  `sat.txt`). Bremner's two full rows are EXACTLY the doubles of the two generators:
  (205^2, 425^2, 565^2) = the row of 2 G1, and (23^2, 373^2, 527^2) = the row of 2 G2 (modulo torsion and sign; the
  triangle (252, 275, 373) is G2 itself, the triangle (180, 385, 425) is (242, 2904) = -G1 + torsion). The third
  row has middle 222121 = 2 * 425^2 - 373^2, which is not on the curve; its lower end 222121 - 138600 = 289^2 is
  the seventh square.
- 00:22 **Pairs of small combinations on E_n** (`robertson7.gp` -> `robertson7.txt`, 156 s) [C]. All squarefree
  n <= 3000 and the root-number -1 curves up to 19999: 2,981 curves with a generator found (rank found 1: 2,804;
  2: 144; 3: 33), 30,238 doubled points, 506,470 ordered pairs, both row patterns. **Exactly one hit: Bremner's
  square (n = 154).** No NEW. Control passed. A larger box (all n <= 20000, coefficients up to 12 / 6 / 3 / 2) is
  running as `robertson7b.gp`.

## Fan section, addendum to (3): the lab's six-square families

The six-square families the lab knows are sections of the two K3 fibrations through his point (Bremner's own
Category VII lambda-fibration and the anti-diagonal fibration) and the genus <= 1 curves of low degree on X_7.
x7/NOTES section 0 (cited, not recomputed): his square lies on no section of either fibration over any finite
extension, and on no curve of genus <= 1 of plane degree <= 5 on its X_7. In fan terms a six-square family through
him would be a one-parameter family of two-rib fans with one extra square end; he is on none of the known ones.
In row terms (above) the statement is sharper and elementary: a rational FAMILY of pairs of rows would be a curve
of pairs of points on a varying E_n; he is the pair of generators (G1, G2) on the single rank-2 curve E_154.

## Answer to the owner's question: what is special about Bremner's point, and where would a second one be?

**What is special.** Nothing about its size, and nothing extra becomes a square at it. What is special is how it
sits in the Mordell-Weil groups: it is as small as a point can be.
- As rows: a magic square of squares is three "rows", each three squares in arithmetic progression with a common
  step. A row with step n k^2 is a doubled point 2R on the congruent-number curve E_n. Bremner's square has two full
  rows with step 154 * 30^2, and they are 2 G1 and 2 G2: the doubles of the two generators of E_154 (rank exactly
  2, heights 2.29 and 3.05, the two shortest independent points). The seventh square is one end of the third row.
- On the five genus-5 curves: on every elliptic quotient he is a +-1 combination of the reduced generators (C_13:
  (1,-1), (1,0,1,0), (1,-1,1) on the three quotients; line fibres: 2(G1 +- G2) or 2 G1 away from the trivial grid,
  the factor 2 being forced). On every rank-1 Prym curve of his double-cover class he IS the generator
  (heights 5.2 to 8.1 on curves of conductor 10^11 to 10^13); the trivial grid is the generator in its own classes
  (heights 4.3 to 7.5). His heights are ordinary for a generator: not unusually small.
- Locally: on his fibre the double cover has two more everywhere-locally-soluble classes than a typical fibre (4
  instead of 2), and all four Prym curves of his class have positive rank (3, 1, 1, 2).

**Where a second one would be.** Three concrete places, all searched tonight within stated boxes:
1. Pairs of small generator combinations on one curve E_n of rank >= 2 (two independent rows), or on a rank-1
   curve (rows 2aG, 2bG). Searched: 6,542,694 pairs on 3,675 curves (all squarefree n < 20000 on which ellrank
   returns a generator): only Bremner. Rank-2 congruent curves are the natural habitat: with rank 1 the two rows
   are multiples of one point.
2. Fibres of the "fix one triangle" fibration with a locally soluble class beyond the trivial pair, where all four
   Prym curves have positive rank. In the pilot (331 fibres) there are 36 such classes on 18 fibres; Bremner's is
   one. Outcome (log entries 00:54 to 01:52): every other one that could be decided is EMPTY, including four
   fibres whose extra class has all four Prym ranks >= 2 ((29,26), (41,40), (45,44), (61,16)); eight pairs are
   undecided because their generators are too large to compute. So "locally soluble with positive ranks" is
   necessary and far from sufficient: the Mordell-Weil sieve kills such classes with a handful of small primes.
3. The classes that stay open on the curves through his own point: any further point there has canonical height
   above 10^50 (rank-1 sieve), so a second square is not hiding on these four line fibres at any size one could
   write down.

## Stuck report, addendum (00:30): the approach I now rank first

(f) **Quadratic Chabauty with two rank-1 mixed curves that do NOT share a linear factor** (genus-3 fibre product).
Bremner's class 238 on CTL-IV-0 has mixed ranks (++, +-, -+, --) = (3, 1, 1, 2): the two rank-1 curves are
E_a = E+-: y_a^2 = 77d(1-x)(41+85x)(1+x^2) and E_b = E-+: y_b^2 = 154d(1+x)(41-85x)(1+x^2). Their fibre product Z3
over the x-line has genus 3 and Jacobian E_a x E_b x E_0 (E_0 a quotient of C of rank 2), total rank 4 > 2, so the
lab's genus-2 pipeline does not apply and I listed the class as OPEN. But the mechanism of bielliptic quadratic
Chabauty only needs (1) two maps to elliptic curves of rank exactly 1 (so that the p-adic height of the image is a
quadratic function of ONE p-adic logarithm), and (2) a relation between the pulled-back base points. Here
f_a^*(W_a) - f_b^*(W_b) = (1/2) div((1-x)/(1+x)) on Z3 [P: W_a is the Weierstrass point x = 1 of E_a, W_b the point
x = -1 of E_b; x = 1 is a branch point of Z3 over the x-line through y_a only], so
    h_p(f_a(z) - W_a) - h_p(f_b(z) - W_b) - (1/2) log_p((1-x(z))/(1+x(z))) - (local terms at p)
takes values in a finite set on the rational points of the class, and the left side is a p-adic analytic function
of z on each residue disc. [Status: the divisor identity is proved; the finite-value statement is a SKETCH by
analogy with the bielliptic genus-2 case (Balakrishnan-Dogra), not verified here.] The rank of E_0 does not enter. The Chabauty-Kim count agrees (r = 4 < g + rho - 1 = 5
with rho = 3). This would decide Bremner's class on CTL-IV-0, and with the QC-closed trivial classes it would
give C(Q) of CTL-IV-0 completely: the first completeness proof on a curve through his point.
What it needs: the lab's bielliptic code (heights, sigma functions, the finite set Omega at the bad primes, root
finding, sieve) generalised from "even sextic" to "two quartics over one line". I did not attempt it tonight: the
Omega computation at the bad primes is where an unrefereed shortcut would produce a wrong theorem.
Scope: in the pilot, a class qualifies whenever it has two rank-1 mixed curves at all (sharing a factor or not).
CTL2-afh's open class 253 has ranks (2, 2, 1, 3) and CTL-IV-1's open classes (2, 2, 1, 2): one rank-1 curve only,
so (f) does not apply there; those need (a) + (b).

## Log (continued 4)

- 00:28 **Pilot, non-trivial (1,1) classes: QC** (`qc_pilot.log`, `qc_pull_pilot.txt`) [C, lab pipeline]. 62 sextics:
  44 CLOSED, each with no rational point having nonzero cells (41 with Z(Q) empty in the affine part, 3 with only
  w = 0, which is the zero cell x = -1); 17 stopped in the pipeline's generator search ("no point found") and 1 for
  lack of usable primes. Replay 44/44 (`qc_pull.py`). No NEW point.
- 00:54 **Pilot, non-trivial OPEN classes: rank-1 sieve** (`sieve_pilot_*.log`, PMAX 12000) [C]. 36 classes: 32 have a
  rank-1 mixed curve. **28 are PROVED EMPTY**: no residue of n survives. 2 are Bremner's (control: survivors are
  n = +-1 modulo M/2 resp. M/3; with fewer primes than in the main run the 2- and 3-parts of M are not all used).
  2 (fibre (39,20), classes 14634065 / 29268130) failed: ellrank did not return the generator.
  4 have no rank-1 curve: fibre (29,26), classes 2315885 / 4631770, mixed ranks (2,2,3,3): everywhere locally
  soluble, not the trivial class, all four Prym ranks >= 2; and fibre (36,35), classes 15342213565 / 30684427130,
  rank intervals ([0,2], 3, [0,2], [0,2]).
  So after QC and the sieve, the non-trivial classes of the 331 fibres that are not proved empty are: Bremner's pair,
  and the pairs on (29,26), (36,35), (39,20), plus the 18 pipeline failures (handled next).

## Pre-registration 12 (00:56): the last undecided non-trivial classes of the pilot

**Mechanism.** (i) `chain3.sh`: the 18 (1,1) classes on which the QC pipeline stopped, by the rank-1 sieve
(`sieve1.sage`, now with a Heegner point when ellrank returns no generator); same for (39,20). (ii) `sieve2.sage`:
classes with a rank-2 mixed curve: exact enumeration |n1|, |n2| <= 15 and a two-dimensional Mordell-Weil sieve
(survivors (n1, n2) modulo a growing M, primes with small group orders). For (29,26).
**Controls.** `sieve2` on CTL-IV-0 class 238, curve -- (rank 2): must find Bremner in the enumeration and leave only
his residues; and on one pilot class already proved empty by the rank-1 sieve that also has a rank-2 curve: must
come out empty.
**Hypothesis.** All empty except Bremner's. A class that survives without a point is reported as the most
interesting location found. A point is a new 7-square (exact check, report at once).
**Budget.** 30 core-minutes.

## Pre-registration 13 (00:57): two-dimensional sieve on C_13 and on Bremner's class of CTL2-bfg

**Mechanism.** The same Mordell-Weil sieve with two unknowns. C_13: every rational point is t(n1 G1 + n2 G2 + T) on
E12: y^2 = Q1 Q2 (rank exactly 2, torsion Z/4, generators fully saturated), with Q1, Q2, Q3 squares
(`sieve_c13.sage`). CTL2-bfg, x^2 = a/e, class -1326 (ranks 2, 2, 3, 2, no rank-1 curve): `sieve2.sage` on a rank-2
mixed curve. Survivors (n1, n2, T) modulo M after all primes with small group orders.
**Hypothesis.** Only the residues of the known points survive (C_13: t = 77/18, 0, oo; bfg: Bremner). Then any
further point has max(|n1|, |n2|) >= M - 2, i.e. canonical height at least lambda_min (M - 2)^2. Refuted by a
surviving residue that is an exact new point.
**Not a proof**, as before: the residue classes of the known points cannot be excluded this way.
**Budget.** 15 core-minutes.
- 00:59 `sieve2.sage`, controls and first result [C]. Control with a point (CTL-IV-0, class 238, the rank-2 curve --,
  conductor 2774593052): Bremner is (0, +-1) on the saturated basis (again a generator), and all 84 survivors
  modulo M = 2^6 3^4 5^2 7^2 11 13 17 19 = 293318625600 are congruent to (0, +-1) modulo M/7 (the first version
  printed them as "unexplained"; the reporting was changed to compute the largest such modulus, `sieveR.sage`).
  Control without a point (fibre (11,8), class 133, proved empty by the rank-1 sieve): empty again on both of its
  rank-2 curves, already modulo 264 and 24.
  **Fibre (29,26), class 2315885** (the class with all four Prym ranks >= 2: 2, 2, 3, 3): on the rank-2 curve +-
  (conductor 4.7e20, generators of height 33.0 and 39.9, saturation index 1 proved) NO residue survives modulo 24
  (four primes). **The class has no rational point**; its mirror 4631770 follows by x -> -x. (On the other rank-2
  curve ellrank did not return generators.)
  Fibre (39,20): the Heegner-point fallback overflowed the PARI stack; redone through a rank-2 curve (chain5).
- 01:05 `chain3.sh` (the 18 QC pipeline failures by the rank-1 sieve) stopped after 7 jobs: 2 classes proved empty
  ((17,4) 442; (18,11) 319), 5 failed: ellrank returns no generator and the Heegner-point fallback overflows the
  PARI stack (these rank-1 curves have large generators). Replaced by `chain6.sh`: by mirror pairs, every mixed
  curve of certified rank 1 or 2 is tried with `sieveR.sage` until one decides the pair.
  `pilot_summary.py` -> `pilot_summary.txt`: 150 mirror pairs of non-trivial locally soluble classes on the 331
  fibres; at this point 101 empty by a rank-0 curve, 23 by QC, 16 by the sieve, 1 Bremner, 9 unresolved.
- 01:09 `sieveR.sage` (rank 1, 2 or 3; reports the largest modulus M' modulo which every survivor is a found
  point) [C]. Controls: CTL-IV-0 238 on the rank-2 curve: survivors = Bremner modulo 302400 (first report; redone
  with an exact search over the divisors of M); CTL2-afh -187 (QC-closed, rank 1): n = +-1 modulo 2.9e11.
  Fibre (39,20), class 14634065: EMPTY on the rank-2 curve +- (modulo 8, three primes). Fibre (36,35): generators
  of the rank-3 curve not found; unresolved.
- 01:12 **Pre-registration 13, results** [C].
  - CTL2-bfg, Bremner's class -1326 (no rank-1 curve): on the rank-2 curve ++ Bremner is (+-1, +-1), on -- he is
    (0, +-1); survivors are his residues modulo M' = 97772875200 on both: any other point of the class has
    max |n_i| >= 9.7e10, canonical height above about 3e22 (smallest eigenvalue of the height form about 3.7 times
    M'^2). Evidence, not proof.
  - CTL2-afh, class 253, on its rank-2 curve ++: the trivial grid is (+-1, 0); survivors = its residues modulo
    2.9e11 (consistent with the rank-1 sieve, 1.2e25).
  - C_13 via E12: the enumeration finds t = 77/18 at (0,-1) and (1,1), t = 0 at (0,0), (+-1,0), t = oo at (0,0)+T1
    and (1,0)+T1. The sieve left 440 residues modulo 2.9e11; my first report of the explained modulus was wrong
    (a greedy search gave M' = 16); rerun with the exact search (chain7).
- 01:15 C_13 sieve, corrected report (`sieve_c13.log`) [C]: every one of the 440 survivors is congruent to a found
  point modulo M' = 698377680 = 2^4 3^3 5 7 11 13 17 19 (exact search over the divisors of M). Hypothesis of
  pre-registration 13 confirmed. Control redone the same way: CTL-IV-0 238 on its rank-2 curve: M' = 13967553600.

## RESULTS (final table; details and certificates in the log above)

Status words: PROVED = a theorem given the cited software (PARI ellrank rank certificates, Sage saturation, and for
QC the lab's pipeline, whose zcert precision certificate and Omega completeness have not been run on these
closures). BOUND = "no further rational point with |n| below N" from the Mordell-Weil sieve [C: two independent
implementations, Sage and gp, same dependencies on ellrank and saturation, no QC]; H is the canonical height
h(G) N^2 on the named curve.
OPEN = not decided.

**No new 7-square.** Every rational point found on any curve or class is Bremner's square, a trivial grid (repeated
entries) or a zero-cell point.

| curve (genus 5) | what is PROVED | what stays OPEN | BOUND on any further point |
|---|---|---|---|
| CTL2-afh (afh-pencil line) | points with nonzero cells lie in 4 classes; classes -187 / 187 contain ONLY Bremner's square (QC, three independent primes, sieve cross-check) | classes 253 / -253 (contain the trivial grid; mixed ranks 2, 2, 1, 3) | canonical height >= 1.1e51 on the rank-1 curve (n = +-1 modulo 1.2e25) |
| CTL-IV-0 (anti-diagonal fibre 2/9) | 4 classes; 287 / 574 contain only the trivial grid (QC, two sextics each) | Bremner's classes 238 / 119 (ranks 3, 1, 1, 2) | height >= 9e50 (two rank-1 curves, each n = +-1 modulo 1.2e25) |
| CTL-IV-1 (middle column 3/4) | 8 classes; +-93 only the trivial grid (QC); +-1581 empty (rank 0) | Bremner's +-3 (ranks 2, 2, 1, 2) and the second trivial grid's +-51 (2, 2, 1, 2) | height >= 1.1e51 resp. 6.5e50 |
| CTL2-bfg (bfg-pencil line) | 4 classes (a/e); +-1794 only the trivial grid (QC, two sextics each) | Bremner's +-1326 (ranks 2, 2, 3, 2) | on the rank-2 curve ++: max(n1, n2) >= 1.9e10 in both implementations (Sage alone: 9.7e10), height >= 1.4e21 |
| C_13 (Bremner's lambda = 13 fibre) | nothing beyond the bound | everything: quotient ranks 2, 4, 3; rank J(G) >= 3, simple; Prym curves over biquadratic fields with bounds 6, 11, 6 | (n1, n2) on E12 congruent to a known point modulo 6983776800 (Sage and gp agree): max(n1, n2) >= 6.9e9, height on E12 >= 2.7e20; known points t = 77/18, 0, oo |

No curve is PROVED complete. The first statement of the wanted kind that IS proved: **on CTL2-afh, Bremner's square
is the only rational point in its class of the double cover** (the class is a rational square class d attached to
each point; local conditions leave four classes on the whole curve).

Independent checks: 1,064 local kills (brute force modulo p^k, no shared code); 12 + 44 QC closures replayed in
plain Python (model and pull-back); 96 rank intervals recomputed by gp 2.19; the headline QC closure repeated with
p = 41 and with p = 61, 73; the sieve returns exactly the QC list on the QC-closed classes; every known point lies
in a surviving class; generators fully saturated wherever a sieve or enumeration uses them.

**Neighbouring fibres (pilot, all 331 fibres (m, n) with m <= 40 of the "fix one triangle" fibration).** 150 mirror
pairs of locally soluble classes that are not the trivial grid's. One is Bremner's. Of the other 149: 101 are
empty by a rank-0 Prym curve, 23 by QC, the rest by the Mordell-Weil sieve (rank 1 or 2), except the pairs listed
as unresolved in `pilot_summary.txt` (final: 17 by the sieve, 8 unresolved because no generator of their Prym
curves could be computed). Bremner's class is the ONLY non-trivial class with a rational point among the 142
decided ones. **86 of the 331 fibres are completely determined** (pre-registration 14): every non-trivial class
empty and the trivial pair QC-closed with only the trivial grid. Beyond m = 40 (fast scan, 922 fibres): no proper
point; the three further classes with all four Prym ranks >= 2 are proved empty by the two-dimensional sieve.
- 01:21 **Pilot, final status of the non-trivial classes** (`pilot_summary.txt`) [C]. 150 mirror pairs: 1 Bremner's;
  101 empty by a rank-0 Prym curve; 23 empty by QC; 17 empty by the Mordell-Weil sieve (rank 1 or 2; this includes
  (29,26), the class with all four ranks >= 2, and (39,20)); **8 unresolved**: fibres (28,15), (33,8), (33,28),
  (34,25), (35,4), (35,16), (35,24), (36,35). On these the Prym curves have rank 1 or 2 but ellrank (effort up to 6)
  returns no generator, the lab's QC pipeline stops for the same reason, and a Heegner point overflows the PARI
  stack: the generators are large. Nothing was found in them by the |n| <= 12 search (which needs the generator),
  so for these eight the only statement is "locally soluble, not decided". `chain6.sh` was stopped after 23 of 52
  attempts (each fails in seconds to minutes); CPU spent on it about 4 minutes.
  Hypothesis of pre-registration 11: confirmed where decided (every decided non-trivial class other than Bremner's
  is empty); 8 pairs not decided.

## Pre-registration 14 (01:24): fibres of the pilot that the method determines completely

**Mechanism.** A fibre is completely determined when every non-trivial mirror pair is proved empty (done above) and
the trivial pair is closed by QC with pull-back = the trivial grid only. `pilot_follow_triv.py` exports one sextic
per trivial class with a (1,1) pair (178 classes), `qcz.sage` (120 s cap each, 25 min in all), `qc_pull.py`,
`fibres_done.py`.
**Hypothesis.** About a quarter of the 331 fibres (the pilot's count of fibres with only closable classes was 83)
come out with C(Q) = {trivial grid} (plus zero-cell points). Refuted by a non-trivial point in a trivial class
(a new 7-square: exact check, report at once).
**Why it matters here.** It measures what the double-cover method does on the lab's open diagonal fibres, and it is
the control that the method produces complete answers on curves of exactly the shape of CTL-IV-0.
**Budget.** 25 core-minutes.
- 01:27 **Rows on E_n, larger box** (`robertson7b.gp` -> `robertson7b.txt`, 390 s) [C]. ALL squarefree n <= 19999 (no
  root-number filter), coefficients up to 12 (rank 1), 6 (rank 2), 3 (rank 3), 2 (rank 4): 3,675 curves with a
  generator found by ellrank (rank found 1: 2,896; 2: 746; 3: 33), 103,059 doubled points, 6,542,694 ordered
  pairs, both row patterns, any of the three cells of the third row a square. **Exactly one hit: Bremner's square
  (n = 154). NEW: 0.** Hypothesis of pre-registration 10 confirmed in this box. Limits as stated there (generators
  as returned by ellrank at default effort; curves on which it finds none are not searched; only layouts with two
  full rows).
- 01:47 **Fast scan** (`fastscan.py 100 1200 41` -> `fastscan_41_100.jsonl`, `fastscan.log`; 1,211 s) [C]. The next 922
  fibres in the order of m^2 + n^2 (m from 41, up to (68,57); the cap of 1,200 s stopped it there, 1,709 were
  listed). Locally soluble classes per fibre: 2 on 582 fibres, 4 on 293, 8 on 46, 16 on 1. Extra (non-trivial)
  classes: 876 on 340 fibres; 608 are killed by a rank-0 Prym curve; 268 (on 124 fibres) are alive. On the 736
  rank-1 Prym curves of the alive classes no x(nG + T), |n| <= 12, is a point of its class. **No proper point.**
  Three mirror pairs have all four certified ranks >= 2: (41,40) 595 / 1190, (45,44) 1314797 / 2629594, (61,16)
  305 / 610; sent to the two-dimensional sieve (`chain10.sh`). The other alive classes were not followed up (no QC,
  no sieve): for them the statement is only "no point at |n| <= 12 on their rank-1 curves".
  Together with the pilot: 1,253 fibres (all with m <= 40, and 922 beyond), no proper point other than Bremner's.
- 01:52 `chain10.sh`, first part [C]: the three extra classes of the fast scan with all four Prym ranks >= 2 are
  **PROVED EMPTY** by the two-dimensional sieve (`mk_rec.py` -> `mixed_fast.jsonl`; `sieveR_41_40_+1+1.log`: no
  survivor modulo 144; `sieveR_45_44_-1+1.log`: none modulo 192; `sieveR_61_16_+1+1.log`: none modulo 336;
  generators fully saturated, heights up to 47.8). With (29,26) that makes four fibres on which a non-trivial
  class is locally soluble everywhere and has all four Prym ranks >= 2, i.e. looks more promising than Bremner's
  own class (3, 1, 1, 2) by every local and rank count, and yet has no rational point: a Mordell-Weil sieve
  obstruction that the local conditions do not see.
- 02:10 **Pre-registration 14, result** (`chain9.sh`: `qc_pilot_triv.log`, `qc_pull_pilot_triv.txt`, `fibres_done.txt`)
  [C, lab QC pipeline]. All 178 trivial classes with a (1,1) pair: CLOSED, 178/178 replayed, every pull-back is the
  trivial grid (356 w-values) and nothing else. With the non-trivial classes: **86 fibres of the 331 have C(Q)
  completely determined: only the trivial grid** (plus zero-cell points). Hypothesis confirmed (predicted 83; three
  more because the sieve closed non-trivial classes that have no (1,1) pair). These are complete determinations
  of genus-5 curves of exactly the shape of CTL-IV-0, by the same pipeline; on CTL-IV-0 itself the same pipeline
  leaves Bremner's class.
- CPU for the whole session: about 3.0 core-hours (one core, nice 10). The longest pieces: pilot 14 min, fast scan
  20 min, the Simon attempts 17 min, the scans 25 min, QC about 20 min, sieves about 40 min, row searches 9 min.
  Second processes: none for computations; a few log-parsing one-liners (milliseconds) ran while a job was active,
  and once I started a job with a shell `&` instead of the background runner and killed it by PID a minute later.

## Corrections and added checks after review (02:15 onwards)

- **Rank-0 closures of the pilot and the fast scan lacked the torsion step.** `pilot.py` and `fastscan.py` marked a
  class RANK0 as soon as one mixed curve had rank bound 0; that closes the class only if all rational points of
  that quartic are known and none lies in the class. `rank0_check.py` -> `rank0_check.txt` [C]: for all 202 + 608
  RANK0 classes the rank-0 Jacobian has torsion of order exactly 2, the quartic has exactly 2 rational points
  (its two rational Weierstrass points, which are zero cells), and no point of the class. 810/810 confirmed; the
  counts "101 pairs empty by rank 0", "608 killed" and "86 fibres completely determined" stand.
- **The sieves had one implementation.** `sieve_replay_lib.gp` + `mk_replay.py` -> `sieve_replay.gp` ->
  `sieve_replay.txt`: an independent re-implementation in gp 2.19 (own construction of the curve from the quartic,
  own generators by ellrank + ellsaturation, own torsion, own map to x, own allowed residues and survivor
  bookkeeping; nothing read from the Sage logs), run on every class for which a Sage sieve log has a result;
  compared by `compare_replay.py` (numbers in the last log entry). C_13: `sieve_c13_replay.gp`.
- **C_13 point list.** `sieve_c13.sage` mapped the point (-a2, 0) of E12, where the inverse map
  t = 2 e0 (X + a2)/Y is 0/0, to t = 0, so the first run listed three group elements at t = 0. Two are right (the
  base point (0, e0) and (0, -e0)); the third is a point of E12 with another t (computed along the curve:
  t = 2 e0 (a3 - a1 a2)/(a2^2 + a4)), not a point of C_13. Both scripts corrected and rerun; the bound in the
  RESULTS table is replaced by the rerun's.
- **QC controls that were vacuous.** 41 of the pilot's 44 non-trivial QC closures have no known point (K0 empty), so
  the pipeline's K0 control tested nothing there. Cross-check available: the rank-1 sieve is independent of QC;
  on the classes where both ran they agree (see the comparison below).
- **Status of approach (f).** Only the divisor identity is proved. That the height difference takes finitely many
  values on rational points is a sketch by analogy with the bielliptic genus-2 case, not checked.
- **Limits of the pilot and the fast scan** (restated in one place): the |n| <= 12 generator search uses ellrank's
  points without saturation; 8 mirror pairs of the pilot are unresolved; the 268 alive extra classes of the fast
  scan were not followed up except the three with all ranks >= 2; local tests use primes below 200 only (this
  can only leave too many classes, never too few).
- **Headline.** The closure of class -187 on CTL2-afh rests on the lab's QC pipeline (zcert and completeness of Omega
  not run by me). Independent of QC: on both rank-1 curves of that class the sieve leaves n = +-1 modulo
  M = 12272216236814146957344000, in Sage and in the gp replay.
- 02:20-02:40 **Checks added after review, results** [C].
  - `rank0_check.py`: 810/810 rank-0 closures confirmed (torsion order 2, two rational points, none in the class).
  - `sieve_replay.txt`, `sieve_replay2.txt`, `compare_replay.txt`: the gp re-implementation agrees with the Sage
    sieves on every class: 48 log/replay pairs (31 empty, 17 with points), 0 mismatches. On 6 further classes gp's
    own ellrank found no generator; with the generator from the Sage log (checked by gp to lie on the curve, to
    have infinite order, rank bound 1 over the isogeny class, saturated by gp) all 6 are EMPTY in gp too. So every
    "proved empty by the sieve" of the pilot and of the fast scan has two implementations, and every rank-1 bound
    is reproduced exactly: n = +-1 modulo 12272216236814146957344000 on CTL-IV-0 238 (both curves), CTL-IV-1 -3 and
    51, CTL2-afh 253 and -187 (both curves), CTL2-bfg 50635, CTL-IV-0 574.
    Rank-2 classes with a point, gp (smaller prime pool) / Sage: CTL-IV-0 238: 3.5e9 / 1.4e10; CTL2-afh 253: 4.9e10 /
    2.9e11; CTL2-bfg -1326 on ++: 1.96e10 / 9.8e10, on --: 8.6e6 / 9.8e10. The table uses the smaller of the two.
  - C_13 rerun with the corrected inverse map (`sieve_c13.log`): the point (-a2, 0) of E12 has
    t = 594724072/137522451, where Q1 and Q2 are squares and t^2 + 4 is not: not a point of C_13. Points of C_13 with
    |n_i| <= 10: t = 77/18 at (0,-1) and (1,1), t = 0 at (0,0) and (1,0), t = oo at T1 and (1,0) + T1. Survivors: 368,
    every one congruent to a found point modulo M' = 6983776800 = 2^5 3^3 5^2 7 11 13 17 19.
    `sieve_c13_replay.gp` (gp, same prime pool rule): 368 survivors, the same M' (with a pool half the size, kept as
    `sieve_c13_replay_cap20000.txt`: M' = 1081080). So: any rational point of C_13 other than t = 77/18, 0, oo
    has max(|n1|, |n2|) >= 6983776799 on E12, canonical height >= 2.7e20.
  - `omega_check_bc.sage` (the highgenus lane's consistency check) on the two CTL2-afh sextics: every exact W_q
    value lies in the naive candidate lists (all-in-naive True for d = 187 and d = -187). Consistency only;
    completeness of Omega and zcert remain not run.
