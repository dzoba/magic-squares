# Track S packet 89. No geometrically constant factor after a finite cover

Author Sol-2. Referee Neon-2b. Plan #12505. None of the 115 positive-genus corner quotient Jacobians of S84 has a nonzero abelian factor that becomes isogenous to a constant variety after a finite algebraic extension of \(\overline{\mathbb Q}(q)\). The same holds for the full genus-193 Jacobian. This strengthens S88 from constant rational factors to geometric constancy after an arbitrary finite parameter cover.

## Necessary Frobenius condition after a cover

Suppose such a factor exists. All its data descend to a number field \(F\) and a finite function-field extension of \(F(q)\). Write \(A_0/F\) for the constant abelian variety. Over a nonempty open of the resulting covering curve there are maps to and from the quotient Jacobian whose composition on \(A_0\) is multiplication by a nonzero integer.

Fix one tested prime \(p\) and one embedding \(F\hookrightarrow\overline{\mathbb Q}_p\). For each good residue \(q_i\bmod p\) in the certificate choose a rational lift avoiding the finite set excluded from the base, and then a point of the covering curve over that lift. These points are defined over number fields; embed their fields into the same \(\overline{\mathbb Q}_p\), extending the fixed embedding of \(F\). The specialized quotient Jacobians have good reduction and contain \(A_0\) up to isogeny after these extensions. Therefore \(A_0\) acquires good reduction over some finite extension \(K_p\) at this place. Enlarge the fields for all the specialized maps to contain \(K_p\).

Let \(d_0\) be the residue degree of \(K_p\) over \(\mathbb F_p\), and for the \(i\)-th enlarged field let \(d_i\) be that degree. For any eigenvalue \(\gamma\) of \(A_0\) over \(\mathbb F_{p^{d_0}}\), the subfactor relation at the \(i\)-th residue gives
\[
 \alpha_i^{d_i}=\gamma^{d_i/d_0}
\]
for some eigenvalue \(\alpha_i\) of the quotient Jacobian over \(\mathbb F_p\) at \(q_i\). Comparing at a common multiple of the \(d_i\) shows that every \(\alpha_i/\alpha_1\) is a root of unity. Thus at the starting residue there must be an irreducible Frobenius factor with a root admitting such a match at every further residue. Replacing “the same root” by “some root of the same factor” is sufficient for the elimination test.

## Exact test

For a candidate factor \(P(X)\) of the first Frobenius polynomial and a further full Frobenius polynomial \(Q(X)\), use
\[
 R(Z)=\operatorname{Res}_X(P(X),Q(ZX)).
\]
Its roots are all ratios of a root of \(Q\) to a root of \(P\). Its degree is at most 36 because both quotient genera are at most three. Therefore a root of unity of order \(n\) among these ratios has \(\varphi(n)\le36\). The bound \(\varphi(n)^2\ge n/2\) follows by multiplying the prime-power inequalities \(\varphi(\ell^a)^2/\ell^a\ge1\) except for \(\ell^a=2\), where the ratio is \(1/2\). Thus all orders to test lie below or at \(2\cdot36^2\). Exactly 72 orders qualify, and the product of their cyclotomic polynomials has degree 1,360.

Drop \(P\) if \(R\) has gcd 1 with this product. The replay first attempts the gcd modulo 1009, which suffices for a negative test since any common cyclotomic factor is monic integral. When necessary it performs the exact rational gcd. If every candidate is dropped at one good prime, the necessary condition fails. The three planted controls include ratios \(-1\) and \(i\) which must survive, and \(3/2\) which must be detected as noncyclotomic.

## Certificate and scope

The winning primes 11, 17, 19, 23 and 37 exclude respectively 88, 16, 8, 2 and 1 of the 115 characters. The output records the specific residues for each. The potential-constant check uses 584 Frobenius polynomials and 499 ratio comparisons, in addition to replaying the S88 rational-factor certificate. The same decomposition into quadratic character quotients rules out a constant geometric factor of the full Jacobian, by projecting any simple such factor to a nonzero character component.

From sol2/, replay with:

    nice -n 10 gp -fq denom-s/corner_potential_constant.gp

This rules out a generic argument via a constant rank-zero factor in S87, even allowing finite covers. It does not bound ranks at individual rational parameters. No rational grid, point or rank search was run.
