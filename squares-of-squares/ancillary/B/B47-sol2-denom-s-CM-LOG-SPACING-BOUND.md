# Track S packet 101. Both spacings have full logarithmic size in mixed rank

Author Sol-2. Referee Neon-2b. Plan #12532. Suppose the \(u\)-direction has rank two with primitive relation norm \(B\ge2\), and put \(H=\log e\). There is an absolute constant \(C\) with
\[
 \max\{\log(e/u),\log(e/v)\}
 \ \le\ C(1+H/B)\log(2B)
 \tag{1}
\]
at every height. In particular, along every infinite sequence of distinct mixed grids,
\[
 \frac{\log u}{\log e}\longrightarrow1,\qquad
 \frac{\log v}{\log e}\longrightarrow1 .
\]
For each fixed \(\epsilon>0\), either spacing at most \(e^{1-\epsilon}\) forces a bounded primitive relation norm and hence finiteness by BC71. No Gaussian phase rank assumption is made.

## A short point with controlled coefficients

Orient the three axial points by real log magnitude, absorbing signs into the primitive coefficients \(n_j\). The real elliptic logs \(L_j=L((e+jv)/u)\) all belong to \((0,\Omega/2)\) on \(E_1\), and \(\sum n_j L_j\in\Omega\mathbb Z\). Normalize the rational twist to \(E_1\) over a field of degree at most two over \(\mathbb Q\).

Choose an index \(k\) with \(|n_k|=B\) and use the other two points as a rank-two basis over \(\mathbb Q\). Their subgroup has index \(B\) in the generated lattice: the quotient is cyclic on the remaining point, and its least relation denominator is the primitive coefficient \(n_k\). Represent the \(B\) cosets by the multiples \(0,\ldots,B-1\) of \(A_k\), and subtract integer multiples of the other two points to put their coordinates in the unit square. Partition the square into \(\lfloor\sqrt{B-1}\rfloor^2\) boxes. A difference of two coset representatives in one box is a nonzero point \(R\) with basis coordinates \(O(B^{-1/2})\). In the original three generators its integer coefficients are \(O(B)\), since the coordinates of \(A_k\) in the chosen basis have magnitudes at most 1 by its primitive relation. S6 gives
\[
 \widehat h(R)\ll H/B .
 \tag{2}
\]
If the supported two-point subgroup has rank one, its primitive generator instead has height \(\ll H/B^2\) and a Bézout expression in the two generators with coefficients \(O(B)\).

## CM logarithm bound

For a nontorsion \(R\) on the fixed CM curve \(E_1\) over number fields of bounded degree, and rational \(q\) with \(h(q)=O(\log(2B))\), the Ably–Gaudron bound gives
\[
 -\log|\ell(R)-q\Omega|\ll (1+\widehat h(R))\log(2B)
 \tag{3}
\]
when the logarithm lift \(\ell(R)\) is bounded. One can take that lift away from zero by adding one full period and adjusting \(q\), and use the fixed torsion logarithm \(\Omega/2\) as the second logarithm in their estimate. The algebraic points then have bounded field degree, only \(R\) has varying point height, and the coefficients are rational. The difference is nonzero since \(R\) is nontorsion. See [Ably–Gaudron, Theorem 0.1](https://www.numdam.org/articles/10.1016/j.crma.2003.09.018/) and the bounded-degree specialization in [Yap, Corollary 5.4](https://arxiv.org/pdf/2302.01562).

In particular, if all three logs are each within \(\eta\) of rational multiples of \(\Omega\) with a common denominator \(O(B)\) and numerators of polynomial size in \(B\), the \(O(B)\)-coefficient expression above places a lift of \(R\) within \(O(B\eta)\) of such a rational multiple. Its numerator remains polynomial in \(B\) after shifting the lift to a bounded domain.

## The dependent spacing

If \(e/u<2\) its logarithm is already bounded. Otherwise \(x_0,x_+\ge e/u\) give \(L_0,L_+\ll\sqrt{u/e}\) by the S80 integral bound. If \(n_-\ne0\), the relation puts \(L_-\) within \(O(B\sqrt{u/e})\) of \(k\Omega/n_-\), with \(|k|\le3B/2\). The other two logs are near the zero torsion log. Applying (3) to the short point, with error \(O(B^2\sqrt{u/e})\), gives \(\log(e/u)\ll(1+H/B)\log(2B)\). If \(n_-=0\), the supported upper pair has rank one and both its logs are small. Use its primitive generator and its Bézout expression, which gives the same conclusion with \(H/B^2\) in place of \(H/B\).

## The opposite spacing

The universal bound \(|L'(1+z)|\le1/(2\sqrt{2z})\) shows
\[
 |L_\pm-L_0|\le\sqrt{v/(2u)}.
\]
Put \(S=\sum n_j\). If \(S\ne0\), the real relation places \(L_0\), and hence all three logs, within \(O(B\sqrt{v/u})\) of \(k\Omega/S\). The same short-point and CM argument gives \(\log(u/v)\ll(1+H/B)\log(2B)\).

Suppose \(S=0\). If \(v/u>1/(64B^2)\) the bound for \(\log(u/v)\) is immediate. Otherwise the two log differences are small enough that the relation has zero period multiple. Write \(\Delta=e-u\). If \(v/\Delta\le1/(16B)\), strict monotonicity of \(-L'\) puts the ratio of the two adjacent differences strictly above 1, while the logarithmic derivative bound \(3/(2(x-1))\) puts it below \(1+1/B\), just as in S94's tiny-relative-spacing argument. This cannot be a ratio of nonzero integers of magnitude at most \(B\). If an endpoint coefficient vanishes, the zero sum and the remaining relation force all coefficients to vanish. Thus \(\Delta/u<16B v/u\). All three abscissas are then within \(17Bv/u\) of 1, so their logs are within \(O(\sqrt{Bv/u})\) of the half-period, by \(J(z)\le\sqrt{z/2}\). Again (2) and (3) give the desired bound.

Now \(\log(e/v)=\log(e/u)+\log(u/v)\), giving (1). Use \(H>2B\) from S30 and \(B\to\infty\) from BC71 along an unbounded sequence. This gives the limiting statements and bounded norm under a fixed exponent gap. The argument uses no search and does not give a height-independent bound in the remaining full-logarithmic-spacing regime.
