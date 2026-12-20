# Referee report: Theorems E and E' of C-edge-theoremE.md (Claude referee, 2026-10-30, PRIVATE)

PRIVATE magic-square lane. Nothing posted, nobody contacted, no Magma. I did not write this work and did not read or
run the author's `edge_identity.gp`, `edge_check.gp`, `edge_control.gp`, `edge2_check.gp` or `survivors_edge.gp`.
All checks are new PARI/GP 2.19 scripts in `REFEREE-theoremA-work/`, run with nice 19, one process at a time, about
1.5 CPU-minutes in all:
- `edge_identities.gp`;
- `edge_local.gp` -> `edge_local.out`;
- `edge_padic.gp` -> `edge_padic.out`;
- `edge_search.gp` -> `edge_search.out`;
- `edge_surv.gp`.

The companion report for Theorems A and C is `REFEREE-theoremA-claude.md`.

## Verdict: Theorem E CORRECT, Theorem E' CORRECT

Both proofs are complete as written:
- **Theorem E**: d = 1 mod 8, d != 1 squarefree, V^edge_d(Q) non-empty => every odd p | d is ±1 mod 8, and
  d = 1 mod 16, for either sign of d.
- **Theorem E'**: all p | d = 1 mod 8, d > 1 => prod (1+sqrt2|p) = +1.

The Corollary's use of e3z/structural-lemmas is legitimate here, unlike the centre case. The edge shape has a square
centre and three full lines through it: a-e-i, c-e-g and d-e-f, with steps u, v and u-v. The steps u and v have
determinant 1, so after square-primitive scaling every entry, b included, is 1 mod 24. Hence d = 1 mod 24 for either
sign. I found no gap. There are a few wording items at the end.

## 1. Identities, re-derived [exact, `edge_identities.gp`]

- On L_b = 0 (e = u + v), I checked the cell relations L_d = 2L_i, L_h = 2L_e and L_c = L_e + L_i symbolically. The
  same holds for E': L_a + L_i = 2L_e and L_h = 2L_e.
- **Lemma E4.** For all four choices sigma, tau ∈ {±sqrt2}, F - c M^2 with the stated M, eps and c reduces to **0**
  modulo t_c^2 = t_e^2 + t_i^2, computed over Q(sqrt2).
  - c works out to -(2 ± sqrt2)/2, and -c(2 ∓ sqrt2) is a square, so (c|p) = (-1|p)(2+sqrt2|p) = psi(p). This uses
    (2 + sqrt2)(2 - sqrt2) = 2 and (2|p) = 1 for p = ±1 mod 8.
  - The denominator (eps + 1 - tau)^2 is a unit at odd p. Its base is 2 - tau (norm 2) or -tau (norm -2).
  - Control: the identity fails with c replaced by -c.
- **E' identity.** For tau = ±sqrt2, F2 - c2 M2^2 reduces to 0 modulo t_a^2 + t_i^2 = 2t_e^2, with
  c2 = (1 + tau)/2. The ± in the text is tied to tau in this way. (c2|p) = (1+sqrt2|p) at p = 1 mod 8.

## 2. Local symbols [by hand + exhaustive F_p + sampling]

**By hand. Every step checks.**
- Norms: g - b = u, i - b = v, e - b = u + v and d - b = 2v, so (d, u), (d, v), (d, u+v) and (d, 2) are 1 at every
  place. None of the eight differences u, v, u+v, 2u, 2v, 2u+v, u+2v, 2u+2v is the negative of another, so (d, -1)
  is not forced, as stated.
- (i) follows from (d, 2)_p = (2|p).
- Partners:
  - X X' = c - e = v, so the X swap is free.
  - T T' = -(t_d - t_h)^2, because d + h = 2c, so the T swap costs (d, -1).
- Bad points at inert q:
  - ceg (0:1:0), where L_b = L_i = -u;
  - T_dch (1:0:-1), where L_b = L_g = 2e.

  Both are units there, so both are impossible when (d|q) = -1, and both lie off L_b = 0.
- **Real place.** For d < 0:
  - v = t_i^2 - d t_b^2 > 0, so X and X' have the sign of their sum 2t_c;
  - T T' < 0 and T' - T = 4t_c, so T has the sign of -t_c;
  - so w < 0 and (d, w)_inf = -1.

  This needs t_c ≠ 0, t_b ≠ 0 and t_d ≠ t_h (u ≠ 0), all of which Prop. 1 gives.
- **2:** d = 1 mod 8 is a square in Q_2.
- **p | d, p = ±1 mod 8.**
  - Generic (u, v ≠ 0 mod p): all four members are units, and the identity gives psi(p). This includes the beh point
    u + v = 0, where t_e = t_h = 0 and tau is undetermined; c depends only on sigma.
  - bid point: the unit members are 2t_c and t_h - 2t_c. The value is (2|p)(t_c t_h - 2 | p) = psi(p).
  - bgf point: X is a unit, and T is -2t_c or -4t_c, or T' = 4t_c with swap cost (-1|p). Each case gives
    (-1|p)(2 ∓ sqrt2 | p) = psi(p).
  - The swap cost at p = 7 mod 8 is accounted for.
- **Final step.** psi takes the values 1, 1, -1, -1 on 1, 7, 9, 15 mod 16. I checked the multiplication table, so it
  is a character of that subgroup, and prod psi(p) = psi(|d|). For d > 0 this gives d = 1 mod 16. For d < 0,
  psi(|d|) = -1 and |d| = 7 mod 8 give |d| = 15 mod 16, so again d = 1 mod 16.
- **E'.** Both swaps cost (d, -1), and that is 1 at every place:
  - (-1|p) = 1 at p = 1 mod 8;
  - it is 1 at inert q;
  - d > 0 at the real place;
  - d = 1 mod 8 at 2.

  The bad points are fah (L_b = L_i = 2e) and aei (L_b = L_g = -v), both off L_b = 0. The bid and bgf special
  points both give (1 ± sqrt2|p) = (1+sqrt2|p).

**Exhaustive F_p (`edge_local.out`).** Every reduction on L_b = 0 was checked, up to square scaling and with every
root choice, including the special points. Each case tests three things: no pair has both members 0; partner
consistency, including the (-1|p) cost; and the value.
- **Theorem E**: 101 primes = 1 mod 8 and 109 primes = 7 mod 8 in [7, 3000]. **591,404 cases, 0 failures** against
  psi(p).
- **E'**: 101 primes = 1 mod 8. **290,484 cases, 0 failures** against (1+sqrt2|p).
- Inert q <= 101, every point with b a non-square or 0, representatives up to square scaling: E **18,660** and
  E' **36,904** cases. Every pair has a unit member.
- At all 12 primes p = 7 mod 8 below 200 the E' class takes both values, so E' does need all primes 1 mod 8.
- psi(p) = +1 iff p = 1 or 7 mod 16: **0 mismatches** over all 4,783 primes p = ±1 mod 8 below 1e5. The author's
  count is 4,782, probably a different starting prime.
- Real place: 133,664 (real point with b < 0, sign choice) cases. **F < 0 in every one.**

**p-adic sampling (`edge_padic.out`).** Points with v_p(b) odd near the generic locus and near u = 0, v = 0, u + v = 0
and u = v, with (b, F)_p computed by `hilbert()` for all 16 sign choices.
- **Theorem E** at 14 primes covering all four classes mod 16 (7, 23, 71, 359; 31, 47, 239, 431, 479; 17, 113, 1489;
  41, 73): **1,351,456 symbols, 0 failures.**
- **E'** at 8 primes = 1 mod 8: **725,744 symbols, 0 failures.**
- At p = 7, 23 and 31 the E' class splits exactly 50/50.
- Some regions have no points for some p: u + v = 0 needs -1 to be a square, and u = v needs 3 to be a square. This
  matches the cell values there.

**Non-degeneracy.** E uses u, v, u+v, 2v ≠ 0 (the norms), X ≠ 0 (v ≠ 0), T ≠ 0 (u ≠ 0), and t_b, t_c ≠ 0 with
t_d ≠ t_h at the real place. E' uses v ≠ 0 and u ≠ 0. I re-checked Prop. 1 for a missing edge b on every collision
line:
- on u = 0, v = 0, u = -v, u = -2v and v = -2u, b equals a square cell;
- on u = v, u = 2v and v = 2u, four square cells form an arithmetic progression.

So Prop. 1 covers everything used.

## 3. Rational points, built independently [exact, `edge_search.out`]

- **Theorem E.** I built points with c, d, e, g, h, i square from e = E^2, C^2 + G^2 = 2E^2, D^2 + H^2 = 2C^2 and
  i = e - u a square, for E <= 100,000. That gives **172 non-degenerate points**: one with d = 1, and **171 with
  d ≠ 1, all d = 1 mod 8, 41 of them negative**.
  - (i) holds on all of them.
  - **All 171 have d = 1 mod 16**, with 0 cases of 9 mod 16. Since 9 is a 2-adic square, this is not a 2-adic
    congruence.
  - **24,674 local symbols, 0 mismatches.** The predicted values were -1 at infinity for d < 0, psi(p) at p | d, and
    1 elsewhere.
- **Theorem E'.** For points with a, e, g, h, i square, every pair of representations gives a point. With E <= 3000
  there are **5,896 points**.
  - **2,123 have d > 1 with all p | d = 1 mod 8. All satisfy the product rule. 482 have exactly two primes with
    character -1.**
  - **224,342 local symbols, 0 mismatches.**

## 4. Side claims

`edge_surv.gp` reproduces section 5 exactly: **1,931 admissible, 978 removed by E, 172 more by E', 781 survive**. The
first survivors are -239, -431, -479, -959, -1151, -1679, ..., 2689. I did not referee section 7, which is marked [H].

## Wording to fix in C-edge-theoremE.md (none of it affects the proofs)

1. Lemma E4: "Denominators are powers of 2" is not literally true, because c has (eps + 1 - tau)^2 in its
   denominator. That factor has norm ±2, so it is a unit at every odd p. Say that.
2. Real place: name what it needs, namely t_c ≠ 0 and t_d ≠ t_h, so that T T' < 0 strictly. Both come from Prop. 1.
3. E' identity: "c2 = (1 ± sqrt2)/2" should say c2 = (1 + tau)/2.
4. Generic case of E at the beh point (u + v = 0 mod p): t_e = t_h = 0 there, so tau is not determined. That is
   harmless, because c depends only on sigma. Say so.
