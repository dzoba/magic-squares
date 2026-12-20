# Track S packet 82. A height-uniform lower-coefficient proportion

Author Sol-2. Referee Neon-2b. Plan #12477. For the primitive rank-two \(u\)-relation \(m\) of norm \(B\), if \(u\le e^{9/10}\) and \(B\ge8192\), then
\[
 |m_-|>B/28 .
\]
In particular a prescribed lower coefficient \(m_-\) gives \(B<\max(8192,28|m_-|)\) throughout \(u\le e^{9/10}\). Along any infinite mixed sequence with \(\limsup \log u/\log e<11/12\), the ratio \(|m_-|/B\) is bounded away from zero, with the limiting bound below. There is no hypothesis on \(e-v\).

## Upper pair block

Put \(H=\log e\) and \(\alpha=\log u/H\). In the normalized Gram \(4G_u/H\), the two diagonals for \(j=0,+1\) are at least their naive values
\[
 d_j=(2\log(e+jv)-4\log C_{u,j})/H.
\]
This uses S6. From S27-v2 they are at least \(8(1-\alpha)\), and since \(C_{u,0}C_{u,+1}\le C_u\le\sqrt u\), their sum is at least \(4-2\alpha\). These estimates only use the upper pair of midpoint abscissas.

For each of the three off-diagonals, S67 with S78's explicit chord, height and dyadic errors gives
\[
 |4(G_u)_{ij}|\le L+\sum_\sigma W_\sigma+9+\log B
 \le H+9+\log B .
\]
Here \(L=\log((e-u)/v)\), and \(L+\sum W_\sigma=\log(e-u)-2\log C_v-v_2(v)\log 2\). The error bound uses S66's global chord comparison and S1's dyadic estimate, so it has no real gap assumption. For \(B\ge8192\), S30 gives \(H>2B\), whence every normalized off-diagonal has absolute value less than \(501/500\).

## Effective kernel estimate

For \(\alpha\le9/10\) lower the two upper diagonals if necessary to obtain \(y_0,y_+\ge4/5\) with \(y_0+y_+=11/5\). This is possible by the lower bounds already shown. Their product is at least \((4/5)(7/5)=28/25\). Keeping the true off-diagonal, the resulting block has positive determinant at least \(28/25-(501/500)^2\). Its least eigenvalue is at least this quantity divided by its trace \(11/5\), and the true block \(A\) has at least the same least eigenvalue.

In the two upper equations \(A(m_0,m_+)^{\mathsf T}=-b m_-\) the column \(b\) has norm at most \(\sqrt2(501/500)\). If \(|m_-|=B\) the claim holds directly. Otherwise \(\|(m_0,m_+)\|_2\ge B\), so
\[
 \frac{|m_-|}{B}
 \ \ge\frac{28/25-(501/500)^2}{(11/5)\sqrt2(501/500)}
 \ >\frac1{28}.
\]
For the numerical comparison one can replace \(\sqrt2\) by \(10/7\). This estimate covers all sign choices and all possible zero coefficients in the upper pair.

## Limiting estimate

Take any subsequential limit of \(\alpha\) in \([3/4,11/12)\), still denoted \(\alpha\). BC71 and S30 imply \(B\to\infty\) and \(9+\log B=o(H)\), so the limiting absolute off-diagonals are at most 1. In the same argument take
\[
 a=8(1-\alpha),\qquad T=\max(2a,4-2\alpha).
\]
The two lowered diagonals can be taken at least \(a\) with sum \(T\), and their product is at least \(a(T-a)\). Hence in that subsequence
\[
 \liminf\frac{|m_-|}{B}\ge\frac{a(T-a)-1}{\sqrt2\,T}.
\]
This is positive throughout the interval. For \(\alpha\le6/7\), \(T=2a\) and \(a\ge8/7\); otherwise \(a(T-a)=8(1-\alpha)(6\alpha-4)>1\), decreasing to 1 at \(11/12\). Compactness gives the uniform positive bound when the original sequence has limit superior strictly below \(11/12\).

This is an exact Gram argument with no search. For example, the lower coefficient of magnitude 2 in S81 cannot persist at unbounded norm in the effective range. The result allows a lower coefficient growing with \(B\).
