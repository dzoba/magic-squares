# Track S packet 130. Joint Gram and off-axis gcd bound

Author Sol-2. Referee Neon-2b. Plan #12629. Put \(H=\log e\). Along a subsequence of proper primitive grids with \(H\to\infty\), let \(G\) be the limiting six-point canonical-height Gram divided by \(H\). Put \(s_j=1-2G_{jj}\), \(S=\sum_{j=1}^6s_j\), and let \(g_b\) be the limit of \(\log\gcd(R_i,R_k)/H\) for the off-axial pair \(b=(i,k)\) from the twelve pairs in S118. Passing to a subsequence always gives these limits. Then
\[
 \sum_j s_j^2+8\sum_{j<k}G_{jk}^2+4\sum_b g_b^2\le1.
\]
In particular, writing \(J=4\sum_b g_b^2\),
\[
 \lambda_{\min}(G)\ge \frac12\left(1-\frac S6-
 \sqrt{\frac56\left(1-\frac{S^2}{6}-J\right)}\right).
\]
This conclusion uses no rank or twist assumption. It combines constraints on signed pair heights and off-axial prime support. For both total spacing remainders subpower, S129 gives \(S\ge212/115\), and even with \(J=0\) this bound is greater than \(2291/50000\). Any positive limiting off-axis gcd exponent improves the bound.

## An orthogonal set of divisor classes

Use the full signed cover over \([e:u:v]\), adjoining the eight nonconstant normalized root coordinates and \(\sqrt{u/e},\sqrt{v/e}\), and a smooth projective model above the six blown-up progression centers. The degree is \(N=1024\) by the ten independent branch characters. Let \(L\) be the line pullback, \(Z_j\) the six total progression exceptional pullbacks, and \(D_a=f_a^*([O])\), where \(f_a\) is the axial elliptic map with integer row \(a\). The intersection formulas of S119 and S125 scale by the cover degree. In particular
\[
 D_a\cdot D_b=(N/4)(\|a\|^2\|b\|^2-(a\cdot b)^2),\quad
 L\cdot D_a=(N/2)\|a\|^2,\quad Z_j\cdot D_a=(N/2)a_j^2 .
\]
The last sum convention is per exceptional class. Let \(u_j\) denote the standard basis vector in the signed six-point indexing and set
\[
 K_{jk}=(D_{u_j+u_k}-D_{u_j}-D_{u_k})/2\qquad(j<k).
\]
By bilinear expansion all fifteen \(K_{jk}\) are orthogonal to \(L,Z_1,\ldots,Z_6\) and to one another, and each has square \(-N/8\).

Over each off-axial branch intersection of S118 there are \(N/4\) geometric points. Precisely two distinct root branch coordinates vanish, giving fourfold local degree and a smooth chart with these two roots as parameters. These twelve fibres are disjoint from one another and from the six progression centres. Blow up their reduced points and let \(W_b\) denote the total exceptional divisor over fibre \(b\). Then \(W_b^2=-N/4\), and all \(W_b\) are orthogonal to the listed pullbacks and to one another. Consequently the intersection form in the displayed ordered orthogonal basis, divided by \(N\), has entries \(1,-1\) (six times), \(-1/8\) (fifteen times), and \(-1/4\) (twelve times).

## Height positivity

The normalized limiting heights of \(L,Z_j,K_{jk}\) are respectively \(1,s_j,G_{jk}\). For \(Z_j\) use the resolved axial abscissa pencil as in S125, and for \(K_{jk}\) use the canonical parallelogram identity. The limiting height \(z_b\) of \(W_b\) is at least \(g_b\ge0\), by the valuation comparison in S118. One can take subsequences for these heights. Indeed the fixed lifts to projective coordinates on an open have heights \(O(1+H)\) by their presentation in the grid and root coordinates, and the complement projects to fixed curves with finitely many grids.

For a rational row of coefficients take the divisor
\[
 B=L-\sum_j a_j Z_j-\sum_{j<k}b_{jk}K_{jk}-\sum_b c_bW_b.
\]
If \(\sum_j a_j^2+\sum_{j<k}b_{jk}^2/8+\sum_b c_b^2/4<1\), its square is positive and \(L\cdot B=N>0\). Surface Riemann–Roch gives an effective multiple, as in S119. Its height is bounded below outside fixed curves, which contain only finitely many proper grids by Y1/BC83 and Faltings. Therefore
\[
 \sum_j a_j s_j+\sum_{j<k}b_{jk}G_{jk}+\sum_b c_b z_b\le1
\]
for every such row. By taking the supremum over the open ellipsoid, the dual quadratic constraint follows with \(z_b\), hence also with \(g_b\). All divisors used for a limiting comparison are fixed before taking the height limit.

## Eigenvalue consequence

For a unit real vector \(x\), set \(t_j=x_j^2\). The off-diagonal contribution to \(2x^{\mathsf T}Gx\) is bounded below by
\[
 -\sqrt{(1-\|s\|^2-J)(1-\|t\|^2)} .
\]
This is Cauchy–Schwarz applied to the fifteen entries, since \(\sum_{j<k}t_jt_k=(1-\|t\|^2)/2\). Write \(s=(S/6)\mathbf1+s_0\), \(t=(1/6)\mathbf1+t_0\). Then
\[
 s\cdot t+\sqrt{(1-\|s\|^2-J)(1-\|t\|^2)}
 \le S/6+\sqrt{(1-S^2/6-J)(5/6)}
\]
by a second Cauchy–Schwarz in the orthogonal complement with one added coordinate. This proves the claimed gap. At \(J=0\) its right-hand lower bound is increasing for \(S>1\), by differentiation. The numerical floor at \(212/115\) is a rational square comparison. For a mixed limiting projector from S119 the first two terms of the quadratic constraint sum to one exactly, so every off-axis exponent is zero, also recovering the S118 conclusion for mixed rank.

    nice -n 10 python3 -B denom-s/axial_gram_positive_cone.py

The replay verifies the pair intersection matrix, the twelve independent branch intersections, mixed saturation, and the exact rational comparison. No rational grid search was run. The bound is a constraint on limiting heights and supplies neither an absolute coefficient bound nor a relation-existence theorem.
