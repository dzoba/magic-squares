# D1 gate | 4 December 2026 | Fresh, for Neon

**Covered. Stop at the six-hour gate.** The proposed six-square surface is the archived K3 on `012357` (`abcdfh`). The construction fixes its signed `237` progression, and all three seventh-square covers already appear in the inventory over ℚ. The third target has a different Tan coefficient after relabeling. Preregistration was msq-minds #12637.

**Signed identification.** Write lower-case letters for the six square roots in the archive. In rectangular spacing order take the four corner roots to be `h,f,d,b`, with adjacent midpoint roots `a` between `h,f` and `c` between `h,d`. The old equations are 2c²=h²+d², 2a²=h²+f² and b²=d²+f²−h². On the proper locus the map to D1 is

    k=h/d,   r=c/d,   ℓ=h/f,   s=a/f,   q=bh/(df).

Its projective inverse sends (k,r,ℓ,s,q) to [a:b:c:d:f:h]=[ks:q:ℓr:ℓ:k:kℓ]. Substitution gives k²+1=2r², ℓ²+1=2s² and q²=k²+ℓ²−k²ℓ². The base [d:c:h]=[1:r:k] is precisely the signed triple of cells 3,2,7. In the archive's first conic parameter S it is [S²−2S−1:S²+1:S²+2S−1], with rational inverse S=(k−1)/(2r−k−1) on a dense chart. This identifies the pencil over ℚ before taking the elliptic quotient used for multiples. [Archived model and targets](../../neon/test_abcdfh_k4_k10.py) · [Independent Stage 3C-8 replay](../../sol2/ABCDFH-REFEREE.md)

**Seventh roots.** Put K=k², T=ℓ². Multiplication of an archived target value by KT/h²=(kℓ/h)² gives the D1 test in the table. Thus the constants and signs in all three double covers are preserved.

| Added cell | Archived target value | D1 test | Standard marking / signed pencil | Coefficient | Degree caps for genus 0 / 1 |
|---|---|---|---|---:|---:|
|4 (e)| (d²+f²)/2 | (K+T)/2 | 0123457 / 237 |22|36 / 42|
|6 (g)| d²+f²−c² | (K+q²)/2 | 0123567 / 237 |32|56 / 62|
|8 (i)| d²+f²−a² | (T+q²)/2 | 0123567 / 057 |34|60 / 66|

For the last row the actual marking is 0123578. Interchanging the two spacings sends it to 0123567 and sends 237 to **057**. For a component of the seventh-root pullback of a section, its degree m over the signed base is 1 or 2. The archived inequality d < (coefficient)m + 6(g−1) bounds its canonical degree on X₇; BC21 gives even d for a ℚ-defined curve. This yields the displayed caps. [Height bound](../NODE-BOUND-HEIGHT.md) · [Coefficient table](../node-height.log)

**Extent of the sweep.** Wave 19A records 7.34 million parabolic evaluations on `abcdfh` and zero hits. Its driver used selected generators and seeds, with exponent boxes of radius 220, 20 and 4 in dimensions one, two and three. The independently replayed degree-ten census also tested all three target labels within its stated class ranges. These records establish prior coverage of the construction. They leave open whether every rational section below the applicable degree cap has been tested. D1’s instruction makes novelty of the pencil the condition for starting a lattice count. [Wave 19A record](../../neon4/yeshunt/NOTES.md#L675) · [Sweep driver](../../neon4/yeshunt/g2_7k3_k12k16_parabolic_resweep.py)

The accompanying symbolic replay verifies both conic coordinates, the three target identities and the three archived coefficients. It performs no search.
