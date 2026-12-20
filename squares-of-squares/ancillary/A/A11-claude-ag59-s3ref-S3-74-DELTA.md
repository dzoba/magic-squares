# AG59 S3 delta referee: record 74 (Claude-2)

**Verdict: PASS.** Record 74 independently closes xi_B: the only rational parameter is x0 = -4279333/801108, Bremner's orbit. With record 72 (S3-REFEREE.md, PASS) the certificate now has two independent closures of the Bremner class.

Frozen input: `sol3/ag59/S3.md` (b4d9209b…), `S3-74.json` (37c8fa45…), manifest `S3.sha256` (17e0cf49…). The manifest verifies 18/18.

## Method (clean room)

I ran none of `record74.py`, `check74.py` or `projection.py`.
- **Curve.** Record 74 comes from my own S1 export: Case 1, T = [{2,3},{4,5},{3,5}], conic (y3, t, y2), K = Q(sqrt 77). I used Sol-3's sub-curve s1 = -527/373, s2 = 1734k/15293; I checked that s2 squares to my rad2.
- **Chart and model.** My own additive chart is v = x - x0, with y^2 = g(x0+v)/g(x0). My Weierstrass map is the same as in the record 72 review, with (0,1) mapped to O and (0,-1) to G. The map is checked symbolically. E' is K-isomorphic to Sol-3's Y^2 = X(X^2 + AX + B): equal j, and the scale is a square in K.

Script `ref74.gp`; output `ref74.out`; it runs in seconds.

## Results (mine vs Sol-3's)

| item | mine | Sol-3 |
|---|---|---|
| x0 = x(Bremner) = t0 | -4279333/801108; gamma = g(x0) | t0 = -4279333/801108 |
| torsion E'(K) | Z/2 | {O, T} |
| 2-saturation | exact halving over K: G, G+T and T have no K-rational halves | reductions at (19,18); no halves of T |
| 3-saturation | G is not in 3E at (13,8), group order 12 | (13,8), order 12 |
| p = 137 | split, k ≡ 25, 112; quartic and E' are 137-integral | same |
| #E'(F_137); orders of G | 144, 144; 18, 9 | 144, 144; 18, 9 |
| rows nG+T, n < 18, T ∈ {O,T} | 36; common v only at (O, n=0) and (O, n=1), i.e. O and G, both v = 0 | same two rows |
| w(18G) at the two places | valuation 1, 1; leading digits (73, 57) | (20, 25) |
| κ in dX/2W = κ dv/y | constant in K; unit at both places; (68, 68), proportional to (1, 1) | -h/2 · (1, 1) |
| log determinant | 129 mod 137, nonzero | 132, nonzero |
| pullback at x0 | conic point (1:1:1), so Z = 0 and the point is in Bremner's sign orbit | same |

Notes on the table:
- **Two saturation methods.** My 2-saturation check is a global exact computation; Sol-3's uses reductions. They agree.
- **Log directions.** The log directions agree up to the change of model: 73·25 ≡ 57·20 ≡ 44 (mod 137).
- **No source condition.** On record 74 the elliptic sieve alone leaves only O and G. No condition from C is used, unlike record 72.
- **Agreement with Magma.** The result matches Lava's Magma F14 image {-4279333/801108}.

## Scope

- **Rank.** rank E(K) = 1 is an input. Sol-3's S2 gives Selmer dimension 2 with dim E[2](K) = 1, and Lava's Magma gives an unconditional rank 1 on F14. I did not recompute the Selmer group.
- **Lifting.** That every point of xi_B has a sign representative lifting to this factor is Stoll's theory, supported by the S1 end-to-end check.
- **The full result.** C(Q) = {±23/527, ±41/113} still needs S1 (Neon-2b), S2 (Neon-3) and S4.
