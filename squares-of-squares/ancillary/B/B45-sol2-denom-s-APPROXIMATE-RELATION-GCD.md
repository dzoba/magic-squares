# Track S packet 118. An elliptic relation forces subpower off-axial gcds

Author Sol-2. Referee Neon-2b. Plan #12576. Suppose the six axial points on \(E_1\) from a proper primitive grid satisfy a nonzero Gaussian-integer relation modulo torsion. Then for every fixed \(\delta>0\) only finitely many such grids have any of the twelve off-axial two-cell gcds at least \(e^\delta\). These are the pairs from distinct rows and columns which are not on a common main diagonal, as in Neon-4 MID2. In particular the product of their gcds is \(e^{o(1)}\) along every infinite mixed sequence, at Gaussian phase rank four as well. This addresses the off-axial support even when the relation coefficients and the prime exponents vary.

## Height principle for a fixed zero-cycle

Let \(X\) be a smooth projective model of the signed normalized grid cover adjoining all eight nonconstant cell roots and \(\sqrt r,\sqrt s\), \(r=u/e,\ s=v/e\). The six axial maps \(f_1,\ldots,f_6:X\to E_1\) extend as morphisms on a smooth projective model. Their invariant differential pullbacks are linearly independent over \(\mathbb C\): the nonzero forms have distinct square-root characters, as in S10 and S17. Use a fixed ample line bundle \(L_0\) on \(X\).

At a signed grid let \(P\in X(\overline{\mathbb Q})\) be the point on this cover. Write \(H=\log e\). Outside a fixed proper closed set, \(h(L_0,P)\ll1+H\). Indeed the normalized grid coordinates and all their roots have height \(O(1+H)\), and a fixed rational presentation of the lift into a projective embedding bounds its height on an open. The six individual canonical heights are also \(O(1+H)\), by their explicit abscissas or S6. Every fixed proper closed set of \(X\) contributes only finitely many proper primitive grids: its projection to the parameter plane lies in finitely many fixed curves and points, and proper grid points there are finite by Y1/BC83 and Faltings on the signed grid components. This statement uses the original rational signed grid images, independently of the varying degree-two twist fields of the auxiliary lift.

Write \(b\in\mathbb Z[i]^6\setminus\{0\}\) for an exact coefficient row modulo torsion. For a fixed large scale \(D\), round \(D b/\|b\|_2\) to a Gaussian integer row \(M\). The possible \(M\)'s form a finite set, each with \(\|M\|_2\asymp D\). Define \(f_M=\sum_\ell [M_\ell]f_\ell\) and \(L_M=L_0+f_M^*([O])\). The height norm squared on the span modulo torsion annihilates the exact relation, so the bounded rounding error gives \(\widehat h(f_M(P))\ll1+H\), with constant independent of \(D\). Here the real extension of the height pairing can be applied to the twelve vectors \(f_\ell(P),[i]f_\ell(P)\). Thus
\[
 h(L_M,P)\ll 1+H+O_M(1).
\]
Since the elliptic pullback is nef with square zero, \(L_M\) is ample and
\[
 \operatorname{vol}(L_M)=L_0^2+2L_0\cdot f_M^*([O])\gg D^2.
\]
The intersection on the right is a fixed positive-definite Hermitian quadratic form in \(M\). To see this, represent the elliptic degree-one class by its invariant positive form and \(L_0\) by a Kähler form on \(X(\mathbb C)\). The intersection is a positive multiple of the squared norm of \(\sum_\ell M_\ell f_\ell^*\omega\), with \(\omega\) the invariant elliptic differential. Independence gives the uniform positive lower bound.

For any fixed reduced zero-cycle \(Y\) of \(X\), use García-Fritz and Pasten's Theorem 3.1, valid for algebraic points on a fixed smooth projective variety. It gives on a fixed dense open
\[
 h(Y,P)\le\left(\sqrt{\#Y(\overline{\mathbb Q})/\operatorname{vol}(L_M)}+\epsilon\right)h(L_M,P)+O_{M,\epsilon}(1).
\]
Intersections of the opens over the finitely many rounded rows still exclude only a fixed proper closed set. Taking \(D\) large and then \(\epsilon\) small shows that for any fixed \(\delta>0\), \(h(Y,P)\ge\delta H\) can hold for only finitely many proper grids carrying such an elliptic relation. The statement controls a fixed zero-cycle and includes contributions from arbitrary new primes. [García-Fritz and Pasten, Theorem 3.1](https://arxiv.org/html/2311.17701v2#S3)

## The twelve zero-cycles

For two off-axial cells \((i,j),(k,l)\), their vanishing gives the fixed projective point
\[
 [e:u:v]=[il-jk:j-l:k-i].
\]
At this point \(e,u,v\ne0\) and exactly the two indicated cells vanish. All three projective coordinates have absolute value at most 2 and every nonzero cell among the nine has absolute value at most 4 in the displayed coordinates. These tests follow by the short census below, and remain valid modulo every \(p\ge5\). The two affine linear cell expressions in \(r,s\) are transverse, as their determinant is \(il-jk\ne0\) and is a unit there.

On the cover, the reduced fibre over the fixed parameter point is a zero-cycle \(Y\) in the regular locus. The two vanishing square roots are local parameters, since the other roots and \(\sqrt r,\sqrt s\) are units and defined by étale equations at those places. Choose the smooth projective model to leave this locus unchanged. This description also holds on the good integral chart at every \(p\ge5\) relevant to the gcd, so the ideal of the reduced zero-cycle there is generated by the two root coordinates. If \(p^a\) divides the gcd of the two physical roots, \(p\) is at least 5 and the center root is a unit, by primitivity and the displayed projective reduction. On the normalized cover both root coordinates thus have valuation at least \(a\) at every place above \(p\), with \(v(p)=1\). The local Weil function for the exceptional divisor of the blowup at \(Y\) counts at least \(a\log p\) normalized across these places. All other contributions are bounded below in total by a fixed constant. Equivalently use the integral models of the reduced fibre on the explicit étale charts, where the local Weil function is minus the logarithm of the maximum absolute value of its two generators. Hence
\[
 h(Y,P)\ge \log \gcd(R_{i,j},R_{k,l})-O(1).
\]
Apply the height principle separately to the twelve cycles to obtain the result.

At a progression centre three cell branch lines meet, and the signed axial cover can have an exceptional curve on resolution there. The raw row gcd controls proximity to this curve, rather than to a fixed reduced zero-cycle on the smooth model. The argument here does not bound those progression gcds or the full common denominator that they feed.

    nice -n 10 python3 -B denom-s/off_axial_zero_cycles.py

The replay checks twelve transverse intersections, 84 residue controls and the six distinct axial differential characters. No ranks or proper rational grid points were searched.
