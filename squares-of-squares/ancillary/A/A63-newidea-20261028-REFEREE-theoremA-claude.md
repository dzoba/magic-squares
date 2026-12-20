# Referee report: Theorem A (corner) and Theorem C (centre) (Claude referee, 2026-10-30, PRIVATE)

PRIVATE magic-square lane. Nothing posted, nobody contacted, no Magma. I did not write the work under review and did
not reuse its scripts: every check below was written fresh in PARI/GP 2.19 (`/opt/homebrew/bin/gp`), nice 19, one
process at a time, about 5 CPU-minutes in all (both parts). My scripts and outputs are in `REFEREE-theoremA-work/` next to this file
(`lemma4.gp`, `localcheck.gp`, `padic.gp`, `s7search.gp` -> `s7search_200k.out`, `bc.gp`, `surv.gp`). Each runs
standalone with `nice -n 19 /opt/homebrew/bin/gp -q <file>`.

## Theorem A (corner), verdict: CORRECT

(Theorem C, the centre analogue, is in Part II at the end, also CORRECT.)

Theorem A (ii) and (iii) are proved as written, and so is the wider "Scope" statement (seven cells, with the stated
non-degeneracy hypothesis). The Corollary for corner 8-squares is correct given the e3z lemma that entries of a
square-primitive square-centre grid with at least 7 squares are 1 mod 24. I re-read that lemma's proof, and only
its "d is odd" consequence is needed. I found no gap. The only problems are wording (listed at the end), and none
affects the proof.

## Check 1: Lemma 4, re-derived in PARI [exact]

`lemma4.gp`: with t_h = 1, t_f = iota, t_e = w = (m^2+1)/(2m), t_g = (m^2-1)/(2m), t_b = x, I formed
m^4 (F - c (y + z x)^2) with c, y, z exactly as stated. I reduced it modulo x^2 - (2w^2 - 1) = x^2 - (m^4+1)/(2m^2)
and then modulo iota^2 + 1.
- The remainder is **0**, and it is also 0 after substituting iota = +I and iota = -I.
- Controls: F itself is non-zero in the same ring, and the identity fails with c replaced by (1 + iota)/16.
- In Q(zeta_8) (nfroots of X^2 - q), c / (1 + sqrt2) is a square. So are (1 + iota)/16 / (1 + sqrt2) and
  (1 - iota)/16 / (1 - sqrt2). The character (c | p) therefore does not depend on which sqrt(-1) or sqrt2 is chosen.
  By hand: 1 - i = sqrt2 zeta^-1 and 1 + sqrt2 = zeta^-1 (1 + zeta)^2 / sqrt2, so (1 - i)/(1 + sqrt2) = 2/(1 + zeta)^2.
- The parametrisation covers every point of the conic w^2 - t_g^2 = 1, because m = w + t_g never vanishes there
  ((w + t_g)(w - t_g) = 1). So every sign of t_e and t_g is included. Both signs of t_b are included through the
  quadratic ring, and both signs of t_f through the two choices of iota. The sign of t_h is removed by scaling, and
  F has even degree.
- Denominators are 2, 16 and m, all units at p | d in the generic case. m is a unit because m (w - t_g) = 1.

## Check 2: every local-symbol step [by hand + exhaustive F_p checks + p-adic sampling]

**By hand.** I re-derived each step.
- Lemma 1: L_e - L_a = -u, L_i - L_a = -2u, L_g - L_a = -(u+v), L_f - L_a = -v and L_h - L_a = v. Each is a non-zero
  norm from Q(sqrt d), so (d, -1), (d, 2), (d, u), (d, v) and (d, u+v) are all 1 at every place.
- Lemma 2: the four partner products are u, -2u, u+v and -(t_b + t_h)^2, the last using b + h = 2e. Each is
  non-zero because u ≠ 0 and u + v ≠ 0 (b ≠ h).
- The odd-q case analysis. For a pair to have no unit member, both t_f and t_g, or both t_b and t_f, must vanish,
  which forces T_bgf = (1:0:1), where L_a = L_e is a unit. Otherwise t_e and t_h vanish, or t_e = 0 and t_b = t_h,
  which forces T_beh = (0:1:-1), where L_a = L_g is a unit. Both are impossible when (d|q) = -1, and both points lie
  off L_a = 0.
- Lemma 3: all three cases are right.
  - aei: v(u) = v(e) is forced, because e and i = e - u are non-zero squares and v(L_a) is odd.
  - fah: v(v) < v(L_a) is forced, because v(v) = alpha gives 2v = 0 mod p^(alpha+1).
- The four reduction types at p | d.
  - aei: the unit members are 2t_f, 2t_b, t_h and t_b - t_h. Here t_f t_b = -+v is a square, so the character is
    (t_b/t_h - 1 | p) = (1 -+ iota | p).
  - fah: the product is 2 t_g t_e (1 + t_b t_e), with t_e = +-1 after scaling.
  - g-point: pair 4 has unit member ±2t_e or ±4t_h, and both have trivial character. The total is
    (t_f (t_b + t_f) / t_h^2 | p) = (±iota (±1 ± iota) | p), where iota is a square because p = 1 mod 8.
  - Generic: X_k vanishes mod p on L_a = 0 only at aei (X_1, X_2) or at the g-point (X_3, X_4), and t_h vanishes
    only at fah. So outside these three points all X_k, t_h and m are units, and Lemma 4 applies.
- The real place uses d > 0, and the place 2 uses d = 1 mod 8, which follows from (ii).

**Exhaustive F_p check of the p | d step** (`localcheck.gp`, Part A). For each of the 101 primes p = 1 mod 8 in
[17, 3000] (48 with (1+sqrt2|p) = +1, 53 with -1), I listed every possible reduction (e : -e : v) in which the six
cells b, e, f, g, h, i are squares or 0 mod p. I took every choice of square root, with 0 allowed, so aei, fah and
the g-point are all included. At each point I checked three things:
- (a) no pair has both members 0;
- (b) when both members are units, they have the same Legendre symbol;
- (c) the product of the unit members' characters equals (1+sqrt2|p).

**579,352 point-sign cases, 0 failures.** By Lemmas 1-2, (d, F(P))_p depends only on this reduction, so for these
primes this is a complete check of the p | d step, not a sample.

**Exhaustive F_q check of the q ∤ d, (d|q) = -1 step** (Part B). For every odd prime q <= 61, I listed every point
of P^2(F_q) with the six cells squares or 0 and L_a a non-square or 0, with all sign choices. **9,744 cases; every
pair has a unit member.**

(My first version took one representative per projective point with leading coordinate 1. That is wrong, because
scaling by a non-square changes the square classes of the cells. The fixed script also allows a fixed non-square as
the leading coordinate. For this shape the count was the same, 9,744, because e itself must be a square. The
centre-shape count below did change.)

**End-to-end p-adic sampling** (`padic.gp`). I built integer (e, u, v) near the generic locus and the aei, fah and
g-points at depths up to p^5, kept those with v_p(L_a) odd and the six cells non-zero squares in Q_p, and computed
(L_a, F)_p = (d, F)_p with PARI's `hilbert()` for all 32 sign choices.
- Primes 17, 41, 73, 89, 97, 113, 137, 313, 577, 1489 and 1753 (both character values): 8,700 to 12,100 points
  per prime across the four regions (each region at least 61 points; aei is the largest), 3,999,296 symbols,
  **0 failures**.
- Lemma 3 control: for p in {3, 5, 7, 11, 13, 19, 23, 29, 31, 37, 43}, 200,000 attempts each produced **0** points,
  as Lemma 3 predicts.

**Non-degeneracy.** The proof uses exactly the following: u, v, u+v ≠ 0 (Lemmas 1 and 2); e, i, f, h ≠ 0 (the
valuation arguments of Lemma 3); and a ≠ 0. For d not in {1, 2}, Prop. 1 gives all nine entries distinct and
non-zero.
- I re-checked Prop. 1 for a missing corner a on each collision line u = 0, v = 0, u = ±v, u = ±2v, v = ±2u, and for
  each zero entry. On every one, either a equals a square cell (so d = 1), or four of the square cells form a
  4-term arithmetic progression (Euler/Fermat, so v = 0), or d = 2.
- For the Scope statement I checked that its hypotheses imply the same set. e = 0 forces u + v = 0, because b and h
  would be negatives of each other and both squares. f = 0 or h = 0 gives h = 2a or f = 2a, so d = 2. i = 0 gives
  a = 2e, so d = 2.
- Prop. 1 covers what is used. The theorem needs no non-vanishing of g, b, c or d.

**Sign choices.** The argument is uniform in the signs of t_b, t_e, t_f, t_g and t_h; see check 1 for Lemma 4, and
Lemma 2 swaps a member with its partner. Every computational check above ran over all 32 sign choices.

## Check 3: rational points on the seven-cell configuration, built independently [exact]

`s7search.gp` uses a different construction from the author's `s7control.gp`.
- Set e = E^2. Then b + h = 2E^2 gives (B, H), and i + g = B^2 + E^2 gives (I, G), both found by PARI `qfbsolve`
  (all representations). Then f = E^2 - I^2 + G^2 is tested for being a square.
- I kept primitive (e, u, v) satisfying the Scope non-degeneracy (u, v, u±v, 2u±v, u±2v ≠ 0), for E <= 200,000.

Result: **364 points**. One has d = 1 and **363 have d odd > 1**. None has d < 0 or d even, and every d is 1 mod 24.
- **(ii)**: every prime factor of every d is 1 mod 8 (363/363).
- **(iii)**: the number of primes p | d with (1+sqrt2|p) = -1 is even in every case (363/363). 214 have none and
  **149 have exactly two**, so the test is not trivial (e.g. d = 57615846289 = 8641 * 6667729, both characters -1).
  If the condition held only by chance (each point passing with probability 1/2), 363 passes in 363 would have
  probability 2^-363.
- 121 of the d are prime, and every one of them is of the form x^2 + 32y^2.
- Place by place, over all 32 sign choices, I compared (d, F(P))_v at infinity and at every prime dividing 2dF(P)
  with the proof's predicted value (1 off d, (1+sqrt2|p) at p | d). **114,008 symbols, 0 mismatches.** F(P) was
  never 0.
- The author's 313 point (235225, 148200, 77616) appears in my list.

## Side claims re-checked

- (1+sqrt2|p) = +1 iff p = x^2 + 32y^2: **0 mismatches over all 6,457 primes p = 1 mod 8 below 3e5** (`bc.gp`).
  313 = 5^2 + 32*3^2 and 577 = 17^2 + 32*3^2, so both survive. 1489, 1753, 1873 and 2281 have character -1, so all
  four are removed.
- Survivor count (`surv.gp`, with the stated admissibility: d = 1 mod 24 squarefree, all p | d = 1 mod 8, and
  (d|11), (d|19) ≠ -1). There are 652 admissible d < 2e5 and 338 removed, and 524 prime and 271 removed, which
  matches section 3. The first removed are 1489, 1753, 1873, 2281, 3697 and 4129.

## Wording to fix (none of it affects the proof)

1. Lemma 3, aei case: "v(e) = v(u) = 2m" reuses the letter m, which is Lemma 4's parameter. Rename it (say 2k).
2. Generic case: "T = 0 forces u + v = 0" uses a T that is never defined. It should say: X_4 X_4' = -(t_b + t_h)^2,
   so X_3 or X_4 vanishes mod p only when u + v = 0 mod p, which on L_a = 0 is the g-point. Also, "t_c or t_d vanish"
   is irrelevant, because c and d are not used.
3. g-point: the unit member of pair 4 is ±2t_e or ±4t_h, which becomes "±2 or ±4" only after normalising t_h = 1.
   Say so.
4. The Corollary relies on e3z/structural-lemmas only for "d is odd", not for the whole of d = 1 mod 24. The corner
   shape meets that lemma's hypotheses:
   - the centre is a square, and there are at least 7 squares;
   - there are three full lines through the centre: c-e-g, b-e-h and d-e-f, with steps v, u+v and u-v;
   - the steps v and u+v have determinant 1.

   So after square-primitive scaling, E is odd, both full-line steps are 0 mod 8, and u = v = 0 mod 8. Then
   a = e + u = 1 mod 8 is odd, and so d is odd. I re-read these steps in e3z/structural-lemmas/NOTES.md and found them
   correct.
5. **Simplification (a second proof of (ii)).** Lemma 3 is not needed. Lemma 1 already gives (d, -1)_p = (d, 2)_p = 1
   at every p | d. For odd p with v_p(d) = 1, (d, -1)_p = (-1|p) and (d, 2)_p = (2|p), by the tame-symbol formula
   (p u, b)_p = (b|p) for units u and b. So -1 and 2 are both squares mod p, and p = 1 mod 8. Lemma 3's three-case
   valuation analysis (which I also checked and found correct) is therefore a second, independent proof of (ii).
6. Section 0 item 1 marks "no obstruction of Theorem A's kind exists for 313" as [P]. That is right only in the narrow
   sense that any argument valid for every seven-cell point cannot exclude 313. It says nothing about Brauer classes
   pulled back from the seven-cell quotient, and the author's own [H] bullet already says so.

---

# Part II: Theorem C of C-centre-theoremA.md (the centre analogue)

Scope addition from the coordinator. The method is the same as Part I. The scripts are new and in
`REFEREE-theoremA-work/`:
- `centre_identity.gp` (the identity);
- `centre_local.gp` (exhaustive F_p checks);
- `centre_padic.gp` (p-adic sampling);
- `centre_search.gp` -> `centre_search_100k.out` (rational points);
- `centre_surv.gp` (survivor count).

I did not read or run the author's `centre_identity.gp`, `special_centre.sage` or `centre_control*.gp`.

## Theorem C, verdict: CORRECT

Theorem C is proved as written: for odd squarefree d > 1 with all p | d = 1 mod 8, a rational point of V^centre_d
forces prod_{p|d} (1 + sqrt2 | p) = +1. The 1 mod 8 hypothesis is used in several places:
- the partner swap X <-> X', since (d, 2)_p = (2|p) and X X' = -2v;
- the ±2 unit members at the aei and ceg points;
- iota being a square at the ceg point;
- d = 1 mod 8 at the place 2.

It cannot be derived from the cell norms, which give (d, -1) but not (d, 2). Lemma C3 gives only p = 1 mod 4. The hypothesis is genuinely needed for this class, as checked below. I found no gap. The only problems
are wording, listed at the end of this part.

## C-1: Lemma C4, re-derived [exact]

`centre_identity.gp` checks the identity
T (t_d + j t_h) - [((j-1)/2) M^2 + ((1+j)/2)(t_d^2 + t_h^2 - 2t_c^2)], with M = -j t_d + t_h + (j-1) t_c, as a
polynomial in t_d, t_h, t_c. **It is 0 for j = +I and for j = -I.**

Controls, all of which behave as expected:
- L_d + L_h - 2L_c = 0, so the bracket vanishes on V.
- T T' = -(t_d - t_h)^2 + 2(t_d^2 + t_h^2 - 2t_c^2).
- (j t_h - t_d)(t_d + j t_h) = -(t_d^2 + t_h^2).
- Flipping the sign of j t_d inside M breaks the identity.

## C-2: local symbols [by hand + exhaustive F_p + p-adic sampling]

**By hand.**
- Lemma C1: the differences c - e, g - e, a - e and h - e are v, -v, u and u+v, so (d, -1) = (d, u) = (d, v) =
  (d, u+v) = 1 at every place.
- Lemma C2: X X' = b - d = -2v, and T T' = -(t_d - t_h)^2 because d + h = 2c.
- Bad reductions at odd q:
  - both members of (X, X') vanish only when t_b = t_d = 0, which is (1:1:0), where L_e = L_c;
  - both members of (T, T') vanish only when t_c = 0 and t_d = -t_h, which is (1:0:-1), where L_e = L_a.

  Both are impossible when (d|q) = -1, and both points lie off e = 0.
- At q ∤ d, (d, 2)_q = 1, so swapping partners is harmless.
- p | d, generic case (u, v ≠ 0 mod p):
  - all four of X, X', T and T' are units, because t_d^2 - t_h^2 = -2u;
  - t_d + j t_h is a unit, because (t_d + j t_h)(t_d - j t_h) = 2t_c^2 = 2v;
  - so F (t_d + j t_h)^2 = -(j-1) t_c^2 M^2, and (F | p) = (1 - j | p) = (1 + sqrt2 | p).

  At the b-point (u + v = 0) we have t_b = t_h = 0. There "t_b = j t_h" holds for both j, and (1 - j | p) =
  (1 + j | p), so the case is fine. The text should say this (wording item 2).
- aei point (u = 0): X = ±iota ∓ 1 is a unit. The unit member of (T, T') is ±2t_c (if t_d = -t_h) or ±4 (if
  t_d = t_h), and both have trivial character.
- ceg point (v = 0): the unit member of (X, X') is ±2iota, with character 1 because iota is a square. T = T' =
  t_d + t_h = ±iota ± 1.
- Real place and 2: d > 0, and d = 1 mod 8.

All the steps check out.

**Exhaustive F_p, p | d** (`centre_local.gp`, Part A). This takes every reduction (0 : u : v) with a, b, c, d, g, h
squares or 0, and every root choice, for all 101 primes p = 1 mod 8 in [17, 3000]. It checks (a) no pair has both
members 0, (b) X and X' are consistent (character of X = (2|p) times the character of X'), T and T' agree, and
(c) the value equals (1+sqrt2|p). **290,484 cases, 0 failures.** At the 13 primes p = 5 mod 8 below 200, both values
occur, so the hypothesis is needed.

**Exhaustive F_q, (d|q) = -1** (Part B). Every odd prime q <= 101, all points with the six cells squares or 0 and e
a non-square or 0, with representatives taken up to square scaling only. **19,220 cases; every pair has a unit
member.** (A first run that normalised the leading coordinate to 1 saw only 1,276 cases. That was my bug, fixed
before these numbers.)

**p-adic sampling** (`centre_padic.gp`). Points with v_p(e) odd near the generic locus and near u = 0, v = 0,
u + v = 0 and u = v. 2,700 to 3,800 points per prime, at least 27 in each region, 16 sign choices each.
- At 12 primes p = 1 mod 8 (17, 41, 73, 89, 97, 113, 137, 313, 577, 1489, 1753, 7393): **682,544 symbols, 0
  failures.** Every value equals (1+sqrt2|p).
- At p = 5, 13, 29 and 37 the values split exactly 50/50. This is forced: flipping the sign of t_b multiplies the
  symbol by (2|p) = -1. So at p = 5 mod 8 the class is not constant even on one point's sign orbit, which is a
  sharper reason than the author's region-by-region observation. (My first run counted failures at
  chi = -1 primes. The cause was my sampler, which let v_p(e) be even. With the filter added there are 0 failures.)

**Non-degeneracy.** The proof uses u, v and u+v non-zero (Lemma C1, and F ≠ 0 through v ≠ 0 and u ≠ 0). For the
centre shape, Prop. 1 gives all nine entries distinct and non-zero for d not in {1, 2}. Cells f and i are never used.

## C-3: rational points, built independently [exact]

`centre_search.gp` constructs the points as follows:
- c = C^2;
- (D, H) with D^2 + H^2 = 2C^2;
- u = (H^2 - D^2)/2;
- (G, B) from the factor pairs of u = G^2 - B^2;
- e = (C^2 + G^2)/2, and a = e + u is tested for being a square.

I kept non-degenerate points, distinct up to square scaling, with C <= 100,000.

Result: **354 points**, with d = 1 for none of them.
- **Lemma C3 holds on all 354**: d > 0 and every p | d is 1 mod 4.
- 292 have a prime p = 5 mod 8 dividing d, and the theorem says nothing about them.
- **62 have all p | d = 1 mod 8. All 62 satisfy prod (1+sqrt2|p) = +1, and 27 of them have exactly two primes with
  character -1**, so the test is not trivial.
- **8,204 local symbols** (all 16 sign choices, every prime dividing 2dF(P), and the real place): **0 mismatches**
  with the proof's predicted values.

This is much stronger than the author's 4 test points.

## Side claims re-checked

`centre_surv.gp` uses Prop. 2's centre rules: d = 1 mod 24 squarefree, all p | d = 1 mod 4, and (d|q) ≠ -1 for
q in {7, 11, 19, 23, 31, 79}. Below 2e5 it finds:
- 42 admissible d;
- 24 covered (all p | d = 1 mod 8), of which 10 are excluded: 40153, 47041, 51913, 70849, 73417, 91249, 92233,
  110401, 124777 and 198529;
- 18 not covered.

All of this matches section 4.

## Wording to fix in C-centre-theoremA.md (none of it affects the proof)

1. The FLAG line and the Corollary cite e3z/structural-lemmas for "d is odd" ("d = 1 mod 24 [L: Prop. 1,
   e3z/structural-lemmas]"). That lemma is for a *square* centre and says itself that the non-square-centre case is
   not covered. Prop. 1 gets the centre's congruences from nsc/DESIGN 3.1-3.2. In any case, the hypothesis "all
   p | d = 1 mod 8" already makes d odd (and 1 mod 8), so Theorem C and its Corollary need no [L] input at all.
   Delete the citation.
2. In the generic case at p | d, say explicitly that at the b-point (u + v = 0 mod p) t_b = t_h = 0. There j is not
   determined, and either choice works because (1 - j | p) = (1 + j | p).
3. Section 3: the non-constancy at p = 5 mod 8 already happens within the sign orbit of a single point. Flipping
   t_b changes the value by (2|p) = -1. That is the cleanest statement of why 5 mod 8 is out of reach for this
   class.
