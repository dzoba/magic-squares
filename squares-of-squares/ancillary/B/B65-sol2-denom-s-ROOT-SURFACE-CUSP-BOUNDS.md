# Track S packet 129. Spacing bounds at a progression-node cusp

Author Sol-2. Referee Neon-2b. Plan #12627. In any infinite proper primitive grid sequence, at any axial ranks,
\[
 \liminf\frac{\log\min(u,v)}{\log e}\ge16/21.
\]
If both total spacing remainders \(D_u,D_v\) are subpower, this lower bound is \(11/13\), without a real interior condition. In that regime \(\log(uv)/\log e\ge212/115-o(1)\), so the S125 lower bound on the normalized six-point Gram improves to \(79/1725\). This covers the near-cusp portion of rank \((3,3)\) left out of S128's interior bounds.

## The resolved positive cusp

Assume \(u/e\to0,\ v/e\to1\), the remaining real case after S128 or a smooth positive-conic estimate. On the resolved signed root surface use \(L,P_u,N_0\) as in S128. Let \(E\) be the sum of the two exceptional curves over the conjugate nodes where the positive row-equality conic \(P_u\) meets the lower-row centre \(u=e-v=0\). This pair and every divisor used below are defined over \(\mathbb Q\).

Write \(r=u/e,\ \Delta=(e-v)/e>r\). The three active normalized roots are \(\sqrt{\Delta-r},\sqrt\Delta,\sqrt{\Delta+r}\). In the blow-up chart with middle root \(b=\sqrt\Delta\), the direction coordinates have squares \(1-r/\Delta,1+r/\Delta\). The positive strict conic passes through their direction \((1,1)\). The local distance to that tangent branch is comparable to \(r/\Delta\) when this ratio is small, since \(\sqrt{1+r/\Delta}-1=(r/\Delta)/(1+\sqrt{1+r/\Delta})\); when the ratio stays bounded below the corresponding logarithm is bounded. Thus the archimedean proximity to \(P_u\) is \(\log((e-v)/u)+O(1)\). The proximity to the node pair \(E\) is \(-\log b+O(1)\), since the active roots are all bounded by a fixed multiple of \(b\) and the middle is exactly \(b\). It follows that the effective divisor \(F=P_u+2E\) satisfies
\[
 h(F)\ge\log(e/u)-O(1).
\]
Here the finite contributions to the height of an effective divisor are bounded below in total.

## The companion sign conics

Besides \(P_u\), exactly three other \(u=0\) conics share this pair of nodes with the same fixed inactive row signs. They arise from the four relative sign triples of the vanishing row modulo simultaneous reversal. The four strict conics are disjoint: their only original intersections were those nodes, and the sign patterns give distinct tangent directions there after resolution. Each meets each of the two exceptional node curves once. Call the three companions \(P_1,P_2,P_3\).

The intersection values are
\[
 F^2=-16,\quad L\cdot F=2,\quad N_0\cdot F=-2,\quad
 P_i^2=-8,\quad F\cdot P_i=4,\quad L\cdot P_i=2,\quad N_0\cdot P_i=6.
\]
Indeed \(E^2=-4,\ P_u\cdot E=2,\ N_0\cdot P_u=6,\ N_0\cdot E=-4\); the companions have the same node counts as \(P_u\). For
\[
 A=L-\mu N_0-\nu F,\qquad a=(6\mu+4\nu-2)/8
\]
with \(a>0\), subtract \(a(P_1+P_2+P_3)\) to make its intersection with each companion zero. The square of this corrected divisor is
\[
 64-384\mu^2-4\nu-16\nu^2-4\mu\nu+24a^2 .
\]
For both parameter choices below it is positive and the intersection with \(L\) is positive. Surface Riemann–Roch therefore makes the corrected divisor big, and adding back the effective companions makes \(A\) big too. The resulting effective height inequality is valid outside fixed curves, where proper rational grids are finite by Y1/BC83 and Faltings.

## Exponents

For \(\mu=0,\nu=21/10\) the corrected square is \(2/5\). The height bound gives \(\tfrac12 H\ge(21/10)\log(e/u)-O(1)\), yielding \(16/21\) at this cusp. If \(u/e\to0\) and \(v/e\) stays away from one, the positive conic itself measures \(\log(e/u)\) as in S128. Then \(L-(21/10)P_u\) already has positive square and positive intersection with \(L\), giving the same lower bound. If neither spacing tends to zero relative to the center their exponents are one. These cases and transposition prove the universal assertion.

With both total remainders subpower and \(\alpha=\lim\log u/H\) at the cusp, \(v/e\to1\) gives \(\log(C_uC_v)/H\to(\alpha+1)/2\). Now use \(\mu=3/10,\nu=29/20\), whose corrected square is \(1/50\). The height inequality becomes
\[
 \tfrac12\ge \tfrac3{20}(\alpha+1)+\tfrac{29}{20}(1-\alpha),
\]
so \(\alpha\ge11/13\) and the sum of spacing exponents is at least \(24/13\). Away from the cusp, a spacing approaching zero relative to \(e\) with the other bounded away from one gives a fixed real interior subsequence, so S128 applies. If both physical ratios are bounded away from zero the exponents are again one even with a small corner. Hence the global minimum under the subpower assumptions is at least \(11/13\) and the sum is at least \(\min(24/13,212/115)=212/115\).

In the notation of S125, every limiting \(S\) is at least this sum, from the full gcd powers. At \(q=2/3\), S125's formula is at least \(79/1725\). The improved Gram gap concerns the small-total-remainder part of rank \((3,3)\) and does not force a relation.

    nice -n 10 python3 -B denom-s/root_surface_cusp_divisor.py

The replay checks the companion intersection arithmetic, the corrected squares, and twelve exact cusp chart controls. No rational grids were searched.
