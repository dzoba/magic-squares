# V3 gate · the four Gaussian phases have rank at least three

**Author verdict, for independent review by Neon.** In every primitive proper rational nine-square the four phases generate a group of rank **at least three** modulo roots of unity. In particular the two independent multiplicative relations of V2 condition 1 cannot occur on a proper grid. This is a necessary condition on a hypothetical grid. It leaves ranks three and four open and does not assert existence. The Hilbert-symbol test and exact countermodels are in [CONTROLS.md](CONTROLS.md).

The new step is a classification of a purported rank-two valuation matrix. It supplies the hypotheses for a composite version of the existing two-prime fan argument. The size obstruction at the end is the previously proved concordant-forms descent. The reduction from phase rank to that obstruction is proved below on paper. [Existing fan proof status](../../../lean-fan-20261121/STATUS.md) · [Gaussian allocation](../../../e3z/structural-lemmas/GAUSSIAN-ALLOCATION.md)

## 1. Exactly what a valuation column records

Use primitive integral roots, centre root E>0, integer offsets D∈{u,v,u+v,u−v}, and h=D/E². Properness gives four nonzero and pairwise distinct absolute offsets. Let A,B be signed integer roots of E²+D,E²−D and c=gcd(|A|,|B|). Every offset is even (a square AP mod 4 has step 0 mod 4). Primitivity gives odd E and odd roots. The equation A²+B²=2E² gives c|E. A centre prime p cannot be inert in ℚ(i), for then A²+B²=0 mod p forces both roots divisible by p in every opposite pair. So E has only odd split prime factors. The four c's are pairwise coprime: if p divides two, it divides E and two distinct offsets. Any two direction vectors among (1,0),(0,1),(1,1),(1,−1) are independent mod this odd prime. Hence p divides every cell and then every root.

Put a=A/E, b=B/E, K=ℚ(i), α=(a+ib)/(1+i). Its norm is one and Z=h+iab=iα². Select one Gaussian prime above each p|E, normalized to valuation 1 on p. If e=v_p(E), k=v_p(c), then

    |vπ(Z)|=2(e−k).

Indeed A+iB and A−iB have sum 2A and difference 2iB. Their smaller π-valuation is k, since 2 is invertible and removing p^k leaves at least one unit. Their product has valuation 2e, so the two valuations are k and 2e−k. Division by (1+i)E gives opposite valuations ±(e−k) on α. Outside E both split valuations vanish, and conjugation forces zero at nonsplit places. Integral units in ℤ[i] are precisely μ₄. Therefore the rank of the four valuation rows is exactly the multiplicative rank modulo torsion.

No row vanishes: Z would be a Gaussian unit of square class i, hence ±i, giving h=0. No two rows agree up to sign: their quotient or product would be a Gaussian unit and also a square in K, hence ±1. Their traces would agree in absolute value. These unit restrictions use the rational **endpoint** roots through Z=iα². They would fail for an arbitrary list of norm-one Gaussian numbers. E=1 is already impossible by the same argument.

## 2. The planar classification

Assume rank ≤2. Scale each prime coordinate by 1/(2e). Its column has absolute entries at most 1 and at least three entries of absolute value 1 by the coprime allocation. Form the centrally symmetric convex hull of the eight signed row vectors. All eight are distinct. Rank one is impossible: a nonzero coordinate functional on a line has only one point at its positive maximum, whereas at least three distinct signed rows attain that maximum.

In rank two the hull is a planar polygon. Every prime coordinate exposes an edge containing at least three signed rows. At least one of them lies strictly inside that edge segment. There are two linearly independent coordinate functionals since the rows span a plane. Their edge pairs are distinct, so their relative interiors contain two *different antipodal pairs* of nonvertices. Only two antipodal pairs are left to supply all vertices. A centrally symmetric polygon of dimension two needs at least two such pairs. It is therefore a parallelogram. Each of its two pairs of opposite edges contains exactly one additional antipodal pair of rows in its relative interior.

It follows that all prime coordinates, as linear functionals on the plane, are up to sign one of two functionals f₁,f₂. Each is normalized to have maximum 1. Their blocks of primes are nonempty and disjoint. In coordinates (f₁,f₂) the signed vertices are (±1,±1). Orient and name the two nonvertex rows p and q so their coordinates are (t,1) and (1,s), with |t|,|s|<1. Row inversion changes no trace. Exactly the primes in the first block divide the endpoint gcd P of row p, and exactly the primes in the second divide the endpoint gcd Q of row q. Both gcds exceed 1. The full vertices have endpoint gcd 1. Interchange blocks/rows to make P≤Q. This classification is valid for arbitrarily many centre primes and for unequal exponents within a block.

## 3. The composite Gaussian congruence

On the edge f₂=1 choose its vertex c with f₁(c) of the same sign as t (either sign if t=0). For a first-block prime ℓ of centre exponent e, the valuation difference vπ(Z_c/Z_p) has absolute value 2e(1−|t|)=2vℓ(P). At every second-block prime it vanishes because both rows have f₂=1, up to the common column sign. This **single** choice of vertex works throughout both blocks.

Use unique factorization to choose δ∈ℤ[i] of norm P: for each rational prime ℓ|P select the Gaussian prime or its conjugate giving the observed sign and take exponent vℓ(P). Set η=δ²=x+iy. Then x²+y²=P². The ratio satisfies the exact equality

    Z_c/Z_p = ε η / conjugate(η),      ε∈{1,−1}.

Both sides before the unit correction have matching valuations everywhere. The ratio and η/conjugate(η) are squares in K, since both Z classes are i even after inversion. This leaves just the two real units. Both x and y are nonzero: a real or purely imaginary η would generate the same ideal as its conjugate, contrary to the one-sided nonempty prime support of δ.

For each rational prime ℓ|Q choose the conjugate place if necessary so both Z_c,Z_p are poles. They have the same valuation −2e, e=vℓ(E). For either row j, the trace identity gives 2D_j=E² Z_j(1+Z_j^−2). Thus D_c,D_p are ℓ-adic units and

    D_c/D_p ≡ ε η / conjugate(η)    modulo ℓ^(4e)

in this split completion. No common orientation across ℓ is needed for this congruence. The offset D_q is divisible by Q² since E and both of its endpoint roots are divisible by Q.

Now specialize the actual two linear trace laws at D_q=0 mod Q². There are fixed integers a,b with (|a|,|b|) one of (1,1),(1,2),(2,1), for which aD_c−bD_p=0 mod Q². To see this uniformly, set successively u=0, v=0, u=−v, or u=v according to the vanishing slot. The remaining three offsets are ±1 or ±2 times the same parameter, with at most one of magnitude 2. This works for the entire composite modulus. [Existing slot ratio lemma](../../../lean-fan-20261121/LeanFan/TwoPrime.lean)

At each ℓ|Q, 2vℓ(Q)≤2e≤4e and η is a unit at both places. Consequently the chosen place divides aεη−b conjugate(η) to at least that depth. Taking the rational integer norm and multiplying the coprime prime powers gives

    Q² divides (aε−b)² x² + (aε+b)² y².                         (1)

The other conjugate place contributes nonnegative valuation since the Gaussian number is integral. Primality of either P or Q was unnecessary. In particular using a composite Q has not replaced a primewise sign by an unjustified common rational sign: ε and a,b already came from global equalities.

## 4. Size contradiction

If |a|=|b|=1, (1) gives Q²|4x² or Q²|4y². Since Q is odd, this contradicts 0<|x|,|y|<P≤Q. Otherwise, interchanging x,y if needed, it gives Q²|x²+9y². This positive integer is strictly below 9P² and is congruent to P²≡1 mod 8. Its quotient by Q² is thus a positive integer less than nine, congruent to one modulo eight. Hence

    x²+y²=P²,        x²+9y²=Q².

The established integer theorem NoConcordant19 forces xy=0, a contradiction. This invokes the exact statement and its unconditional proof in the existing Lean development. Only the size/descent step is reused; the two-prime nine-square theorem by itself has a narrower hypothesis. [Definition and size lemma](../../../lean-fan-20261121/LeanFan/Core.lean) · [NoConcordant19 proof](../../../lean-fan-20261121/LeanFan/Concordant.lean)

Thus the four phases have a nonzero 3×3 valuation minor. The proposed universal rank-at-most-two forcing route, combined with this theorem, would imply outright nonexistence of proper grids. For a genuine proper grid the rank test would necessarily fail. The argument leaves open whether all 4×4 minors vanish.

## The placed V2 condition

Rank at least three allows a specified triple of phases to be dependent. A useful precise restriction follows from the same polygon argument. For a dependent triple, rank one is impossible, since at least two distinct signed rows achieve every coordinate maximum. In its rank-two plane the six signed points have either two or three antipodal vertex pairs. In the parallelogram case each vertex row attains absolute value one on all prime coordinates: an exposed edge must contain two distinct signed rows, and each edge contains one representative of each vertex pair. Thus two of the three opposite pairs are individually primitive. In the hexagon case the hull has only vertices. Each exposed edge contains exactly two, so every centre prime is allocated to the remaining selected row and the omitted fourth row is individually primitive. This gives a per-placement exclusion when neither alternative holds.

For two proportional rows, distinct traces force proportionality of absolute values by a constant strictly between zero and one after ordering them. At every centre prime the larger row must be full (at most one deficiency). Thus the denominator of the constant in lowest terms divides every centre exponent. If E is not a perfect power, no two rows can be proportional. In that case the two placements of the V2 triple test (omit r or omit s) cannot both hold: the triples share two independent rows, so dependence of both would put all four rows in one plane. No elliptic-rank input is used, and the mixed finiteness claim itself is not being refereed here.

## Verification status

The composite sign, order and norm checks are reproducible in [block_control.py](block_control.py) and [its output](block_control.out). The six-hour gate is met by the all-height lower bound and the explicit controls. This is an author packet for Neon. No new Lean formalization, global solution search, or independent PASS is claimed.
