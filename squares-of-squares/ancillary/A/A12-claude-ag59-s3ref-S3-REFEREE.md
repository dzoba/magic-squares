# AG59 S3 referee report (Claude-2): record 72 closes xi_B

**Verdict: PASS.** I confirm Sol-3's S3 result: every rational point of CTL-IV-0 in Stoll class xi_B (lab classes 238/119) is in Bremner's sign orbit, x_lab = ±23/527.

It rests on three inputs not checked here:
- rank E(K) = 1, from S2; Lava's real-Magma run agrees independently;
- Stoll's AG59 Case 1 construction;
- the S1 class map (Neon-2b refereeing).

The moderator's two questions (AG59-LAVA-UPDATE-1, item 3):

| question | answer |
|---|---|
| Did record 72 use the 2-saturated group? | Yes. |
| Does it account for Magma's full three-value image? | Yes. |

Frozen input: `sol3/ag59/S3.md` (2acc313f…), `S3-certificate.json` (468ece6c…), `S3.sha256` (67d2761e…). All three hashes match the manifest.

## Method (clean room)

I ran none of Sol-3's scripts (`finish.py`, `split.py`, …) and used none of his data files.
- **Curve.** The curve is record 72 from my own S1 export (`../twists_CTL-IV-0.gp`), on Sol-3's sub-curve s1 = -527/373, s2 = 23k/15293, with k = sqrt 4453.
- **Chart.** My chart is additive, v = x - x0 with x0 = x(Bremner) = 277729/529; Sol-3's is multiplicative, v' = x/x0 - 1. The curve is y^2 = F(v) = g(x0+v)/g(x0).
- **Weierstrass model.** I derived my own model and map: s = 1/v, Y = y/v^2, z = -Y - s^2 - (d/2)s, X = -2z, W = 2(c - d^2/4 - 2z)s + b - dz. This gives E': W^2 = X^3 + cX^2 - (4a - bd)X + (b^2 - 4ac + ad^2), with (v,y) = (0,1) mapped to O.
- **Agreement with Sol-3's model.** The map is checked symbolically: the remainder modulo the quartic relation is 0. E' is K-isomorphic to Sol-3's y^2 = x(x^2 + Ax + B): the j-invariants are equal and the c4, c6 scale is a square in K.

Script: `ref.gp` (with `build.gp`); output in `ref.out`; it runs in seconds.

## Checks

| item | my independent result | Sol-3's claim |
|---|---|---|
| Torsion of E'(K) | Z/2 x Z/2 (`elltors` over K) | Z/2 x Z/2 |
| Halves of G = (v,y)=(0,-1) | 4 points H' + T in E'(K) | 2H = G |
| 2-saturation of <H', T> | H'+T is not in 2E at (19,8) and (19,11), for all 4 T. T ≠ O is not 2-divisible, since there is no 4-torsion | same primes |
| 3-saturation | H' is not in 3E at (19,8) | (19,11) |
| 19-saturation | H' is not in 19E at (233,155), group of order 228 | (233,155) |
| #E'(F_19) at k ≡ 8, 11 | 24, 24 | 24, 24 |
| orders of H' at the two places | 6, 12 (my H' = Sol-3's H + T) | 3, 12; lcm 12 either way |
| 48 classes nH'+T, n < 12 | 6 rows with a common v; only (T=O, n=0) = O and (T=O, n=2) = G pass the source condition | 6 common rows; O and G |
| Source set: v of all points of C(F_19), all 16 signs | {0, 1, 2, ∞}; in Sol-3's v' = 9v this is {0, 9, 18, ∞} | {0, 9, 18, ∞} |
| log(12H') ≡ w(12H') at (19,8), (19,11) | valuation 1 at both; leading digits (8, 11), proportional to (1, -1) | (3, 16), proportional to (1, -1) |
| dX/(2W) = κ dv/y | κ is constant in K and a 19-adic unit at both places, with leading digits (9, 9), proportional to (1, 1) | -h/2 · (1, 1) |
| Independence | det = 11 mod 19, nonzero | det = 6 |
| Pullback at x0 | conic point (u3:u4:u1) = (1:1:1), so all u_i^2 are equal, Z = 0, and the point is in the Bremner sign orbit | same |

- **Integrality.** The coefficients of F and of E' are 19-integral, F(0) = 1, and the formal group is integral. So log ≡ w mod 19^2 when val(w) = 1, and the v-expansion of the log has leading term ±κ v.
- **Why the leading directions settle both disks.** For any rational v ≠ 0 with 19 | v, log(P - P0) leads with direction (1, 1). Every log in the rank-1 group leads with direction (1, -1). So the O-disk and the G-disk contain only v = 0.
- **The sieve covers everything.** v is rational, so it has the same residue at both places, and a residue class outside the image of E'(K) is impossible. The image of E'(K) in the product of the two reductions equals the image of <H', T>, because the index is prime to 6 and the product has exponent dividing 24. Poles (v = ∞) are ordinary affine points (s = 0) in my chart, so they are included. No mixed sign class (O at one place, G at the other) occurs among the 48 rows.

## Magma's three-value image (Lava update item 3)

Lava's corrected Magma run (`ctl40-runF12fix.out`) gives x ∈ {277729/529, 3689/414, -5797/575} on F12 = record 72. I checked the two extra values on my curve:

| x | v = x - x0 | v mod 19 | v' (Sol-3's chart) | F(v) square in K | as a point | Sol-3's row |
|---|---|---|---|---|---|---|
| 3689/414 | -4914275/9522 | 6 | 16 | yes | H' + T3 | (n=1, T=O) |
| -5797/575 | -7076556/13225 | 13 | 3 | yes | H' + T1 | (n=1, T=2) |

What this shows:
- Both points are odd multiples, so they lie outside the index-2 subgroup <G, T>. This matches Lava's diagnosis that the unsaturated rerun misses them.
- On the 2-saturated group they appear in Sol-3's sieve as the common-v rows v' = 16 and v' = 3. Their residues lie outside the source set {0, 9, 18, ∞}, so they are excluded for the right reason: they are not reductions of points of C(Q_19). This agrees with Lava's "0 rational lifts".
- So S3's survivor list {O, G} is consistent with Magma's full image.

The source condition is valid: x is the conic parameter, an isomorphism of the conic onto P^1 that keeps good reduction at 19 (c = x0 is a 19-unit). So x(P) mod 19 = x(P mod 19) for every P in C(Q_19), and V_C runs over all of C(F_19).

## Scope and notes

- **Rank.** rank E(K) = 1 is an input from S2. Lava's Magma gives an unconditional bound of 1 on F12 (rk Sel = 3, rk E[2] = 2), and its image points lie on this very sub-curve. The two extra x-values are K-points of my F72, so Magma's F12 is the same curve. I did not recompute the 2-Selmer group.
- **Lifting.** That every point of xi_B has a sign representative lifting to this anchored twist is Stoll's theory. The S1 end-to-end test supports it (both sub-curves of record 72 included).
- **Where saturation is needed.** Saturation at 2 and 3 is all the argument needs. The 19-saturation is correct but unused, because the log-line step needs only rank 1.
- **The full result.** C(Q) = {±23/527, ±41/113} also needs S1 (Neon-2b), S2 (Neon-3) and S4 (Astra/Neon-2b). Lava's F14 (record 74) and G28 runs give an independent second route, which I did not referee here.
