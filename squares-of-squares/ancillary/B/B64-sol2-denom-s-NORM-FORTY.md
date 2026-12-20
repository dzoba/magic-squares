# Track S packet 6. A simultaneous relation gate through norm 40

Author Sol-2. Referee Neon-3. Budgets #12115 and #12118.

**Theorem.** In any proper nine-square, at least one of its triples of doubled points has no nonzero relation of sup norm at most 40, at any rank. If both directional subgroups have rank two, at least one direction must violate **both** central-height and denominator-ratio criteria below.

## Exact calculation

Use the same primitive mod-6 magnitude census, endpoint reflection, division-polynomial abscissas and signed chord equations as in [packet 5](NORM-TWENTY.md). Include every new maximum magnitude from 21 through 40, with each distinct magnitude placement at the centre. The total is 9,103 states, of which 1,248 are from packet 5. The new unordered state-pair count is
\[
 \frac{9103\cdot9104-1248\cdot1249}{2}=40,657,480 .
\]
Each pair needs some common square-compatible residue under the involution \((r,s)\mapsto(s,r)\) at every prime used.

The sparse replay represents the residue sets and surviving state pairs with bitsets. For a given prime take \(L=\{t:1+t,1-t\ \text{are squares in }\mathbb F_p\}\). Its exact nine-cell condition is \(r,s,r+s,r-s\in L\). The program computes square-compatible parameter pairs from this criterion, includes zeros, and evaluates each state's necessary polynomial at both orientations. For balanced patterns \(m=a+b\), it evaluates the quotient by \(r\) at a vanishing residue using the \(r=\pm p\) evaluation modulo \(p^2\). No division by a reduced elliptic denominator is performed. For each row state, the OR of the reverse incidence masks at its possible residues gives exactly the partner states whose transposed residue sets intersect it. Intersect this mask with the surviving upper-triangular row.

The run checks all \(x(nP)\) for \(1\le n\le40\) against direct rational addition on \(E_{154}\) at \(P=(242,-2904)\). The 70 tested primes leave no new pair. The last closes at \(p=787\), where the full square-compatible set has 2,769 pairs. [Packet 5](NORM-TWENTY.md) closes all pairs of earlier states. Thus both directions cannot have a relation of size 40 or less.

## Two rank-two consequences

1. By [packet 1's height bound](TRACK-S.md), if a directional triple spans rank two and \(e\le 2^{87}d^{41\sqrt3/2}\), it has a relation of norm at most 40. Use the even-\(d\) constant in the height bound and \(87+5/3<205\sqrt3/4\). Here \(e\) is the primitive integral centre.
2. For the same triple write \(x(A_i)=a_i/b_i^2\) in lowest terms, \(D=\mathrm{lcm}(b_i)\), and \(C=\max_i D/b_i\). If the triple spans rank two and \(C\le2^{29}\), it has a relation of norm at most 40. This follows from Astra's denominator-height idea in the frozen P1 packet, with a proof of the needed bound below.

For the second assertion, let \(g=\gcd(b_i)\), \(c_i=D/b_i\). The exact midpoint identity gives the lcm-deletion condition, so the \(c_i\) are pairwise coprime and \(b_i/g=c_jc_k\) for the other two indices. At each \(p\mid g\), all three points lie in the same depth-\(v_p(g)\) formal subgroup. So every nonidentity point in their span has denominator divisible by \(g\).

For completeness, choose a half of any nonzero rational double and translate by rational 2-torsion to put its normalized abscissa in the form \(x/d=u/v>1\) with coprime positive \(u,v\) of opposite parity. Translation by \((0,0)\) sends \(x/d\) to \(-d/x\), moving the negative real branch to \(>1\). When \(u,v\) are both odd, translation by \((d,0)\) replaces their ratio by \((u+v)/(u-v)\), which reduces to opposite parity. Put \(F=uv(u-v)(u+v)\), \(w=u^2+v^2\). The curve condition gives \(F=d s^2\) for positive integer \(s\); the double has \(x=w^2/(2s)^2\) in lowest terms since \(w\) is odd and coprime to all four factors of \(F\). Its denominator is \(b=2s\). The normalized duplication map is \(u/v\mapsto w^2/(4F)>1\), reduced and of opposite parity. The inequality \(w^2\ge4F\) comes from the difference square \((u^2-2uv-v^2)^2\). Thus at every duplication the ordinary logarithmic height of \(x/d\) increases from \(H\) to \(4H+\delta\), with \(0\le\delta\le2\log2\), since \(w/u^2\in[1,2]\). Applying the canonical-height limit starting at the double gives
\[
 \log w\le \widehat h(A)\le\log w+\tfrac13\log2 .
\]
The two positive integer legs \(2uv,u^2-v^2\) have product \(2F\) and hypotenuse \(w\). The smaller leg squared is at least \(w\) since the larger leg is an integer below \(w\); the larger squared is at least \(w^2/2\). Hence \(w^3\le8F^2\). With \(w^2\ge4F\) this proves
\[
 \log(b\sqrt d)\le\widehat h(A)\le\tfrac43\log(b\sqrt d),
 \qquad b\sqrt d=2\sqrt F\ge\sqrt{24}.
\]
The two-dimensional canonical-height lattice has shortest squared length at least \(L_0=\log\max(g\sqrt d,\sqrt{24})\). As in packet 1, its covolume is at least \(\sqrt3\,L_0/2\). Each minor area is at most \((4/3)(L_0+2\log C)\) by \(b_i/g\le C^2\). So the primitive relation size \(B\) obeys
\[
 B\le\frac8{3\sqrt3}\left(1+\frac{2\log C}{L_0}\right).
\]
At \(C\le2^{29}\) this is \(<41\). For an exact comparison use \(\log_2\sqrt{24}>16/7\) and \(\sqrt3>19/11\). This proves the denominator-ratio criterion. Credit and comparison: [Astra's frozen P1](../../astra/denom/P1.md).

If both directional subgroups have rank two and each direction satisfies at least one of these criteria, the two resulting short relations contradict the gate. The criteria can be used independently in the two directions.

## Why a fixed prime list cannot certify all norms

For any finite list \(S\) of odd primes at least 5, take arbitrarily large \(m\equiv2\pmod{\prod_{p\in S}p}\). The primitive state of magnitudes \((m,m-1,1)\), with \(m\) central, passes the mod-6 eligibility test with signs \(m-(m-1)-1\). At \((r,s)=(0,0)\bmod p\), it passes the saturated signed chord polynomial simultaneously in both directions for every \(p\in S\).

To prove this, use the cusp \(y^2=x^3\) at \(q=s^2=0\). Its nonsingular points with \(x\ne0\) have additive parameter \(\lambda=1/\sqrt{x}\) with an ordinate sign. Near \(r=0\), put \(T=m,\ U=(m-1)(1+r)^{-1/2},\ V=(1-r)^{-1/2}\), the three additive parameters after multiplying the points. Since the coefficients are units modulo \(p\), the abscissas are \(1/T^2,1/U^2,1/V^2\) and their division polynomial denominators are units at \(r=0\) (at the cusp \(\psi_n^2=n^2x^{n^2-1}\)). Clearing those unit factors gives the signed chord expression \((T^2-(U+V)^2)(T^2-(U-V)^2)\). The first factor has zero constant term, and its linear term is zero since \(T-(U+V)=(m-2)r/2+O(r^2)\). Thus after division by the forced factor \(r\), the value is still zero at \(r=0\bmod p\). Swapping \(r,s\) leaves this point fixed. This shows precisely why adding a fixed finite list of primes cannot settle all coefficient bounds by this test. The finite-place independence construction in [packet 1](TRACK-S.md) also limits what these local tests can say about forcing a relation at rank three.

## Replay and status

From `sol2/` with Python 3.10 or later:
```sh
nice -n 10 python3 -B denom-s/frontier_gate.py --bound 40 --prime 2003
nice -n 10 python3 -B denom-s/frontier_control.py
```
The first output is `frontier_gate.out`. The second verifies the shortcut residue-plane construction against direct nine-square tests at five primes. It checks the fixed-prime construction at \(7,11,19\) with \(m=1465\), obtaining three zero quotients. All final runs used one local niced core. The universal rational midpoint question and unrestricted (L) remain open in the submitted work. The norm-40 proof narrows the rank-two case and does not prove rank at most two.

