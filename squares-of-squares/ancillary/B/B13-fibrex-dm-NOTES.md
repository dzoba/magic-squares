# FIBREX / dm: Dem'yanenko-Manin on the repeated elliptic factors of C_r (Claude, 2026-10-26)

PRIVATE magic-square lane. Nothing here goes public; no one was contacted.

Markers: [P] proved here (argument written out) or by a cited theorem; [C] exact computation (Sage 10.9, PARI/GP,
eclib), rigorous given the trusted software of section 7; [E] estimate or empirical; [H] judgement.

No non-degenerate rational point and no 7-, 8- or 9-square appeared anywhere in this work.

## 0. Summary

1. **The fourfold coincidences are exact over Q(r)** [P, C]. On the common model E_r: Y^2 = X(X-2)(X-1-a)
   (a = 1-u = B^2) the four quotient maps are X = 1-v (123), 1+v (125), a-v (156), a+v (234). E_125 = E_123 and
   E_234 = E_156 literally (same Weierstrass polynomial; v -> -v swaps the maps), and E_123 -> E_156 is the
   translation (X, Y) -> (X+u, Y). The class 124 is the same with b = 1+u in place of a (it is the 123 class at -r).
   The 12 twofold classes are all v -> -v pairs.
2. **The four maps are independent** [P] (distinct characters of the deck group), with degree pairing
   <f_i, f_j> = 32 delta_ij on C_r. At the level of heights, three of the six cross terms are O(1) (the pairs whose
   "difference character" is a conic: 123/125, 123/234, 125/156) and three are not (123/156 and 125/234 through
   E_2356 ~ E_1345, 156/234 through the genus-2 curve Y). For 123/156 the obstruction is the class of
   (inf+) - (inf-) on E_2356, which has infinite order [C] at every r tested.
3. **The DM bound, fully explicit and uniform in r** [P]. If rank E_r(Q) <= 3 then every P in C_r(Q) with
   v != 0, +-u/2 satisfies H(P) <= lambda_max(C)/(1 - phi/2), where H(P) = log max(w, t_1..t_6) is the height of P
   in the integral model of section 1, C is an explicit 4x4 matrix of Silverman constants and coefficient sizes,
   and phi/2 = 0.809 comes from the three non-O(1) cross terms, which form a path (bounded by H/2 + c each from a
   degree-6 representation). Analytically: **H(P) <= 251.3 log n + 209.2** (r = m/n canonical), equivalently
   h(v) <= 506.7 log n + 420. The bound is of the form c1 h(r) + c2. Checked against all 43 per-fibre bounds.
4. **Fibre 14/43 is closed** [C]: C_{14/43}(Q) lies over v = 0 only. Two independent proofs (class 123 and
   class 124, both rank exactly 3). Validated first on 5/8 (closed by QC): the method returns exactly v = 0.
5. **All 24 open fibres where a fourfold class has certified rank <= 3 are closed** [C], including 37/38 (now
   without Magma). A two-map version on the twofold class {136, 245} (rank 1) also closes 29/60 (validated on
   1/36). **New floor: no 9-square has a diagonal parameter of height <= 46** (first open fibre 16/47).
   Open at height <= 100: **16/47, 57/88** (from 28 before this work; 28/69 closed in section 8).
   Heights 101-200 (section 9): 6116 fibres, 7 open (first at height 113). The floor stays at 46 (16/47).
   Correction to the brief: besides 16/47 and 57/88, also 29/60 (ranks 5, 4) and 28/69 (4, 5) have both fourfold
   classes of rank >= 4.
6. **Four fibrations** [P, C]: yes, Y carries four genus-49 fibrations (diagonal u, anti-diagonal v, middle row
   u - v, middle column u + v). **No automorphism of the plane arrangement exchanges a diagonal with a middle line**:
   the projective automorphisms of the 9 cell lines are exactly D4 (8 elements, computed), which preserves
   {diagonals} and {middle lines}. The middle-row fibre M_w has a different quotient structure: 16 twofold classes
   and **no fourfold class** (5 test values), so the DM route of this note does not transfer to middle-line
   parameters, and the height floor applies to the two diagonal parameters only.

## 1. Setting and the integral model

r = m/n canonical (PLAN.md section 2), g = m^2+n^2, al = n^2+2mn-m^2, be = n^2-2mn-m^2, so A = al/g, B = be/g,
a = B^2, b = A^2, u = (al^2-g^2)/g^2. Cells f1..f6 = 1+v, 1-v, a+v, b-v, a-v, b+v (common.gp).

[P] Put V = g^2 v = P/w0 in lowest terms, w0 > 0. Then g^2 f_k(v) = (c_k^2 w0 + sg_k P)/w0 with
(c_k) = (g, g, be, al, be, al), (sg_k) = (+,-,+,-,-,+). Each numerator is coprime to w0 and the ratio is a rational
square, so w0 = w^2 and c_k^2 w^2 + sg_k P = t_k^2 with integers t_k >= 0 (one sign choice; the others change the
images below by signs only). So a point of C_r(Q) is an integer tuple (w > 0, t_1..t_6 >= 0, P), gcd(P, w) = 1,
with t_k^2 = c_k^2 w^2 + sg_k P; gcd(t_k, w) = 1. Define **H(P) := log max(w, t_1, ..., t_6)**.

Class 123, integral model E: y^2 = x(x - 2g^2)(x - g^2 - be^2) (x = g^2 X, X = 1 + X_123):
Q1 = (t2^2/w^2, t1t2t3/w^3) [123], Q2 = (t1^2/w^2, t1t2t5/w^3) [125], Q3 = (t5^2/w^2, t1t5t6/w^3) [156],
Q4 = (t3^2/w^2, t2t3t4/w^3) [234]. Class 124: E': y^2 = x(x - 2g^2)(x - g^2 - al^2), Q = (t1^2, t1t2t4),
(t2^2, t1t2t6), (t4^2, t1t3t4), (t6^2, t2t5t6) over (w^2, w^3). In cell terms: the X-coordinates of the four images
are the four cells c, g, d, b (class 123), and E is the curve on which "cell times its opposite times a third cell
is a square". Each identity Y^2 = cubic(X) is checked modulo the ideal of C in `dm.sage` [C].

## 2. Task 1: isomorphisms, independence, pairing

**Isomorphisms over Q(r)** [C, symbolic; `iso_sym.gp` -> `out/iso_sym.out`]. With common.gp's models
(cubic quotient S: Y^2 = prod (X - c e_j), X = c v, c = prod lcf):
- E_125 = E_123 and E_126 = E_124 (identical polynomials); E_234 = E_156 and E_256 = E_134 (identical).
- E_123 -> E_156: (X, Y) -> (X + u, Y), u = 4r(1-r^2)/(1+r^2)^2; E_124 -> E_134: (X, Y) -> (X - u, Y).
  Both are equalities of Weierstrass polynomials p_156(X + u) = p_123(X) in Q(r)[X].
- The images of v: Y^2 = f1f2f3, f1f2f5, f1f5f6, f2f3f4 at X = 1-v, 1+v, a-v, a+v on Y^2 = X(X-2)(X-1-a), and
  f1f2f4, f1f2f6, f1f3f4, f2f5f6 at X = 1+v, 1-v, b-v, b+v on Y^2 = X(X-2)(X-1-b): all identities in Q(r)[v].
- The class-124 model is the class-123 model at -r (u -> -u) [C].
- Where they come from [P]: v -> -v permutes f1..f6 exactly (1<->2, 3<->5, 4<->6), giving all 12 twofold pairs and
  123~125, 156~234, 124~126, 134~256. The extra identification 123~156 is the translation v -> v + u, which sends
  (f1, f2, f3) to (f6, f5, f1) (and f4 to f2) but does not preserve all six f's, so it is not an automorphism of C_r.
  It is the magic-square shift of the cell lattice.
- `../uniform/repeats.gp` re-run: no further isogenies among the 37 quotients (19 isogeny classes = 19 iso classes).

**Independence** [P]. The deck group G = (Z/2)^6 acts on H^0(C_r, Omega) and the pull-back of the invariant
differential of E under f_S lies in the chi_S-eigenspace. If sum n_i f_i = 0 in Hom(J(C_r), E), then
sum n_i f_i^* omega = 0; the four vectors lie in four distinct eigenspaces (123, 125, 156, 234 are distinct
characters) and are non-zero, so all n_i = 0. The translations used to identify the targets do not change the
pull-back of omega.

**Degree pairing** [P]. d_ij = (deg(f_i + f_j) - deg f_i - deg f_j)/2 = (1/2) tr(f_i* f_j^*). For S != S', the
subgroups ker chi_S, ker chi_S' generate G, so f_i* f_j^* factors through J(C_r/G) = J(P^1) = 0. Hence
<f_i, f_j> = 32 delta_ij (deg(C_r -> C_r/ker chi_S) = 32). The four characters are linearly independent in
F_2^6, so the subcover they define is a (Z/2)^4 cover of P^1.

**Cross terms at the level of heights** [P + C]. With f_i^*(O) = H_C (the divisor over v = infinity, i.e. w = 0) for
all four maps, (f_i +- f_j)^*(O) = 2H_C + D_ij^{+-} with D_ij in Pic^0(C_r). D_ij is pulled back from the third
quotient of the (Z/2)^2-subcover with characters S_i, S_j, whose character is S_i xor S_j:
| pair | S_i xor S_j | third quotient | x(Q_i +- Q_j) as F/G in (t, w) |
|---|---|---|---|
| 123, 125 | 35 | conic | degree 4 (shared t1 t2; D = t3 +- t5) |
| 123, 234 | 14 | conic | degree 4 (shared t2 t3) |
| 125, 156 | 26 | conic | degree 4 (shared t1 t5) |
| 123, 156 | 2356 | E_2356 | degree 6 |
| 125, 234 | 1345 | E_1345 = sigma(E_2356) | degree 6 |
| 156, 234 | 123456 | Y (genus 2, J ~ E+ x E-) | degree 6 |
For the conic pairs D_ij = 0, so <Q_i, Q_j> = O(1). For 123/156, x(Q1 +- Q3) = A(v) -+ (2/u^2) f1(v) omega with
omega^2 = f2f3f5f6 (functions on E_2356, poles 3 inf+ + inf- and inf+ + 3 inf-), so <Q1, Q3> = c <R', delta> + O(1)
with R' the image of P in E_2356(Q) and delta = [(inf+) - (inf-)]; delta has infinite order at r = 1/2, 2/3, 5/8,
14/43, 22/57, 3/10 [C, `probe_inf.gp` -> `out/probe_inf.out`; same for 1345, 1456, 2346]. So these cross terms are
genuinely of size sqrt(H), not O(1). The bound in section 3 does not need their exact form.

## 3. Task 2: the explicit DM height bound [P]

Notation: hS = canonical height in Silverman's normalisation (hS ~ h(x)/2; Sage's P.height() = 2 hS, checked:
h(x(40P))/1600 vs height(P) in every run); <,> the associated pairing; h(x) = log max(|num|, |den|).

**Ingredients.**
1. Silverman 1990 (Math. Comp. 55, Thm 1.1), for the integral model E (not necessarily minimal):
   -mu_low <= hS(Q) - h(x(Q))/2 <= mu_up, mu_low = h(j)/24 + mu(E) + 0.973, mu_up = mu(E) + 1.07,
   mu(E) = h(Delta)/12 + h_inf(j)/12 + h_inf(b2/12)/2 + log(2*)/2. (Sage's `silverman_height_bound` uses the same
   formula with Bremner's 0.961; 0.973 is the more conservative.) Sanity check [C]: on every enumerated point of every
   run, hS - h(x)/2 lies inside [-mu_low, mu_up].
2. Diagonal. x(Q_i) = t_k^2/w^2 in lowest terms, so h(x(Q_i))/2 = log max(t_k, w). From |P| <= max(t_k^2, c_k^2 w^2)
   and t_j^2 <= c_j^2 w^2 + |P|: H - eps_k <= log max(t_k, w) <= H, eps_k = (1/2) log(max_j c_j^2 + c_k^2 + 1).
   Hence H - alpha_i <= hS(Q_i) <= H + mu_up, alpha_i = eps_k + mu_low.
3. Sums. x(Q_i +- Q_j) = F/G with F, G integer forms of degree d in (t, w) (d = 4 or 6 as in the table; each identity
   F G0 = F0 G with the generic addition formula F0/G0 is checked modulo the ideal of C). If G(t, w) != 0:
   h(x(Q_i +- Q_j)) <= d H + log L, L = max(sum|coeff F|, sum|coeff G|), so hS(Q_i +- Q_j) <= (d/2) H + b_ij,
   b_ij = (1/2) log L + mu_up. G vanishes only at v in {0, +u/2, -u/2} (computed by elimination; all in N_r; only
   v = 0 lies on C_r, checked in every run).
4. Cross terms. From 4<Q_i,Q_j> = 2hS(Q_i + Q_j) - 2hS(Q_i) - 2hS(Q_j) = 2hS(Q_i) + 2hS(Q_j) - 2hS(Q_i - Q_j):
   |<Q_i, Q_j>| <= ((d_ij - 4)/4) H + (b_ij + alpha_i + alpha_j)/2.
5. Gram. Let G(P) = (<Q_i, Q_j>). If rank E(Q) <= 3, G(P) is singular. For a unit vector a,
   a^T G a >= H (1 - lambda_max(B)) - lambda_max(C), where B_ij = (d_ij - 4)/4 (1/2 on the path 123-156-234-125,
   0 elsewhere; lambda_max(B) = phi/2 = cos(pi/5) = 0.8090) and C is the non-negative matrix C_ii = alpha_i,
   C_ij = (b_ij + alpha_i + alpha_j)/2 (lambda_max(C) <= max row sum).

**Theorem (DM bound).** Let r = m/n be a fibre with rank E_r(Q) <= 3 (class 123) or rank E'_r(Q) <= 3 (class 124).
Every P in C_r(Q) with v not in {0, u/2, -u/2} satisfies
    H(P) <= lambda_max(C) / (1 - phi/2) <= 5.236 * max_i row_i(C),
and then hS(Q1(P)) <= that + mu_up, and h(v) <= 2 H(P) + log(1 + g^2).
Per-fibre values: 522 (5/8), 827 / 847 (14/43, classes 123 / 124), 862-1038 for the other fibres (`out/dm_*.out`).

**Uniformity** [P]. With 0 < m < n: g, |al|, |be| < 2n^2; the roots 0, 2g^2, g^2 + c^2 of E are < 8n^4 and their
difference |g^2 - c^2| < 4n^4; so log|Delta| < 24 log n + 13.87, h(j) < 24 log n + 22.88 (c4 < 2^11 n^8),
h_inf(b2/12) < 4 log n + 1.67, mu(E) < 6 log n + 4.25, mu_low < 7 log n + 6.18, mu_up < 6 log n + 5.32,
eps_k < 2 log n + 1.05, alpha < 9 log n + 7.22, L <= 4|a2| + 12 < 64.75 n^4, b < 8 log n + 7.41,
C_ij < 13 log n + 10.92, row sums < 48 log n + 39.96. Hence
    **H(P) <= 251.3 log n + 209.2,  hS(Q1(P)) <= 257.3 log n + 214.5,  h(v) <= 506.7 log n + 420**
for every fibre where a fourfold class has rank <= 3. All 43 per-fibre bounds are below this line [C]. It is of the
form c1 h(r) + c2 with h(r) = log n. What is not uniform: the rank condition and the generators (section 5).

Relation to the templates: the argument is the classical Dem'yanenko-Manin quadratic-form argument made explicit
with elementary height inequalities and Silverman's bounds. I did not read Kulesz (1999) or Hernandez
(arXiv:2510.17791) for this; their families have two maps related by an automorphism (our O(1) case). The new point
here is that three of our six cross terms are not O(1), and a crude bound (H/2) suffices because they form a path.

## 4. Task 3: implementation and fibre 14/43 [C]

`dm.sage M N CLS` (fourfold classes) and `dm2.sage` (general: any list of cubic maps with x = X(t,w)/w^2, used for
twofold classes {S, sigma S}). Steps: (i) verify the maps and the F/G representations modulo the ideal of C;
(ii) exceptional v; (iii) Silverman constants, B, C, the bound; (iv) rank: PARI `ellrank` over every curve of the
isogeny class (upper bound = min), generators (mwrank proved, else PARI points), saturation on the minimal model with
`max_prime=-1` (Sage) and eclib `saturate(max_prime=-1)` success flag; torsion; (v) every lattice vector with
Sage height <= 2 (Hmax + mu_up) by `qfminim` (flag 2, bound inflated by 1e-9 relative + 1e-6), times every torsion
point; (vi) 2-descent coset filter: Q1 has (x - e1, x - e2) = (square, -square) (class 123), so only lattice points with
that descent image are kept (exact homomorphism to (Q*/Q*^2)^2; for t_k = 0 the v are checked directly);
(vii) each survivor and its negative: v = 1 - x/g^2 (or from x in general), test all six f_k(v) squares.
Controls in every run: all v in N_r where Q1 is a non-2-torsion rational point are found; Silverman sanity check.
Completeness of `qfminim` [C]: the number of vectors matches the ellipsoid volume (4 pi/3) B^(3/2) / (2 sqrt(det)):
14/43 class 123: B = 1689.5, det = 144.02, predicted 12,120, returned 12,125; 5/8: B = 1066.2, det = 56.06,
predicted 9,739, returned 9,737. So the call returned all vectors (no default cap).

**Validation.** 5/8 (closed by QC, class 123 rank 3): H <= 522, 9,737 lattice vectors, 1,215 candidates after the
descent filter, result v = 0 only, control v in {0, 6240/7921} found. 1/36 (closed by QC; two-map version on
{136, 245}, rank 1): result v = 0 only.

**Fibre 14/43** (`out/dm_14_43_123.out`, `out/dm_14_43_124.out`; repeated by `dm2.sage`):
| class | E | rank (ellrank, isogeny class) | generators | H bound | lattice vectors | after descent | result |
|---|---|---|---|---|---|---|---|
| 123 | y^2 = x(x-2g^2)(x-g^2-be^2), g = 2045 | [3,3] | mwrank proved, saturated, regulator 144.02 | 827.1 | 12,125 | 1,519 | v = 0 |
| 124 | y^2 = x(x-2g^2)(x-g^2-al^2) | [3,3] | mwrank proved, saturated, regulator 366.15 | 847.3 | 7,877 | 983 | v = 0 |
Both W = -1. Torsion Z/2 x Z/2 on both. **Theorem [C]: C_{14/43}(Q) lies over v = 0; no 9-square has a diagonal
parameter 14/43**, by two independent arguments. Run time about 3 s each.

## 5. Task 4: the other open fibres [C]

`jobs.txt`, `run_all.sh` (xargs -P 4, nice 10; load stayed below 6). Ranks recomputed in each run.
| fibre | class(es) that close it (rank) | fibre | class(es) that close it (rank) |
|---|---|---|---|
| 37/38 | 123 (3), 124 (3) | 41/84 | 123 (2), 124 (3) |
| 14/43 | 123 (3), 124 (3) | 69/86 | 123 (3), 124 (3) |
| 41/46 | 123 (3) | 29/88 | 124 (3) |
| 48/49 | 123 (3), 124 (3) | 81/94 | 123 (3) [124: rank [3,3] but only 2 points found] |
| 33/50 | 123 (3), 124 (3) | 31/96 | 123 (3), 124 (3) |
| 49/60 | 123 (3) | 24/97 | 123 (3), 124 (3) |
| 26/61 | 123 (3), 124 (3) | 80/97 | 123 (3), 124 (3) |
| 44/71 | 123 (2), 124 (3) | 84/97 | 124 (3) |
| 71/72 | 123 (3), 124 (3) | 47/98 | 123 (3), 124 (3) |
| 72/73 | 123 (2) | 14/99 | 123 (3), 124 (2) |
| 45/74 | 123 (3) | 29/60 | two-map {136, 245} (1), `dm2.sage` |
| 12/77 | 123 (3), 124 (2) | | |
| 11/84 | 123 (3), 124 (2) | | |
| 25/84 | 123 (3), 124 (2) | | |
Every run: result v = 0 only, NONDEGENERATE empty, controls passed, Silverman sanity check passed, exceptional v on
C only v = 0. 17 fibres have two independent proofs (both classes). 41/84 (QC wall cap) is closed here.

**New floor.** Fibres of height <= 46 not closed before this work: 37/38 (Magma rank bound), 14/43, 41/46. All three
are now closed by DM using PARI/eclib only. **No 3x3 magic square of nine distinct squares has a diagonal parameter
of height <= 46** [C, QC + DM], and the Magma dependency of RESULTS.md section 13 is gone. First open fibre 16/47.
At height <= 100 the open fibres after section 5 were 16/47, 28/69, 57/88 (28/69 since closed, section 8):
- 16/47, 57/88: both fourfold classes rank 4; no twofold class with certified rank <= 1.
- 28/69: fourfold ranks 4, 5; the twofold quartic class {1356, 2345} has rank [1,1]. **Closed in section 8.**

## 6. Task 5: the four fibrations [P, C]

- [P] Cells (e = 1): a = 1+u, b = 1-u-v, c = 1+v, d = 1-u+v, f = 1+u-v, g = 1-v, h = 1+u+v, i = 1-u. The four lines
  through the centre are 3-term APs of squares with middle e: diagonal (a, e, i) with step u, anti-diagonal (c, e, g)
  with v, middle row (d, e, f) with u - v, middle column (b, e, h) with u + v. Each gives a point of A^2 + B^2 = 2 and
  a parameter r_j with the same parametrisation. The Claude report's claim is right: **Y has four maps to the
  r-line**, and each fibre is a (Z/2)^6 cover of P^1 branched at 7 points, genus 49.
- Middle-row fibre in our coordinates: fix w := u - v = u(r_row), free z := u + v. The six conditions are
  1 -+ z (b, h), 1 +- (z+w)/2 (a, i), 1 +- (z-w)/2 (c, g): branch points z = +-1, -w +- 2, w +- 2, and infinity.
  (Diagonal fibre: v = +-1, u +- 1, -u +- 1.) The middle column is the same with the roles of rows and columns swapped.
- [C] `fourfib.sage` -> `out/fourfib.out`: the projective automorphisms of P^2 permuting the 9 cell lines are exactly
  8 (D4). All fix the centre line and map {diag, anti} to itself and {row, col} to itself. **None exchanges a
  diagonal with a middle line.** [P] Any automorphism of Y that normalises the deck group descends to such a map
  (Y/G = P^2, branch locus the 9 lines). Automorphisms of Y not normalising G are not ruled out [H: none expected].
- [C] `rowfib.gp` -> `out/rowfib.out`, r0 in {5/8, 14/43, 22/57, 2/9, 1/2}: the 35 genus-1 quotients of the middle-row
  fibre M_w fall into 19 Q-isomorphism classes (16 pairs from the reflection z -> -z, i.e. a<->g, b<->h, c<->i, and 3
  singletons) with **no fourfold class**; the diagonal fibre has 17 classes (2 fourfold, 12 pairs, 3 singletons).
  The same sizes hold for Q-isogeny classes (ellisomat), which is the invariant that matters for multiplicities in
  J: diagonal [4, 4, 2 x 12, 1 x 3], middle row [2 x 16, 1 x 3] at all five values.
  So the fourfold DM route is specific to the diagonals. On middle-line fibres only the two-map version
  (a twofold class of rank <= 1) is available. Both diagonals of a 9-square are covered by the floor (each is a
  diagonal parameter); the two middle-line parameters are not.

## 7. Trusted software, what is not verified, next steps

Rank hypothesis without GRH [C, `rank_full2.gp` -> `out/rank_full2.out`]: in each isogeny class exactly one curve has
full rational 2-torsion, and there the 2-descent uses no class groups. In 41 of the 42 fourfold runs (and for P136 on
29/60) the upper bound used is already attained on that curve. The exception is 41/84 class 123 (bound 2 only on a
curve with a single 2-torsion point; 4 on the full one), but 41/84 is also closed by class 124, whose bound 3 is
attained on the full-2-torsion curve. So every closed fibre has a proof whose rank bound is unconditional.

Trusted: PARI `ellrank` upper bounds (2-descent over the isogeny class), `ellisomat`, `qfminim` (floating, flag 2,
with margin); eclib/mwrank generators and `saturate(max_prime=-1)`; Sage exact arithmetic, Groebner reduction and
elimination; Silverman's Theorem 1.1 for a non-minimal integral model (as stated in the paper; Sage applies the same
formula to the given model). Proved here: the parametrisation of C_r(Q) by (w, t, P), the height inequalities,
the Gram argument, the uniform constants.

Environment note: during the final checks the data volume had about 120 MB free (100% used); the files here total
about 300 KB, so the shortage comes from elsewhere.

Not verified independently: no second implementation of `dm.sage`; no referee. The argument is short, so a Codex
referee of `dm.sage` plus section 3 would be cheap. The bound in section 3 used mu_low with 0.973, not the 0.961
correction.

Next steps [H]: (1) [done, section 8: degree-6 representation for quartic classes; 28/69 closed]; (2) the
remaining 16/47 and 57/88 need a rank-<= 3 class or another method (bielliptic QC has no rank-(1,1) pair there);
(3) heights 101-200: route (i) + QC + DM should leave few fibres; the DM step costs seconds per fibre;
(4) for a uniform theorem, DM needs rank <= 3 on a fourfold class for every r, which is a Selmer statement of the
same kind as uniform/NOTES.md section 6 and is not available.

## 8. Quartic twofold classes; 28/69 closed; 16/47 and 57/88 (second brief, 2026-10-26)

`dmq.sage` (new; dm.sage and dm2.sage unchanged) runs the two-map DM on a twofold class {S, sigma S}, cubic (P) or quartic (Q).

**Degree-6 representation for quartic classes** [P, C]. For a 4-set S not fixed by sigma = (12)(35)(46), S contains one
full sigma-orbit and one element of each other orbit, so S cap sigma S is that orbit and is non-empty. Pick c in it.
With B_s = sg_s sg_c and alpha_s = c_s^2 - B_s c_c^2 (integers, non-zero) one has t_s^2 = alpha_s w^2 + B_s t_c^2 on C,
and sending the root of f_c to infinity gives the integral model
    E_S: y^2 = prod_{s in S - c} (x + B_s prod_{s' != s} alpha_s'),  x = K w^2/t_c^2,  y = K t_s1 t_s2 t_s3/t_c^3,  K = prod alpha_s.
sigma S contains c too, so its map has the same denominator t_c^2; it is moved onto E_S by the Q-isomorphism
E_{sigma S} -> E_S (x -> (x - r)/u^2; it exists because v -> -v identifies the two quotients). With a common denominator
the generic addition formula (dm.sage's F0/G0 with w replaced by t_c) has degree 6, so B = 1/2 as for the cubic P
classes. (The degree 12 noted earlier came from using different roots, t_1 and t_2, for the two maps.) Each map and each
F/G identity is checked modulo the ideal of C.

**Height inequalities for x = N/D** [P]. On C every X, Z^2 and t_k^2 is an integer linear form in (W, P), W = w^2. Since
gcd(W, P) = 1, gcd(N, D) divides |det(N, D)|. Let lam and Lam be the minimum and maximum over W >= 0 of
max(|N|, |D|)/max(W, |t_k^2|). This ratio of two piecewise-linear functions is monotone between break points, so it is
evaluated exactly at all break points and at W = 0. Then
    2H + log lam - log|det| <= h(x(Q)) <= 2H + log Lam,
so alpha_i = (log|det_i| - log lam_i)/2 + mu_low, and the enumeration bound is hS(Q_1) <= Hmax + (1/2) log Lam_1 + mu_up.
For the cubic P classes Lam = 1 (one of t_1^2 = g^2 W +- P is >= |P|), which is what dm2.sage uses. dmq.sage
reproduces dm2.sage's bound for 29/60 P136 exactly (H <= 158.0886). For the quartic classes Lam is about 1e11-1e14.

**Validation** [C] on fibres closed by QC (h100_results.jsonl status closed) with a rank-[1,1] quartic class:
1/48 Q1356, 1/60 Q1346, 1/68 Q1236, 1/70 Q1234; and P136 on 1/36 and 29/60. Each run returns exactly v = 0. Controls
and Silverman sanity checks pass. (1/70: the rank bound 1 is attained only on a curve without full 2-torsion; the
full-2-torsion curve gives 3.)

**28/69 is closed** [C] (`out/dmq_28_69_Q1356.out`): class {1356, 2345}, c = 3, E_S with K = 4.8e19; H(P) <= 355.6,
enumeration hS <= 406.0; rank [1,1] on the isogeny class (4 curves), **attained on the full-2-torsion curve** (no
GRH). Generator from PARI (mwrank could not prove it), saturated at all primes (Sage and eclib). |k| <= 7 times torsion
(Z/2)^2: 60 points; result v = 0 only. 14.5 s.

**16/47 and 57/88** [C]:
- No accidental isogenies (`acc_iso.gp` -> `out/acc_iso.out`; conductors and 60 a_p, confirmed by ellisomat):
  at 16/47, 57/88, 28/69, 14/43 and 5/8 the 37 quotients fall into exactly the 19 generic isogeny classes. So no extra
  maps into a fourfold class (both rank 4) or a twofold class.
- 16/47: no twofold class has certified rank <= 1. Every [1,2] class has W = +1 (rank 2 under parity). The three
  sigma-fixed quartics 1235 [0,1], 1246 [1,1], 3456 [1,1] give one map each. **No DM route.**
- 57/88: the only candidate is {1234, 1256} with W = -1, rank in [1,3]. ellrank at effort 0-3 on all 6 curves of the
  class gives upper bound 3 (s = 0 on one curve, s = 2 or 6 on others) (`out/probe_5788.out`). The conductor (7.8e26)
  is too large for an analytic-rank heuristic. mwrank second descent: see `out/probe_5788_mwrank.out`.
- Next ideas [H], not tried: classical Chabauty on a genus-2 quotient y^2 = prod_{s in S} f_s, |S| = 5, if its Jacobian
  has rank <= 1 (needs a genus-2 2-descent: Magma, or one written for Jacobians with all Weierstrass points rational);
  4-descent on {1234, 1256} at 57/88 (Magma FourDescent) to separate rank 1 from 3.
**The floor stays at 46**: 16/47 is still the first open fibre.

## 9. Heights 101-200 (second brief, 2026-10-26) [C]

Pipeline (`h200/`): route (i) = `../stage1.gp` unchanged (`h200/run_s1.sh`, one gp per height, 8 parallel) ->
`h200/runner200.py` on every fibre route (i) leaves open: `ranks37.gp` (all 37 bounds), then DM4 (`dm.sage`, class 123
and/or 124 with PARI bound <= 3, smaller first), then DM2 (`dmq.sage`, every twofold class with certified rank <= 1),
then QC (`qc/auto_h100.sage`, unchanged) only if a rank-(1,1) bielliptic pair exists. nice 10, 8 workers, load gate 13,
disk check before every fibre (free space stayed at about 78 GB). Records: `h200/results.jsonl` (append-only) and
`h200/results_extra.jsonl` (4 post-sweep re-runs, which override). Tally: `h200/summarise200.py` -> `h200/summary_h200.txt`.

| step | fibres |
|---|---|
| fibres of height 101-200 (canonical m/n) | 6116 |
| decided by route (i) (rank-0 excluder: 1235 2097, 1246 1308, 3456 874, E- 356) | 4635 (75.8%) |
| left open by route (i) | 1481 |
| closed by DM4 (class 123: 838, class 124: 488) | 1326 |
| closed by DM2 (cubic P classes 136, quartic Q classes 13) | 149 |
| closed by QC | 0 (only 17/120 had a rank-(1,1) pair; QC hit the 3 h cap there, and DM2 closed it afterwards) |
| **open** | **6** |

No non-degenerate point anywhere: route (i) found no non-degenerate torsion preimage, and every DM run returned v = 0 only.
Every DM run passed its controls and the Silverman sanity check.

**Open at 101-200**: 42/113, 79/120, 56/135, 120/143, 34/183, 64/193.
- 42/113, 56/135, 34/183: both fourfold classes rank >= 4; no twofold class of rank <= 1; no rank-(1,1) pair.
- 79/120 (123 in [3,4]), 120/143 (124 in [3,4]): the bound is 4 (Sha[2] or rank 4); no other route.
- 64/193: class 123 has rank exactly 3 (ellrank [3,3]) but only 2 independent points were found: ellrank effort up to 12
  on all 4 curves of the class (`h200/gens_probe*.out`), and mwrank second descent with limit 15 on curves 0, 1 and 3
  (56, 27 and 55 min; 2 points each); curve 2 was stopped after 62 min (`h200/gens_mwrank_64_193*.out`). A third generator would close it (13/172 was in the same position and
  closed that way, see below).
So **every fibre of height 101-112 is closed**. Per-fibre logs (`out/`, `alt/`, `s1/`) are in `h200/out.tar.gz` (1.4 MB);
`h200/pairs/` (rank tables) is kept unpacked for `summarise200.py`. The first open fibre is still **16/47**, so the floor stays at 46.
Open at height <= 200: 16/47, 57/88 and the 7 above.

**Version changes during and after the sweep** (the sweep itself ran dm.sage v1.0):
- `dm.sage` v1.1 (after the sweep; the core logic is unchanged): if E itself gives fewer than ub points, PARI points
  (effort 6) on the other curves of the isogeny class are mapped to E along a chain of isogenies. The regulator must be
  non-zero, and saturation at all primes follows as before. Used for 14/193 class 124 (points on an isogenous curve,
  saturation index 2): **closed**.
- `dm.sage` v1.2: candidate points can be supplied in `$DM_POINTS` (curve in the isogeny class + points), mapped to E
  the same way; the regulator check and saturation decide. 13/172 class 123: mwrank second descent with limit 15 found
  the third point (52 min; `h200/gens_mwrank_13_172.out` -> `h200/pts_13_172.txt`), regulator 7511, saturated
  (index 1): **closed** (`out/dm_13_172_123.out`), bound attained on the full-2-torsion curve.
- `dmq.sage` v1.1: PARI points instead of mwrank `gens(proof=True)`, which hung for more than 30 min (DM cap) at 77/180
  and 17/120. Re-run: **both closed** (Q1234, rank 1 attained on the full-2-torsion curve).
- 169 DM4 attempts stopped at "found 2 independent points, need 3". In all but 13/172 and 64/193 the other class or a
  twofold class closed the fibre (14/193 via v1.1, 13/172 via v1.2).

**Rank bounds without class groups** (`h200/full2.gp` -> `h200/full2.out`; `h200/run_alt.sh` -> `h200/alt_full2.out`):
of the 1326 DM4 closures, 1256 use a bound <= 3 that is attained on the full-2-torsion curve of the class. 70 do not:
there PARI's bound <= 3 holds only on a curve with a single 2-torsion point, after the Cassels-pairing correction (mwrank
Selmer bounds give 4 on all curves, tested on 3). For 49 of the 70 the other fourfold class also closes the fibre with a
full-2-torsion bound (`h200/alt/`). That leaves **21 DM4 and 10 DM2 closures** (listed by `full2.out` / `alt_full2.out`
and `full2_jobs.py`) that rely on PARI's bound on a curve without full 2-torsion. `??ellrank` states that C, T and s are
"computed unconditionally". The full-2-torsion check is kept anyway, because a curve with one 2-torsion point brings in a
quadratic field.

## Files

| file | content |
|---|---|
| `iso_sym.gp` -> `out/iso_sym.out` | symbolic isomorphisms of the fourfold classes and the point maps over Q(r) |
| `probe_inf.gp` -> `out/probe_inf.out` | order of [(inf+) - (inf-)] on E_2356, E_1345, E_1456, E_2346 |
| `dm.sage` | effective DM for the fourfold classes 123, 124 (bound + enumeration) |
| `dm2.sage` | general version (any cubic maps with x = X/w^2), used for twofold classes (P136) |
| `run.sh`, `run2.sh`, `run_all.sh`, `jobs.txt` | drivers (nice 10, at most 4 parallel) |
| `out/dm_M_N_CLS.out`, `out/dm2_*.out`, `out/run_all.log` | per-fibre logs |
| `fourfib.sage` -> `out/fourfib.out` | automorphisms of the 9-line arrangement |
| `rowfib.gp` -> `out/rowfib.out` | quotient classes (isomorphism and isogeny) of the middle-row fibre vs the diagonal fibre |
| `rank_full2.gp` -> `out/rank_full2.out` | is the rank bound attained on the full-2-torsion curve of the class |
| `dmq.sage`, `runq.sh` -> `out/dmq_*.out` | two-map DM on twofold classes, cubic (P) and quartic (Q), exact lam/Lam (section 8) |
| `acc_iso.gp` | accidental isogenies among the 37 quotients at given fibres |
| `probe_5788.gp`, `probe_5788.sage` -> `out/probe_5788*.out` | rank of {1234, 1256} at 57/88 |
| `h200/` | heights 101-200 sweep (section 9): run_s1.sh, runner200.py, pairs_one.sh, dm_one.sh, qc_one.sh, summarise200.py, full2.gp, run_full2.sh, alt_jobs.py, run_alt.sh, gens_probe*.gp, gens_mwrank.sage, mwbound.sage; logs in out.tar.gz |
