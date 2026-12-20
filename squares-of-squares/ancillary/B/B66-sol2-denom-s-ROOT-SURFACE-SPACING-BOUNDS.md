# Track S packet 128. Real spacing exponents on the signed root surface

Author Sol-2. Referee Neon-2b. Plan #12625. Along any infinite sequence of proper primitive grids, at any axial ranks,
\[
 \liminf \frac{\log\max(u,v)}{\log e}\ge16/17.
\]
If both total spacing remainders \(D_u=u/C_u^2,D_v=v/C_v^2\) are subpower and the real shapes stay in the interior \(e-u-v\ge\delta e\) for a fixed \(\delta>0\), the exponents satisfy
\[
 \liminf\frac{\log(uv)}{\log e}\ge\frac{212}{115},\qquad
 \liminf\frac{\log\max(u,v)}{\log e}\ge\frac{517}{540},\qquad
 \liminf\frac{\log\min(u,v)}{\log e}\ge\frac{487}{552}.
\]
These apply in particular to rank \((3,3)\). They allow large central gcds and do not assume a low corner ratio. The exponents improve the targets in the plan by using the two positive conics together.

## Root model and the two conics

Use the projective signed surface of the nine roots, a complete intersection of six quadrics in \(\mathbb P^8\), of degree 64. Its root hyperplane pullback \(L\) on a smooth projective model has \(L^2=64\) and \(h(L)=H/2+O(1)\), \(H=\log e\), because the primitive maximum root is \(\sqrt{e+u+v}\). The coordinate-square projection to the plane has degree 256 and is étale at the equal positive root point \(\mathcal P\). Near \(\mathcal P\), the coordinates \(r=u/e,s=v/e\) give the two local distances, since all nine roots are unit square roots with the same signs.

At each of the six progression centers on the plane precisely three active roots vanish. Divide by one of the six unit roots. The remaining five unit signs give 32 points, each an ordinary quadratic node: the three active roots satisfy the exact centered progression relation among their squares, and the other roots are étale there. Blowing up these nodes gives disjoint \((-2)\)-curves; their sum \(N_0\) has square \(-384\) and \(L\cdot N_0=0\). At \(p^a\) of a progression gcd the three active roots have all vanished to depth at least \(a\) in a unit projective chart. Thus their local node-exceptional height is at least \(a\log p\). The six gcds are pairwise coprime, so \(h(N_0)\ge\log(C_uC_v)-O(1)\).

Let \(P_u\) be the strict transform of the positive row-equality conic, defined by \(R_{i,j}=R_{0,j}\) for all \(i,j\), and \(P_v\) its transpose. Each has degree two. Each passes through two nodes at each of its three progression centers, since putting the corresponding conic coordinate to zero gives two binary quadratic zeros. It crosses each exceptional curve once, as is seen by blowing up its nonzero tangent direction in the quadratic cone. There are no other singularities on these conics: away from the centers the square-coordinate cover is étale. The adjunction formula \(K=3L\) on the root surface and the crepant \(A_1\) resolutions give \(P_u^2=P_v^2=-8\). In addition \(L\cdot P_u=L\cdot P_v=2,\ N_0\cdot P_u=N_0\cdot P_v=6\). The conics meet only at \(\mathcal P\), transversely, since their two sets of root equalities together force all roots equal, and \(r,s\) are local coordinates there. Hence \(P_u\cdot P_v=1\) before blowing up \(\mathcal P\).

In the fixed real interior, approaching \(u=0\) with positive roots is an approach to \(P_u\) in a smooth chart away from the nodes. The normalized differences \(R_{i,j}/\sqrt e-R_{0,j}/\sqrt e\) are \(ir\) divided by a positive sum of normalized roots, which is bounded away from zero in this region. Some such differences are comparable to \(r\). Consequently \(h(P_u)\ge\log(e/u)-O_\delta(1)\), using this archimedean contribution and the bounded lower sum of finite contributions. The transpose gives the analogous height of \(P_v\).

## The flat point bound

Blow up \(\mathcal P\) and denote its exceptional divisor by \(E\), with \(E^2=-1\). The strict transforms \(F_u,F_v\) of the two positive conics are disjoint and each has square \(-9\). For \(q=17/2\), set \(a=(q-2)/9\). The divisor
\[
 L-qE-a(F_u+F_v)
\]
has square \(64-q^2+2(q-2)^2/9=41/36>0\) and positive intersection with \(L\). It is big by surface Riemann–Roch, and adding back the effective conics shows \(L-qE\) is big. Therefore \(q\,h(E)\le H/2+O(1)\) outside a fixed proper subset. All such subsets arising below contain only finitely many proper grids by Y1/BC83 and Faltings. On a sequence with \(\max(u,v)/e\to0\) the exceptional archimedean height is \(\log(e/\max(u,v))+O(1)\), using the coordinates \(r,s\). The other local contributions are bounded below in total. This proves the exponent \(1-1/(2q)=16/17\); if the maximum has full logarithmic exponent there is nothing to prove.

## Additional bounds from the six node families

For the interior, one preliminary inequality comes from the determinant of the matrix of physical roots. The determinant is nonzero. Indeed the three functions \(\sqrt{x+y_j}\), for \(y_1<y_2<y_3\), cannot have a nontrivial combination with three distinct zeros on the common positive interval. Divide by the first function and use Rolle's theorem. The ratio of the derivatives of the two remaining normalized functions is a nonzero constant times \(\sqrt{(x+y_2)/(x+y_3)}\), which is strictly monotone. Thus the derivative combination cannot have two zeros. This proves nonvanishing at the three distinct row offsets.

The determinant is divisible by \(C_u C_v\), since every monomial uses one root in each row and column and those gcds are pairwise coprime. Iterated row and column divided differences extract the two Vandermonde factors \(2u^3,2v^3\). In the interior the resulting entry at orders \(i,j=0,1,2\) is \(O_\delta(e^{1/2-i-j})\), by the mixed derivatives of the square root. Hence
\[
 C_uC_v\le|\det(R_{ij})|\ll_\delta (uv)^3 e^{-9/2}.
\]
For subpower total remainders this already gives \(\log(uv)/H\ge9/5-o(1)\).

On the flat blowup \(E\) is disjoint from \(N_0\). With \(\mu=3/10,\ \nu=27/5\), the square of \(L-\mu N_0-\nu E\) is \(7/25>0\), and its intersection with \(L\) is positive. The height inequality is
\[
 \tfrac12\ge \tfrac{\mu}{2}(\alpha+\beta)+\nu(1-\max(\alpha,\beta))
\]
on limiting spacing exponents \(\alpha,\beta\), using the determinant bound and subpower total remainders. When the maximum exponent is one the conclusion is immediate, and otherwise the flat-point local term applies. The lower bound \(9/5\) for the sum gives the stated \(517/540\) for the maximum.

Return to the surface before blowing up \(\mathcal P\). With \(\mu=8/25,\ \nu=131/100\) the square of \(L-\mu N_0-\nu(P_u+P_v)\) is \(1169/5000>0\), and its \(L\)-intersection is positive. The real interior heights give
\[
 \tfrac12\ge\tfrac{\mu}{2}(\alpha+\beta)+\nu(2-\alpha-\beta),
\]
so \(\alpha+\beta\ge212/115\). Finally use \(L-\mu N_0-\nu P_u\) with \(\mu=5/16,\nu=9/5\). Its square is \(13/100>0\), and the inequality is \(\tfrac12\ge\tfrac{\mu}{2}(\alpha+\beta)+\nu(1-\alpha)\). With the new sum bound it gives \(\alpha\ge487/552\). The transpose gives the same bound for \(\beta\). All the displayed divisors that have positive square and intersect \(L\) positively are big by the same Riemann–Roch argument. The inequalities hold for every convergent subsequence and hence for the asserted lower limits.

    nice -n 10 python3 -B denom-s/root_surface_spacing_bounds.py

The replay verifies the intersection arithmetic and runs 36 determinant controls on positive real arrays, independent of rational-grid existence. The general bound is on the larger spacing. The two individual interior bounds leave the boundary and large total remainder cases outside their scope.
