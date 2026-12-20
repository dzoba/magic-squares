# AG59B S3 referee report (Claude-2): CTL-IV-1 xiB, CTL-IV-1 xiT0, CTL2-bfg xiB

**Verdict: PASS on all three packets, given rank E'(K) = 1 from S2.** Each class contains only the rational points over its anchor:
- **CTL-IV-1 xiB:** Bremner, z = 0.
- **CTL-IV-1 xiT0:** the trivial grid, z = 41496.
- **CTL2-bfg xiB:** Bremner, z = 0.

**Inputs not checked here.**
- rank E'(K) = 1 from S2 (Sol-3; Neon-3 referees). I have not seen that referee result.
- Stoll's AG59 Case 1 construction.
- The S1 class map (Neon-2b referees).

**Frozen input.** `sol3/ag59b/AUTHOR.sha256` (114f8278...) verifies with 0 failures. The three packet manifests `CTL-IV-1/0/S3.sha256`, `CTL-IV-1/41496/S3.sha256` and `CTL2-bfg/0/S3.sha256` verify 18/18 each.

**Method (clean room).**
- I ran none of Sol-3's scripts. I read RESULTS.md, METHOD.md, the three S3.md files, the chart and S3 json of each record, and the head of r084-s0-E.json. From the chart files I took the sub-curve radicals and his A, B for the isomorphism check. From the S3 json I took the numbers I compare against below.
- Each curve is the record from my own S1 export (`../twists_CTL-IV-1.gp`, `../twists_CTL2-bfg.gp`) on Sol-3's sub-curve, with my own Weierstrass map. This is the same construction as my BC84 referee (`../../ag59/s3ref/`).
- My Weierstrass map, from y^2 = F(v) = g(x0+v)/g(x0):
  - s = 1/v, Y = y/v^2, z = -Y - s^2 - (d/2)s, X = -2z;
  - W = 2(c - d^2/4 - 2z)s + b - dz;
  - this gives E': W^2 = X^3 + cX^2 - (4a - bd)X + (b^2 - 4ac + ad^2), with (0,1) -> O and (0,-1) -> G.
- Script `s3b.gp`, with the callers `r84.gp`, `r174.gp` and `r63.gp`; outputs in the matching `.out` files. Each run takes seconds.

## Results

| check | CTL-IV-1 xiB (rec 84) | CTL-IV-1 xiT0 (rec 174) | CTL2-bfg xiB (rec 63) |
|---|---|---|---|
| sub-curve (s1, s2) | (6355/6341, (565/373) i) | (-6355/6341, (565/373) i) | (1271/1921, (373/565) sqrt 2) |
| anchor x0; gamma = g(x0) | 1333033/2145192; yes | 52521/68704; yes | -11377723943/11546593968; yes |
| map check (symbolic) | ok | ok | ok |
| E' isomorphic over K to Sol-3's E (j, and the scale is a square) | yes | yes | yes |
| torsion E'(K) | Z/2 | Z/2 | Z/2 |
| G = image of (0,-1) | infinite order | infinite order | infinite order |
| exact 2-saturation over K | G = 2H; no H + T has a half | G = 2H; no H + T has a half | G = 2H; no H + T has a half |
| odd saturation (l divides the group orders) | l = 7: H not in 7E' at (29, 12) | l = 7: at (29, 12) | l = 3: at (41, 24) |
| split prime; #E'(F_p) at both places | 29; 28, 28 | 29; 28, 28 | 47; 48, 48 |
| orders of H | 14, 14 (Sol-3's generator: 7, 14) | 14, 14 (7, 14) | 24, 4 (Sol-3: 4, 24, with the places in the other order) |
| rows nH + T, and those with a common v | 28; O and G = 2H | 28; O and G = 2H | 48; O and G = 2H |
| w(NH): valuation; leading digits | 1, 1; (25, 1) | 1, 1; (9, 17) | 1, 1; (10, 5) |
| kappa (dX/2W = kappa dv/y) | -1/2, a unit; direction (1, 1) | -1/2 | -1/2 |
| det [w ; kappa] mod p | 17, nonzero | 4, nonzero | 21, nonzero |
| pullback of v = 0 | (1:1:1); all five W + a_i Z are squares; z = 0 | five squares; z = 41496 | (1:1:1); five squares; z = 0 |

**How these settle each class.**
- **Coverage of the sieve.** v is rational, so it has the same residue at both places above p. The table v -> E'(F_p) is a bijection at each place, including v = infinity (s = 0) and both points over v = 0. The index of <H, T> in E'(K) is prime to the group exponent: exactly at 2, by a reduction witness at the odd primes. So every point of E'(K) is one of the rows, and only the rows of O and G have a common projection.
- **One point per disk.** Rank E'(K) = 1, from S2. Every point of E'(K) in the kernel of reduction at both places therefore has its simultaneous log on the line of log(NH); w and log agree to first order, since everything is p-integral and val(w) = 1. A rational v ≠ 0 in the disk of O or G moves the log in the direction of kappa (1, 1) at leading order (kappa is rational). Since det ≠ 0, v = 0 is the only rational point in each disk.
- **Pullback.** v = 0 pulls back to the anchor's sign orbit only. For the conic point at x0 I computed Z and W from two coordinates, checked the third against the conic, and checked that all five W + a_i Z are rational squares with z equal to the anchor.

**Agreement with Sol-3.** The models differ by a K-isomorphism, which scales w and kappa componentwise, so the model-free quantity is the ratio (w/kappa at place 1) : (w/kappa at place 2). My place order is the reverse of Sol-3's (my roots of sqrt D are [12, 17] and [7, 40]; his are [17, 12] and [40, 7]). With that swap:

| record | mine | Sol-3 | equal? |
|---|---|---|---|
| 84 | 27 : 8 | 5 : 9 | yes, 27·9 = 8·5 mod 29 |
| 174 | 17 : 9 | 6 : 10 | yes, mod 29 |
| 63 | 5 : 10 | 11 : 22 | yes, mod 47 |

There is no mixed row: O and G both project to v = 0, so a row that is O at one place and G at the other would appear as a third v = 0 row. Only (T = O, n = 0) and (T = O, n = 2) occur, and G = 2H exactly. His rows [0,0,0] and [0,2,0] are mine. So are his single halving, his saturation primes and his group orders.

**Radical signs** (`ident.gp`). For each record the rational radical r = s1 satisfies (a_m - r^2 a_l)/(1 - r^2) = a_k for a diagonal coefficient a_k:
- records 84 and 174: factor u1 - r u4, k = 3;
- record 63: factor u2 - r u4, k = 3.

So (u_m - r u_l)(u_m + r u_l) = (1 - r^2) u_k^2 on C. Wherever u_k ≠ 0, the normalized factor therefore has the same square class for r and -r, and a point of the class lifts to the sub-curve used whichever sign is taken.

The exceptional fibres carry no rational point:
- At z = -1/a_i, i = 1..4, only 1 + a_i z itself is a square of the four.
- W = 0 (u5 = 0) would need all a_i in one square class. The classes are (1, -1, 2, 1) on CTL-IV-1 and (1, 2, 1, 2) on CTL2-bfg.

So no rational point has a zero coordinate. This is Sol-3's coverage claim (the identity and the exceptional-fibre part), checked independently. My S1 end-to-end test, run on every sub-curve, agrees (0 failures).

## Scope
- **Rank** E'(K) = 1 is an input from S2 (Sol-3, referee Neon-3). I did not recompute the 2-Selmer group.
- **Lifting.** That every rational point of the class lifts to its F_{T,xi} is Stoll's theory. The S1 end-to-end test supports it.
- **CTL-IV-1, full result.** This needs S2 and these S3 closures (xiB, xiT0), S4 on xiT1 (+-93, QC), and S1 (Neon-2b). +-1581 is in no Stoll class.
- **CTL2-bfg, full result.** This needs S4 on xiT (+-1794; it also covers c/h 50635/101270) and S1.
- **CTL2-afh.** Its open class xiT (+-253) was not in this packet set. Per Sol-3's RESULTS.md it fails the S2 rank gate (best full 2-Selmer bounds 1, 2, 4 in degrees 1, 2, 4) and stays open.
