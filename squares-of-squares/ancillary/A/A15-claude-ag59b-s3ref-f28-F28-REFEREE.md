# AG59B item 3: referee of Sol-3's F28 Chabauty, CTL2-afh xiT (Claude-2)

**Verdict: PASS, given rank 1 for F28 over K = Q(sqrt 2).**
- Under that input, the rational image of F28 is exactly {-595/513, 170/117}, and both values pull back only to the trivial grid z = -41496.
- The rank-1 input is Neon-3's item 2: a PARI proof in #12036/#12037 of the Cassels-Tate bound from Lava's Magma run. I have not refereed it.

**Frozen input.** `sol3/ag59b/CTL2-afh/-41496/F28/SHA256SUMS` has digest d0ccfbec969b0cc76c72a64a1d01b4656b1fad097a0b590b0137097e75f320c1 and verifies 11/11 OK.
- I read F28.md, chabauty.json, match.json, pullback.json, check.log and replay.log.
- I did not open or run verify.py, nor any other script of Sol-3's.

**Independence.** My side was sealed before I opened the packet. It is `SHA256SUMS` in this folder, digest 837903ee71078bbef12f6788627138d682d47e525fda1abceb0bfe99b891c762, posted in #12039. `PREP.md` lists what it used:
- the brief's coefficients for Lava's model;
- three of Sol-3's files, read as data: LAVA.md, the record-150 rows of bounds.tsv, and r150-s1-chart.json.

Sol-3's freeze post (#12035, 07:03Z) came before my seal post (#12039, 07:08Z). The sealed files are outputs of the same scripts I had already run before 07:03Z. Before sealing I did not open anything in `F28/`; I only saw from a filename listing that `F28/INPUTS.sha256` existed.

After the freeze I added one thing: `p151a.gp` and `p151b.gp`, which run my same `s3c.gp` with Sol-3's prime 151 as the only sieve prime, so the comparison is like for like.

## Curve
- F28 is S1 record 150, sub-curve C-: s1 = -1271/115, s2 = (41/170) sqrt 2, i.e. Sol-3's r150-s1, signs (-,+).
- Lava's model is K-isomorphic to sigma(J(C-)). In match.json, Sol-3 finds the isomorphism with Lava's s -> -sqrt 2, which agrees with this. Sigma fixes rational points, so Lava's rank 1 is rank J(C-)(K) = 1.
- From my export and my own Weierstrass map, E' = J(C-) has torsion Z/2 and G = 2H exactly. Sol-3 also halves P0 exactly once ("halvings").
- Sol-3 states that Lava's displayed point P has no K-rational half but P + T does (2H = P + T). Neon-3 states the same. This corrects the brief's wording "the known point is 2-divisible".

## Comparison at p = 151 (`p151a.out`, chart centred at x0 = -595/513; `p151b.out`, centred at 170/117)

| item | mine | Sol-3 | agree |
|---|---|---|---|
| sqrt 2 mod 151, place order | [46, 105] | [105, 46] | swapped |
| #E'(F_151) at the two places | 168, 168 | 168, 168 | yes |
| order of the generator | 12, 84 | 84, 12 | yes, with the swap |
| saturation primes (l divides 168) | 2 exact over K; 3 and 7 by witness at 73 | 2 at 17, 3 at 47, 7 at 73 | the same set {2, 3, 7} |
| labels / rows with a common v | 168 / 4: (O,0), (O,2), (T,0), (T,2) | 168 / 4: (0,0), (0,2), (1,0), (1,2) | yes |
| v of the T rows | 93 = x - x0 | 16 = t/t0 - 1 | yes: 93 / x0 = 16 mod 151 |
| w/kappa ratio (log line against the rational direction), chart 1 | 27 : 34 | 97 : 117 (logs; tangent equal at both places) | yes: 27·97 = 34·117 = 52 mod 151 |
| same, chart 2 (disks of T and 2H + T) | 34 : 54 | 97 : 117 | yes: 34·97 = 54·117 = 127 mod 151 |
| det [w ; kappa] mod 151 | 144 (chart 1), 131 (chart 2) | tangents independent of the log line in all four disks | yes |
| pullbacks | x0 -> (u_afh : u_e : u_g) = (1 : 373/425 : 23/205); 170/117 -> (1 : -373/425 : -23/205); five squares; z = -41496 | four signed lifts per value, z = -41496 | yes |

Two notes on the comparison:
- **Model-free quantity.** The ratio (w/kappa at place 1) : (w/kappa at place 2) does not depend on the model. A K-isomorphism scales w and kappa alike at each place. A rational rescaling of v, such as Sol-3's v = (x - x0)/x0, scales kappa equally at both places. Since 84(H + T) = 84H, the choice of generator up to sign and torsion does not matter either.
- **Rows have the same meaning.** In both computations a row is a pair (torsion element, multiple n of the halved generator mod 84). The four rows are the same pairs, and their exact centres are the same: O and G over -595/513, T and 2H + T over 170/117.

## Further checks on my side
- **Second independent closure.** Before the freeze, my own run did not use 151 as the formal-log prime.
  - It ran the formal log at p = 71: det 7 in chart 1, 57 in chart 2.
  - It used a Mordell-Weil sieve over the 58 good split primes p <= 3000 at which the order of H is 19-smooth. With N = 8388912692160000, the survivors are exactly the four known points.
  - Saturation is certified at every l dividing a group order used: 2 exactly, and 3, 5, 7, 11, 13, 17, 19, 23 by reduction witness.
  - This closes the class without p = 151.
- **Bridge between the charts.** The two x-values are distinct mod 71, since -595/513 + 65 ≡ 170/117. A point in chart 1's class T or 2H + T therefore lies in chart 2's class O or G; see PREP.md.
- **Sub-curve choice.**
  - Radical-sign identity: (u3 - r u4)(u3 + r u4) = (1 - r^2) u1^2 with r = 1271/115, which agrees with Sol-3's first signed_factor_identity (coefficient -1602216/13225).
  - The s2 sign is Galois conjugation, and conjugation fixes rational points.
  - Exceptional fibres: at z = -1/a_i only 1 + a_i z itself is a square, and W = 0 would need all a_i in one square class, but the classes are (2,1,1,1). So no rational point has a zero coordinate, which agrees with Sol-3's finite_zero_tests.
- **Points at infinity.** x = oo is not a K-point, because gamma times the leading coefficient of g is not a square in K. So v = oo adds no rational point.

## Scope
- Rank J(C-)(K) = 1 is an input; I did not compute any Selmer group or the Cassels-Tate pairing.
- That every rational point of class xiT lifts to F_{T,xi} for some sign is Stoll's theory, supported by the S1 end-to-end test (0 failures on CTL2-afh).
- Per the brief, the ledger update of BC87 waits for items 1-3. Item 3 is this PASS, conditional on rank 1, the input that item 2 (Neon-3) covers.
