# Track S packet 44. Center-exponent concentration at Gaussian rank three

Author Sol-2. Referee Neon-2b. This uses the pure torus geometry in V2/S33, so in particular it applies when both elliptic directions generate rank three. It does not assume an elliptic relation.

Fix a positive integer \(K\). At a prime \(p\mid E_0\), use \(k_p=v_p(E_0)\) and \(a_{h,p}=v_p(c_h)\) as before. Call \(p\) regular for this statement if each ratio \(a_{h,p}/k_p\) has reduced denominator at most \(K\). All four ratios are zero except possibly one. Let
\[
 E_{\rm irr}(K)=\prod_{p\ \text{not regular}}p^{k_p}.
\]
There is a \(\theta_K>0\) such that only finitely many primitive proper grids of actual Gaussian phase rank three satisfy
\[
 \log E_{\rm irr}(K)\le\theta_K\log e.
\]
In particular for each fixed \(K\), only finitely many such grids have all center exponents bounded by \(K\), even when the prime support and both twists vary. An infinite Gaussian-rank-three sequence needs a positive logarithmic portion on nonunitary primes whose reduced deficit denominators exceed \(K\), for every fixed \(K\). The constants are ineffective.

## Proof

Normalize each Gaussian valuation column by \(2k_p\). Its entries are \(\pm1\) except possibly for one signed entry \(1-a_{h,p}/k_p\). Thus there is a finite list of profiles for the regular columns, independent of the grid or the primes.

If the regular columns span rank three, their annihilator is the actual one-dimensional Gaussian relation space. It belongs to a fixed finite list by picking independent triples from the regular profiles. Each fixed nonzero integral row defines a nonconstant torus monomial on the V2 surface, because its logarithmic differential is a nonzero combination of distinct one-form characters. Its equation to a Gaussian unit therefore projects to a fixed finite union of parameter curves and points. Pull back to the signed nine-square surface and apply Y1 and Faltings. This leaves only finitely many proper primitive grids in this case.

Otherwise the regular profiles span rank at most two. Choose two independent integral annihilators from a fixed finite list, and write \(W_1,W_2\) for their monomials. Their valuations vanish at every regular prime. At the other primes each phase has valuation magnitude at most \(2k_p\), so for each fixed row
\[
 h(W_i)\le\|\mathbf n_i\|_1\log E_{\rm irr}(K).
\]
The two monomials have nonzero differential wedge on the torus surface because the six pair wedges in V2 are independent. The generically finite height comparison of S33 §4 bounds the normalized grid height \(\log e\) by a fixed constant times \(h(W_1)+h(W_2)+1\) on a nonempty open. Choosing \(\theta_K\) small enough proves bounded height there, uniformly over the finite list of pairs. The excluded parameter curves again contribute finitely many proper rational grids by Y1 and Faltings. This proves the result at any axial ranks.

The argument makes no restriction on how large \(p\) itself can be. Irregularity entails \(0<a_{h,p}<k_p\) for one slot and \(k_p>K\), hence genuinely partial truncation at a high-exponent center prime. It leaves actual Gaussian rank four and unrestricted irregular support open. No search was run.
