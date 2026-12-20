# FIBREX: fibre-by-fibre exhaustion of the (e, e+u, e-u) pencil (Claude, 2026-10-25)

Markers: [P] proved here or by a cited theorem, [C] computed exactly (PARI/Sage, rigorous algorithms),
[C, Magma] computed by the Magma online calculator, [C, QC] computed by p-adic quadratic Chabauty code
(rigorous modulo the code and its precision analysis), [E] estimate, [H] judgement.
Scripts and logs are in this folder. Section numbers in MSQ_PLAN.md and BACKWARD.md refer to those files.


## 1. The object: which curve, and why the genus-5 curve is the wrong one for 9 squares

- e = 1, cells as in MSQ_PLAN 1: diagonal a, e, i = 1+u, 1, 1-u; anti-diagonal c, g = 1+v, 1-v;
  edges b, d, f, h = 1-u-v, 1-u+v, 1+u-v, 1+u+v. In BACKWARD R.0 notation f1 = 1+v, f2 = 1-v, f3 = 1-u+v,
  f4 = 1+u-v, f5 = 1-u-v, f6 = 1+u+v, a = 1-u = B^2, b = 1+u = A^2, u = 4r(1-r^2)/(1+r^2)^2.
- A 9-square with parameter r is a point of the genus-49 curve C_r = C_r^49 (all six f_i square) with v
  outside the degenerate set N_r. Its 37 elliptic quotients (35 E_S, E_+, E_-) and the four generic-rank-0
  excluders 1235, 1246, 3456 = E_u, E_- (BACKWARD R.4-R.5) are quotients of this curve.
- "The genus-5 curve" is one (Z/2)^4 cover per choice of 4 of the 6 f_i, i.e. per 7-square pattern
  containing the centre and a full diagonal. The lab's C_r^5 = {f1,f2,f3,f4} is one of 15.
  Bremner's square is on {f1,f3,f5,f6} at r = 2/9 (section 2), not on C_r^5 and not on C_r^49.
- For every 4-set T, the five elliptic quotients of C_r^T (the four 3-subsets and T) all have the
  degenerate section v = 0 of infinite order over Q(r) except when T in {1235, 1246, 3456} (classify.out:
  every cubic class and every quartic class other than the three excluders has v = 0 of infinite order).
  So for the 12 seven-square patterns T other than those three, route (i) below fails on all but finitely
  many fibres [P, Silverman specialisation], and every curve whose Jacobian is a product of those five
  quotients has Mordell-Weil rank >= genus, so classical Chabauty fails too. **Fibre exhaustion for
  7-square patterns is not a cheap computation**; only quadratic Chabauty on the genus-5 curve (rank < 9 is
  common) or bielliptic QC on genus-2 subcovers (section 4) can reach it. This plan targets 9 squares.

## 2. The parametrisation, exactly

- [P] Given a 9-square (or any magic square of squares with square centre and a full diagonal), scale to
  e = 1 and take u from the full diagonal. (A, B) = (sqrt(1+u), sqrt(1-u)) is a rational point of
  A^2 + B^2 = 2, and r = (A-B)/(2+A+B) recovers the unique r on the parametrisation
  A = (1+2r-r^2)/(1+r^2), B = (1-2r-r^2)/(1+r^2) (line through (-1,-1)).
- [P] The sign choices of A, B and the swap u -> -u generate a group of order 8 acting on r:
  r -> -r, 1/r, -1/r, (1-r)/(1+r), (1+r)/(1-r), (r-1)/(r+1), -(1+r)/(1-r). u is fixed or negated
  (params.gp checks the orbit numerically: u(2/9) = u(7/11) = 5544/7225 etc.). C_r depends only on +-u
  (u -> -u swaps a, b and permutes the f_i), so **a fibre is an orbit**.
- Canonical representative: r = m/n with 0 < m < n, gcd(m,n) = 1, m + n odd. Each orbit has exactly one
  [P: if m, n are both odd, (n-m)/(n+m) reduces to coprime halves of opposite parity]. Equivalently the
  fibre is the primitive Pythagorean triple (n^2-m^2, 2mn, m^2+n^2) of the full diagonal: the diagonal is
  ((p-q)^2, c^2, (p+q)^2) times a square. **Height of a fibre = n.**
- Number of fibres of height <= H: 22 (H = 10), 186 (H = 30), 2,040 (H = 100), 202,861 (H = 1000) [C],
  asymptotically (2/pi^2) H^2.
  Note: BACKWARD R.4's witness list counts some fibres twice: 7/8 = 1/15, 4/9 = 5/13, 3/10 = 7/13,
  1/14 = 13/15 (same orbits).
- Degenerate fibre: the orbit {0, +-1, infinity} (u = 0) only. u = +-1 is impossible over Q, and every
  other rational r gives a smooth genus-49 curve (BACKWARD R.0) [P].
- **How many fibres a square lies on** [P]. A 9-square has two full diagonals, so it lies on exactly two
  fibres of this pencil, r_u and r_v (point v on C_{r_u}, point u on C_{r_v}); a 90-degree rotation swaps
  them; the two fibres are different because u = +-v is a collision. Up to D4 and scaling, a 9-square
  determines the unordered pair {r_u, r_v}. A 7- or 8-square with square centre lies on one fibre per full
  diagonal; magic squares with no full diagonal are not on the pencil at all.
- Checks (params.gp, params.out) [C]:
  - Bremner's 7-square: the anti-diagonal 565^2, 425^2, 205^2 is full, r = 2/9 (orbit {2/9, 7/11, ...}),
    height 9, v = -41496/180625, squares among f1..f6 = f1, f3, f5, f6. The cells rebuilt from (r, v)
    equal the square divided by 425^2.
  - Bremner's 6-square family VII (B12): lambda = 2, 3, 1/3, 5/2, 13 give r = 1/4, 1/2, 2/5, 1/20, 29/42
    (pattern f2, f3, f4).
  - Wesolowski 2020 family: n = 1, 2, 3, 4 give r = 7/8, 1/20, 37/40, 2/63 (pattern f2, f4, f5).
    n = 1 lies on 7/8, one of the hard fibres below.
  - Bremner family II (B8) and Wesolowski 2019 have no full diagonal (their full lines are middles), so they
    have no parameter in this pencil.

## 3. The theorem shape

"No magic square of nine distinct squares has a diagonal whose primitive Pythagorean triple has
generator height <= H", equivalently C_r(Q) = degenerate points for every fibre of height <= H.
It bounds no entry: v is free, so the entries are unbounded. It is not implied by the size-bounded
searches (Chaffin: centre <= 1e28): a 9-square on fibre 7/8 could have centre far beyond 1e28.
One UNDECIDED fibre turns the statement into "height <= H except fibres {...}".

## 4. Per-fibre decision procedure (cheapest first)

(i) **Rank-0 excluder** [all proof-grade]. For each of 1235, 1246, 3456, E_-: ellrank upper bound over
    every curve of the isogeny class (the 2-descent bound differs between isogenous curves); accept rank 0
    only from an upper bound of 0. Then compute E(Q)_tors exactly at this r, pull every torsion point back
    to v (Mobius map for the quartics, X = L/v^2 for E_-), and test every preimage. This makes the open
    torsion item of BACKWARD R.5(6) irrelevant: torsion is computed per fibre. Full 2-torsion is rational,
    so the descent uses no class groups and no GRH.
    Proof obligations: ellrank's upper bound (2-descent) and elltors; the quotient maps (classify.gp,
    refereed in E2-REFEREE for E_u).
(ii) **Genus-2 quintic Q_S, |S| = 5, rank <= 1, classical Chabauty.** Up to v -> -v there are three
    (12345 ~ 12356, 12346 ~ 12456, 13456 ~ 23456). [P] These are the only pieces of J(C_r) that can give
    classical Chabauty once (i) fails: every other subcover's Jacobian is a product of elliptic quotients and
    of these Q_S, so its rank deficit is a sum of single-piece deficits, and an elliptic piece has deficit
    > 0 only at rank 0, which is (i).
(ii') **Bielliptic genus-2 subcovers, quadratic Chabauty.** For genus-1 characters S1, S2 with
    |S1 xor S2| in {1, 2}, the third character of the (Z/2)^2 cover is a conic with a rational point, so the
    cover Z_{S1,S2} has genus 2 and J(Z) ~ E_{S1} x E_{S2}; its two bielliptic involutions are defined over
    Q, so Z: y^2 = a6 s^6 + a4 s^4 + a2 s^2 + a0 over Q. There are 210 such pairs per fibre (60 at distance 1,
    150 at distance 2), plus Y = 123456 with J ~ E_+ x E_-. When both quotients have rank exactly 1,
    Balakrishnan-Dogra / Bianchi quadratic Chabauty computes a finite set of p-adic points containing Z(Q),
    and C_r(Q) maps into Z(Q) with the same v.
    Proof obligations: rank exactly 1 on both (a point and an upper bound 1); generators; the local height
    sets Omega at the bad primes; the p-adic precision; then every unrecognised p-adic point must be ruled
    out (by the Omega-class comparison across primes, or a Mordell-Weil sieve).
(iii) Otherwise UNDECIDED: elliptic Chabauty over number fields, QC on the genus-5 curves, or 4-descent.

    Notes on (ii'). (a) The subcover Z needs no number fields: all branch points are rational. (b) It is the
    same construction that makes E_+ x E_- the Jacobian of Y = 123456, applied to the 35 character quotients.
    (c) Classical Chabauty on Z needs rank(E_{S1}) + rank(E_{S2}) <= 1, i.e. a rank-0 quotient, so it adds
    nothing to (i); only quadratic Chabauty uses Z.

## 5. Prototype runs (2026-10-25, one or two processes, nice 10, load 16-28 from other lanes)

Files: `stage1.gp` (route (i) per fibre), `s1_*.out` (one record per fibre), `summarise.py`,
`ranks37.gp` (all 37 quotients), `quintic_lb.gp`, `magma/run01-06.m/.out` (6 of the 20-run budget),
`forced.gp`, `qc_bielliptic_patched.sage` + `qc_bielliptic_patch.diff` (external code in
`ext_qc_bielliptic/`, read-only, sha256 in `ext_qc_bielliptic.sha256`), `qc_test.sage`, `qc_fibre.sage`,
`omega_probe.sage`, `params.gp`.

### 5.1 Route (i), heights <= 30: all 186 fibres [C]

| heights | fibres | decided by (i) | all four W = -1 | open, some W=+1 excluder with rank in [0,2] | mean / max time |
|---|---|---|---|---|---|
| 2-10 | 22 | 18 (81.8%) | 3 | 1 | 0.51 s / 0.90 s |
| 11-30 | 164 | 138 + 2 via Magma = 140 (85.4%) | 9 | 12 (2 then closed by Magma) | 0.99 s / 1.8 s |
| total <= 30 | 186 | 158 (84.9%) | 12 | 13 | 0.94 s |

- On every decided fibre the excluder's torsion is Z/4 x Z/2 (quartics) or Z/2 x Z/2 (E_-), all its
  preimages are in N_r, and C_r(Q) has v = 0 only (v = 0 is the collision point; there are no rational points
  over v = infinity). **No non-degenerate torsion preimage occurred anywhere** (also not at heights 31-100).
- Which excluder certifies (heights <= 30): 3456 = E_u 68 times (2 via Magma), 1246 70, 1235 65, E_- 40 (several per fibre are common).
  Bremner's fibre 2/9 is decided by E_- alone (the three quartic excluders all have W = -1 there): **no
  9-square has a diagonal with parameter 2/9**, at any size, consistent with Bremner's square being a 7-square.
- Magma `TwoPowerIsogenyDescentRankBound` (runs 04-05) on the 14 W = +1 excluders that PARI left at [0,2]
  on every isogenous curve: rank 0 for 3456 at 23/26 and 2/29, rank <= 2 for the other 12. Those two fibres
  are then finished in PARI (`forced.gp`: torsion Z/4 x Z/2, all 8 preimages degenerate) [C, Magma rank].
  Calibration at heights 31-36 (run06, 7 of 12 curves before the 120 s limit): 1 more, 3456 at 9/32.
- **The 28 fibres of height <= 30 still open after (i):**
  5/8 7/8 4/9 3/10 1/14 1/16 13/16 12/17 1/20 13/20 4/21 8/21 20/21 7/22 9/22 4/23 12/23 7/24 14/25 1/26 3/26
  9/28 25/28 27/28 8/29 14/29 24/29 11/30.
  BACKWARD's witness slices are among them: 7/8 (= 1/15), 4/9 (= 5/13), 3/10 (= 7/13), 1/14 (= 13/15),
  13/16, 4/21.

### 5.2 Route (ii), quintic genus-2 Chabauty: not available on any open fibre tested [C, Magma]

Magma `RankBounds` (run02) on the three quintic Q_S at 5/8, 7/8, 4/9, 3/10: lower bound 1 (the point v = 0)
and upper bounds 5, 2, 3 (5/8), 4, 6, 4 (7/8), 7, 7, 7 (4/9), 3, 3, 2 (3/10). A point search to naive
height 3000 (`quintic_lb.gp`, descent images of all points found) gives nothing beyond v = 0 and the
Weierstrass points, so rank >= 1 is all that is known. With every upper bound >= 2, classical Chabauty
cannot be applied on these four fibres. Large 2-Selmer groups are expected here: all six Weierstrass points
are rational and the bad primes are many. Whether the true ranks are 1 (and Sha[2] is large) is open; a
Cassels-Tate pairing or Richelot-isogeny descent on J(Q_S) would decide it, and neither is in PARI or Sage.

### 5.3 Route (ii'), bielliptic QC: eligible on every open fibre, blocked by the size of Omega

- Eligibility [C] (`ranks37.gp` on all 28 open fibres of height <= 30): **every one of the 28 has at least
  one bielliptic subcover Z_{S1,S2} with both quotients of certified rank exactly 1** (a point of infinite
  order and an ellrank upper bound 1). Minimum 1 pair (7/24: 135 & 235; 3/26: 346 & 456), median about 8,
  maximum 44 (4/21). Y = 123456 is usable only where E_- has a known point, which never happened here
  (E_- has bounds [0,1] or [0,2] on all 28).
- Code: Bianchi's bielliptic QC (Balakrishnan's edited version, github.com/jbalakrishnan/QC_bielliptic,
  Sage). Sage 10.9 changed the points at infinity of even-degree hyperelliptic curves, so I patched three
  call sites (diff in `qc_bielliptic_patch.diff`); the patched code requires a6 to be a non-square mod p,
  so that there are no residue discs at infinity. Validation (`qc_test.out`) [C, QC; LMFDB curves only]: on LMFDB 24025.a.600625.1
  it recovers exactly the 10 known rational points at p = 11, 19, 23, 43, and on the reversed model of
  274576.a.274576.1 the 2 known points at p = 23, 31, 43. In both cases it also returns 44-244 unrecognised
  p-adic points, so **a Mordell-Weil sieve (or the cross-prime Omega comparison) is always needed** to finish.
- Fibre 7/8, Z_{135,1235} (`qc_fibre.sage`; `zcheck.gp` confirms its two quotients have the conductors
  of the lab's E_135 and E_1235 at 7/8, 7228253760 and 25524771090, and that s = +-1 gives v = 0): y^2 = -149036160 s^6 + 726707524 s^4 - 652189444 s^2 + 163047361 (reversed model),
  E1 and E2 of conductors 2.55e10 and 7.23e9, both rank 1, usable primes 11, 29, 41, 43, 73, 101.
  **The code's Omega set has 18,942,336 elements**: it takes, at each of the 8 bad primes
  (2, 3, 5, 7, 13, 97, 113, 853), every combination of the elliptic curves' local height values (6-29 per
  prime), not the values the curve actually attains. One QC pass loops over Omega, so the run is infeasible
  as is (stopped after 12 minutes in the Omega stage). The fix is to compute, for each bad prime q, the set
  W_q of values of the local term on Z(Q_q), which I expect to be 1-3 values per prime [H, not checked against BP22 tables]; my sampling probe failed because
  the code's local-height routine accepts only Q-rational points.

### 5.3a Route (ii') done at height <= 10 (2026-10-25 evening; detail in `qc/RESULTS.md`)

- **Exact attained local height sets** (`qc/wq.sage`): W_q = g_q(Z(Q_q)) by an exact q-adic disc enumeration
  (Silverman's formula with capped valuations; leaves certified by Taylor expansion; point existence by Hensel and
  Q_q-roots). |Omega| drops from 1e6-8e7 (naive product) to 2, 3, 27, 4 on the chosen subcovers of 5/8, 7/8, 4/9,
  3/10 (and from 18,942,336 to 8 on the old Z_{135,1235} at 7/8; the guess "1-3 values per prime" above was right).
  Validated: Silverman port = code on test points, random Q_q-points always inside W_q, exact values inside the
  naive sets, LMFDB points recovered.
- **Mordell-Weil sieve on E1(Q) x E2(Q)** (`qc/sieve.sage`): for each unrecognised p-adic point, n_i mod p^k from
  p-adic elliptic logarithms plus the mod-p reduction, then Bruin-Stoll lifting over primes l < 20000 with
  30-smooth orders. Known rational points always survive (control). Validated on LMFDB 24025.a (all 108 extra
  points removed, the 10 rational points kept).
- **Result [C, QC]: all four fibres close.** Z(Q) = the four points over v = 0 on Z_{345,2345} (5/8),
  Z_{135,235} (7/8), Z_{346,456} (4/9), Z_{1236,1246} (3/10); every unrecognised point (8-746 per prime) is
  eliminated, at each of three QC primes independently. Ranks of the six curves used re-certified ([1,1],
  saturation index 1). QC 10-25 s per fibre, sieve 4-21 min per fibre.
- **Theorem: no magic square of nine distinct squares has a diagonal parameter of height <= 10** (18 fibres by
  route (i), 4 by route (ii')). Proof obligations, trusted software and a referee checklist: `qc/RESULTS.md`
  sections 5-7. Robustness: each of the four also closes on a second, independent subcover, and every sieve
  still closes when only one p-adic digit is used.
- **Height <= 30 (2026-10-26 00:30, `qc/auto.sage`, `qc/RESULTS.md` section 8): all 24 open fibres of height
  11-30 close too**, plus 23/26 and 2/29 (which route (i) had decided only with Magma). Exact |Omega| 1-96. Every
  Z(Q) is degenerate (v = 0, and on 25/28 also v = infinity and v = -2430481/1985281 in N_r). **Theorem: no magic
  square of nine distinct squares has a diagonal parameter of height <= 30** (156 fibres by route (i) in PARI,
  30 by route (ii')), with no Magma anywhere. About 4-25 minutes per fibre on one core.

### 5.4 Points found

No point outside N_r on any C_r; no 7-, 8- or 9-square. The only points of the quintics and of the 37
quotients that were pulled back are degenerate. (Wesolowski's 2020 family member n = 1 is a 6-square on the
open fibre 7/8, f2, f4, f5 square, as a check of the parametrisation.)

### 5.5 Free corollary for 8 squares [C]

An 8-square magic square with square, non-zero entries and a square centre has a full diagonal. If the
non-square cell is a corner, its points lie on the curve with f-set {2..6} or {1,3..6}, which maps to 3456;
if it is an edge, both diagonals are full and the set misses one of f3..f6, which maps to 1246 (f3 or f5
missing) or 1235 (f4 or f6 missing). So on the 68 fibres of height <= 30 where 3456 has rank 0 (23/26 and 2/29 [C, Magma rank]), no such
8-square has its full diagonal there with a corner missing, and on the 23 fibres where 1235 and 1246 both
have rank 0, none with an edge missing. (Torsion preimages were checked to be degenerate for every rank-0
excluder.)

## 6. What is provable at each height

- **Now [C; Magma rank bounds on 2 fibres]:** for each of the 158 decided fibres of height <= 30 (list: the
  records with decided = 1 in `s1_h10.out`, `s1_h11_30.out`, plus 23/26 and 2/29), C_r(Q) = {v = 0} (plus
  sign choices), so no magic square of nine distinct squares has a diagonal with that parameter. The
  heights <= 100 run raises this to 1,581 of 2,040 (section 6a).
- **H = 10: DONE (section 5.3a).** 18 of 22 fibres by route (i); 5/8, 7/8, 4/9, 3/10 by exact-Omega
  bielliptic QC plus the Mordell-Weil sieve. No 9-square has a diagonal parameter of height <= 10.
- **H = 30: DONE (section 5.3a).** 156 fibres by route (i) in PARI and 30 by route (ii'); no Magma.
- **H = 100:** route (i) decides 1,581 of 2,040 (77.5%, section 6a); the other 459 need the QC pipeline.
- **H = 1000:** route (i) is cheap (section 7) but its share falls slowly with height, because 2-Selmer
  groups of curves with full 2-torsion grow with the number of bad primes [H; measured 84.9% at <= 30, 77.1% at 31-60,
  73.3% at 61-80, 79.1% at 81-100]. About 1/16 of fibres have all four excluders at W = -1, where (i) is impossible by
  parity (Monsky) for any method that certifies rank 0; those need (ii').
- A complete "height <= H" theorem therefore stands or falls with (ii'). If some fibre has no rank-(1,1)
  pair, or QC plus sieve leaves points, that fibre is listed as an exception.

## 6a. Route (i) on all 2,040 fibres of height <= 100 [C] (`summary_h100.txt`)

| heights | fibres | decided by (i) (PARI) | all four W = -1 | open, W=+1 excluder in [0,2] | other open | mean / max s per fibre |
|---|---|---|---|---|---|---|
| 2-10 | 22 | 18 (81.8%) | 3 | 1 | 0 | 0.51 / 0.90 |
| 11-30 | 164 | 138 (84.1%) | 9 | 12 | 5 | 0.99 / 1.81 |
| 31-60 | 551 | 425 (77.1%) | 39 | 82 | 5 | 1.34 / 2.52 |
| 61-80 | 577 | 423 (73.3%) | 44 | 104 | 6 | 1.54 / 2.84 |
| 81-100 | 726 | 574 (79.1%) | 37 | 115 | 0 | 1.65 / 3.14 |
| total | 2,040 | 1,578 (77.4%), plus 3 by Magma isogeny descent (23/26, 2/29, 9/32) = 1,581 | 132 (6.5%) | 314 (3 closed by Magma) | 16 | 1.47 |

- Total CPU about 50 minutes on one core at nice 10 under load 17-28.
- Zero non-degenerate torsion preimages on all 2,040 fibres; every decided fibre has C_r(Q) = {v = 0}.
- The all-W = -1 share (6.5%) matches BACKWARD R.4's 1/16. The Sha[2]-ambiguous share grows from 5% at
  height <= 10 to 15-18% at 61-100, which is why the decided share drifts down from about 84% to about 77%.
- **Open after (i) at height <= 100: 459 fibres** (`summary_h100.txt` lists them). The ten smallest:
  5/8, 7/8, 4/9, 3/10, 1/14, 1/16, 13/16, 12/17, 1/20, 13/20.
- 8-square corollary at height <= 100: 3456 has rank 0 on 693 fibres in PARI, 696 with the three Magma additions 23/26, 2/29, 9/32 (referee msq-fibrex-ref; earlier "+2" was a miscount) and 1235 & 1246 both on
  244 (section 5.5 for the meaning).

## 7. Cost

| | H = 10 | H = 100 | H = 1000 |
|---|---|---|---|
| fibres | 22 | 2,040 | 202,861 |
| route (i), CPU | 11 s [C] | 50 CPU-min [C] | est. 2-5 s/fibre: 110-280 CPU-h, about $1-3 on spot at $0.009/vCPU-h, or 1-3 days on 4 local cores [E] |
| open after (i) | 4 [C] | 459 [C] | est. 50,000-70,000 (25-35%) [E] |
| of which all four W = -1 | 3 | 132 | est. 13,000 (1/16) |
| of which Sha[2]-ambiguous (W = +1 excluder, bounds [0,2]) | 1 | 314 | est. 35,000-50,000; Magma 2-power isogeny descent closed 3 of 21 tested |
| route (ii'), per open fibre | 4 runs of QC + sieve | about 460 runs | about 60,000 runs |

- The time per fibre grows slowly (0.5 s at height <= 10, 1.0 s at 11-30, 1.3 s at 31-60, 1.5 s at 61-80,
  1.65 s at 81-100, roughly n^(1/3)); the H = 1000 figure extrapolates that [E]. Route (i) is never the
  bottleneck.
- Magma's free calculator held about 7-14 isogeny-descent curves per 120 s run, so it cannot serve even the
  314 ambiguous curves at H = 100 (25-45 runs); 6 of the lane's 20 runs are used.
- Route (ii') has no cost figure yet: with the code's naive Omega one fibre (7/8) needs 1.9e7 Omega classes
  per prime. If exact Omega has 10^2-10^4 elements [H], one QC pass at a small prime should take minutes, and
  the sieve dominates; H = 100 would then be days of cloud time, H = 1000 a large campaign.

## 8. Tools missing, and what LAVA Track G would need to supply

0. Items 1 and 2 are now implemented in Sage (`qc/wq.sage`, `qc/sieve.sage`; the algorithms are written up in
   `qc/RESULTS.md` sections 2-3 for LAVA to absorb). The text below is the original specification.
1. **Exact local height sets W_q for bielliptic QC** (the blocker). For each bad prime q of Z: the finite
   set of values of -lambda_q(f1(z)) + lambda_q(f2(z)) - 2 v_q(x(z)) log q over z in Z(Q_q), computed from
   the component groups and the q-adic geometry of Z (BP22 section 3), not the product of all component
   values. Plus a local-height routine that accepts Q_q-points (the current one takes Q-points only).
2. **Mordell-Weil sieve for rank-2 bielliptic Jacobians** E1 x E2 (BP22 section 4.2; the repository only
   prepares the input). Without it every run leaves dozens of unrecognised p-adic points.
3. **p = 3 support** (the code needs jbalakrishnan/AWS) and supersingular primes; minor.
4. **2-power isogeny descent in PARI** (Magma's TwoPowerIsogenyDescentRankBound): closes about 1 in 7 of the
   Sha[2]-ambiguous excluders; cheap to write for curves with full rational 2-torsion.
5. **Genus-2 descent with Cassels-Tate or Richelot isogenies** for the three quintic Q_S, whose 2-Selmer
   bounds (2-7) are too weak for route (ii). Magma has the 2-Selmer group; nothing free has better.
6. For E_- at W = -1: a point. Heegner points are out of reach (conductors around 1e20), so a 4- or 8-descent
   point search (Magma FourDescent/EightDescent) would make Y = 123456 usable for QC.
7. The Sage port: Bianchi's code targets Sage 9.x; it runs on Sage 10.9 only with the three patches in
   `qc_bielliptic_patch.diff` and only with a6 a non-square mod p.

Magma-only functions used or wanted: RankBounds and MordellWeilGroupGenus2 (genus 2), Chabauty (genus 2),
TwoPowerIsogenyDescentRankBound, FourDescent/EightDescent, the Bianchi-Padurariu Magma code (BP22) for QC
and the sieve.

## 9. Verdict [H]

Fibre exhaustion is viable as a proof strategy and route (i) alone is cheap and proof-grade: it decides
about 85% of fibres at height <= 30 in about 1 s each, with no exceptions in the torsion pull-back. The
remaining 15% are the hard part. Classical Chabauty on the genus-2 quintics does not reach them (Selmer
bounds too weak), but every open fibre tested has a bielliptic genus-2 subcover of rank (1,1), so bielliptic
quadratic Chabauty is the right second stage. It is blocked by two concrete pieces of software work
(exact Omega, Mordell-Weil sieve) that the literature already describes (BP22), not by a missing method.
With those, an H = 10 theorem needs 4 QC runs, an H = 30 theorem 28 and H = 100 about 459 (eligibility
checked only to height 30). Route (i) alone already proves the result for 1,581 of the 2,040 fibres of
height <= 100.

Update (2026-10-25 evening): both pieces now exist (`qc/`), and the H = 10 theorem is proved [C, QC]: no
9-square has a diagonal parameter of height <= 10. Per open fibre the pipeline costs about 15-25 minutes on one
core, almost all of it the sieve, so H = 30 (24 more fibres) is a few CPU-hours and H = 100 (459) a few CPU-days.

## Referee result (Codex msq-fibrex-ref, board 5057, 2026-10-26 03:25 UTC)

Report: `/private/tmp/claude-501/codex-verify/msq-fibrex-ref/REPORT.md`. Parametrization, orbit accounting, quotient maps
(including infinity) and the isogeny/exclusion logic: SUPPORTED in the square-centre/full-diagonal scope. Independent
50-case eclib sample: 13 PASS, 21 unresolved rank/torsion bound, 4 NTL division-by-zero errors, 12 CPU-guard hits.
No contradictions; the other saved exclusions keep their PARI dependency. The three Magma upper bounds were not
reproduced. Corner-missing exclusion count corrected to 696.
