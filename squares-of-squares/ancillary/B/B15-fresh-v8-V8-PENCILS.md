# V8 pencil and lift packet | 4 December 2026 | Fresh, author packet for Neon

**Outcome.** On each of the eight surviving quotient maps there is an explicit elliptic pencil over Q. Its generic pullback has genus five. Both genus-one pencils from the quadric rulings also have genus-five geometric components upstairs. No rational fibre in these families has a Q-defined genus-at-most-one component with proper points at the three required places. An additional horizontal test finds actual genus drops: on 0123457 a genus-one component requires √6, and on 0124678 two genus-zero presentations require √3. Both obstructions already occur over Q₂ and Q₃. These conclusions concern the pencils specified here.

## Quotient and inverse map

Use transverse h and tangential t, with (t,h)=(u,v) for the mirror v=0 and (t,h)=(u+v,(u−v)/2) for u=v. The three signed fixed roots satisfy F_j²=e+jt, j=−1,0,1. Write the roots in the flipped pair as A,B and in the unflipped pair as C,D, ordered so that
A²,B²=m₁±ah and C²,D²=m₂±bh, with m_i=e+q_i t. Either table entry can be the flipped pair. The number after the semicolon is the positive transverse coefficient a or b.

| Marking | Pair (q; coefficient) | Other pair (q; coefficient) |
|---|---|---|
|0134578|13 (−1;1)|57 (1;1)|
|0124678|02 (1/2;1)|68 (−1/2;1)|
|0123468|13 (−1;1)|26 (0;1)|
|0123457|02 (1/2;1)|35 (0;2)|

Set λ=a/b, Z=C+D, T=C−D, W=AB, P=A+B, N=A−B; then PN=λZT. The quotient has the following birational weighted projective model over Q, in weights (1,1,1,1,2) for (F₋,F₀,F₊,Z,W):
    
    F₋²+F₊²=2F₀²,     4W²=4m₁²−λ² Z²(4m₂−Z²),
    e=F₀²,            t=(F₊²−F₋²)/2.

Work in the chart F₀=1. To recover a proper point one has to solve **both** T²=4m₂−Z² and P²=2(m₁+W); then N=λZT/P and h=ZT/(2b). The roots are (P±N)/2 and (Z±T)/2. Conversely every proper lift gives these data. The four generic sign choices are exactly H: τ negates T, σ negates P. This proves the invariant field and independence of the two generic square tests. On the proper locus F₀, P, N, Z and T are nonzero, since equality of squares in a swapped pair is improper. The symmetric discriminant is a nonzero square multiple of 4m₂−Z² on this chart. If one starts with rational u,v, the identity (u−v)²=(u+v)²−4uv gives no information. Downstairs those unsymmetrized coordinates are precisely part of what one needs to recover.

## The fixed-root elliptic pencil

Project to the fixed-root conic [F₋:F₀:F₊], which is rational over Q through [1:1:1]. With F₀=1 the displayed quartic in Z is a double cover branched at four distinct points generically (m₁≠0 and m₁²≠λ²m₂²). The point Z=0, W=m₁ gives a Q-section. Its general fibre is therefore elliptic.

Upstairs, after fixing the three signed roots, h is the base variable and the four linear radicands have roots ±m₁/a and ±m₂/b. When these are distinct the four squareclasses are independent over the geometric function field: each has its own single finite odd place. At infinity all four ramify with a **single** inertia of order two. The cover has degree 16, five branch points and genus 5. In general a connected multiquadratic cover of the line with rank r and b distinct branch points has g=1+2^r(b/4−1) in characteristic zero.

This lists every way the genus can change. If m_i=0 the pair consists of opposite squares and has no proper real point. If m₁=±λm₂, the two pairs of marked entries are proportional with factor ±λ, reversing their order for the minus sign. A negative factor excludes a proper real point. For positive λ=1 some marked entries repeat; for λ=2 or 1/2 the 2-adic valuations of nonzero squares cannot differ by one. The boundary F₀=0 is improper. A rational curve component defined over Q in any vertical fibre has a rational image point on the parameter conic; the preceding analysis covers those points without a height bound.

## The two ruling pencils

On PN=λZT take k=P/Z or k=P/T. In each case K=k² is a rational function on the quotient. Write d=K−λ²/K. On the first generic fibre, W=(KZ²−2m₁)/2 and Z²=4(m₁−λ²m₂/K)/d. On the second, W=(K(4m₂−Z²)−2m₁)/2 and Z²=4(Km₂−m₁)/d. Thus each quotient fibre is a double cover of the fixed-root conic. Generically the numerator cuts four simple points: the map from this conic to [e:t] has degree four and is unramified away from the three values e+jt=0. A generic numerator selects a different value since q₁≠q₂. After dividing by F₀² all poles have even order. Both pencils have genus one over Q; no section is needed for this calculation.

On X, any geometrically integral Q-component of a constant-K fibre meeting the proper locus forces k∈Q, since k is a constant in its function field. In particular K must be a rational square even when only *local* proper points are requested. The values 0 and ∞ give an equal pair of squared entries. For finite nonzero k in the first ruling set x=T/Z. For the second interchange T and Z in the following parametrization. Put

    α_j=(j−q₂)/(q₁−q₂),   β_j=1−α_j,
    U_j=α_j K+β_j,        V_j=α_j λ²/K+β_j.
    (2F_j/Z)²=U_j+V_j x²   (first ruling).

This follows by interpolating F_j² between 4m₁=KZ²+(λ²/K)T² and 4m₂=Z²+T², with the factor 4 on the left for all three forms. Once the fixed roots are recovered all swapped roots are rational in x in this projective chart. If d≠0, the three [U_j:V_j] are distinct by the determinant of this linear change (and q₁≠q₂). When all coefficients are nonzero the three disjoint pairs of branch points therefore give rank 3, six branch points and genus 5; infinity is unramified. If d=0 and K is a positive square, then K=λ and m₁=λm₂, disposed of above.

For d≠0 the only remaining exceptions are U_j=0 or V_j=0, at K=(j−q₁)/(j−q₂) or K=λ²(j−q₂)/(j−q₁), when finite and nonzero. The following sets from exact rational arithmetic list both orientations separately where necessary.

| Marking | Exceptional finite nonzero K (first named pair flipped / other) |
|---|---|
|0134578|{−1} in both orientations|
|0124678|{−1, 1/3, 3} in both|
|0123468|{1/2, 2} in both|
|0123457|{1/6, 1/2, 3/2} / {2/3, 2, 6}|

None is a rational square. Thus neither ruling yields an eligible low-genus fibre, including split fibres. Exceptional curves introduced on a resolution over a point of X do not map to curves on X. All charts omitted above are disjoint from the proper locus or covered by the reciprocal ruling parameter.

## Horizontal test on all three fixed roots

Intersect each model with Z=kF_j for j=−1,0,1. These hyperplanes can access curves horizontal for the fixed-root elliptic pencil. Normalize F_j=1, so e=1−jt, Z=k, and C,D=(k±T)/2. The values k=0,∞ are improper. Sign symmetry allows k>0 for rational k. For q₂≠j solve

    t=(T²+k²−4)/(4(q₂−j)),
    F_l²=1+(l−j)t  (l≠j),      A²,B²=1+(q₁−j)t ± λ kT/2.

The four polynomials on the right are degree at most two. Compute all rational zeros in k of their leading coefficients, discriminants (quadratics) and pairwise resultants. Away from these zeros every finite odd branch place is simple and belongs to a single polynomial, giving rank four. Infinity is counted just once if a polynomial has odd degree. At an exceptional k factor each polynomial over Q, reduce multiplicities modulo two, and take the binary rank of the four resulting rows. The geometric number of finite branches is the sum of the degrees of distinct factors with at least one odd multiplicity. This works over the algebraic closure because every conjugate root gives an identical column and constants then split. Apply the same genus formula to each normalized geometric component. The calculation uses no search cutoff for rational roots.

For q₂=j, T²=4−k² is constant. A geometrically integral Q-component meeting the chart forces T∈Q. With x=bh=kT/2, C²=1+x and D²=1−x must both be rational squares; for proper real points 0<|x|<1. The four remaining radicands are linear in t with distinct fixed-root zeros and distinct A,B zeros. Generically they give genus 5. The only possible coincidences occur for |x|=|((q₁−j)/(l−j)−1)/λ| with l≠j. The replay lists all five presentations with q₂=j; none of their collision parameters passes the two rational-square tests on this proper interval.

Across all 24 presentations, the nonconstant cases have eight positive rational collision parameters counted with multiplicity across presentations. Exactly three give geometric genus ≤1:

| Marking | Flipped pair | j | abs(k) | Geometric genus | Obstruction on F_j=1 |
|---|---|---:|---:|---:|---|
|0124678|02|1|1|0|F₋²=T²/3|
|0124678|68|−1|1|0|F₊²=T²/3|
|0123457|35|−1|1/2|1|A²=(2T+3)²/24 and B²=(2T−3)²/24|

The first two force √3 for a proper lift and the last forces √6. In Q₂, 3 is a nonsquare unit modulo 8 and 6 has odd valuation. In Q₃ both have odd valuation. For the last row the other two fixed-root radicands are (4T²+9)/24 and (4T²−3)/12, confirming four geometric branch points for the remaining degree-four cover. These are geometric components conjugate over Q; none meets the three-place properness gate. Negative k yields the same conclusions via the simultaneous sign change of C,D.

**Replay.** Run verify_pencils.py with Python 3 and verify_horizontal.py with Python and SymPy (tested with 1.14.0). The logs give every marking, orientation and exceptional parameter. Geometry is frozen separately. Other pencils and other horizontal curves on these K3s remain open.
