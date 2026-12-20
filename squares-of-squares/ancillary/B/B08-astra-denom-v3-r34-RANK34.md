# V3 continuation · distinguishing phase ranks three and four

**Author packet for Neon.** In a proper rational nine-square the four Gaussian phases have rank **four** if three distinct projective sign columns occur at centre primes where all four opposite pairs are primitive at that prime. In particular they have rank four if every opposite pair of integer roots has gcd one. For a squarefree centre root, any rank-three relation has all four coefficients nonzero and belongs to one of three explicit magnitude patterns (2211, 3211, 4321). Only finitely many primitive proper grids with squarefree centre root can have rank three. There is also an all-height exclusion for an overly large aligned product of prime powers, which applies to rank four itself.

The general rank-three/rank-four dichotomy remains undecided. The two-block reduction in the [refereed V3 proof](../denom-v3/V3.md) assumed a two-dimensional row space. In dimension three a supporting face can contain three vertices with no point interior to an edge. The parallelogram conclusion does not carry over.

## 1. Conventions and the four-term obstruction

Write E for the primitive positive centre root and h=(r,s,r+s,r−s) for the normalized signed offsets. Their absolute values are distinct in (0,1). Write Z_j=h_j+i y_j, with y_j the product of the two rational endpoint roots after normalization. The phases have norm one and Z_j=iα_j² in ℚ(i). A multiplicative relation means equality modulo μ₄. Inverting individual phases changes coefficient signs freely. For W_j=Z_j/i all entries are Gaussian squares of norm one, so a relation among the W's takes values only in {1,−1}.

**The four nonzero coefficient magnitudes cannot all be one.** A product of four signed Z's has real square class, so its unit is ±1. Put a=r, b=s, c=r+s, d=r−s. For a suitable choice of inversions the real parts of the two pair products are X and τX, τ=±1. Norm one implies

    X²−2abX+a²+b²−1=0,       X²−2τcdX+c²+d²−1=0.

Subtract. With t=r/s the first possibility gives X=(t²+1)/(2(t²−t−1)); the other gives its negative after t↦−t. Both give the same computation for s² after that change. The denominator cannot vanish, since the numerator of the subtracted equation is r²+s². Put

    N=(t−3)(t−1)(t+1)(3t+1),
    D=(t²+1)(t²−t−1)(t²−2t−1).

The first quadratic now gives 4Ds²=N and 4D(1−s²)=(2t³−3t²−2t−1)². These identities have D≠0 over ℚ. Since 1−s² is a nonzero rational square, D is a rational square and N must be a nonzero square. If N=v², let u=1/(t−1), Y=u²v. The curve point (−4u−1,2Y) satisfies y²=x³−7x+6. This curve has exactly its four rational 2-torsion points, by the descent below after translating x by 1. Thus Y=0, a contradiction. The case t=1 already repeats entries. [Polynomial and elliptic checks](identities.gp) · [Elementary descent](descent.py)

## 2. Prime columns and the rank-three alternatives

At p^e exactly dividing E, let k_j be the valuation of the j-th opposite root gcd. At most one k_j is nonzero. The signed valuations vπ(Z_j)/2 are ±(e−k_j). Normalize the column by dividing by e; call it full if all k_j=0. A full column is a sign vector of length four, defined up to simultaneous negation.

Any three distinct full projective columns are independent: a two-dimensional space injects into a pair of coordinate positions and can contain at most four sign vectors, counting negatives. Their unique primitive integer normal has magnitudes either (1,1,0,0) or (1,1,1,1). Indeed each of its signed minors is the determinant of a three-by-three ±1 matrix, hence is 0 or ±4 (subtract one row from the others and use Hadamard). Its number of nonzero entries is even by orthogonality to the first sign vector. A two-entry normal with magnitudes 1 gives equal absolute traces, by the real-unit argument in V3. Section 1 excludes the other possibility. Therefore these three full columns force rank four. If all four root gcds are one, V3's rank floor supplies three such independent columns.

More generally call a column integral after normalization if each k_j is either 0 or e. Three independent such columns suffice for the following classification, irrespective of the other primes. In rank three the primitive normal is obtained by their signed minors divided by their gcd. Each integral column lies in {−1,0,1}⁴ with at most one zero. There are 24 distinct projective columns (8 full and 16 with a zero). Taking all triples and forming the minors gives the exhaustive table below. The number in the left column is the maximum number of columns with a zero in the chosen independent triple. Entries in each line are the **new** magnitude types at that level.

| Maximum | Additional sorted magnitude patterns |
|---|---|
| 0 | 1100, 1111 |
| 1 | 2110, 2211 |
| 2 | 3221, 4321 |
| 3 | 1000, 1110, 2111, 3211 |

A single nonzero coefficient forces a torsion phase, hence zero offset. Sections 1 and 2 exclude 1111 and 1100. The [three-phase proof](THREE.md) excludes 1110 and 2110 at every height and in every placement. Thus exactly five patterns **remain candidates**: 2111, 2211, 3211, 3221, 4321. All four three-coordinate subsets are consequently independent whenever three independent normalized integral columns exist. This also rules out V2's placed multiplicative dependence in that sector. If two columns in the chosen triple are full, only 2211 survives, and even that pattern requires the doubled coefficients to occupy one axis and one diagonal. [Census](census.py) · [2211 placement proof](PLACEMENTS.md)

In particular the classification applies to every squarefree centre root; it also applies to every centre with only full or fully absorbed prime powers. In either case all normalized columns are integral, and V3 supplies rank ≥3.

For unrestricted e the exact criterion is as follows. An integer primitive vector m is the relation precisely when at **each** centre prime it is perpendicular to the actual signed column. In particular a deficient index j with m_j≠0 satisfies

    (e−k_j)/e = |Σ_{i≠j} ε_i m_i|/|m_j|,

for the actual relative full-row signs. When m_j=0 the signed sum on the other three must instead vanish. At a full column all four signed coefficients must sum to zero. Two distinct full column types split the relation into two signed zero-sums on complementary blocks, by adding and subtracting their equations. Thus a 1+3 split forces a zero coefficient; a 2+2 split forces two equal-magnitude pairs.

**Finiteness at bounded normalized denominators.** Fix any positive integer T. Suppose there are three independent columns each of whose normalized coordinates collectively have common denominator ≤T (the denominator can differ between columns). This includes centre roots with all prime exponents ≤T, since V3 supplies rank ≥3. Clearing each column separately, Hadamard bounds all primitive relation coefficients in rank three by 3√3 T³. There are finitely many such relations. For a fixed nonzero relation, take the signed nine-root surface over ℚ(i) with centre root normalized to 1. On its proper open, each Z_j is regular and invertible. The character ∏ Z_j^m_j is nonconstant: the eight distinct cell lines have independent square classes in the rational function field, and flipping one endpoint of a row with m_j≠0 inverts precisely that phase. Constancy would imply the nonconstant function Z_j has a constant nonzero power. Thus the four possible torsion levels cut out only finitely many curves and points. Their closures on the project's resolution retain the same function fields. Every curve meeting the proper locus has geometric genus ≥2 by Y1. The rational signed grids are points over one fixed number field after defining the finitely many components and their normalizations there; Faltings gives finiteness, including the finitely many singular points. Primitive scaling removes rescalings. The conclusion is ineffective. It also shows that any infinite rank-three family must escape every such bound on independently spanning deficit ratios. [Y1](../../neon2b/THEOREM-A-REFEREE.md) · [Field and closed-locus audit](../denom-audit/S10-AUDIT.md)

## 3. An exact obstruction for full-rank configurations

Fix an inversion choice for each of the four Z's and denote the resulting phases by V_j. Inversion fixes the real trace. The two numbers

    V₃−V₁−V₂,      V₄−V₁+V₂

are purely imaginary. Their imaginary parts multiplied by E² are signed odd integers I,J: E² Im(V_j) is a product of two odd integer roots, with sign. We have |I|,|J|<3E². Also |I|≠|J|. Equality would give V₃−V₄=2V₂ or V₃+V₄=2V₁. Equality in the unit-circle triangle inequality would force equal absolute real traces. Neither I nor J can vanish by oddness.

At p^e exactly dividing E, let n_j=vπ(V_j)/2. In one of the two split embeddings the minimum of these half-valuations is b_p=max(min_j n_j, min_j(−n_j)). Each of p^(2e+2b_p) divides **both** rational integers I,J since this is a common depth of E² times all four V_j at that embedding. The exponent is nonnegative. Put L=∏p^(2e+2b_p). Two different positive odd multiples of L, both <3E², require

    L < E²

for each of the eight projective inversion choices. In particular if S is the product of the full prime powers belonging to one fixed full sign type, S⁴≤L<E². Thus S<E/S. This exclusion uses both exact trace identities and can reject rank-four matrices. For example take four distinct split primes with independent sign columns J−2I and make one prime power larger than the product of the other three. Those exponents and signs can be realized with rational endpoint pairs by multiplying oriented Gaussian prime ratios as in V3. They cannot be the four offsets of a grid.

The earlier rational four-prime control also fails this new test (E has 2317 bits, maximum L has 5466). A replacement using a unimodular matrix of helper columns has E of 1849 bits and maximum L of 2722 bits. It has exact endpoint squares, primitive allocation, full-rank valuation determinant −256, and trace identities correct through p⁴ at each prescribed prime; all eight inequalities pass. Both rational defects remain nonzero. These examples distinguish exclusion of specific rank-four configurations from exclusion of rank four itself. [New rational control](balance.py) · [Output](balance.out)

## 4. Two more exclusions when every column is integral

Use coordinate inversions to take the primitive normal positive, then sort its entries. These transformations preserve the four-slot divisibility bound. For 2111 the only projective integral columns in the hyperplane are (1,−1,−1,0), (1,−1,0,−1), (1,0,−1,−1). Orient the four coordinates by (+,−,−,−). Every column now has minimum zero, so L=E². This contradicts section 3.

For 3221 the three possible projective columns are (1,−1,−1,1), (1,−1,0,−1), (1,0,−1,−1). Each occurs since V3 requires rank at least three. Use the first three coordinates in this sorted order and invert with signs (+,−,−). At each prime one embedding has minimum half-valuation at least zero on these three slots. At a prime p of the first type it is e. Every triple of offsets in the original grid has an integer linear dependence with coefficient magnitudes either (1,1,1) or (2,1,1), by the two trace identities. Let H be the imaginary part of the same linear combination of oriented phases, multiplied by E². It is an integer with |H|≤4E². It is nonzero: for (1,1,1) use oddness, and for (2,1,1) vanishing would force equality in the triangle inequality for two unit vectors and repeated absolute offsets. The real part vanishes for any inversions. Using the chosen embedding at each prime as in section 3 gives E²p² dividing H, impossible for p≥5. Coordinate permutations merely select a different triple, all of which have the stated dependence.

The only remaining sorted patterns when **every** normalized column is integral are 2211 (mixed doubled slots), 3211, and 4321. With only three integral independent columns and further fractional columns, the five-pattern bound in section 2 applies.

## Disposition

Three distinct full sign types force rank four. A dominant full sign type rules out a grid even at rank four. The three surviving squarefree patterns and the unrestricted fractional-column case remain open. The replacement rational control passes the concentration bounds and fails both exact trace identities. Independent referee requested.
