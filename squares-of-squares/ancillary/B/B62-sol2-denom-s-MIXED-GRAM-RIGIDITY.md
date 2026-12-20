# Track S packet 119. The limiting mixed Gram is a rank-five orthogonal projector

Author Sol-2. Referee Neon-2b. Plan #12578. Let \(H=\log e\) in the mixed case, with \(u\) the dependent direction and \(m\) its real primitive relation row. Embed the unit row \(m/\|m\|_2\) as a column \(w\) in the first three coordinates of the signed six-point tuple. Along every infinite mixed sequence,
\[
 \frac{\log C_{u,j}}{H}=\frac{w_j^2}{2}+o(1),
 \qquad
 \frac{G_6}{H}=\frac{I_6-ww^{\mathsf T}}2+o(1),
\]
where \(G_6\) is the canonical-height Gram on \(E_1\). The statements also hold when \(w\) varies, and require no Gaussian phase rank bound. In particular the two positive directional eigenvalues for the dependent axis both tend to \(H/2\) after the indicated normalization. For the positive ordinate orientation, S67's four finite sign weights satisfy \(W_\sigma/H=(\sigma\cdot w)^2/4+o(1)\), using the first three coordinates of \(w\).

## Axial pencil intersections

Take the signed six-point cover of S10-v2, generically of degree \(N=64\) over \(\mathbb P^2_{[e:u:v]}\). Write \(X\) for a smooth projective model dominating the base blown up at the three points with \(u=e+jv=0\), \(j=-1,0,1\), and write \(L\) for the pullback of the plane line class. The six maps \(f_\ell:X\to E_1\) extend on the smooth model. For an integer row \(b\), write \(D_b=f_b^*([O])\) with \(f_b=\sum_\ell[b_\ell]f_\ell\). Use \(Z_j\) for the total pullback to \(X\) of the corresponding base exceptional divisor. These are effective Cartier divisors, including the scheme multiplicities. In particular \(L\cdot Z_j=0\).

The intersection formulas are
\[
 L\cdot D_b=(N/2)\|b\|_2^2,\qquad
 D_a\cdot D_b=(N/4)\|a\wedge b\|_2^2,\qquad
 Z_j\cdot D_b=(N/2)b_j^2,
\]
where \(b_j\) in the last expression denotes the coefficient of the \(u\)-point at slot \(j\). For the first formula, the abscissa of each single axial map restricts to a degree-one ratio on a generic plane line. Fixing the ordinate sign removes half the cover sheets, giving degree \(N/2\). The cross pairings vanish by sign changes of the independent function-field characters of S10-v2. For the second formula, any two distinct axial abscissas generically recover a unique plane point, and choosing their ordinate signs removes three quarters of the sheets. Thus each coordinate pair has degree \(N/4\). The fifteen wedges of the invariant differentials have distinct sign characters, so integration against their conjugates gives orthogonal summands. This yields the squared wedge norm expression for general rows. Equivariant resolution can be used for the finite sign action, and all degrees are unchanged on further resolutions.

For the last formula, in the blow-up chart \(v=1,\ u=h,\ e+jv=t h\), the \(u\)-abscissa of slot \(j\) is \(t\), the others in that axis have limit \(O\), and all \(v\)-points have limiting abscissa \(-j\) and hence constant torsion value. The coordinate \(t\) has degree one on the base exceptional line. The components of its total pullback which dominate that line have weighted covering degrees summing to \(N\), by the projection formula. On any such component the \(j\)-th elliptic map has half the covering degree, since its abscissa map on \(E_1\) has degree two. All other elliptic maps are constant, and multiplying the one nonconstant map by \(b_j\) multiplies its degree by \(b_j^2\). On the components over points of that exceptional line even \(t\) is constant, so their contributions are zero. This proves the formula for the whole pullback without needing a separate analysis of its singularities.

For the corresponding grid points,
\[
 h(L)=H,\qquad h(Z_j)\ge2\log C_{u,j}-O(1).
\]
Indeed at a prime of \(C_{u,j}\) the two local blow-up coordinates \(u\) and \(e+jv\) vanish to order at least twice that of the gcd, and the base chart \(v\ne0\) is a unit chart by primitivity. The lower bound uses finite proximity at the base blowup, then functoriality, so it includes all exceptional components of \(Z_j\).

## A big-divisor comparison

Pass to subsequences on which \(w\to w_*\), the three gcd-height ratios converge, and all entries of \(G_6/H\) converge. These quantities are bounded. Put \(x_j=\lim 2\log C_{u,j}/H\). From S25 and S101, \(\sum_j x_j=1\).

Use a fixed divisor \(A=L\), or \(A=D_a\) for a fixed integer row \(a\) not parallel to \(w_*\). There are arbitrarily large real \(T\) with integer rows \(M\) and \(\|M-Tw_*\|\) arbitrarily small, by simultaneous approximation on the torus. For a rational direction one can use exact multiples. For each such fixed \(M,T\), the exact relations along the subsequence and Cauchy–Schwarz in the height pairing give
\[
 \limsup \widehat h(f_M)/H\ll\|M-Tw_*\|^2 .
\]
For \(A=L\) set \(\kappa_A=N/2\), and for \(A=D_a\) set \(\kappa_A=(N/4)\|a\wedge w_*\|^2>0\). Take any rational \(q>0\) such that \(q(N/2)w_{*,j}^2<\kappa_A\). The divisor
\[
 B_M=A+D_M-q Z_j
\]
has positive square for all sufficiently large approximation scales: its coefficient of \(T^2\) tends to \(2(\kappa_A-q(N/2)w_{*,j}^2)>0\), by the intersection formulas and \(D_M^2=0\). Its intersection with the big nef divisor \(L\) is positive, since \(L\cdot D_M=(N/2)\|M\|^2\) and \(L\cdot Z_j=0\). Clearing denominators, surface Riemann–Roch gives a nonzero effective multiple. Indeed a large multiple has positive Euler characteristic from the square, and the Serre-dual term vanishes by its negative intersection with \(L\). The height of the resulting effective divisor is bounded below outside its support. The excluded fixed curves yield only finitely many proper grids by Y1/BC83 and Faltings, as in S118. It follows, for each fixed approximant separately, that
\[
 q x_j \le \limsup h(A)/H + O(\|M-Tw_*\|^2).
\]
Make the approximation error tend to zero after passing to the height limit. This uses a fixed divisor at each step and requires no uniform estimate on the excluded curves.

Taking \(A=L\) and letting \(q\) tend to its threshold gives \(x_j\le w_{*,j}^2\), including \(x_j=0\) when that coordinate vanishes. Since both sums are one, all three are equalities. Taking \(A=D_a\) and any \(j\) with \(w_{*,j}\ne0\) now gives
\[
 \lim \widehat h(f_a)/H \ge \frac12\bigl(\|a\|^2-|a\cdot w_*|^2\bigr).
\]
This is immediate also for a row parallel to \(w_*\), where the right side is zero. Thus the limiting Gram dominates \((I_6-w_*w_*^{\mathsf T})/2\) as a quadratic form. Its trace is \(5/2\), by the diagonal height formula, \(\log C_u/H\to1/2,\ \log C_v/H\to0\), and all six progression midpoints having logarithmic exponent one by S101. Equality of traces forces equality of the two Gram matrices. Every convergent subsequence has this conclusion, which proves the asserted moving-row asymptotics.

Finally the off-diagonal entries in the \(u\)-block and S67 give \(\sum_\sigma (W_\sigma/H)\sigma_i\sigma_j=2w_iw_j+o(1)\). The four weights sum to \(1+o(1)\), since the opposite spacing has full logarithmic exponent and the dyadic part and \(C_v\) are subpower. Inverting the four sign characters gives \((\sigma\cdot w)^2/4\) as stated. In particular the cap \(3/4\) for the dominant sign weight is attained in the limit when the row gcds are balanced.

    nice -n 10 python3 -B denom-s/mixed_divisor_intersections.py

The replay checks the three blow-up charts, all fifteen pair maps, the degree factors and 124 exact sign-weight projector controls. No proper rational grid or rank search was run. The conclusion fixes the limiting covariance and several prime-power proportions. It does not force a second relation or a bounded relation coefficient.
