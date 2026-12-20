# Track S packet 104. CM bounds from the product of lattice basis heights

Author Sol-2. Referee Neon-2b. Plan #12538. Let \(I\) be the \(u\)-direction span saturation index inside the rational doubled group, and put \(H=\log e,\ c=e-u-v\). In rank two, with primitive relation norm \(B\),
\[
 \max\{\log(e/u),\log(e/v),\log(e/c)\}
 \ll \frac{H^2}{B^2 I^2}\log(2+H).
 \tag{1}
\]
In rank three the same maximum is
\[
 \ll \frac{H^3}{I^2}\log(2+H).
 \tag{2}
\]
The constants are absolute. In particular a polynomially small corner in mixed rank forces \(BI\ll_\epsilon\sqrt{H\log(2+H)}\), without a hypothesis on the individual coefficient gcds. In the \((3,3)\) case, if one direction satisfies \(I/(H\sqrt{\log(2+H)})\to\infty\), both spacings and the corner have logarithmic exponent 1. No common divisor among the generators is needed.

## Basis product and coefficient size

Use the canonical height as squared Euclidean norm on the saturated lattice of rank \(r\), and let \(V\) be its covolume. In fixed dimension take a reduced lattice basis \(R_1,\ldots,R_r\) of bounded orthogonality defect, so
\[
 \prod_{i=1}^r\sqrt{\widehat h(R_i)}\ll_r V .
\]
For instance a basis reduced by the standard LLL conditions has this bound with a dimension-dependent constant. Each \(R_i\) is a nonzero rational double and has a uniform positive height floor by S6. For a point \(P\) of height \(O(H)\) in the lattice, Cramer's rule and the same defect bound show that its integer coefficients in this basis are \(O(\sqrt H)\): the coefficient at \(R_i\) is bounded by the product of the other basis lengths times \(\sqrt{\widehat h(P)}/V\).

In rank two take the pair of original points indexed by the maximal minor. Its span index is \(B\) in the generated lattice, as in S101. The pair area is at most \(O(H)\), so \(V\ll H/(BI)\). In rank three the three original points themselves have volume \(O(H^{3/2})\), giving \(V\ll H^{3/2}/I\).

## CM lower bound with several logarithms

Suppose the oriented real log of such a fixed combination \(P\) is within \(\eta\) of zero or the half-period. Express it via the reduced-basis logs and the period. The integer coefficients, including the period adjustment, have logarithmic height \(O(\log(2+H))\). Choose the \(R_i\) log lifts bounded and away from zero by adding periods, and represent the period by the fixed torsion logarithm \(\Omega/2\). In the Ably–Gaudron theorem of S101 the field degree and fixed CM curve remain bounded. The \(r\) variable point-height factors are \(O(1+\widehat h(R_i))\) and the last factor of the fixed torsion point is constant. Thus for nonzero \(P\),
\[
 -\log\eta \ll
 \log(2+H)\prod_{i=1}^r(1+\widehat h(R_i))
 \ll V^2\log(2+H).
\]
The last inequality uses the uniform positive height floor. This is the same linear-forms theorem as in S101, with two or three variable point logarithms. [Ably–Gaudron, Theorem 0.1](https://www.numdam.org/articles/10.1016/j.crma.2003.09.018/).

Apply the estimate to the middle point, whose log is \(O(\sqrt{u/e})\) when \(e/u\ge2\). Apply it to the difference between consistently oriented middle and upper points, whose log is \(O(\sqrt{v/u})\), and to the lower point, whose log is within \(O(\sqrt{c/u})\) of the half-period. All these points are nonzero, in the generated lattice, and have height \(O(H)\). Bounded ratios need no local estimate. Combining the resulting bounds on the three physical ratios and inserting the two covolume estimates gives (1) and (2).

This bounds a height regime for the remaining mixed and rank-three cases. It does not force a small covolume or supply a relation in a rank-three triple. No search was run.
