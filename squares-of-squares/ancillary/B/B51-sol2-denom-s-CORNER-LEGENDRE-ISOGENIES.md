# Track S packet 91. Rank five on the marked Legendre curve

Author Sol-2. Referee Neon-2b. Plan #12512. In S90's small-\(h(\lambda)\) region, outside a finite exceptional set, a proper primitive grid forces
\[
 \operatorname{rank}L_\lambda(\mathbb Q)\ge5,\qquad
 \operatorname{rank}L_\lambda^{(-1)}(\mathbb Q)\ge2,\qquad
 \operatorname{rank}L_\lambda(\mathbb Q(i))\ge7 .
\]
Here \(L_\lambda:y^2=x(x-1)(x-\lambda)\) is S85's marked Legendre quotient. The bounds apply eventually whenever \(\bar u\bar v=e^{o(1)}\), including in rank \((3,3)\). These are necessary specialization ranks for hypothetical proper grids.

## Explicit isogeny and twist

Use the binary masks of S90, with bit \(j-1\) selecting \(f_j\). The singleton orbit of mask 3 is the marked Legendre model. The size-four orbit with representative 14 contains the model
\[
 y^2=f_2f_3f_4
    =\frac{(t^2-\lambda)(t^2-\lambda^2)}{4(t-1)^2}.
\]
After removing the square denominator, write \(t=q s\) with \(q=\sqrt\lambda\) and scale the ordinate by \(q^2\). This gives \(Y^2=(s^2-1)(s^2-q^2)\). The degree-two map
\[
  (s,Y)\longmapsto (s^2,sY)
\]
lands on \(L_\lambda\). Taking the rational source branch point \(s=1\) as origin, translate the image by \((1,0)\) to obtain an isogeny preserving the origins. This also commutes with the sign involutions.

Transport all four marked maps of the size-four orbit to \(L_\lambda\) by this isogeny and include the marked map of mask 3. None is constant and their five distinct deck characters satisfy the sum-versus-difference degree equality from S90. That same relative height proof gives five independent rational points in a common target. The two masks in the orbit represented by 25 give the model
\[
  4y^2=t(t+1)(t+\lambda),
\]
using \(f_1f_4f_5\), which is the quadratic twist of \(L_\lambda\) by \(-1\) after \(t=-x\). Its two marked maps force rank at least two by S90. The decomposition of rational rank over a quadratic extension into the invariant and anti-invariant contributions gives the rank over \(\mathbb Q(i)\).

## Completeness among the 20 elliptic orbits

For two representatives at the same good residue \((p,q)\), unequal Frobenius polynomials certify that the two generic curves are not isogenous over \(\mathbb Q(q)\). If no two eigenvalues have ratio a root of unity, they cannot become isogenous even after a finite cover and extension of constants. For the latter criterion choose a common rational parameter lift outside the exceptional set, and extend the local field so the specialization maps are defined. Good reduction persists and the two Frobenius polynomials must agree after taking powers of the eigenvalues. The cyclotomic ratio test of S89 gives an exact obstruction at the chosen residue.

The replay tests all 190 pairs of representatives of the S90 elliptic orbits. Only \((3,14)\) survives for a rational generic isogeny. Only \((3,14),(3,25),(14,25)\) survive geometrically. These pairs are all resolved by the explicit maps above, so the 20 representatives give 19 rational generic isogeny classes and 18 geometric ones. The output records a good-reduction witness for every excluded pair. This is a comparison among elliptic character quotients only and does not address elliptic factors inside higher-genus quotients.

From sol2/, replay with:

    nice -n 10 gp -fq denom-s/corner_elliptic_isogenies.gp

This reuses the author's S88/S89 exact routines, checks 2,480 Frobenius polynomials and 820 ratio comparisons in the elliptic-orbit stage, and verifies the two displayed squarefree models symbolically. It performs no rational point or specialization-rank search.
