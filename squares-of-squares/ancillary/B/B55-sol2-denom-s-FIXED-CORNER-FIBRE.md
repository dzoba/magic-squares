# Track S packet 84. Fixed corner-product ratio curves

Author Sol-2. Referee Neon-2b. Plan #12489. The normalized grid fibre at any fixed rational square \(0<\lambda<1\), where
\[
 \lambda=\frac{e^2-(u+v)^2}{e^2-(u-v)^2}
         =\left(\frac{A'}{B''}\right)^2 ,
\]
has a smooth projective model of genus 193. Its quadratic quotient census is 12 of genus zero, 54 of genus one, 44 of genus two, and 17 of genus three. Each genus-one quotient has a rational branch point and full rational 2-torsion at that \(\lambda\). This provides exact fixed-parameter tests for the two-small-remainder subcase, where \(h(\lambda)\le2\log(4\bar u\bar v)\) by S56.

## Direct model

Use \(A=e+u+v,\ B=e+u-v,\ C=e-u+v,\ D=e-u-v\) in this section for the four *cells*, and set \(t=A/C>1\), \(x=(t-\lambda)/(t-1)=A/B\). The affine-grid relation \(A+D=B+C\) and \(\lambda=AD/(BC)\) give all four normalized corners as
\[
 (A,B,C,D)/A=(1,1/x,1/t,\lambda/(tx)).
\]
The four edges are the averages of adjacent corners, and the center is \((A+D)/2\). Divide squares by the square \(A\) and use the already-square factors \(x,t,\lambda\) to clear the extra factors in the five averages. This gives, in the order used by the replay, the seven radicands
\[
\begin{aligned}
 f_1&=t,& f_2&=\frac{t-\lambda}{t-1},&
 f_3&=\frac{t^2-\lambda}{2(t-1)},\\
 f_4&=\frac{t+\lambda}{2},&
 f_5&=\frac{t+1}{2},&
 f_6&=\frac{(1+\lambda)t-2\lambda}{2(t-1)},&
 f_7&=\frac{2t-1-\lambda}{2(t-1)}.
\end{aligned}
\]
The last five correspond respectively to \(e,e-v,e+v,e-u,e+u\). Conversely, a rational lift with all seven square roots and \(t>1\) gives all nine squares by these formulas. The reconstructed \(u,v\) are positive since \(t,x>1\), and the smallest corner is positive. Impose distinctness of the nine cells for the proper locus.

## Branch geometry and quotient census

Put \(q=\sqrt\lambda>0,\ H=2\lambda/(1+\lambda),\ M=(1+\lambda)/2\). The odd-valuation branch sets of the seven radicands are
\[
 \{0,\infty\},\quad \{\lambda,1\},\quad
 \{q,-q,1,\infty\},\quad
 \{-\lambda,\infty\},\quad \{-1,\infty\},\quad
 \{H,1\},\quad \{M,1\}.
\]
Their union has ten points, since \(0<\lambda<H<q<M<1\). Each row has a branch point unique to it. The squareclasses are therefore independent over \(\overline{\mathbb Q}(t)\), and the cover is geometrically integral of degree \(128\). Over \(\overline{\mathbb Q}\) the inertia order at each branch point is two: a local radicand is its parity power of a uniformizer times a square unit. Riemann–Hurwitz gives \(2g-2=-256+10\cdot64=384\), as claimed.

For any nonempty index set \(S\), the quadratic subcover is \(y^2=\prod_{j\in S} f_j\). Its branch set is the symmetric difference of the listed rows and its genus is half the branch count minus one. The replay enumerates these sets and gives all 54 genus-one index sets explicitly. In that list each \(j\)-invariant takes at least two values at \(\lambda=1/4,1/9,4/9\), as checked by the exact cross-ratio formula. Thus none of these genus-one families is isotrivial. The replay also checks that exactly six of the 54 branch sets are invariant under \(t\mapsto\lambda/t\).

The rotation reversing both spacings exchanges opposite root coordinates and induces \(t\mapsto\lambda/t\). It lifts over \(\mathbb Q\) as an involution of this signed fibre. It has no fixed points on the smooth complete curve. A fixed point would have fixed image in the projective nine-root surface, so each pair of opposite roots would agree up to an overall sign, forcing \(u=v=0\) by squaring. Then \(e\ne0\) and the diagonal ratio is regular with value 1, contrary to the chosen fibre. The degree-two rotation quotient consequently has genus 97.

## Exact fixed-parameter use

All branch points are rational when \(\lambda\) is a rational square. On each genus-one quotient one can take any rational branch point as the origin, and the four branch points then give the full rational 2-torsion. If one quotient at a specified \(\lambda\) has certified rank zero and torsion of order four, it excludes every proper grid at that \(\lambda\), since all its rational \(t\)-values are branch points. If the torsion is larger, enumerate all torsion points before testing the remaining \(t>1\) against the seven radicands. This packet makes no rank claim about any specialization. Faltings already implies finiteness at a fixed \(\lambda\); the explicit quotients give an additional route to exact exclusions.

From sol2/, replay with:

    nice -n 10 python3 -B denom-s/fixed_corner_fibre.py

This checks 1,024 exact rational reconstructions and the entire 127-character census. The inputs are control triples and branch parameters, with no rational grid, point or rank search.
