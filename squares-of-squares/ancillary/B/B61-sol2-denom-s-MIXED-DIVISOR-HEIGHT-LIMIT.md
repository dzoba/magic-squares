# Track S packet 121. All fixed divisor heights have a mixed relation limit

Author Sol-2. Referee Neon-2b. Plan #12595. Let \(X\) be any fixed smooth projective model of a generically finite cover of the signed axial grid surface, on which the six axial maps are defined. Set \(L\) equal to the pullback of the plane line class and \(N\) to the degree over the plane. Along a mixed sequence of grid lifts, let \(H=\log e\) and \(w=m/\|m\|_2\) padded to six coordinates, as in S119. For every fixed divisor \(A\) defined over a number field, its height satisfies
\[
 \frac{h(A)}H=\frac{A\cdot D_w}{N/2}+o(1).
\]
Here \(D_w\) is the numerical class of the axial degree-one pullback extended quadratically to real coefficients. This holds with the displayed moving \(w\). In particular for the full center product \(F\) of S50,
\[
 \frac{\log F}{H}=\frac{1-w_0^2}{2}+o(1)
\]
with \(w_0\) the middle coefficient in the dependent direction. The result includes Gaussian rank four.

## Height comparison in both directions

For integral \(b\), \(D_b=f_b^*[O]\) where \(f_b=\sum[b_\ell]f_\ell\). By the theorem of the square on the elliptic curve this class depends quadratically on \(b\), so it extends to \(D_w\in \operatorname{NS}(X)_{\mathbb R}\). The intersection formulas of S119 on the degree-64 cover pull back with the new degree factor. In particular \(L\cdot D_w=N/2\) for a unit row.

Pass to a subsequence with a limiting unit row \(w_*\). Fix a rational \(q>A\cdot D_{w_*}/(N/2)\). As in S119 take arbitrarily large scales \(T\) and integer rows \(M\) with \(\|M-Tw_*\|\) arbitrarily small. For each fixed approximant the exact relation gives \(\limsup \widehat h(f_M)/H=O(\|M-Tw_*\|^2)\). The rational divisor
\[
 qL-A+D_M
\]
has positive square at all sufficiently large approximation scales, since its leading term is \(2T^2(qN/2-A\cdot D_{w_*})\). It has positive intersection with \(L\) as well. By surface Riemann–Roch it has a nonzero effective multiple, exactly as in S119. The effective height inequality and \(h(L)=H+O(1)\) give \(\limsup h(A)/H\le q\) after reducing the approximation error to zero. Any exceptional fixed curves of the cover project to fixed parameter curves and supply only finitely many proper primitive grids, by Y1/BC83 and Faltings. Taking \(q\) down to the threshold and applying the same argument to \(-A\) proves equality. Compactness of the unit rows proves the moving-row form of the result. The same proof works for a limiting unit row of asymptotically normalized height zero even without exact relations, since every fixed real multiple of that limiting row is still asymptotically null for the canonical pairing.

In particular on a further blowup at a fixed zero-cycle, the exceptional divisor has zero intersection with all axial pullbacks, as each map is constant on its new exceptional curves. Its normalized height is therefore zero. This recovers the fixed zero-cycle consequence of S118 and applies it to any fixed zero-cycle on a smooth model where the six maps extend.

## The strict center line

Blow up the base at \([0:0:1]\) and \([0:1:0]\), and dominate this blowup by \(X\). Use \(Z_{u,0},Z_{v,0}\) for the total pullbacks of the exceptional divisors. The pullback \(A_e\) of the strict transform of \(e=0\) has class \(L-Z_{u,0}-Z_{v,0}\). By S119's exceptional chart computation, \(D_w\cdot Z_{u,0}=(N/2)w_0^2\) and \(D_w\cdot Z_{v,0}=0\) for the \(u\)-supported relation. Thus \(h(A_e)/H=1-w_0^2+o(1)\).

The height of the exceptional divisor at \([0:0:1]\) is \(H-h([e:u])+O(1)=\log\gcd(e,u)+O(1)=2\log C_{u,0}+O(1)\). The first equality follows by resolving the pencil \([e:u]\), and the last follows because a prime's minimum valuation in \(e,u\) is the minimum among the three central cell squares. The same holds with \(v\). Therefore
\[
 h(A_e)=H-2\log C_{u,0}-2\log C_{v,0}+O(1).
\]
In S50's decomposition \(E_0=FUI\), the exactly matched part \(U\) enters \(C_{u,0}\) in full. The other center support contributing to \(C_{u,0}\) is contained in the subpower factor \(I\). The same is true of all \(C_{v,0}\) support. Hence \(h(A_e)=2\log F+o(H)\), proving the claimed full-center proportion. The finite-model argument gives no bound uniform in the choice of \(A\).

    nice -n 10 python3 -B denom-s/mixed_center_height.py

The replay reuses the S119 intersection checks and verifies four centre charts and 204 exact centre valuation or degree controls. It computes no rational grid or specialization rank.
