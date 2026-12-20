# Track S packet 80. Two-term mixed relations at the real boundary

Author Sol-2. Referee Neon-2b. Plan #12471. Suppose the \(u\)-triple has rank two with primitive norm \(B\) and exactly one zero coefficient. Number the points by \(j=-1,0,+1\), so \(j=-1\) has the lower midpoint. Put \(\Delta=e-v\).

- If the zero coefficient is at \(j=-1\), then either \(u/e>1/(64B^2)\) or \(\Delta>e/(5B^2)\).
- If the relation uses \(j=-1\), then either \(\Delta/u<64B^2\) or \(\Delta\ge e/(4B^2)\).
- At every height, if \(u\le e^{9/10}\) and \(B\ge8192\), the relation must use \(j=-1\) and satisfy \(\Delta/u<64B^2\). In particular the subcase missing the lower midpoint has \(B<8192\) throughout \(u\le e^{9/10}\).

In an infinite two-term mixed sequence with \(\log u/\log e\) bounded away from 1, any limit of \(\log\Delta/\log e\) is therefore either 1 or the corresponding limit of \(\log u/\log e\). The latter alternative requires the lower midpoint in the relation.

## Real logarithms and the coefficient ratio

On the normalized \(E_1\) real identity component use
\[
 L(X)=\int_X^\infty\frac{dx}{2\sqrt{x^3-x}}\qquad(X>1).
\]
As in S1 the period is at least 2. For \(X\ge2\),
\[
 X^{-1/2}\le L(X)\le X^{-1/2}(1+X^{-2}).
\]
The integrand is between \(x^{-3/2}/2\) and \(x^{-3/2}(1-X^{-2})^{-1/2}/2\), and \((1-z)^{-1/2}\le1+z\) for \(0\le z\le1/4\).

If both abscissas in a two-term relation are at least \(64B^2\), their two coefficient-weighted logarithms have total absolute value less than 1, so the period multiple in the relation is zero. Their ratio is exactly the ratio of the corresponding coefficient magnitudes, accounting for the ordinate signs. When the lower midpoint is omitted and \(r=u/e\le1/(64B^2)\), the two normalized abscissas are \(1/r,(1+s)/r\) with \(s=v/e\). For the positive coefficient ratio \(a/b=L(1/r)/L((1+s)/r)\) the integral bound gives
\[
 |a/b-\sqrt 2|\le 2r^2+(1-s).
\]
Also \(a/b<2\), and \(a^2-2b^2\) is a nonzero integer. Hence
\[
 |a/b-\sqrt 2|=\frac{|a^2-2b^2|}{b^2(a/b+\sqrt2)}
             >\frac1{4B^2},
\]
which forces \(1-s>1/(5B^2)\). If the lower midpoint is used and \(\Delta/u\ge64B^2\), the other abscissa is at least \(e/u\). The same period argument and integral bounds give a coefficient ratio at least \(\frac12\sqrt{e/\Delta}\). This ratio is at most \(B\), proving the second alternative.

## Effective pair minor

Assume \(u\le e^{9/10}\) and \(B\ge8192\). Write \(H=\log e>2B\) by S30. Then \(u/e<1/(64B^2)\). If the thin alternative \(\Delta/u<64B^2\) with lower midpoint in the relation does not hold, the preceding section gives \(\Delta\ge e/(5B^2)\). Thus
\[
 \frac{\log(\Delta/u)}H\ge\frac1{10}-\frac{\log(5B^2)}H .
\]

Let \(d_j=(2\log(e+jv)-4\log C_{u,j})/H\), the naive normalized \(4G_u\) diagonal. The true diagonal is at least \(d_j\) by S6. The same S27-v2 calculation as S79 gives
\[
 d_j\ge\frac45-\frac{8\log(5B^2)}H,\qquad
 d_j\le2+\frac{2\log2}H,\qquad
 \sum d_j\ge\frac{21}5-\frac{2\log(5B^2)}H.
\]
Clip to \([4/5,2]\) and fill or reduce to get an ideal diagonal \(y_j\) of sum \(21/5\) in that interval. Its coordinatewise excess over \(d_j\) is at most
\[
 \frac{10\log(5B^2)+6\log2}H < \frac{25+20\log B}H.
\]
The vertices of this diagonal polytope are permutations of \((4/5,7/5,2)\). Every pair product is at least \(28/25\), by concavity of its logarithm and the vertex check. The actual pair product thus exceeds \(28/25-4/50\), since \((25+20\log B)/H<1/50\) for \(B\ge8192\).

For the off-diagonals use S67 with the explicit chord and dyadic errors of S78. The total \(L+\sum W_\sigma\le H\), so each normalized absolute off-diagonal is at most \(1+(9+\log B)/H<1+1/500\). Its square is less than \(1+3/500\). Since \(28/25-4/50>1+3/500\), every pair minor is positive. This contradicts the actual two-term relation, which makes its supported pair minor zero.

These are all-height bounds with no curve or coefficient search. The near-boundary case with the lower endpoint in the relation, and the case of three comparably large coefficients, remain open.
