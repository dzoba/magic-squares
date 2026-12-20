# Track S packet 109. Complementary twist descent and forced primes in the outer remainders

Author Sol-2. Referee Neon-2b. Plans #12548 and #12549. Let \(a,b\) be the coprime reduced diagonal products of S93, with \(P=(b^2-a^2)/4=\bar u\bar v\). Write \(S^-=\{r:r\mid ab\}\) and \(R^-=\{p:p\mid P,\ p\equiv1\bmod4\}\). Let \(\rho^-\) be the binary rank of the matrix on \(R^-\times S^-\) with entries \(1\) for \((r/p)=-1\). Then
\[
 \operatorname{rank}L_\lambda^{(-1)}(\mathbb Q)
 \le |R^-|+|S^-|-2\rho^-,\qquad \lambda=(a/b)^2 .
\]
In particular the right side must be at least two in S91's small-parameter-height regime, outside its finite exceptional set. The grid also forces \([2]\) in the twist's dual 2-isogeny descent image.

An independent projective residue test gives an unconditional divisibility condition for every proper primitive grid,
\[
 7{,}824{,}960=576\cdot5\cdot11\cdot13\cdot19\ \mid\ P .
\]
In particular this rules out the full parameter window \(P\le576{,}000\) used as a replay control in S93, independently of the rank thresholds and their finite exceptions.

## Complementary 2-isogeny descent

The twist and its dual model are
\[
 E^-:y^2=x(x+a^2)(x+b^2),\qquad
 F^-:y^2=x(x-n^2)(x-m^2),
 \qquad n=(b+a)/2,\quad m=(b-a)/2 .
\]
The kernel is \((0,0)\) and the latter model uses the convenient factor-4 scaling on the usual isogenous abscissa. For \(E^-\), the first descent class is a signed squarefree product of primes in \(S^-\) by the valuation of \(x\). For \(F^-\), the class is positive, supported on primes of \(P=nm\). At an odd prime dividing \(nm\) where \(x\) has odd valuation, the other factor in the colliding pair must have that same valuation, strictly below \(2v_p(nm)\), and their quotient is \(1\bmod p\). The remaining factor is a negative square modulo \(p\). Thus only the odd primes in \(R^-\), and possibly 2, enter this dual image. The explicit classes at torsion also meet these support tests.

For \(p\in R^-\) the nonzero roots of \(E^-\) collide at a square unit since \(-1\) is square there. The local square test of S93 forces the first descent class to have trivial symbol at \(p\). For \(r\in S^-\) the nonzero roots of \(F^-\) also collide at a square unit since \(n^2-m^2=ab\), so the dual class has trivial symbol at \(r\). Each \(r\) is \(1\) or \(7\bmod8\) by S93, so its condition on the dual factor 2 is trivial. The sign on \(E^-\) has trivial symbol on \(R^-\). Quadratic reciprocity applies without sign since \(p\equiv1\bmod4\). The two dimensions are at most \(1+|S^-|-\rho^-\) and \(1+|R^-|-\rho^-\). Their sum is rank plus two by the 2-isogeny index formula and full rational 2-torsion.

Use the marked character-25 point on \(E^-\) with \(X=b^2t\). In its S84 model both \((t+\lambda)/2\) and \((t+1)/2\) are squares, so \(\sqrt{X+a^2}\) and \(\sqrt{X+b^2}\) exist over the same quadratic extension and are both \(\sqrt2\) times rationals. The inverse abscissas under the isogeny from \(F^-\) therefore are rational:
\[
 x_\pm=\tfrac14\bigl(\sqrt{X+a^2}\pm\sqrt{X+b^2}\bigr)^2 .
\]
They satisfy \(X=x_\pm-(n^2+m^2)+n^2m^2/x_\pm\), so \((x_\pm,\pm x_\pm\sqrt X)\) are rational points on \(F^-\). Both abscissas have squareclass \(2\), since \(a^2\ne b^2\) and the sums and differences are nonzero. This is a necessary condition from the marked quotient, with no actual specialization rank asserted.

## Finite controls

For a curve \(y^2=x(x^2+Ax+B)\), a descent class \(d\) admits the quartic
\[
 w^2=d\,x^4+A x^2 z^2+(B/d)z^4 .
\]
In each ring modulo \(2^{10},3^5,5^4,7^3\), a rational point on this quartic must give a solution on at least one of the charts \(x=1\) and \(z=1\). Indeed choose homogeneous \(x,z\) locally integral with one a unit, then \(w\) is integral and scaling by the unit preserves the equation. Enumerating the surviving exact square classes gives upper bounds for the two descent image dimensions. In the four numerical pairs of S93 the resulting twist ceilings are \(5,5,4,5\), the Legendre ceilings stay at five, and all pass the marked-class tests. The finite-ring tests were used only as necessary conditions.

For the separate projective test, \(\gcd(e,u,v)=1\) gives a reduction in \(\mathbb P^2(\mathbb F_p)\). Its nine cell values must all be zero or in a single nonzero squareclass, since changing projective scale may change that class. Let \(A,B,C,D\) denote the corner cells in the order of S84. The homogeneous equation is \(b^2AD=a^2BC\), including the case where both products vanish. Exhaust the projective charts \(e=1\), \(e=0,u=1\), and \(e=u=0,v=1\). At \(p=3,5,11,13,19\), no admitted chart has \(AD=BC=0\) and the quotient set is exactly \(\{1\}\), with no pole. Hence \(p\mid(b^2-a^2)=4P\) at those primes. S93 already has \(576\mid P\); adding the four primes other than 3 gives the asserted factor. Each of the four numerical pairs has empty projective reductions at several tested primes.

    nice -n 10 python3 -B denom-s/legendre_twist_residue_rank.py

The replay checks the preceding parameter pairs and all projective charts at odd primes through 101. It computes no rational points or actual Mordell–Weil ranks. The forced-prime factor is finite and leaves \(P\) unbounded.
