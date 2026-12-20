# Referee A · Long’s Gaussian rank-three reduction

**Verdict — PASS WITH CORRECTIONS.** For a primitive magic square of nine distinct positive squares with centre entry $e^2$ and Gaussian valuation rank three, the reduction gives

$$
\sum_{p\mid e} d_p\ge 6,\qquad
d_p=\frac{v_p(e)}{\gcd_j|n_{pj}|},\qquad \Omega(e)\ge 6.
$$

The exclusions of $p^2qr,p^3qr,p^2q^2r,p^4qr$ and the rank-four requirement for $p^2qrs$ survive the correction. Here the shapes describe the primitive **centre root** and their lettered primes are distinct. The verdict uses the stipulated elliptic and genus-two/three rank and rational-point inputs as black boxes. I independently generated the matrix classes and checked the signed polynomial eliminations using the supplied JSON as witness data. I ran only independently written verification code, outside the source checkout.

## First step I could not justify and its repair

In the doubled-corners placement of 1122, the first incorrect equality is the substitution on line 108 of `rank-three-characters.md`. In Long’s notation, $x=\cos(2H)$, $t=b/a=-2x^3/(2x^2-1)$, and the edge equation is $a^2/(1-x^2)+b^2/x^2=1$. Substitution gives

$$
 a^2=\frac{(1-x^2)(2x^2-1)^2}{B},\qquad
 B=(2x^2-1)^2+4x^4(1-x^2)=1-4x^2(1-x^2)^2.
$$

The printed equality drops $B$. Thus the deduction that the edge columns are proportional has no support from this substitution. [Long’s doubled-corners calculation](external:msq-ext/long-mathematics/repo/notes/rank-three-characters.md:101)

There is a short replacement using a curve already in the same checkout. The combined phase is rational on the unit circle, so $1-x^2=z^2$ with $z\in\mathbb Q$. Distinct absolute offsets give $0<x^2<1$, $a\ne0$, and rationality excludes $2x^2=1$. Hence $B=w^2$, where $w=z(2x^2-1)/a$. Set $R=1-x^2$ and $Y=(w-1)/2$. Then

$$
 Y^2+Y=(w^2-1)/4=R^3-R^2,\qquad 0<R<1.
$$

Long’s stated rational-point list on $E_{11}$ has affine abscissas only 0 and 1. This excludes the doubled-corners placement without the proportionality claim or a new curve computation. [Long’s $E_{11}$ input](external:msq-ext/long-mathematics/repo/notes/rank-three-geometry.md:78)

## Endpoint classification

For an opposite pair $u_j^2,v_j^2=e^2\pm D_j$, use $z_j=(u_j+v_j+i(u_j-v_j))/2$, so $z_j\bar z_j=e^2$ and $2iD_j=z_j^2-\bar z_j^2$. Primitivity forces an odd centre with only split prime divisors. Over $p^k\parallel e$ the two valuations of $z_j$ are $k\pm n_{pj}$. Consequently $v_p(D_j)=2(k-|n_{pj}|)$ for $n_{pj}\ne0$, and $v_p(D_j)\ge2k$ for a balanced entry. Two vanishing offsets modulo $p$ force $a=b=0\pmod p$ and a common root divisor, since the determinants of two distinct forms among $a,b,a+b,a-b$ are units at odd $p$. Each row therefore has at least three extreme entries.

For endpoint rows, division by $k$ leaves eight projective sign directions and $4\cdot 4=16$ projective directions with one zero. Among the 2,024 unordered triples of distinct directions, 16 are dependent. A further 640 independent triples have a zero column or columns equal up to sign. This is a valid test on a basis, since every additional row is in its span. Such columns give a zero or repeated absolute offset by Gaussian factorization. The remaining 1,368 triples gave the following counts. The last two columns count all projective directions perpendicular to one fixed representative of the indicated normal.

| Sorted absolute primitive normal | Bases | Full | One zero |
|---|---:|---:|---:|
| 0111 | 320 | 0 | 6 |
| 0112 | 432 | 2 | 3 |
| 1111 | 8 | 3 | 0 |
| 1112 | 32 | 0 | 3 |
| 1122 | 192 | 2 | 2 |
| 1123 | 96 | 0 | 3 |
| 1223 | 96 | 1 | 2 |
| 1234 | 192 | 1 | 2 |

I checked the placement arguments as follows.

- **0111, 0112, 1111.** Choosing the squared encodings with real part $1\bmod4$ fixes the unit in their multiplicative relation to $+1$. Half angles have rational sine and cosine, and their cosines are odd at 2. The addition identities then give the three-term sine obstruction, the arithmetic-progression obstruction, and the four-unit elliptic obstruction in the character note. The ledger’s BC97–BC98 exclusions also cover these types.
- **1112 and 1123.** At a balanced group $P$, compare two ordinary phases after orienting them to the same pole. Their ratio is $(\rho/\bar\rho)^2\equiv\pm1$ to order $2k$ at each constituent prime. The physical offset relation fixes the sign across the group. Thus $P^2$ divides one *fixed* nonzero coordinate of $\rho^2$, giving $P^2<N(\rho)$. For 1112 the three comparisons multiply to a strict contradiction. For 1123 the placements with position 3 an edge or with corners 3 and 4 also give product contradictions. Corners 1 and 3 or 2 and 3 are equivalent. In the remaining placement the two quotients in the block argument satisfy $UV\equiv u^2\pmod{P^2}$, $UV\equiv u^2\pmod 2$ and $|UV-u^2|<2P^2$. I expanded the resulting three phase equations. After excluding monomial relations their determinant forces $y=(2z-1)/(2-z)$, and their difference gives $(z-2)(z+1)(4x+1)=0$. Each factor is excluded by the unit-circle or support condition.
- **1223 and 1234.** The aligned triple for 1223 gives $P^4Q^2R^2<4e^2$, impossible. For 1234 the two triple bounds give $P<2Q,2R$. The comparisons in the block note eliminate corners containing $B$, and corners $C,D$. For $A,D$ the corner second difference gives $R^6<2P^2Q^2<32R^5$. Now $R<32$ is a single prime power. The single-prime corner bound gives $R^3<128$, so $R=5$ and there is no coprime $P<10$. For the last placement $A,C$, I expanded $F\bar G-\bar F G$ for all eight signs. Its leading $y^2$ coefficient is $-2\epsilon-sz$. Taking its residue at each pole of $y$ and taking norms gives $Q^2\mid 5R^2+4\epsilon s\Re Z$, hence $Q^2<9R^2$. The balanced edge at $R$ makes $R^2$ divide one fixed coordinate of $Y=Q^2y$. Both balanced groups consist of primes $1\bmod8$. Their oriented Gaussian fourth powers are $1\bmod16$, and $R^2\equiv1\bmod16$. The nonzero coordinate quotient has magnitude below 9 and residue 0 or 1, forcing 1. Its complementary square is $Q^4-R^4$, excluded by Fermat’s square-area theorem.
- **1122.** Doubled edges give the stated quartic and the $E_{33}$ obstruction. Doubled corners use the repair above. All mixed placements reduce by physical symmetries to the doubled slots $b,d$. For the positive sign, after removing the root $t=0$, I recover $t=4x^2(2x-3)/(8x^3-8x^2+1)$ and the product of Long’s two cubics as a rational square. A vanishing denominator in the expression for $t$ would force $4x^2(2x-3)=0$, excluded by $0<|x|<1$. The combined real part $x$ is odd at 2, so the stated unit-class point result applies. For the negative sign I get the discriminant divided by $16x^2$ equal to $4x^4+12x^3-15x^2-12x+12$. Substituting $x=(u^2-1)/(u^2+1)$ gives the stated octic. The black-box points give only $x=\pm1$, which repeats an absolute offset.

These comparisons use composite products only where a sign or a coordinate is fixed for the *whole* group. The later single-divisor-prime estimates have a different hypothesis. [Endpoint blocks](external:msq-ext/long-mathematics/repo/notes/rank-three-blocks.md) · [Final 1234 comparison](external:msq-ext/long-mathematics/repo/notes/rank-three-finiteness.md) · [Curve inputs](external:msq-ext/long-mathematics/repo/notes/rational-points.md)

## Weighted classification and local bounds

I oriented the first row negatively by column inversions, normalized each remaining row by its first nonzero sign, and minimized over the two independent physical swaps (corners and edges) and permutations of equal-role rows. When both repeated rows have intermediate entries, interchanging them requires renormalizing the column signs. Every four-column phase equation still has eight offset sign choices after global negation. Sorting four arbitrary columns would lose physical placements.

For each omitted slot $o$, orient the retained triple by any relative switch and write $J_i$ for its three indices at prime $i$. The real integral relation among the three encodings is nonzero. Equal lengths and coefficient magnitudes $2,1,1$ would force coincident absolute offsets if it vanished. Magnitudes $1,1,1$ would give a rational equilateral triangle. Halving the former relation is integral since the squared encodings have odd real parts. With $K_o=2$ for a corner omission and 3 for an edge omission, both Gaussian valuations of the rational sum give

$$
 \prod_i P_i^{2\max(\min J_i,-\max J_i)}<K_o.
$$

In particular a coherent retained triple in the negative-first-row gauge contradicts this bound since the first row alone contributes at least $P^{2m}$, where $0<m<k$, and the others contribute nonnegative exponents. This filter, projective column distinctness and the physical symmetries give **134** classes for each distinguished intermediate magnitude.

For an exception of gap $h=k-|n|$ at divisor base $P$, the following checks retain the precision needed for the small shapes.

- At an omitted corner, the three aligned encodings are units on one side and their differences vanish to order $2h$ there. Their real second difference already vanishes to order $4k$. The first-order expansion of the inverse around the middle term therefore gives a reciprocal second difference vanishing to order $4h$. Multiplying by $e^4$ gives the extra $4h$ in the aligned rational bound. At an edge the aligned residual corner roots $u,v$ satisfy $u^2\equiv\pm v^2$ at the chosen side to order $2h$. Exactly one linear factor takes the divisor power. Conjugation via the common norm gives divisibility on the other side as well. After aligning the two corners, the common rational content at another row of width $k_l$ has exponent $2k_l-|n'_{la}-n'_{lb}|$. Since an ordinary offset and its double are nonzero squares up to sign, the edge divisor prime is $1\bmod8$.
- At an aligned triple and a second row with a pair of equal extremes, reduce at the pole of that pair. The exception vanishes to order $2h$. With $d=2|j_l-j_r|>0$ from the remaining row of base $U$, the equal-weight comparison gives $P^{8h}<4U^d$. In the skew comparison the norm divided by $P^{2h}$ is $(9A^2+B^2)/P^{2h}$, up to exchanging coordinates, with $A+iB=\gamma^d$. The quotient is $1\bmod8$ and either $1\bmod3$ or of 3-adic valuation two. Below 73 this leaves $1,9,25,49$. A square gives a positive square abscissa on $E_+$, excluded by its point list. Thus $73P^{2h}<9U^d$. Testing whether $\pm2$ is a $d$-th power at the underlying prime gives floors 17, or 73 when $4\mid d$.
- For a signed local comparison the ordinary slots have multipliers $(1,1,-1),(1,1,1),(1,-1,2),(1,1,2)$ in physical order for omissions $a,b,c,d$, respectively. Multiply these by the offset sign and the sign of the ordinary exponent. Taking powers $t_j$ summing to zero cancels the common unit. This yields $(M/\bar M)^2\equiv S2^w$ at the chosen Gaussian prime to order $2h$, after inversion if needed. If all other exponents cancel, this is the scalar test $P^{2h}\mid S2^w-1$. Otherwise, for gcd $g$ of the residual exponents, the right side is a $2g$-th power modulo the divisor prime. For $w=0$, the strengthened fourth-power bound requires **both** $S=+1$ and $2\mid g$. For $3\mid g$, factor the real or imaginary coordinate of a cube. Common prime divisors of two factors divide $6N(M)$, away from the tested prime. For even positive $w$, the two square roots of $S$ give distinct linear factors at the divisor prime. These tests use divisibility at a balanced exception, never equality of its offset valuation.

All the height tests below used integer exponents and exact rational right sides. For the $2,1,1$ census the inequalities remove **117** classes, leaving 17. The extra class is `I2:0000/01*0/011*`. At the two simple primes the two corners have the same relative orientation, but one exceptional edge requires their sum to vanish and the other their difference. Writing $A+iB=\pi^4$ for the first Gaussian base, one gets $S^2\mid AB$, $T^2\mid(A-B)(A+B)$, in some order of the simple bases. Coprimality gives $T^2<\sqrt2 P^2$, and the edge bound gives $S^2>P^2/(2\sqrt2)$. One of $A,B$ is a nonzero multiple of $S^2$ with absolute quotient below 3. Since $4\mid B$ and $A$ is odd, $|A|=S^2$. The square $B^2=P^4-S^4$ contradicts the $E_1$ input. Thus **16** survive this stage. With C for a corner exception, E for an edge exception and F for a full row, their role counts are CFF 2, ECE 4, EEE 2, EFC 2, EFE 4, EFF 2. Both CFF placements survive. The appendix reproduces the finite count independently. [Weighted audit](external:msq-ext/long-mathematics/repo/audits/schwarz-p2qr.md)

## Signed coverage and elimination

| Divided widths | Independent census and coverage |
|---|---|
| $2,1,1$ | I matched all 16 literal matrices in the intermediate table. Indices 1, 9, 10, 15 are angular cases. The other 12 give 96 signed cases and 98 value systems. Of these, 69 imply $X^2=1$, 11 imply $(XZ)^2=1$, and the other 18 have degree-eight eliminants with no admissible root. |
| $3,1,1$ | Magnitudes 1 and 2 each start with 134. The inequalities leave 5 and 13. Removing the four full/full cases in each leaves 1 and 9. All 80 sign choices in these ten matrices are present. Independently, the optional signed congruences and finite test leave 0 and 36 signs. In the second branch four additional finite sign cases fail with $P<16,Q<182$. |
| $4,1,1$ | Magnitude 2 divides down to $2,1,1$. For magnitudes 1 and 3 the inequalities leave 4 and 19 of 134 each. Removing four full/full cases in each leaves 0 and 15. The 15 give 120 signed projections. |
| $2,2,1$ | With two intermediate entries the physical quotient has 312 matrices. The two-aligned-triples test removes 40 and the unsigned inequalities remove 231, leaving 41. Thirteen full-row cases give 104 signed projections. The other 28 give 224 signs. I checked 174 height contradictions, eight scalar contradictions, two finite boxes and 40 residual signed systems. The boxes $P<41,Q<13,R<323$ contain 6, 1, 35 split prime powers before enforcing distinct underlying primes. All 1,952 conjugation/sign evaluations over the two cases failed modulo 10007. The 40 plane cases have 42 final value systems. If just one repeated-prime row has an intermediate entry, absorbing the other repeated prime into its own squared base gives the scaled $2,1,1$ case. |
| $2,1,1,1$ | With rank exactly three and distinct columns, I get 396 classes with three distinct directions and 50 with four. The triples of simple rows were enumerated with repetition. Two aligned triples remove 72 and 24, short normals remove 13 and 12, and height removes 264 and 10. I verified each of the 274 height products cancels all four exponents with rational right side below one. Of the 47 remaining three-direction matrices, 20 merge to ten earlier signatures. The other 27 merge to 18 signatures. The four remaining four-direction matrices each have an integral dependence of the distinguished row on the three simple rows. The 18 three-direction signatures and four four-direction signatures give 144 and 32 sign choices, then 150 and 58 value systems. Of the 208, 207 imply $X^2=1$ directly and one gives $(X^2-1)^2=0$. |

The two-triple test requires a cover of *all* prime rows by two fixed signed extreme triples. Distinct common columns force opposite relative signs between groups. An actual omitted corner gives a quotient divisible by $p^4$ for a nonzero quotient of absolute value below 16. For an actual omitted edge the two norm equations give $p^2\mid3-2hg$ with $0<|hg|<9$ if both omissions are edges, or $p^2\mid3-hg$ with $g$ even and $0<|hg|<12$ if the second omission is a corner. Each tested integer is odd, nonzero and smaller in absolute value than $p^2$. This proof allows a group’s omitted entry to be extreme at some of its primes. The same argument covers the two-group obstruction in the rank floor. Rank one would repeat columns. In rank two, two independent rows must omit different positions and have opposite relative signs on their two common extreme slots. A combination using both independent rows has a unique absolute maximum and cannot be a valuation row. This leaves the forbidden two groups.

For the full/full and small paired-weight exclusions I checked just the ratios actually needed, without relying on the stronger cutoff $N\ge23$. The lighter/heavier pairs $(M,N)$ are $(2,3),(3,4),(5,6),(5,8),(7,8)$. With a single exceptional column, let $z=\Re q$ be the common square phase coordinate and $D$ its reduced denominator. For the two aligned and four signed mixed discriminants I formed the polynomial part $R$ of $\sqrt\Delta$ at infinity. The sign of the square root can be chosen consistently across primes of $D$. In the mixed case its leading ratio reduces to $\pm(2b/a-1)$, with $b/a\equiv0$ or 1 fixed by the exceptional slot. For the aligned cases the ratio is a fixed sign or $\pm b/a$ with the edge exceptional slot fixing $b/a\equiv\pm1$. Then $D^{N-\deg(\Delta-R^2)}\mid b_0(w-R)$ for $b_0$ clearing the dyadic coefficients of $R$. I checked the rational roots of $\Delta-R^2$ separately and used $|w|\le5, |T_j(z)|\le1$ on the nonzero difference. Writing $D=(u^2+v^2)^2$, the largest bounds on $u^2+v^2$ over the six forms were respectively 5, 7, 25, 4, 114. Exhausting the coprime opposite-parity pairs and both signs of $z$ left none. This also checks the 3-to-4 single-column cases for merged groups. The $(0,1,1,4)$ case used here has both corners of weight one. Its sum branch gives $4\cos\theta\cos K=\pm1$ with odd 2-adic cosines. In the difference branch, the even denominator valuations away from the common phase support force $|\cos 2\theta|$ to be a square and give the stated $E_1$ obstruction. [Pair discriminants and common signs](external:msq-ext/long-mathematics/repo/notes/rank-three-pairs.md) · [Zero coefficient](external:msq-ext/long-mathematics/repo/notes/rank-three-zero.md)

For the Laurent checks I rebuilt the equations from $D=(a,b,a+b,a-b)$. For column monomials $M_j$, put $[M]=M-M^{-1}$. The equations have coefficient rows $(1,1,-1,0)$ and $(1,-1,0,-1)$ on $s_j[M_j]$. In a projected system, inverting a column also flips its offset sign. Removing the common full phase leaves $H=A\bar B-B\bar A=0$, including when either trinomial vanishes. I verified the supplied integer Laurent witnesses by eliminating the forbidden monomials on **both** sides of every pole direction. Dyadic denominators are harmless at the odd pole primes, and the original integer expression is integral above 2. In the four-direction case the extra normal is the integral dependence vector of the distinguished row. The three private simple primes still give multiplicative independence.

Every base phase has real part $1\bmod32$ and imaginary part $0\bmod8$, by expanding $(u+iv)^4/(u^2+v^2)^2$. At 3 its square-circle residue is real. Thus a witness vanishing at the identity takes a Gaussian integer value with coordinates in $32\mathbb Z,24\mathbb Z$ and norm bounded by the square of its coefficient one-norm. I enumerated square subgroups at the specified inert primes, retained all possible constants, and imposed both a real witness equation and its conjugate where used.

| Full-row projection | Signs | Nonzero resultants checked | Largest degree |
|---|---:|---:|---:|
| $p^3qr$ | 80 | 82 | 74 |
| $p^2q^2r$ | 104 | 111 | 116 |
| $p^4qr$ | 120 | 133 | 98 |

For the 40 residual plane systems I checked the denominator locus **before** substituting. For quadratics $AZ^2+BZ+C=DZ^2+EZ+F=0$, set $n=CD-AF, d=AE-BD$. Then $dZ=n$ and $n^2-d(BF-CE)=0$. Monomial factors are nonzero on the torus, and a two-term factor with equal absolute coefficients would violate independence. The gcd of $n,d$ has only such factors. The reduced pair’s resultant excludes common vanishing at an admissible $X$. The final 42 resultants have maximum degree 1,246. In all 42 cases I also tested the reduced denominator pair, whose resultant degrees reach 118. I used exact Singular polynomial arithmetic and FLINT resultant/factor arithmetic. A nonreal Gaussian-rational root of norm one must have an irreducible quadratic factor $aX^2+bX+a$ with $4a^2-b^2$ a positive integer square. The case $b=0$ gives $X=\pm i$, and real norm-one roots are $\pm1$. No admissible factor survived. Thus the denominator clearings and reductions preserve every possible lift.

## Width bound and ledger consequences

A row of maximum $k_p$ has positive gcd $g_p\mid k_p$. Dividing by $g_p$ preserves rational rank and replaces the base by $P=p^{g_p}$. Width one is exactly the endpoint condition. Rank three requires at least three distinct prime rows. With at least one width above one, the only lists summing to at most five are $(2,1,1)$, $(3,1,1)$, $(2,2,1)$ and $(2,1,1,1)$. If all widths are one, the endpoint proof above forces rank four. The height comparisons apply to scaled rows because orders at the underlying prime scale by $g_p$. When a divisor power must divide one of several coprime factors, $P$ is a power of a **single** prime. Arbitrary products of distinct primes can be merged in the Laurent arguments with fixed directions and controlled poles. This does not extend the preceding height census to arbitrary composite divisor bases. The width list $(4,1,1)$ is an additional exclusion at sum six. An example in any of the four three-prime shapes would have rank exactly three by the rank floor. The four-prime shape $p^2qrs$ can have only rank four.

Long’s row for a prime is our transposed valuation column. Passing between the phase conventions changes signs, units and a common factor of two in valuations, preserving rank and absolute primitive kernel weights. If $a_{h,p}$ is our exponent of the opposite root gcd, then $|n_{ph}|=k_p-a_{h,p}$. Thus an endpoint centre means that at **every** prime each deficit is 0 or $k_p$. Equivalently each opposite root gcd is a unitary divisor of the centre root. Squarefreeness suffices. Three independent integral columns alone do not imply that the remaining columns are integral. [Ledger classification](boyer-magic-squares/claude/msq/minds-20261125/astra/denom-v3-r34/RANK34.md:65)

| Our BC99 normal | What Long removes at arbitrary centre height |
|---|---|
| **2211** | **Every placement, for every primitive centre.** An exception at weight 1 would have to cancel a signed sum of $1,2,2$ with magnitude below 1, impossible by parity. At weight 2 the signed sum of $1,1,2$ is even, so its only possible magnitude below 2 is zero. Endpoint rows are automatic. This removes the ledger’s surviving mixed doubled-slot placements. |
| **3211** | **Every placement at an endpoint centre.** Outside that hypothesis the relation itself allows exceptional magnitudes $1/2$ at weight 2 and $2/3$ at weight 3, after division by the row maximum. The width and shape exclusions still apply wherever their hypotheses hold. The global elimination of this normal at arbitrary centres does not follow. |
| **4321** | **Every placement at an endpoint centre.** The same signed-sum test permits genuine intermediate magnitudes $1/3$ at weight 3 and $1/2$ at weight 4. The small-width and shape exclusions apply, and the unrestricted fractional cases remain open. |

BC94 concerns the *elliptic directional* ranks and already excludes the pair $(2,2)$. BC97’s Gaussian rank floor and BC98’s short-relation exclusions are consistent with the census. BC98/S44 gives ineffective finiteness when large reduced deficit denominators carry sufficiently little centre height, including bounded-exponent centres. In particular the displayed fractions for 3211 and 4321 all have denominator at most 3, so S44 already gives finiteness for these fixed types. The endpoint result upgrades the specified sector to an all-height exclusion. BC99 gives finiteness of mixed directional grids at Gaussian rank three, and leaves Gaussian rank four as the possible infinite mixed branch. BC100’s eight-centre-prime condition in the $(3,3)$ case assumes small spacing remainders. The width bound counts multiplicities after row division and has no such spacing hypothesis. Neither the mixed rank-four case nor unrestricted $(3,3)$ is closed. [Ledger, BC94 and BC97–BC100](../../../../LEDGER.md) · [Sol-2, S44](../../../sol2/denom-s/GAUSSIAN-RANK-THREE-EXPONENTS.md)

## Reproducible core census

The standalone Python below recomputes the endpoint frequencies and the 134-class width-two, width-three and width-four reductions. Exponents in the feasibility test represent linear inequalities in logarithms. Combining an upper and a lower inequality uses positive integer powers, so strictness and rational comparisons are exact. For an additional check on the literal classes, serialize each canonical matrix as 12 comma-separated signed decimal numbers in row-major order, followed by a newline, in lexicographic matrix order. The SHA-256 digests for the width-two 134 and final 16 are respectively `98c78c5e7ea3ce102ca52fbffebd344c5dd1b71c0ec1b9a9014fffc683d931a5` and `60d2039e3bc11f18e654d60110da9fa51e398d8ac7ad1feaf7aa5bd4f40e0cb1`.


<details>
<summary>Independent endpoint and weighted census (Python standard library)</summary>

```python
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement, permutations, product
from math import gcd

slots = range(4)
directions = sorted({v for v in product((-1, 0, 1), repeat=4)
                     if v.count(0) <= 1 and next(x for x in v if x) < 0})
swaps = [(a, 1-a, 2+b, 3-b) for a, b in product(range(2), repeat=2)]

def normal(v):
    v = tuple(v)
    return min(v, tuple(-x for x in v))

def kernel_type(rows):
    def det(a, b, c):
        return sum(a[i] * (b[(i+1)%3]*c[(i+2)%3] - b[(i+2)%3]*c[(i+1)%3])
                   for i in range(3))
    cols = list(zip(*rows))
    cof = [abs(det(*(cols[:j] + cols[j+1:]))) for j in slots]
    g = gcd(*cof)
    if g and all(any(v) for v in cols) and len(set(map(normal, cols))) == 4:
        return tuple(sorted(v//g for v in cof))

def canonical(rows):
    images = []
    for order in swaps:
        first, *tail = [normal(row[j] for j in order) for row in rows]
        images.append((first, *sorted(tail)))
    return min(images)

def weighted(k, m):
    forms = set()
    for o in (0, 2):
        first = tuple(-m if j == o else -k for j in slots)
        for pair in combinations_with_replacement(directions, 2):
            rows = (first, *pair)
            if not kernel_type(rows):
                continue
            coherent = any(all(len({v > 0 for j,v in enumerate(r) if j != l and v}) == 1
                               for r in pair) for l in slots)
            if not coherent:
                forms.add(canonical(rows))
    return forms

def inequalities(rows):
    widths = [max(map(abs,r)) for r in rows]
    floors = [5,5,5]
    result = []
    def add(v,c,strict=True):
        result.append((tuple(v), Q(c), strict))
    for i,r in enumerate(rows):
        o = min(slots, key=lambda j: abs(r[j]))
        h = widths[i]-abs(r[o])
        if h and o < 2:
            add([2*widths[i]+4*h if j==i else -2*k for j,k in enumerate(widths)], 2)
        elif h:
            floors[i] = 17
            s = r[0]//r[1]
            add([4*h if j==i else -abs(u[0]-s*u[1]) for j,u in enumerate(rows)], 2)
    for o in slots:
        kept = [j for j in slots if j != o]
        for u,v in product((-1,1), repeat=2):
            R = [[r[j]*s for j,s in zip(kept,(1,u,v))] for r in rows]
            add([2*max(min(r),-max(r)) for r in R], 2 if o<2 else 3)
            for i,j,l in permutations(range(3)):
                if len(set(R[i]))!=1 or abs(R[i][0])!=widths[i]:
                    continue
                pair = [z for z in range(3) if abs(R[j][z])==widths[j]]
                if len(pair)!=2:
                    continue
                x,y = pair
                d = 2*abs(R[l][x]-R[l][y])
                if not d or R[j][x]!=R[j][y]:
                    continue
                h = widths[j]-min(map(abs,R[j]))
                skew = o<2 and 1-o in (kept[x],kept[y])
                w = [0]*3
                w[j],w[l] = (2 if skew else 8)*h,-d
                add(w,Q(9,73) if skew else 4)
                if skew:
                    floors[j] = max(floors[j],73 if d%4==0 else 17)
    for i,f in enumerate(floors):
        add([-int(i==j) for j in range(3)], Q(1,f), False)
    return result

def feasible(bounds):
    while bounds:
        tight = {}
        for v,c,s in bounds:
            if not any(v):
                if c<1 or (s and c==1):
                    return False
            elif not (max(v)<=0 and c>=1):
                tight[v] = min(tight.get(v,(c,not s)),(c,not s))
        if not tight:
            break
        upper,lower,bounds = [],[],[]
        for v,(c,weak) in tight.items():
            if v[-1]:
                (upper if v[-1]>0 else lower).append((v,c,not weak))
            else:
                bounds.append((v[:-1],c,not weak))
        for (v,c,s),(w,d,t) in product(upper,lower):
            g = gcd(v[-1],w[-1])
            a,b = -w[-1]//g,v[-1]//g
            z = tuple(a*x+b*y for x,y in zip(v[:-1],w[:-1]))
            bounds.append((z,c**a*d**b,s or t))
    return True

print(Counter(k for rows in combinations(directions,3) if (k:=kernel_type(rows))))
for k,m in [(2,1),(3,1),(3,2),(4,1),(4,3)]:
    forms = weighted(k,m)
    kept = {r for r in forms if feasible(inequalities(r))}
    if k==2:
        axis = ((-2,-2,-1,-2),(-1,1,0,-1),(-1,1,1,0))
        assert canonical(axis) in kept and len(kept-{canonical(axis)})==16
    print(k,m,len(forms),len(kept))
```

</details>
